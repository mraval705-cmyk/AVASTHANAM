using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace AVASTHANAM
{
    // Delegate for About page
    public delegate void AboutHandler(string action);

    public partial class About : Page
    {
        // Collection to store timeline events
        private List<TimelineEvent> timelineEvents;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                InitializeTimeline();
            }
        }

        // Initialize timeline collection
        private void InitializeTimeline()
        {
            timelineEvents = new List<TimelineEvent>
            {
                new TimelineEvent { Year = "2023", Description = "Avasthanam was conceived from a simple frustration." },
                new TimelineEvent { Year = "2024", Description = "Platform development began, focused on trust and transparency." },
                new TimelineEvent { Year = "2025", Description = "Launched across major student cities in India." }
            };
        }

        // Process timeline using delegate
        private void ProcessTimeline()
        {
            AboutHandler handler = new AboutHandler(DisplayTimelineEvent);
            foreach (var evt in timelineEvents)
            {
                handler(evt.Year);
            }
        }

        // Display timeline event method using delegate
        private void DisplayTimelineEvent(string year)
        {
            // In real application, this would bind to a control
        }
    }

    // TimelineEvent class
    public class TimelineEvent
    {
        public string Year { get; set; }
        public string Description { get; set; }
    }
}