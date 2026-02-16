using Domain.Entities;
using MediatR; 
using System; 

namespace Application.Services.Cases.DemandeGift
{
    public class DemandeGiftCommand : IRequest<bool>
    {
        public Guid UserId { get; set; }
        public Guid GiftId { get; set; }
        public string Quantity { get; set; }

        public DemandeGiftCommand(Guid userId, Guid giftId, string quantity)
        {
            UserId = userId;
            GiftId = giftId;
            Quantity = quantity;
        }

        internal DemandeGiftShop toEntity()
        {
            return new DemandeGiftShop
            { 
                UserId=UserId,
                GiftShopId=GiftId,
                Quantity=Quantity
            };
        } 
        internal WorkflowDemande toEntityWorkflow(Guid demandeId,Guid statusId)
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
