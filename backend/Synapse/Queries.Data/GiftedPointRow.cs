using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
   public class GiftedPointRow
    {
        public UserRow Collaborateur { get; set; }
        public bool IsReceveid { get; set; }
        public string PointsNumber { get; set; }
        public DateTimeOffset CreatedDate { get; set; }
    }
}
