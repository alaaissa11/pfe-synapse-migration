using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
   public class UserRow
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; } 
        public string PhotoProfile { get; set; }
        public DateTimeOffset Date { get; set; }
    }
}
