using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Domain.Entities
{
    public class Icone : Entity, IAuditable
    {
        public System.Guid Id { get; set; }
        public string Name { get; set; }
        public string IconeName { get; set; }
        public string Type { get; set; }
        public string Path { get; set; }

        #region Auditable
        public DateTimeOffset CreatedDate { get; set; }
        public string CreatedBy { get; set; }
        public string CreatedById { get; set; }
        public DateTimeOffset? ModifiedDate { get; set; }
        public string ModifiedBy { get; set; }
        public string ModifiedById { get; set; }
        #endregion


    }
}
