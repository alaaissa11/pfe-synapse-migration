using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
   public class RecognitionRequest
    {
       // public UserRow User { get; set; }
         public Guid RecepianttUser { get; set; }
         public Guid SenderUser { get; set; }
        public Guid RecognitionTypeId { get; set; }
        public int Points { get; set; }
        public List<string>? Files { get; set; }
        public string Comment { get; set; }
        public bool Visible { get; set; }
    }
}
