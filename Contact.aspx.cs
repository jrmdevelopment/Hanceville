using System;
using System.Configuration;
using System.Net.Mail;
using System.Text;
using System.Web;
using System.Web.UI;

namespace HancevilleParksRec
{
    public partial class Contact : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (IsPostBack) return;

            litAddress1.Text = ConfigurationManager.AppSettings["DepartmentAddress1"];
            litAddress2.Text = ConfigurationManager.AppSettings["DepartmentAddress2"];

            string phone = ConfigurationManager.AppSettings["DepartmentPhone"];
            string tel = "tel:" + ConfigurationManager.AppSettings["DepartmentPhoneTel"];
            lnkPhone.Text = phone;
            lnkPhone.NavigateUrl = tel;
            lnkErrorPhone.Text = phone;
            lnkErrorPhone.NavigateUrl = tel;

            litDirector.Text = ConfigurationManager.AppSettings["ParksDirectorName"];
            string email = ConfigurationManager.AppSettings["ParksDirectorEmail"];
            lnkDirectorEmail.Text = email;
            lnkDirectorEmail.NavigateUrl = "mailto:" + email;

            lnkFacebook.NavigateUrl = ConfigurationManager.AppSettings["FacebookPageUrl"];
        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            // Honeypot: real visitors never see this field, so a value means a bot.
            // Show success anyway so the bot learns nothing.
            if (!string.IsNullOrWhiteSpace(txtWebsite.Text))
            {
                ShowSuccess();
                return;
            }

            try
            {
                SendEmail();
                ShowSuccess();
            }
            catch (Exception)
            {
                // Swallow the exception for the visitor; log it here once a
                // logging mechanism exists. The error panel points them to the phone number.
                pnlError.Visible = true;
            }
        }

        private void SendEmail()
        {
            string to = ConfigurationManager.AppSettings["ContactToEmail"];
            string from = ConfigurationManager.AppSettings["ContactFromEmail"];

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string topic = ddlTopic.SelectedItem.Text;
            string message = txtMessage.Text.Trim();

            var body = new StringBuilder();
            body.AppendLine("New message from the Parks & Recreation website");
            body.AppendLine();
            body.AppendLine("Topic:   " + topic);
            body.AppendLine("Name:    " + name);
            body.AppendLine("Email:   " + email);
            if (!string.IsNullOrEmpty(phone)) body.AppendLine("Phone:   " + phone);
            body.AppendLine("Sent:    " + DateTime.Now.ToString("f"));
            body.AppendLine();
            body.AppendLine("Message:");
            body.AppendLine(message);

            using (var mail = new MailMessage(from, to))
            {
                mail.Subject = "[Parks & Rec Website] " + topic + " \u2014 " + name;
                mail.Body = body.ToString();
                mail.IsBodyHtml = false;

                // Let the director reply straight to the resident.
                try { mail.ReplyToList.Add(new MailAddress(email, name)); } catch (FormatException) { }

                using (var smtp = new SmtpClient())
                {
                    // Host, port, and credentials come from <system.net><mailSettings> in Web.config.
                    smtp.Send(mail);
                }
            }
        }

        private void ShowSuccess()
        {
            pnlForm.Visible = false;
            pnlError.Visible = false;
            pnlSuccess.Visible = true;
        }
    }
}
