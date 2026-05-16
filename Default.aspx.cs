using System;
using System.Collections.Generic;
using System.IO;
using System.Net;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;

public partial class _Default : Page
{
    // ─── CONFIGURATION ────────────────────────────────────────────────────────
    private const string SMTP_HOST = "smtp.gmail.com";
    private const int SMTP_PORT = 587;
    private const bool SMTP_SSL = true;
    private const string SMTP_USER = "your@email.com";
    private const string SMTP_PASS = "your_app_password";
    private const string ADMIN_EMAIL = "connect@edittostudio.com";
    private const string FROM_NAME = "Editto Studio";
    private const string UPLOAD_FOLDER = "uploadFiles";
    // ──────────────────────────────────────────────────────────────────────────

    protected void Page_Load(object sender, EventArgs e) { }

    [System.Web.Services.WebMethod]
    public static object SubmitOrder()
    {
        HttpContext ctx = HttpContext.Current;
        HttpRequest req = ctx.Request;

        try
        {
            // ── 1. Read form fields ────────────────────────────────────────
            string serviceName = Sanitize(req.Form["serviceName"]);
            string fullName = Sanitize(req.Form["fullName"]);
            string email = Sanitize(req.Form["email"]);
            string phone = Sanitize(req.Form["phone"]);
            string company = Sanitize(req.Form["company"]);
            string projectTitle = Sanitize(req.Form["projectTitle"]);
            string description = Sanitize(req.Form["description"]);
            string others = Sanitize(req.Form["others"]);
            string scriptLink = Sanitize(req.Form["scriptLink"]);
            string referenceLink = Sanitize(req.Form["referenceLink"]);

            // Multiple services checkboxes
            string[] checkedServices = req.Form.GetValues("services") ?? new string[0];

            // ── 2. Server-side validation ─────────────────────────────────
            var errors = new List<string>();

            if (string.IsNullOrWhiteSpace(fullName))
                errors.Add("Full name is required.");

            if (string.IsNullOrWhiteSpace(email) || !IsValidEmail(email))
                errors.Add("A valid email address is required.");

            if (string.IsNullOrWhiteSpace(phone))
                errors.Add("Contact number is required.");

            if (string.IsNullOrWhiteSpace(serviceName))
                errors.Add("Service name is missing.");

            if (errors.Count > 0)
            {
                return new
                {
                    success = false,
                    message = string.Join(" ", errors)
                };
            }

            // ── 3. Save uploaded files ─────────────────────────────────────
            string uploadRoot = ctx.Server.MapPath("~/" + UPLOAD_FOLDER);

            string sessionFolder =
                DateTime.Now.ToString("yyyyMMdd_HHmmss") +
                "_" +
                SanitizeFileName(fullName);

            string savePath = Path.Combine(uploadRoot, sessionFolder);

            if (!Directory.Exists(savePath))
                Directory.CreateDirectory(savePath);

            var savedFiles = new List<string>();

            SaveFilesFromRequest(req.Files, "scriptFiles", savePath, savedFiles);
            SaveFilesFromRequest(req.Files, "referenceFiles", savePath, savedFiles);

            // ── 4. Build e-mail bodies ─────────────────────────────────────
            string submissionDate = DateTime.Now.ToString("dd MMM yyyy, hh:mm tt");

            // Services list HTML
            string servicesHtml = BuildServicesHtml(checkedServices);

            // File section HTML
            string fileSection = BuildFileSectionHtml(savedFiles, scriptLink, referenceLink);

            // Others section
            string othersSection = string.IsNullOrWhiteSpace(others)
                ? ""
                : @"<tr>
                    <td style=""background:#111111;border-left:1px solid #2a2a2a;border-right:1px solid #2a2a2a;padding:0 48px 28px;"">
                      <p style=""margin:0 0 8px;color:#666;font-size:11px;font-weight:700;letter-spacing:3px;text-transform:uppercase;"">Additional Notes</p>
                      <div style=""background:#1a1a1a;border-left:3px solid #c8ff00;border-radius:0 8px 8px 0;padding:16px 20px;"">
                        <p style=""margin:0;color:#cccccc;font-size:14px;line-height:1.7;"">"
                        + HttpUtility.HtmlEncode(others) +
                        @"</p>
                      </div>
                    </td>
                  </tr>";

            // Load templates
            string templateRoot = ctx.Server.MapPath("~/EmailTemplates/");

            string adminTemplate = File.ReadAllText(
                Path.Combine(templateRoot, "AdminEmailTemplate.html")
            );

            string userTemplate = File.ReadAllText(
                Path.Combine(templateRoot, "UserEmailTemplate.html")
            );

            // Admin email
            string adminBody = adminTemplate
                .Replace("{{SERVICE_NAME}}", HttpUtility.HtmlEncode(serviceName))
                .Replace("{{SUBMISSION_DATE}}", submissionDate)
                .Replace("{{FULL_NAME}}", HttpUtility.HtmlEncode(fullName))
                .Replace("{{EMAIL}}", HttpUtility.HtmlEncode(email))
                .Replace("{{PHONE}}", HttpUtility.HtmlEncode(phone))
                .Replace(
                    "{{COMPANY}}",
                    HttpUtility.HtmlEncode(
                        string.IsNullOrWhiteSpace(company) ? "N/A" : company
                    )
                )
                .Replace(
                    "{{PROJECT_TITLE}}",
                    HttpUtility.HtmlEncode(
                        string.IsNullOrWhiteSpace(projectTitle)
                            ? "N/A"
                            : projectTitle
                    )
                )
                .Replace("{{PROJECT_DESCRIPTION}}", HttpUtility.HtmlEncode(description))
                .Replace("{{SERVICES_LIST}}", servicesHtml)
                .Replace("{{FILE_SECTION}}", fileSection)
                .Replace("{{OTHERS_SECTION}}", othersSection);

            // User confirmation email
            string firstName = fullName.Split(' ')[0];

            string userBody = userTemplate
                .Replace("{{SERVICE_NAME}}", HttpUtility.HtmlEncode(serviceName))
                .Replace("{{SUBMISSION_DATE}}", submissionDate)
                .Replace("{{FULL_NAME}}", HttpUtility.HtmlEncode(fullName))
                .Replace("{{FIRST_NAME}}", HttpUtility.HtmlEncode(firstName))
                .Replace("{{EMAIL}}", HttpUtility.HtmlEncode(email))
                .Replace(
                    "{{PROJECT_TITLE}}",
                    HttpUtility.HtmlEncode(
                        string.IsNullOrWhiteSpace(projectTitle)
                            ? "N/A"
                            : projectTitle
                    )
                );

            // ── 5. Send emails ─────────────────────────────────────────────
            using (SmtpClient smtp = BuildSmtpClient())
            {
                // Admin notification
                using (MailMessage adminMail = new MailMessage())
                {
                    adminMail.From = new MailAddress(SMTP_USER, FROM_NAME);
                    adminMail.To.Add(ADMIN_EMAIL);

                    adminMail.Subject =
                        "[Editto] New Order — "
                        + serviceName
                        + " from "
                        + fullName;

                    adminMail.Body = adminBody;
                    adminMail.IsBodyHtml = true;

                    adminMail.ReplyToList.Add(
                        new MailAddress(email, fullName)
                    );

                    // Attach uploaded files
                    foreach (string filePath in savedFiles)
                    {
                        FileInfo fi = new FileInfo(filePath);

                        if (fi.Length <= 10 * 1024 * 1024)
                        {
                            adminMail.Attachments.Add(
                                new Attachment(filePath)
                            );
                        }
                    }

                    smtp.Send(adminMail);
                }

                // User confirmation
                using (MailMessage userMail = new MailMessage())
                {
                    userMail.From = new MailAddress(SMTP_USER, FROM_NAME);

                    userMail.To.Add(
                        new MailAddress(email, fullName)
                    );

                    userMail.Subject =
                        "We've received your project — "
                        + serviceName
                        + " | Editto Studio";

                    userMail.Body = userBody;
                    userMail.IsBodyHtml = true;

                    smtp.Send(userMail);
                }
            }

            return new
            {
                success = true,
                message = "Your order has been submitted successfully! Check your email for confirmation."
            };
        }
        catch (Exception ex)
        {
            return new
            {
                success = false,
                message = "Something went wrong on our end. Please try again or email us directly at connect@edittostudio.com"
            };
        }
    }

    // ─── Contact Us form handler ─────────────────────────────────────────────
    [System.Web.Services.WebMethod]
    public static object SubmitContact()
    {
        HttpContext ctx = HttpContext.Current;
        HttpRequest req = ctx.Request;

        try
        {
            string fullName = Sanitize(req.Form["fullName"]);
            string email = Sanitize(req.Form["email"]);
            string phone = Sanitize(req.Form["phone"]);
            string subject = Sanitize(req.Form["subject"]);
            string message = Sanitize(req.Form["message"]);

            var errors = new List<string>();

            if (string.IsNullOrWhiteSpace(fullName))
                errors.Add("Full name is required.");

            if (string.IsNullOrWhiteSpace(email) || !IsValidEmail(email))
                errors.Add("Valid email is required.");

            if (string.IsNullOrWhiteSpace(phone))
                errors.Add("Contact number is required.");

            if (string.IsNullOrWhiteSpace(message))
                errors.Add("Message is required.");

            if (errors.Count > 0)
            {
                return new
                {
                    success = false,
                    message = string.Join(" ", errors)
                };
            }

            string body =
@"<table style='font-family:Arial,sans-serif;font-size:14px;color:#333;'>
  <tr>
    <td style='padding:8px 0;font-weight:bold;color:#555;'>Name:</td>
    <td style='padding:8px 16px;'>"
    + HttpUtility.HtmlEncode(fullName) +
@"</td>
  </tr>

  <tr>
    <td style='padding:8px 0;font-weight:bold;color:#555;'>Email:</td>
    <td style='padding:8px 16px;'>
      <a href='mailto:"
      + HttpUtility.HtmlEncode(email) +
      @"'>"
      + HttpUtility.HtmlEncode(email) +
      @"</a>
    </td>
  </tr>

  <tr>
    <td style='padding:8px 0;font-weight:bold;color:#555;'>Phone:</td>
    <td style='padding:8px 16px;'>"
    + HttpUtility.HtmlEncode(phone) +
@"</td>
  </tr>

  <tr>
    <td style='padding:8px 0;font-weight:bold;color:#555;'>Subject:</td>
    <td style='padding:8px 16px;'>"
    + HttpUtility.HtmlEncode(subject) +
@"</td>
  </tr>

  <tr>
    <td style='padding:8px 0;font-weight:bold;color:#555;vertical-align:top;'>Message:</td>
    <td style='padding:8px 16px;'>"
    + HttpUtility.HtmlEncode(message).Replace("\n", "<br/>") +
@"</td>
  </tr>
</table>";

            using (SmtpClient smtp = BuildSmtpClient())
            using (MailMessage mail = new MailMessage())
            {
                mail.From = new MailAddress(SMTP_USER, FROM_NAME);

                mail.To.Add(ADMIN_EMAIL);

                mail.Subject =
                    "[Editto Contact] "
                    + (string.IsNullOrWhiteSpace(subject)
                        ? "New Enquiry"
                        : subject)
                    + " — "
                    + fullName;

                mail.Body = body;
                mail.IsBodyHtml = true;

                mail.ReplyToList.Add(
                    new MailAddress(email, fullName)
                );

                smtp.Send(mail);
            }

            return new
            {
                success = true,
                message = "Message sent! We'll get back to you soon."
            };
        }
        catch (Exception ex)
        {
            return new
            {
                success = false,
                message = "Failed to send. Please email us directly at connect@edittostudio.com"
            };
        }
    }

    // ─── Helpers ──────────────────────────────────────────────────────────────

    private static SmtpClient BuildSmtpClient()
    {
        return new SmtpClient(SMTP_HOST, SMTP_PORT)
        {
            EnableSsl = SMTP_SSL,
            Credentials = new NetworkCredential(SMTP_USER, SMTP_PASS),
            DeliveryMethod = SmtpDeliveryMethod.Network,
            Timeout = 30000
        };
    }

    private static void SaveFilesFromRequest(
        HttpFileCollection files,
        string fieldName,
        string savePath,
        List<string> saved
    )
    {
        for (int i = 0; i < files.Count; i++)
        {
            if (files.AllKeys[i] != fieldName)
                continue;

            HttpPostedFile file = files[i];

            if (file == null || file.ContentLength == 0)
                continue;

            if (file.ContentLength > 100 * 1024 * 1024)
                continue;

            string safeName =
                SanitizeFileName(
                    Path.GetFileName(file.FileName)
                );

            string dest = Path.Combine(savePath, safeName);

            // Avoid overwriting
            if (File.Exists(dest))
            {
                string ext = Path.GetExtension(safeName);
                string stem = Path.GetFileNameWithoutExtension(safeName);

                dest = Path.Combine(
                    savePath,
                    stem + "_" + DateTime.Now.Ticks + ext
                );
            }

            file.SaveAs(dest);

            saved.Add(dest);
        }
    }

    private static string BuildServicesHtml(string[] services)
    {
        if (services.Length == 0)
        {
            return "<p style='margin:0;color:#666;font-size:14px;'>No specific services selected.</p>";
        }

        StringBuilder sb = new StringBuilder();

        foreach (string s in services)
        {
            sb.Append(
@"<span style='display:inline-block;background:#c8ff00;color:#0a0a0a;font-size:12px;font-weight:700;padding:5px 14px;border-radius:100px;margin:4px 4px 4px 0;'>
    "
    + HttpUtility.HtmlEncode(s) +
@"
</span>"
            );
        }

        return sb.ToString();
    }

    private static string BuildFileSectionHtml(
        List<string> savedFiles,
        string scriptLink,
        string referenceLink
    )
    {
        bool hasFiles = savedFiles.Count > 0;

        bool hasLinks =
            !string.IsNullOrWhiteSpace(scriptLink)
            || !string.IsNullOrWhiteSpace(referenceLink);

        if (!hasFiles && !hasLinks)
            return "";

        StringBuilder sb = new StringBuilder();

        sb.Append(
@"<tr>
  <td style=""background:#111111;border-left:1px solid #2a2a2a;border-right:1px solid #2a2a2a;padding:0 48px 28px;"">
    <p style=""margin:0 0 16px;color:#666;font-size:11px;font-weight:700;letter-spacing:3px;text-transform:uppercase;"">
      Submitted Files &amp; Links
    </p>"
        );

        if (hasFiles)
        {
            sb.Append(
@"<p style=""margin:0 0 8px;color:#888;font-size:12px;"">
  Uploaded Files (attached to this email):
</p>

<div style=""background:#1a1a1a;border-radius:8px;padding:12px 16px;margin-bottom:12px;"">"
            );

            foreach (string fp in savedFiles)
            {
                string fname = Path.GetFileName(fp);

                sb.Append(
@"<p style=""margin:0 0 4px;color:#c8ff00;font-size:13px;"">
📎 "
+ HttpUtility.HtmlEncode(fname) +
@"</p>"
                );
            }

            sb.Append("</div>");
        }

        if (!string.IsNullOrWhiteSpace(scriptLink))
        {
            sb.Append(
@"<p style=""margin:0 0 4px;color:#888;font-size:12px;"">
  Script / Footage Link:
</p>

<div style=""background:#1a1a1a;border-radius:8px;padding:12px 16px;margin-bottom:12px;"">
  <a href="""
  + HttpUtility.HtmlEncode(scriptLink) +
  @""" style=""color:#c8ff00;font-size:13px;word-break:break-all;"">"
  + HttpUtility.HtmlEncode(scriptLink) +
  @"</a>
</div>"
            );
        }

        if (!string.IsNullOrWhiteSpace(referenceLink))
        {
            sb.Append(
@"<p style=""margin:0 0 4px;color:#888;font-size:12px;"">
  Reference Films Link:
</p>

<div style=""background:#1a1a1a;border-radius:8px;padding:12px 16px;"">
  <a href="""
  + HttpUtility.HtmlEncode(referenceLink) +
  @""" style=""color:#c8ff00;font-size:13px;word-break:break-all;"">"
  + HttpUtility.HtmlEncode(referenceLink) +
  @"</a>
</div>"
            );
        }

        sb.Append("</td></tr>");

        return sb.ToString();
    }

    private static string Sanitize(string input)
    {
        return string.IsNullOrWhiteSpace(input)
            ? ""
            : input.Trim();
    }

    private static string SanitizeFileName(string name)
    {
        foreach (char c in Path.GetInvalidFileNameChars())
        {
            name = name.Replace(c, '_');
        }

        return name;
    }

    private static bool IsValidEmail(string email)
    {
        try
        {
            new MailAddress(email);
            return true;
        }
        catch
        {
            return false;
        }
    }
}