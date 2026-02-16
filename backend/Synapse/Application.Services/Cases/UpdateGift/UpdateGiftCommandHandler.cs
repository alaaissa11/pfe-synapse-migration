using Application.Services.Cases.AddIcone;
using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Inferface;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateGift
{
    public class UpdateGiftCommandHandler : IRequestHandler<UpdateGiftCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IConfiguration _configuration;
        private readonly IConnecteurService _connecteurService;
        private readonly IIconeReadRepository _iconeReadRepository;

        public UpdateGiftCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IConfiguration configuration, IConnecteurService connecteurService, IIconeReadRepository iconeReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _configuration = configuration;
            _connecteurService = connecteurService;
            _iconeReadRepository = iconeReadRepository;
        }

        public async Task<bool> Handle(UpdateGiftCommand request, CancellationToken cancellationToken)
        {
            GiftShop entity = await _synapseUnitOfWork.GiftShopRepository.FindAsync(cancellationToken, request.Id);

            if (entity == null)
            {
                return false;
            }
            else
            {

                if (request.Icone != null)
                {
                    bool deleted = true;
                    if (entity.Icon != null )
                    {


                        //Delete Old Icone 

                        try
                        {
                            deleted = await _connecteurService.RemoveFile(entity.Icon);
                            entity.Icon = null;
                        }
                        catch (System.Exception)
                        {

                            throw;
                        }
                    }

                    if (deleted && entity.Icon == null )
                    {
                        //add New Icone 

                        AddIconeCommandHandler addIconeCommandHandler = new AddIconeCommandHandler(_synapseUnitOfWork, _iconeReadRepository, _configuration, _connecteurService);
                        string path = await addIconeCommandHandler.Handle(new AddIconeCommand(request.Icone, entity.Id.ToString(), "G"), cancellationToken);

                        entity.Icon = path;
                        await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    }
                }

                entity.Libelle = request.Libelle;

                entity.Point = request.Point;
                entity.Deadline = request.Deadline;
                entity.Quantity = request.Quantity;
                await _synapseUnitOfWork.GiftShopRepository.UpdateAsync(entity, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
                return true;
            }
        }
    }
}
