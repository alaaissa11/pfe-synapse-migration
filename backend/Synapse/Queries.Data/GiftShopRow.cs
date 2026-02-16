using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class GiftShopRow
    {

        public System.Guid Id { get; set; }
        public string Libelle { get; set; }
        public string Icon { get; set; }
        public int Point { get; set; }
        public Nullable<System.DateTimeOffset> Deadline { get; set; }
        public string Quantity { get; set; }
    }
}
