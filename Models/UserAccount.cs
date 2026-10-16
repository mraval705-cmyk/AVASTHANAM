using System;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// A registered user account. Role is either "Student" or "Owner".
    /// </summary>
    public class UserAccount : EntityBase
    {
        public string FullName { get; set; }
        public string Email { get; set; }
        public string Phone { get; set; }
        public string Password { get; set; }    // Demo only - kept in memory, never a real hash.
        public string Role { get; set; }        // Student / Owner
        public string College { get; set; }
        public string Course { get; set; }
        public string City { get; set; }
        public string BusinessName { get; set; }
        public string Status { get; set; }      // Active / Blocked
        public DateTime JoinedOn { get; set; }
        public int PropertyCount { get; set; }

        public string Initial
        {
            get { return string.IsNullOrEmpty(FullName) ? "?" : FullName.Substring(0, 1).ToUpper(); }
        }

        public string JoinedText { get { return JoinedOn.ToString("dd MMM yyyy"); } }
        public string StatusClass { get { return Status == "Active" ? "active" : "blocked"; } }

        // --- EntityBase override ---
        public override string GetSummary()
        {
            return FullName + " (" + Role + ") - " + City;
        }
    }
}
