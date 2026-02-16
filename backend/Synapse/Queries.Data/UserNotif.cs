using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class UserNotif
    {
        public Guid Id { get; set; }
        public string FullName { get; set; }
    }
    public class RecognitionNotif
    {
        /// <summary>
        /// Recognition Sender full name 
        /// </summary>
        public string SenderFullName { get; set; }

        public Guid RecognitonId { get; set; }
    }

}
