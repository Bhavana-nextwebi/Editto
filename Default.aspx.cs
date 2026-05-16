using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Web;
using System.Web.Services;
using System.Web.UI;

public partial class _Default : Page
{
   
    private const string UPLOAD_FOLDER = "uploadFiles";


    protected void Page_Load(object sender, EventArgs e)
    {
        string action = Request.Form["form_action"];
        if (string.IsNullOrEmpty(action)) return;

        Response.Clear();
        Response.ContentType = "application/json";
        Response.CacheControl = "no-cache";

        if (action == "contact")
        {
            HandleContact();
        }

        Response.Flush();
        Response.SuppressContent = true;
        HttpContext.Current.ApplicationInstance.CompleteRequest();
    }

    [WebMethod(EnableSession = true)]
    public static string SavePlaceOrder(string FullName, string Email, string Phone, string Company,string ProjectTitle, string Description, string PackageName, string Services, string DriveLink, string RefLink, string Others)
    {
        string result = "0";
        try
        {
            string adminEmail = ConfigurationManager.AppSettings["ToMail"];
            string adminBody = BuildPlaceOrderAdminHtml(FullName, Email, Phone, Company,ProjectTitle, Description, PackageName,Services, DriveLink, RefLink, Others);
            StaticSendMail(adminEmail, "New Order - " + PackageName + " | " + FullName, adminBody, null);
            string userBody = BuildBuyNowUserHtml(FullName, PackageName);
            StaticSendMail(Email, "Your Editto Order Has Been Received!", userBody, null);

            result = "1";
        }
        catch (Exception ex)
        {
            result = ex.Message;
        }
        return result;
    }

 
    private void HandleContact()
    {
        string fullName = Sanitize(Request.Form["contact_name"]);
        string email = Sanitize(Request.Form["contact_email"]);
        string phone = Sanitize(Request.Form["contact_phone"]);
        string subject = Sanitize(Request.Form["contact_subject"]);
        string message = Sanitize(Request.Form["contact_message"]);
        try
        {
            string adminEmail = ConfigurationManager.AppSettings["ToMail"];
            string adminBody = BuildContactAdminHtml(fullName, email, phone, subject, message);
            SendMail(adminEmail, "New Contact Inquiry - " + fullName, adminBody, null);
            string userBody = BuildContactUserHtml(fullName, message);
            SendMail(email, "We've received your message - Editto Studio", userBody, null);
            ReturnJson(true, "Message sent! We'll get back to you soon.");
        }
        catch (Exception ex)
        {
            ReturnJson(false, "Error: " + ex.Message);
        }
    }
  
    private void SendMail(string to, string subject, string body, List<Attachment> attachments)
    {
        StaticSendMail(to, subject, body, attachments);
    }

    private static void StaticSendMail(string to, string subject, string body, List<Attachment> attachments)
    {
        string host = ConfigurationManager.AppSettings["host"];
        int port = int.Parse(ConfigurationManager.AppSettings["port"] ?? "587");
        bool ssl = bool.Parse(ConfigurationManager.AppSettings["enableSsl"] ?? "true");
        string user = ConfigurationManager.AppSettings["userName"];
        string pass = ConfigurationManager.AppSettings["password"];
        string fromMail = ConfigurationManager.AppSettings["from"];
        string fromName = ConfigurationManager.AppSettings["fromName"];
        string bcc = ConfigurationManager.AppSettings["BCCMail"];
        string cc = ConfigurationManager.AppSettings["CCMail"];

        SmtpClient smtp = new SmtpClient(host, port);
        smtp.EnableSsl = ssl;
        smtp.UseDefaultCredentials = false;
        smtp.Credentials = new NetworkCredential(user, pass);
        smtp.DeliveryMethod = SmtpDeliveryMethod.Network;

        MailMessage mail = new MailMessage();
        mail.From = new MailAddress(fromMail, fromName);
        mail.To.Add(new MailAddress(to));
        mail.Subject = subject;
        mail.Body = body;
        mail.IsBodyHtml = true;

        if (!string.IsNullOrEmpty(bcc)) mail.Bcc.Add(new MailAddress(bcc));
        if (!string.IsNullOrEmpty(cc)) mail.CC.Add(new MailAddress(cc));

        if (attachments != null)
            foreach (Attachment a in attachments)
                mail.Attachments.Add(a);

        smtp.Send(mail);
        mail.Dispose();
        smtp.Dispose();
    }

   
    private void ReturnJson(bool success, string message)
    {
        string json = success
            ? "{\"success\":true,\"message\":\"" + EscapeJson(message) + "\"}"
            : "{\"success\":false,\"message\":\"" + EscapeJson(message) + "\"}";
        Response.Write(json);
    }

    private string Sanitize(string val)
    {
        if (string.IsNullOrWhiteSpace(val)) return "";
        return val.Trim();
    }

    private static string EscapeJson(string val)
    {
        if (val == null) return "";
        return val.Replace("\\", "\\\\").Replace("\"", "\\\"").Replace("\n", "\\n");
    }

    private static string HtmlEncode(string val)
    {
        return HttpUtility.HtmlEncode(val ?? "");
    }

   
    private static string BuildPlaceOrderAdminHtml(string name, string email, string phone, string company, string projectTitle, string description, string packageName,string services, string driveLink, string refLink, string others)
    {
        return "<!DOCTYPE html><html><head><meta charset='utf-8'><style>" +
               "body{font-family:'Segoe UI',Arial,sans-serif;background:#f4f4f4;margin:0;padding:0}" +
               ".wrap{max-width:650px;margin:30px auto;background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,.08)}" +
               ".header{background:#111;padding:28px 40px;text-align:center}" +
               ".header h2{color:#fff;margin:0;font-size:20px;letter-spacing:1px}" +
               ".body{padding:30px 40px}" +
               ".badge{display:inline-block;background:#f0e6ff;color:#7b2ff7;font-weight:700;border-radius:6px;padding:5px 16px;font-size:13px;margin-bottom:20px}" +
               ".sec{font-size:11px;font-weight:700;text-transform:uppercase;letter-spacing:.6px;color:#7b2ff7;margin:22px 0 6px}" +
               "table{width:100%;border-collapse:collapse}" +
               "td{padding:9px 12px;border-bottom:1px solid #f3f3f3;font-size:14px}" +
               "td:first-child{width:36%;color:#777;font-weight:600}" +
               "td:last-child{color:#222}" +
               ".footer{background:#f9f9f9;padding:16px 40px;text-align:center;font-size:12px;color:#aaa;border-top:1px solid #eee}" +
               "</style></head><body>" +
               "<div class='wrap'>" +
               "<div class='header'><h2>New Order Received</h2></div>" +
               "<div class='body'>" +
               "<div class='badge'>" + HtmlEncode(packageName) + "</div>" +
               "<div class='sec'>Client Details</div>" +
               "<table>" +
               "<tr><td>Full Name</td><td>" + HtmlEncode(name) + "</td></tr>" +
               "<tr><td>Email</td><td>" + HtmlEncode(email) + "</td></tr>" +
               "<tr><td>Phone</td><td>" + HtmlEncode(phone) + "</td></tr>" +
               "<tr><td>Company</td><td>" + HtmlEncode(company) + "</td></tr>" +
               "</table>" +
               "<div class='sec'>Project Details</div>" +
               "<table>" +
               "<tr><td>Package</td><td>" + HtmlEncode(packageName) + "</td></tr>" +
               "<tr><td>Project Title</td><td>" + HtmlEncode(projectTitle) + "</td></tr>" +
               "<tr><td>Services Needed</td><td>" + HtmlEncode(services) + "</td></tr>" +
               "<tr><td>Description</td><td>" + HtmlEncode(description) + "</td></tr>" +
               "<tr><td>Drive / File Link</td><td>" + HtmlEncode(driveLink) + "</td></tr>" +
               "<tr><td>Reference Link</td><td>" + HtmlEncode(refLink) + "</td></tr>" +
               "<tr><td>Others</td><td>" + HtmlEncode(others) + "</td></tr>" +
               "</table>" +
               "<p style='margin-top:24px;font-size:12px;color:#aaa'>Submitted on " +
               DateTime.Now.ToString("dd MMM yyyy, hh:mm tt") + "</p>" +
               "</div>" +
               "<div class='footer'>Editto Studio &mdash; connect@edittostudio.com</div>" +
               "</div></body></html>";
    }

    private static string BuildBuyNowUserHtml(string name, string packageName)
    {
        return "<!DOCTYPE html><html><head><meta charset='utf-8'><style>" +
               "body{font-family:'Segoe UI',Arial,sans-serif;background:#f4f4f4;margin:0;padding:0}" +
               ".wrap{max-width:600px;margin:30px auto;background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,.08)}" +
               ".header{background:#111;padding:34px 40px;text-align:center}" +
               ".header h2{color:#fff;margin:0;font-size:22px}" +
               ".body{padding:34px 40px;color:#333;font-size:15px;line-height:1.7}" +
               ".highlight{background:#f0e6ff;border-left:4px solid #7b2ff7;padding:12px 18px;border-radius:0 6px 6px 0;margin:18px 0;font-weight:600;color:#7b2ff7}" +
               ".steps{background:#fafafa;border-radius:8px;padding:18px 24px;margin-top:18px}" +
               ".steps ol{padding-left:18px;margin:8px 0 0}" +
               ".steps li{margin-bottom:8px;font-size:14px;color:#444}" +
               ".cta{text-align:center;margin:28px 0}" +
               ".cta a{background:#111;color:#fff;text-decoration:none;padding:13px 34px;border-radius:30px;font-size:14px;font-weight:600}" +
               ".footer{background:#f9f9f9;padding:16px 40px;text-align:center;font-size:12px;color:#aaa;border-top:1px solid #eee}" +
               "</style></head><body>" +
               "<div class='wrap'>" +
               "<div class='header'><h2>Order Confirmed!</h2></div>" +
               "<div class='body'>" +
               "<p>Hi <strong>" + HtmlEncode(name) + "</strong>,</p>" +
               "<p>Thank you for placing an order with <strong>Editto Studio</strong>! We have received your request and our team is already on it.</p>" +
               "<div class='highlight'>Package Selected: " + HtmlEncode(packageName) + "</div>" +
               "<div class='steps'><strong>What happens next?</strong><ol>" +
               "<li>Our team reviews your brief and footage.</li>" +
               "<li>We will reach out within <strong>24 hours</strong> to confirm details.</li>" +
               "<li>Editing begins and you will receive your first cut on time.</li>" +
               "<li>Share feedback via Frame.io - revisions are on us!</li>" +
               "</ol></div>" +
               "<p style='margin-top:22px'>Questions? Write to us at " +
               "<a href='mailto:connect@edittostudio.com' style='color:#7b2ff7'>connect@edittostudio.com</a></p>" +
               "<div class='cta'><a href='https://www.instagram.com/edittostudio/' target='_blank'>Follow Our Work on Instagram</a></div>" +
               "</div>" +
               "<div class='footer'>2025 Editto Studio &mdash; All rights reserved &mdash; Bangalore, India</div>" +
               "</div></body></html>";
    }


    private string BuildContactAdminHtml(string name, string email, string phone, string subject, string message)
    {
        return "<!DOCTYPE html><html><head><meta charset='utf-8'><style>" +
               "body{font-family:'Segoe UI',Arial,sans-serif;background:#f4f4f4;margin:0;padding:0}" +
               ".wrap{max-width:620px;margin:30px auto;background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,.08)}" +
               ".header{background:#111;padding:26px 40px;text-align:center}" +
               ".header h2{color:#fff;margin:0;font-size:20px}" +
               ".body{padding:30px 40px}" +
               "table{width:100%;border-collapse:collapse}" +
               "td{padding:9px 12px;border-bottom:1px solid #f3f3f3;font-size:14px}" +
               "td:first-child{width:34%;color:#777;font-weight:600}" +
               "td:last-child{color:#222}" +
               ".msg-box{background:#f9f9f9;border-radius:8px;padding:14px 18px;margin-top:16px;font-size:14px;color:#333;line-height:1.6}" +
               ".footer{background:#f9f9f9;padding:16px 40px;text-align:center;font-size:12px;color:#aaa;border-top:1px solid #eee}" +
               "</style></head><body>" +
               "<div class='wrap'>" +
               "<div class='header'><h2>New Contact Inquiry</h2></div>" +
               "<div class='body'>" +
               "<table>" +
               "<tr><td>Name</td><td>" + HtmlEncode(name) + "</td></tr>" +
               "<tr><td>Email</td><td>" + HtmlEncode(email) + "</td></tr>" +
               "<tr><td>Phone</td><td>" + HtmlEncode(phone) + "</td></tr>" +
               "<tr><td>Subject</td><td>" + HtmlEncode(subject) + "</td></tr>" +
               "</table>" +
               "<div class='msg-box'>" + HtmlEncode(message).Replace("\n", "<br>") + "</div>" +
               "<p style='margin-top:20px;font-size:12px;color:#aaa'>Received on " +
               DateTime.Now.ToString("dd MMM yyyy, hh:mm tt") + "</p>" +
               "</div>" +
               "<div class='footer'>Editto Studio &mdash; connect@edittostudio.com</div>" +
               "</div></body></html>";
    }


    private string BuildContactUserHtml(string name, string message)
    {
        return "<!DOCTYPE html><html><head><meta charset='utf-8'><style>" +
               "body{font-family:'Segoe UI',Arial,sans-serif;background:#f4f4f4;margin:0;padding:0}" +
               ".wrap{max-width:600px;margin:30px auto;background:#fff;border-radius:10px;overflow:hidden;box-shadow:0 4px 20px rgba(0,0,0,.08)}" +
               ".header{background:#111;padding:34px 40px;text-align:center}" +
               ".header h2{color:#fff;margin:0;font-size:22px}" +
               ".body{padding:34px 40px;color:#333;font-size:15px;line-height:1.7}" +
               ".msg-box{background:#f0e6ff;border-left:4px solid #7b2ff7;padding:13px 18px;border-radius:0 6px 6px 0;margin:18px 0;font-size:14px;color:#444}" +
               ".cta{text-align:center;margin:26px 0}" +
               ".cta a{background:#111;color:#fff;text-decoration:none;padding:13px 34px;border-radius:30px;font-size:14px;font-weight:600}" +
               ".footer{background:#f9f9f9;padding:16px 40px;text-align:center;font-size:12px;color:#aaa;border-top:1px solid #eee}" +
               "</style></head><body>" +
               "<div class='wrap'>" +
               "<div class='header'><h2>We Got Your Message!</h2></div>" +
               "<div class='body'>" +
               "<p>Hi <strong>" + HtmlEncode(name) + "</strong>,</p>" +
               "<p>Thanks for reaching out to <strong>Editto Studio</strong>! We have received your message and will get back to you within <strong>24 hours</strong>.</p>" +
               "<p><strong>Your message:</strong></p>" +
               "<div class='msg-box'>" + HtmlEncode(message).Replace("\n", "<br>") + "</div>" +
               "<p>In the meantime, feel free to explore our work on social media.</p>" +
               "<div class='cta'><a href='https://www.instagram.com/edittostudio/' target='_blank'>See Our Work</a></div>" +
               "<p style='font-size:13px;color:#aaa'>If you did not send this inquiry, please ignore this email.</p>" +
               "</div>" +
               "<div class='footer'>2025 Editto Studio &mdash; connect@edittostudio.com &mdash; Bangalore, India</div>" +
               "</div></body></html>";
    }
}