using Application.Services.ExternalServices.NotificationService;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GererDemandeGift
{
    public class GererDemandeGiftCommandHandler : IRequestHandler<GererDemandeGiftCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IGiftReadRepository _giftReadRepository;
        private readonly IUserReadRepository _userReadRepository;
        private readonly INotificationServices _NotificationService;
        private readonly ISynapseContext _synapseContext;

        private readonly IDeviceReadRepository _dviceReadRepository;

        public GererDemandeGiftCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IGiftReadRepository giftReadRepository, IUserReadRepository userReadRepository, INotificationServices notificationService, IDeviceReadRepository dviceReadRepository, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _giftReadRepository = giftReadRepository;
            _userReadRepository = userReadRepository;
            _NotificationService = notificationService;
            _dviceReadRepository = dviceReadRepository;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(GererDemandeGiftCommand request, CancellationToken cancellationToken)
        {
             
            var status = await _giftReadRepository.GetSatusDemandeByCode(request.CodeStatus, cancellationToken);
            if ( status != null)
            {
                var entityWorkFlow = request.toEntityWorkflow(request.DemandeId, status.Id);
                await _synapseUnitOfWork.WorkflowDemandeRepository.AddAsync(entityWorkFlow, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
                if (request.CodeStatus.Equals("V"))
                {
                    
                    DemandeGiftShop demande = await _synapseUnitOfWork.DemandeGiftShopRepository.FindAsync( cancellationToken, request.DemandeId);
                    // update points if satut V
                    var giftshop = await _synapseContext.GiftShops.Where(x => x.Id == demande.GiftShopId).SingleOrDefaultAsync(cancellationToken);
                    var point = await _synapseContext.Points.Where(x => x.UserId == demande.UserId).SingleOrDefaultAsync(cancellationToken);
                    if (point == null)
                        return false;
                    var quantity=int.Parse(giftshop.Quantity) - 1;
                    giftshop.Quantity = quantity.ToString();
                    await _synapseUnitOfWork.pointRepository.UpdateAsync(point, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    var CollectedPoint = new CollectedPoints()
                    {
                        RecepiantId = demande.UserId,
                        PointId = point.Id,
                        PointsNumber = -giftshop.Point * int.Parse(demande.Quantity)
                    };
                    await _synapseUnitOfWork.collectedPointsRepository.AddAsync(CollectedPoint, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    // ..
                    User User = await _userReadRepository.GetUserEntityById(demande.UserId, cancellationToken);
                    List<Device> Divices = await _dviceReadRepository.GetDivicesByUserId(User.Id, cancellationToken);
                    string message = "Congratulations your gift confirmed .";

                    await _NotificationService.SendNotifAsync("GA", "Gift Confirmation", message, User.Id, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync();



                    return true;
                }
                if (request.CodeStatus.Equals("R"))
                {
                    string message = " your gift has been Refused .";
                    DemandeGiftShop demande = await _synapseUnitOfWork.DemandeGiftShopRepository.FindAsync(cancellationToken, request.DemandeId);
             
                    // update points if satut V
                    var giftshop = await _synapseContext.GiftShops.Where(x => x.Id == demande.GiftShopId).SingleOrDefaultAsync(cancellationToken);
                    var point = await _synapseContext.Points.Where(x => x.UserId == demande.UserId).SingleOrDefaultAsync(cancellationToken);
                    if (point == null)
                        return false;

                    point.CollectedPointsSum += giftshop.Point * int.Parse(demande.Quantity);
                    await _synapseUnitOfWork.pointRepository.UpdateAsync(point, cancellationToken);

                    await _NotificationService.SendNotifAsync( "GR", "Gift Refused", message, demande.UserId, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    return true;
                }
                
            }
            else
            {
                return false;
            }
            return true;
        }
    }
}
