using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class EnvirementVarriablesData
    {
        public string Domain { get; set; }
        public string GetOrganisationId { get; set; }
        public string GetMinioURL { get; set; }
        public List<PathRow> ListPaths { get; set; }
    }
    public class PathRow
    {
        public string  Name { get; set; }
        public string  path { get; set; }
    }
}
