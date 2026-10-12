namespace AVASTHANAM.Models
{
    /// <summary>
    /// A navigation link used by the master pages.
    /// Defined once here so no page repeats/conflicts with the same class.
    /// </summary>
    public class NavItem
    {
        public string Name { get; set; }
        public string Url { get; set; }
    }
}
