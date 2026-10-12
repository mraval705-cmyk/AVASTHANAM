namespace AVASTHANAM.Models
{
    // =====================================================================
    // CUSTOM DELEGATES  (course requirement: delegates used in real logic)
    // =====================================================================

    /// <summary>
    /// Filters one property. Used with SampleData.FilterProperties so the
    /// filtering rule can be passed around like a variable.
    /// </summary>
    public delegate bool PropertyFilter(Property property);

    /// <summary>
    /// Builds a short display label for a property (used on Compare page).
    /// </summary>
    public delegate string PropertyLabelBuilder(Property property);

    /// <summary>
    /// Runs an action against one property (used to add/remove from Compare).
    /// </summary>
    public delegate void PropertyAction(Property property);

    /// <summary>
    /// A custom comparison delegate used to sort property lists.
    /// </summary>
    public delegate int PropertyComparison(Property left, Property right);

    // =====================================================================
    // INTERFACES  (used by the Advanced Concepts demo page)
    // =====================================================================

    /// <summary>A type that can be searched by a keyword.</summary>
    public interface ISearchable
    {
        bool Matches(string keyword);
    }

    /// <summary>A type that can provide a display string.</summary>
    public interface IDisplayable
    {
        string GetDisplayText();
    }
}
