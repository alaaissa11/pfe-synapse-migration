using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateTaskStatut
{
    public class UpdateTaskStatutCommand :IRequest<Boolean>
    {
        public UpdateTaskStatutCommand(List<RequestTaskStatut> list)
        {
            List = list;
        }

        public List<RequestTaskStatut> List { get; set; }
  
    }

    public class RequestTaskStatut
    {
        public Guid IdTask { get; set; }
        public Guid IdObjectif { get; set; }
        public Boolean Statut { get; set; }
    }
}
