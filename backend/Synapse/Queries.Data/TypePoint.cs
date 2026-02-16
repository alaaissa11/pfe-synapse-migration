using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class TypePoint
    {
     
            public string name { get; set; }
            public int value { get; set; }
           public setting bulletSettings { get; set; }

    }

    public class setting
    {

        public string src { get; set; }
    }
}
