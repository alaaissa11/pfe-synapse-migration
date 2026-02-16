using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Microsoft.Extensions.Logging;
using Queries.Inferface;
using Queries.Services;
using Queries.Services.Helpers;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DemandeGift 
{
    public class DemandeGiftCommandHandler : IRequestHandler<DemandeGiftCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IGiftReadRepository  _giftReadRepository;
        private readonly ISynapseContext _synapseContext;
        private readonly ILogger<DemandeGiftCommandHandler> _logger;
        public DemandeGiftCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IGiftReadRepository giftReadRepository, ISynapseContext synapseContext,ILogger<DemandeGiftCommandHandler> logger)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _giftReadRepository = giftReadRepository;
            _synapseContext = synapseContext;
            _logger = logger;
        }

        public async Task<bool> Handle(DemandeGiftCommand request, CancellationToken cancellationToken)
        {
            var gift = await _synapseContext.GiftShops.Where(x => x.Id == request.GiftId).SingleOrDefaultAsync(cancellationToken);

            if (gift == null)
            {
                _logger.LogWarning($"Aucun gift trouvé avec l'ID {request.GiftId}");
                return false;
            }

            var point = await _synapseContext.Points.Where(x => x.UserId == request.UserId).SingleOrDefaultAsync(cancellationToken);

            if (point == null)
            {
                _logger.LogWarning($"Aucun point trouvé pour l'utilisateur {request.UserId}");
                return false;
            }

            point.CollectedPointsSum -= gift.Point * int.Parse(request.Quantity);

            if (point.CollectedPointsSum < 0)
            {
                _logger.LogWarning($"L'utilisateur {request.UserId} n'a pas assez de points pour acheter {request.Quantity} unités du gift {request.GiftId}");
                return false;
            }

            var entity = request.toEntity();
            await _synapseUnitOfWork.DemandeGiftShopRepository.AddAsync(entity, cancellationToken);

            var status = await _giftReadRepository.GetSatusDemandeByCode("C", cancellationToken);

            if (entity == null)
            {
                _logger.LogWarning($"Échec de la création de la demande de gift pour l'utilisateur {request.UserId}");
                return false;
            }

            if (status == null)
            {
               _logger.LogWarning($"Le statut de la demande 'C' est introuvable.");
                return false;
            }

            var entityWorkFlow = request.toEntityWorkflow(entity.Id, status.Id);
            await _synapseUnitOfWork.WorkflowDemandeRepository.AddAsync(entityWorkFlow, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);
            await _synapseUnitOfWork.pointRepository.UpdateAsync(point, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            _logger.LogInformation($"Demande de gift réussie pour l'utilisateur {request.UserId} avec {request.Quantity} unités du gift {request.GiftId}");
            return true;
        }

    }
}
