using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM
{
    // Delegate for contact form submission
    public delegate void ContactFormHandler(string name, string email, string subject, string message);

    public partial class Contact : Page
    {
        // Collection to store contact messages
        private List<ContactMessage> messages;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeMessages();
            }
        }

        // Initialize messages collection
        private void InitializeMessages()
        {
            messages = new List<ContactMessage>();
        }

        // Submit contact form using delegate
        private void SubmitContactForm(string name, string email, string subject, string message)
        {
            ContactFormHandler handler = new ContactFormHandler(SaveMessage);
            handler(name, email, subject, message);
        }

        // Save message method using delegate
        private void SaveMessage(string name, string email, string subject, string message)
        {
            messages.Add(new ContactMessage
            {
                Name = name,
                Email = email,
                Subject = subject,
                Message = message,
                SubmittedDate = DateTime.Now
            });
        }
    }

    // ContactMessage class
    public class ContactMessage
    {
        public string Name { get; set; }
        public string Email { get; set; }
        public string Subject { get; set; }
        public string Message { get; set; }
        public DateTime SubmittedDate { get; set; }
    }
}