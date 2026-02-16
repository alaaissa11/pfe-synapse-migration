using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateGivebalePoint 
{
    public class CreateGivebalePointCommandHandler : IRequestHandler<CreateGivebalePointCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public CreateGivebalePointCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<Guid> Handle(CreateGivebalePointCommand request, CancellationToken cancellationToken)
        {
            var entity = request.toEntity();
            await _synapseUnitOfWork.GivebalePointRepository.AddAsync(entity, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            return entity.Id;
        }
    }
}
