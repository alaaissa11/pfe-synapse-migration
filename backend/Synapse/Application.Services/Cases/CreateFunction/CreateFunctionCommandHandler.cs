using Domain.Interfaces;
using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateFunction
{
    public class CreateFunctionCommandHandler : IRequestHandler<CreateFunctionCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public CreateFunctionCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<Guid> Handle(CreateFunctionCommand request, CancellationToken cancellationToken)
        {
            var entity = request.ToEntity();
            await _synapseUnitOfWork.FunctionRepository.AddAsync(entity, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            return entity.Id;
        }
    }
}
