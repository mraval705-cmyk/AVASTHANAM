using System;
using System.Collections.Generic;
using System.Web.UI;
using AVASTHANAM.Models;

namespace AVASTHANAM.Student
{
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
        }
    }
}
