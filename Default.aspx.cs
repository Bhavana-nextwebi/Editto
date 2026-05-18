using System;
using System.Collections.Generic;
using System.Configuration;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Web;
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
            HandleContact();
        else if (action == "place_order")
            HandlePlaceOrder();

        Response.Flush();
        Response.SuppressContent = true;
        HttpContext.Current.ApplicationInstance.CompleteRequest();
    }

    // ── Place Order (handles file uploads via regular form POST) ──────────────
    private void HandlePlaceOrder()
    {
        string name = Sanitize(Request.Form["buy_full_name"]);
        string email = Sanitize(Request.Form["buy_email"]);
        string phone = Sanitize(Request.Form["buy_phone"]);
        string company = Sanitize(Request.Form["buy_company"]);
        string projTitle = Sanitize(Request.Form["buy_project_title"]);
        string description = Sanitize(Request.Form["buy_description"]);
        string packageName = Sanitize(Request.Form["buy_package_name"]);
        string services = Sanitize(Request.Form["buy_services"]);   // comma-separated from JS
        string driveLink = Sanitize(Request.Form["buy_drive_link"]);
        string refLink = Sanitize(Request.Form["buy_ref_link"]);
        string others = Sanitize(Request.Form["buy_others"]);

        // Collect multi-value services checkboxes if sent individually
        if (string.IsNullOrEmpty(services))
        {
            var svcList = new List<string>();
            string[] vals = Request.Form.GetValues("buy_services");
            if (vals != null) svcList.AddRange(vals);
            services = svcList.Count > 0 ? string.Join(", ", svcList) : "None selected";
        }

        // Basic validation
        if (string.IsNullOrEmpty(name) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(phone))
        {
            ReturnJson(false, "Please fill in all required fields.");
            return;
        }

        // Save uploaded files and collect as attachments
        var attachments = new List<Attachment>();
        var uploadedFileNames = new List<string>();

        try
        {
            string uploadPath = Server.MapPath("~/" + UPLOAD_FOLDER);
            if (!Directory.Exists(uploadPath))
                Directory.CreateDirectory(uploadPath);

            // Process all uploaded files (script files + reference files)
            string[] fileKeys = { "buy_script_files", "buy_ref_files" };
            foreach (string key in fileKeys)
            {
                HttpFileCollection files = Request.Files;
                for (int i = 0; i < files.Count; i++)
                {
                    HttpPostedFile file = files[i];
                    if (file == null || file.ContentLength == 0) continue;
                    if (files.GetKey(i) != key) continue;

                    // Sanitize filename
                    string safeFileName = DateTime.Now.Ticks + "_" +
                        Path.GetFileName(file.FileName).Replace(" ", "_");
                    string savePath = Path.Combine(uploadPath, safeFileName);
                    file.SaveAs(savePath);

                    uploadedFileNames.Add(file.FileName + " (" + FormatFileSize(file.ContentLength) + ")");

                    // Only attach files under 10 MB to avoid mail rejection
                    if (file.ContentLength <= 10 * 1024 * 1024)
                    {
                        var ms = new MemoryStream();
                        file.InputStream.Position = 0;
                        file.InputStream.CopyTo(ms);
                        ms.Position = 0;
                        attachments.Add(new Attachment(ms, file.FileName, file.ContentType));
                    }
                }
            }
        }
        catch (Exception ex)
        {
            // Log but don't fail the whole submission
            System.Diagnostics.Debug.WriteLine("File save error: " + ex.Message);
        }

        try
        {
            string adminEmail = ConfigurationManager.AppSettings["ToMail"];
            string adminBody = BuildPlaceOrderAdminHtml(name, email, phone, company,
                                    projTitle, description, packageName,
                                    services, driveLink, refLink, others, uploadedFileNames);
            SendMail(adminEmail, "New Order – " + packageName + " | " + name, adminBody, attachments);

            string userBody = BuildBuyNowUserHtml(name, packageName);
            SendMail(email, "Your Editto Order Has Been Received!", userBody, null);

            // Clean up MemoryStream attachments
            foreach (var a in attachments) a.Dispose();

            ReturnJson(true, "Your order has been submitted! We'll get back to you within 24 hours.");
        }
        catch (Exception ex)
        {
            ReturnJson(false, "Submission error: " + ex.Message);
        }
    }

    // ── Contact Form ──────────────────────────────────────────────────────────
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
            SendMail(adminEmail, "New Contact Inquiry – " + fullName, adminBody, null);

            string userBody = BuildContactUserHtml(fullName, message);
            SendMail(email, "We've received your message – Editto Studio", userBody, null);

            ReturnJson(true, "Message sent! We'll get back to you soon.");
        }
        catch (Exception ex)
        {
            ReturnJson(false, "Error: " + ex.Message);
        }
    }

    // ── Mail Helper ───────────────────────────────────────────────────────────
    private void SendMail(string to, string subject, string body, List<Attachment> attachments)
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

        using (var smtp = new SmtpClient(host, port))
        using (var mail = new MailMessage())
        {
            smtp.EnableSsl = ssl;
            smtp.UseDefaultCredentials = false;
            smtp.Credentials = new NetworkCredential(user, pass);
            smtp.DeliveryMethod = SmtpDeliveryMethod.Network;

            mail.From = new MailAddress(fromMail, fromName);
            mail.To.Add(new MailAddress(to));
            mail.Subject = subject;
            mail.Body = body;
            mail.IsBodyHtml = true;

            if (!string.IsNullOrEmpty(bcc)) mail.Bcc.Add(new MailAddress(bcc));
            if (!string.IsNullOrEmpty(cc)) mail.CC.Add(new MailAddress(cc));

            if (attachments != null)
                foreach (var a in attachments)
                    mail.Attachments.Add(a);

            smtp.Send(mail);
        }
    }

    // ── Shared Utilities ──────────────────────────────────────────────────────
    private void ReturnJson(bool success, string message)
    {
        string json = success
            ? "{\"success\":true,\"message\":\"" + EscapeJson(message) + "\"}"
            : "{\"success\":false,\"message\":\"" + EscapeJson(message) + "\"}";
        Response.Write(json);
    }

    private string Sanitize(string val)
    {
        return string.IsNullOrWhiteSpace(val) ? "" : val.Trim();
    }

    private static string EscapeJson(string val)
    {
        if (val == null) return "";
        return val.Replace("\\", "\\\\").Replace("\"", "\\\"")
                  .Replace("\n", "\\n").Replace("\r", "");
    }

    private static string HtmlEncode(string val)
    {
        return HttpUtility.HtmlEncode(val ?? "");
    }

    private static string FormatFileSize(long bytes)
    {
        if (bytes >= 1024 * 1024) return (bytes / (1024.0 * 1024)).ToString("0.1") + " MB";
        if (bytes >= 1024) return (bytes / 1024.0).ToString("0") + " KB";
        return bytes + " B";
    }

    // ── Email Templates (Editto theme: #0d0d0d bg, #a855f7 accent) ───────────

    private static string EmailShell(string headerTitle, string bodyContent)
    {
        // Logo hosted on the live site — change URL if needed
        const string LOGO_URL = "https://5.nxtai.dev/editto/assets/images/editto-logo.png";

        return @"<!DOCTYPE html>
<html lang='en'>
<head>
<meta charset='utf-8'>
<meta name='viewport' content='width=device-width,initial-scale=1'>
<title>" + headerTitle + @"</title>
<style>
  body{margin:0;padding:0;background:#0d0d0d;font-family:'Segoe UI',Arial,sans-serif}
  .outer{background:#0d0d0d;padding:40px 20px}
  .card{max-width:640px;margin:0 auto;background:#1a1a1a;border-radius:14px;
        overflow:hidden;border:1px solid #2a2a2a;box-shadow:0 8px 40px rgba(0,0,0,.6)}
  .header{background:#111;padding:30px 40px;text-align:center;
          border-bottom:2px solid #a855f7}
  .header img{height:38px;max-width:180px}
  .header h2{color:#fff;margin:12px 0 0;font-size:18px;letter-spacing:.5px;
             font-weight:600}
  .body{padding:32px 40px;color:#ccc;font-size:14px;line-height:1.75}
  .body p{margin:0 0 16px}
  .body strong{color:#fff}
  .badge{display:inline-block;background:rgba(168,85,247,.18);
         color:#c084fc;font-weight:700;border-radius:8px;padding:6px 18px;
         font-size:13px;margin-bottom:20px;border:1px solid rgba(168,85,247,.35)}
  .sec-label{font-size:10px;font-weight:700;text-transform:uppercase;
             letter-spacing:.8px;color:#a855f7;margin:24px 0 8px}
  table.info{width:100%;border-collapse:collapse;margin-bottom:8px}
  table.info td{padding:9px 12px;border-bottom:1px solid #262626;font-size:13px;
                vertical-align:top}
  table.info td:first-child{width:38%;color:#888;font-weight:600}
  table.info td:last-child{color:#ddd;word-break:break-word}
  .msg-box{background:#111;border-left:3px solid #a855f7;padding:14px 18px;
           border-radius:0 8px 8px 0;font-size:13px;color:#ccc;line-height:1.7;
           margin:12px 0 20px}
  .highlight{background:rgba(168,85,247,.12);border-left:3px solid #a855f7;
             padding:12px 18px;border-radius:0 8px 8px 0;
             font-weight:600;color:#c084fc;margin:16px 0}
  .steps-box{background:#111;border-radius:10px;padding:18px 24px;margin:16px 0;
             border:1px solid #262626}
  .steps-box ol{padding-left:18px;margin:8px 0 0}
  .steps-box li{margin-bottom:8px;font-size:13px;color:#bbb}
  .cta-btn{display:inline-block;background:#a855f7;color:#fff;
           text-decoration:none;padding:13px 32px;border-radius:30px;
           font-size:13px;font-weight:700;letter-spacing:.3px}
  .cta-wrap{text-align:center;margin:24px 0}
  .divider{border:none;border-top:1px solid #262626;margin:20px 0}
  .file-list{list-style:none;padding:0;margin:0}
  .file-list li{padding:6px 0;border-bottom:1px solid #262626;
                font-size:12px;color:#bbb}
  .file-list li:before{content:'📎 '}
  .footer{background:#111;padding:18px 40px;text-align:center;
          font-size:11px;color:#555;border-top:1px solid #222}
  .footer a{color:#a855f7;text-decoration:none}
  @media(max-width:480px){
    .header,.body,.footer{padding-left:20px;padding-right:20px}
  }
</style>
</head>
<body>
<div class='outer'>
<div class='card'>
  <div class='header'>
    <img src='" + LOGO_URL + @"' style='height:38px;max-width:180px' alt='Editto Studio'>
    <h2>" + headerTitle + @"</h2>
  </div>
  <div class='body'>" + bodyContent + @"</div>
  <div class='footer'>
    &copy; 2025 Editto Studio &mdash; Bangalore, India<br>
    <a href='mailto:connect@edittostudio.com'>connect@edittostudio.com</a>
    &nbsp;|&nbsp;
    <a href='https://www.instagram.com/edittostudio/' target='_blank'>Instagram</a>
    &nbsp;|&nbsp;
    <a href='https://www.youtube.com/@EdittoStudio' target='_blank'>YouTube</a>
  </div>
</div>
</div>
</body></html>";
    }

    // Admin email — new order received
    private static string BuildPlaceOrderAdminHtml(
        string name, string email, string phone, string company,
        string projectTitle, string description, string packageName,
        string services, string driveLink, string refLink, string others,
        List<string> uploadedFiles)
    {
        string filesHtml = "";
        if (uploadedFiles != null && uploadedFiles.Count > 0)
        {
            filesHtml = "<div class='sec-label'>Uploaded Files</div><ul class='file-list'>";
            foreach (var f in uploadedFiles)
                filesHtml += "<li>" + HtmlEncode(f) + "</li>";
            filesHtml += "</ul>";
        }
        else
        {
            filesHtml = "<div class='sec-label'>Uploaded Files</div>" +
                        "<p style='color:#555;font-size:12px;margin-top:6px'>No files uploaded.</p>";
        }

        string body =
            "<div class='badge'>" + HtmlEncode(packageName) + "</div>" +
            "<div class='sec-label'>Client Details</div>" +
            "<table class='info'>" +
            "<tr><td>Full Name</td><td>" + HtmlEncode(name) + "</td></tr>" +
            "<tr><td>Email</td><td>" + HtmlEncode(email) + "</td></tr>" +
            "<tr><td>Phone</td><td>" + HtmlEncode(phone) + "</td></tr>" +
            "<tr><td>Company</td><td>" + (string.IsNullOrEmpty(company) ? "<span style='color:#555'>—</span>" : HtmlEncode(company)) + "</td></tr>" +
            "</table>" +
            "<div class='sec-label'>Project Details</div>" +
            "<table class='info'>" +
            "<tr><td>Service</td><td>" + HtmlEncode(packageName) + "</td></tr>" +
            "<tr><td>Project Title</td><td>" + (string.IsNullOrEmpty(projectTitle) ? "<span style='color:#555'>—</span>" : HtmlEncode(projectTitle)) + "</td></tr>" +
            "<tr><td>Services Needed</td><td>" + HtmlEncode(services) + "</td></tr>" +
            "<tr><td>Description</td><td>" + (string.IsNullOrEmpty(description) ? "<span style='color:#555'>—</span>" : HtmlEncode(description)) + "</td></tr>" +
            "<tr><td>Script/Footage Link</td><td>" + (string.IsNullOrEmpty(driveLink) ? "<span style='color:#555'>—</span>" : "<a href='" + HtmlEncode(driveLink) + "' style='color:#a855f7'>" + HtmlEncode(driveLink) + "</a>") + "</td></tr>" +
            "<tr><td>Reference Link</td><td>" + (string.IsNullOrEmpty(refLink) ? "<span style='color:#555'>—</span>" : "<a href='" + HtmlEncode(refLink) + "' style='color:#a855f7'>" + HtmlEncode(refLink) + "</a>") + "</td></tr>" +
            "<tr><td>Others</td><td>" + (string.IsNullOrEmpty(others) ? "<span style='color:#555'>—</span>" : HtmlEncode(others)) + "</td></tr>" +
            "</table>" +
            filesHtml +
            "<hr class='divider'>" +
            "<p style='font-size:11px;color:#555;margin:0'>Submitted on " +
            DateTime.Now.ToString("dd MMM yyyy, hh:mm tt") + "</p>";

        return EmailShell("New Order Received", body);
    }

    // User confirmation email — buy now
    private static string BuildBuyNowUserHtml(string name, string packageName)
    {
        string body =
            "<p>Hi <strong>" + HtmlEncode(name) + "</strong>,</p>" +
            "<p>Thank you for placing an order with <strong>Editto Studio</strong>! We've received your request and our team is already reviewing it.</p>" +
            "<div class='highlight'>📦 Package Selected: " + HtmlEncode(packageName) + "</div>" +
            "<div class='steps-box'>" +
            "<strong style='color:#fff'>What happens next?</strong>" +
            "<ol>" +
            "<li>Our team reviews your brief and uploaded footage.</li>" +
            "<li>We'll reach out within <strong style='color:#fff'>24 hours</strong> to confirm project details.</li>" +
            "<li>Editing begins — your first cut will be delivered on time.</li>" +
            "<li>Share feedback via Frame.io — revisions are included!</li>" +
            "</ol></div>" +
            "<p style='margin-top:20px'>Questions? Reach us at <a href='mailto:connect@edittostudio.com' style='color:#a855f7'>connect@edittostudio.com</a></p>" +
            "<div class='cta-wrap'><a href='https://www.instagram.com/edittostudio/' class='cta-btn' target='_blank'>Follow Our Work on Instagram</a></div>";

        return EmailShell("Order Confirmed! 🎬", body);
    }

    // Admin email — contact inquiry
    private string BuildContactAdminHtml(string name, string email, string phone, string subject, string message)
    {
        string body =
            "<div class='sec-label'>Contact Details</div>" +
            "<table class='info'>" +
            "<tr><td>Name</td><td>" + HtmlEncode(name) + "</td></tr>" +
            "<tr><td>Email</td><td>" + HtmlEncode(email) + "</td></tr>" +
            "<tr><td>Phone</td><td>" + HtmlEncode(phone) + "</td></tr>" +
            "<tr><td>Subject</td><td>" + (string.IsNullOrEmpty(subject) ? "<span style='color:#555'>—</span>" : HtmlEncode(subject)) + "</td></tr>" +
            "</table>" +
            "<div class='sec-label'>Message</div>" +
            "<div class='msg-box'>" + HtmlEncode(message).Replace("\n", "<br>") + "</div>" +
            "<p style='font-size:11px;color:#555;margin:0'>Received on " +
            DateTime.Now.ToString("dd MMM yyyy, hh:mm tt") + "</p>";

        return EmailShell("New Contact Inquiry", body);
    }

    // User confirmation email — contact form
    private string BuildContactUserHtml(string name, string message)
    {
        string body =
            "<p>Hi <strong>" + HtmlEncode(name) + "</strong>,</p>" +
            "<p>Thanks for reaching out to <strong>Editto Studio</strong>! We've received your message and will get back to you within <strong>24 hours</strong>.</p>" +
            "<div class='sec-label'>Your Message</div>" +
            "<div class='msg-box'>" + HtmlEncode(message).Replace("\n", "<br>") + "</div>" +
            "<p>In the meantime, feel free to explore our latest work on social media.</p>" +
            "<div class='cta-wrap'><a href='https://www.instagram.com/edittostudio/' class='cta-btn' target='_blank'>See Our Work</a></div>" +
            "<p style='font-size:12px;color:#555;margin-top:20px'>If you did not send this inquiry, please ignore this email.</p>";

        return EmailShell("We Got Your Message! ✉️", body);
    }
}