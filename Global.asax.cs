using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.Optimization;
using System.Web.Routing;
using System.Web.Security;
using System.Web.SessionState;

namespace AVASTHANAM
{
    public class Global : HttpApplication
    {
        void Application_Start(object sender, EventArgs e)
        {
            // Code that runs on application startup
            RouteConfig.RegisterRoutes(RouteTable.Routes);
            BundleConfig.RegisterBundles(BundleTable.Bundles);

            // Hydrate application collections from SQL Server LocalDB (Database1.mdf)
            try
            {
                AVASTHANAM.DataAccess.DbHelper.ReloadSampleData();
            }
            catch
            {
                // Fall back gracefully if database is busy during startup
            }
        }

        void Application_BeginRequest(object sender, EventArgs e)
        {
            try
            {
                string path = Request.AppRelativeCurrentExecutionFilePath ?? "";
                if (path.EndsWith(".aspx", StringComparison.OrdinalIgnoreCase))
                {
                    AVASTHANAM.DataAccess.DbHelper.ReloadSampleData();
                }
            }
            catch
            {
                // Fall back gracefully if database is busy
            }
        }
    }
}
