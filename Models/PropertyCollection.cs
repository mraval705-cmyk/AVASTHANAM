using System.Collections.Generic;

namespace AVASTHANAM.Models
{
    /// <summary>
    /// A small custom collection that exposes an indexer.
    /// Demonstrates indexers on the Advanced Concepts page.
    /// </summary>
    public class PropertyCollection
    {
        private readonly List<Property> items = new List<Property>();

        // Indexer: allows "collection[0]".
        public Property this[int index]
        {
            get { return items[index]; }
            set { items[index] = value; }
        }

        public int Count { get { return items.Count; } }

        public void Add(Property property) { items.Add(property); }
    }
}
