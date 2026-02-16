using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Domain.Entities
{
    public partial class Skill : Entity, IAuditable
    {
        public Skill()
        {
            this.Tasks = new HashSet<Task>();
        }

        public System.Guid Id { get; set; }
        public string Icon { get; set; }
        public string Description { get; set; }
        public string Titre { get; set; }

        public DateTimeOffset CreatedDate { get ; set; }
        public string CreatedBy { get; set ; }
        public string CreatedById { get ; set; }
        public DateTimeOffset? ModifiedDate { get; set ; }
        public string ModifiedBy { get; set; }
        public string ModifiedById { get ; set ; }
        public virtual ICollection<Task> Tasks { get; set; }
    }
}
