using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateGivebalePoint
{
    public class UpdateGivebalePointCommandHandler : IRequestHandler<UpdateGivebalePointCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public UpdateGivebalePointCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<bool> Handle(UpdateGivebalePointCommand request, CancellationToken cancellationToken)
        {
            GivebalePoint entity = await _synapseUnitOfWork.GivebalePointRepository.FindAsync(cancellationToken, request.Id);

            if (entity == null)
            {
                return false;
            }
            else
            {

                entity.NumberPoint = request.NumberPoint; 
                await _synapseUnitOfWork.GivebalePointRepository.UpdateAsync(entity, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken);
                return true;
            }
        }
    }
}
