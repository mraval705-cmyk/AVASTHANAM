using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.DataAccess;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
    // Notifications page: shows the Student notifications and marks all as read.
    public partial class Notifications : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindNotifications();
            }
        }

        private void BindNotifications()
        {
            List<NotificationItem> list = SampleData.GetNotifications("Student");
            rptNotifications.DataSource = list;
            rptNotifications.DataBind();

            // Subtitle "N unread notifications" is driven by the real IsRead flag.
            litUnread.Text = list.Count(n => !n.IsRead).ToString();
        }

        protected void btnMarkAll_Click(object sender, EventArgs e)
        {
            // Update in SQL Server Database via DbHelper
            DbHelper.MarkAllNotificationsRead("Student");

            // Update the shared notification list so other pages see the change.
            foreach (NotificationItem item in SampleData.GetNotifications("Student"))
            {
                item.IsRead = true;
            }

            BindNotifications();
            lblMessage.Text = "All notifications marked as read.";
        }
    }
}
