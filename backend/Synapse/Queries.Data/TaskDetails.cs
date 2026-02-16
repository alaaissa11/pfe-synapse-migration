using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class TaskDetails
    {
        public Guid Id { get; set; }
        public string Description { get; set; }
        public string Points { get; set; }
        public  SkillDetails Skill { get; set; }
        public Guid Manager { get; set; }
        public UserNotif Employee { get; set; }

    }
    
}
