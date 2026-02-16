using Domain.Entities;
using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.GererDemandeGift
{
   public class GererDemandeGiftCommand:IRequest<bool>
    {
        public Guid DemandeId { get; set; }
        public string CodeStatus { get; set; }
        public GererDemandeGiftCommand(Guid demandeId, string codeStatus)
        {
            DemandeId = demandeId;
            CodeStatus = codeStatus;
        }
        internal WorkflowDemande toEntityWorkflow(Guid demandeId, Guid statusId)
        {
            return new WorkflowDemande
            {
                DemandeGiftShopId = demandeId,
                StatusDemandeId = statusId,
                CreatedDate = DateTime.Now,
            };
        }

    }
}
