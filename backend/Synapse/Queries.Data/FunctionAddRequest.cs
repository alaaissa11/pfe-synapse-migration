using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class FunctionAddRequest
    {
   
   
        public string Description { get; set; }
        /// <summary>
        /// [0] : Admin
        /// [1] : Manager
        /// [2] : Employee
        /// </summary>
        public int ResponsabilityLevel { get; set; }
    }
}
