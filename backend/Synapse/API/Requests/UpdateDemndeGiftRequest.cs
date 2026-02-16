using Application.Services.Cases.GererDemandeGift;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class UpdateDemndeGiftRequest
    {
        public Guid DemandeId { get; set; }
        /// <summary>
        /// [V] : Valider
        /// [R] : Refuser
        /// </summary>
        public string CodeStatus { get; set; }
        internal GererDemandeGiftCommand ToCommand()
        {
            return new GererDemandeGiftCommand(DemandeId,CodeStatus);
        }
    }
}
