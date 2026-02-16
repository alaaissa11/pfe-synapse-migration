using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateStatutObjectif
{
    public class UpdateStatutObjectifCommand : IRequest<Boolean>
    {
        public UpdateStatutObjectifCommand(bool isClosed, Guid id, bool recompense)
        {
            IsClosed = isClosed;
            Id = id;
            Recompense = recompense;
        }
        public Guid Id { get; set; }
        public Boolean IsClosed { get; set; }
        public Boolean Recompense { get; set; }
    }
}
