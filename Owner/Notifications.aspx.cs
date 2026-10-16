using System;
using System.Collections.Generic;
using System.Linq;
using System.Web.UI;
using System.Web.UI.WebControls;
using AVASTHANAM.Models;

namespace AVASTHANAM.Owner
{
    public partial class Notifications : System.Web.UI.Page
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
            // Repeater is fed from the shared owner notifications.
            List<NotificationItem> list = SampleData.GetNotifications("Owner");
            rptNotifications.DataSource = list;
            rptNotifications.DataBind();

            // Count unread notifications for the page subtitle.
            int unread = list.Count(n => !n.IsRead);
            litUnread.Text = unread.ToString();
        }

        protected void btnMarkAll_Click(object sender, EventArgs e)
        {
            // Mark every owner notification as read in memory and in database.
            foreach (NotificationItem item in SampleData.GetNotifications("Owner"))
            {
                item.IsRead = true;
            }

            try
            {
                AVASTHANAM.DataAccess.DbHelper.MarkAllNotificationsRead("Owner");
            }
            catch { }

            BindNotifications();
            lblMessage.Text = "All notifications marked as read.";
        }
    }
}
