using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class FunctionData
    {
        public Guid Id { get; set; }
        public string Description { get; set; }
        /// <summary>
        /// Representes the Responsability Level of the function of the user  : 
        /// <para>[0] : High </para>  
        /// <para>[1] : Medium </para> 
        /// <para>[2] : Low </para> 
        /// </summary> 
        public int ResponsabilityLevel { get; set; }

        public DepartmentRow department { get; set; }
    }
    public class FunctionUpdateRequest {

        public Guid? Id { get; set; }
        public string Description { get; set; }
        public int ResponsabilityLevel { get; set; } = -1; 



    }
}
