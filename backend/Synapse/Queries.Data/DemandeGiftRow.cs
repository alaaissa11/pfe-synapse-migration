using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
  public  class DemandeGiftRow
    {
        public Guid DemandeId { get; set; }
        public UserRow User { get; set; }
        public string Gift { get; set; }
        public DateTimeOffset DateDemande { get; set; }
        public string  Quantity { get; set; }
        public string  Status { get; set; }
        public int NbrePoints { get; set; }
    }
    public class GiftHistorique
    {
        public Guid IdHistorique { get; set; }
        public string Gift { get; set; }
        public string Quantity { get; set; }
        public DateTimeOffset DateValidation{ get; set; }
        public int NbrePoints { get; set; }

    }
}
