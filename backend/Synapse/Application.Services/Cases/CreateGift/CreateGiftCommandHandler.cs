using Application.Services.Cases.AddIcone;
using Domain.Entities;
using Domain.Interfaces;
using Google.Apis.Logging;
using MediatR;
using Microsoft.Extensions.Configuration;
using Microsoft.Extensions.Logging;
using Queries.Inferface;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateGift
{
    public class CreateGiftCommandHandler : IRequestHandler<CreateGiftCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IIconeReadRepository _iconeReadRepository;
        private readonly IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;

        public CreateGiftCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IIconeReadRepository iconeReadRepository, IConfiguration configuration, IConnecteurService connecteurService)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _iconeReadRepository = iconeReadRepository;
            _configuration = configuration;
            _connecteurService = connecteurService;
        }

        public async Task<Guid> Handle(CreateGiftCommand request, CancellationToken cancellationToken)
        {
            var entity = new GiftShop
            {
                Id = Guid.NewGuid(),
                Libelle = request.Libelle,
                Icon = request.Icon,
                IsDeleted = false,
                Point = request.Point,
                Deadline = request.Deadline,
                Quantity = request.Quantity
            };

            await _synapseUnitOfWork.GiftShopRepository.AddAsync(entity, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);
            if (request.IconFile != null)
            {
                GiftShop gift = await _synapseUnitOfWork.GiftShopRepository.FindAsync(cancellationToken, entity.Id);
                AddIconeCommandHandler addIconeCommandHandler = new AddIconeCommandHandler(_synapseUnitOfWork, _iconeReadRepository, _configuration, _connecteurService);
                string path = await addIconeCommandHandler.Handle(new AddIconeCommand(request.IconFile, entity.Id.ToString(), "G"), cancellationToken);

                gift.Icon = path;
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
            }

            return entity.Id;
        }
    }
}