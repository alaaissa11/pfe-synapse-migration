using Synapse.Application.Core;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Domain.Entities
{
    public partial class TaskObjectif : Entity, IAuditable
    {
        public Guid Id { get; set; }
        public Guid TaskId { get; set; }
        public Guid ObjectifId { get; set; }
        public Boolean Done { get; set; }
        public virtual Objectif Objectf { get; set; }
        public virtual Task Task { get; set; }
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
