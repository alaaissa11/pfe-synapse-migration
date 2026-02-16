using System;
using System.Collections.Generic;

namespace Queries.Data
{
    public class DepartementDetailsResponseBody
    {
        public bool IsDeleted { get; set; }
        public List<DepartmentDetails> Departments { get; set; }
    }
}
