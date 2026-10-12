namespace AVASTHANAM.Models
{
    /// <summary>
    /// A notification shown to a Student, Owner or Admin.
    /// Audience is used to filter the shared list per role.
    /// </summary>
    public class NotificationItem
    {
        public int Id { get; set; }
        public string Audience { get; set; }    // Student / Owner / Admin
        public string Title { get; set; }
        public string Message { get; set; }
        public string TimeAgo { get; set; }
        public bool IsRead { get; set; }

        public string RowClass { get { return IsRead ? "" : "unread"; } }
        public string BadgeText { get { return IsRead ? "Read" : "New"; } }
    }
}
