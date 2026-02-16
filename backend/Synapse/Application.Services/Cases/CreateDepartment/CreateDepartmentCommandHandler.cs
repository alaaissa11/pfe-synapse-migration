using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateDepartment 
{
    public class CreateDepartmentCommandHandler : IRequestHandler<CreateDepartmentCommand, Guid>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public CreateDepartmentCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<Guid> Handle(CreateDepartmentCommand request, CancellationToken cancellationToken)
        {
            var entity = request.toEntity();
            await _synapseUnitOfWork.DepartmentRepository.AddAsync(entity, cancellationToken);
            await _synapseUnitOfWork.SaveAsync(cancellationToken);

            return entity.Id;
        }
    }
}
