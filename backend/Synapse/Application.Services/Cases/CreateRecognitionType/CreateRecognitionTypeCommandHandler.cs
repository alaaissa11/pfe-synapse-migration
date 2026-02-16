using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateRecognitionType
{
    public class CreateRecognitionTypeCommandHandler : IRequestHandler<CreateRecognitionTypeCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public CreateRecognitionTypeCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<Guid> Handle(CreateRecognitionTypeCommand request, CancellationToken cancellationToken)
        {
            var entity = request.toEntity();

            await _synapseUnitOfWork.recognitionTypeRepository.AddAsync(entity, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            return entity.Id;
        }
    }
}
