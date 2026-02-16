using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
  public  class GiftRow
    {/// <summary>
     /// Gets or sets the Id
     /// </summary>
     /// <value>
     /// The Id.
     /// </value>
        public System.Guid Id { get; set; }

        /// <summary>
        /// Gets or sets the Libelle
        /// </summary>
        /// <value>
        /// The Libelle.
        /// </value>
        public string Libelle { get; set; }
        /// <summary>
        /// Gets or sets the Icon
        /// </summary>
        /// <value>
        /// The Icon.
        /// </value>
        public string Icon { get; set; }
        /// <summary>
        /// Gets or sets the Icon
        /// </summary>
        /// <value>
        /// The Icon.
        /// </value>
        public string IconName { get; set; }

        /// <summary>
        /// Gets or sets the Point
        /// </summary>
        /// <value>
        /// The Point.
        /// </value>
        public int Point { get; set; }

        /// <summary>
        /// Gets or sets the Deadline
        /// </summary>
        /// <value>
        /// The Deadline.
        /// </value>
        public Nullable<System.DateTimeOffset> Deadline { get; set; }
        /// <summary>
        /// Gets or sets the Quantity
        /// </summary>
        /// <value>
        /// The Quantity.
        /// </value>
        public string Quantity { get; set; }
    }
}
