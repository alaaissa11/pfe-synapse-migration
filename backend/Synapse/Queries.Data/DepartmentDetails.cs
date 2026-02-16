using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class DepartmentDetails
    {
        public Guid Id { get; set; }
        public string Code { get; set; }
        public string Description { get; set; }
        public List<FunctionDetails> Functions { get; set; }
    }

    public class FunctionDetails
    {
        public Guid IdFunction { get; set; }
        public string Nom { get; set; }
        public int ResponsabilityLevel { get; set; }

    }
}
