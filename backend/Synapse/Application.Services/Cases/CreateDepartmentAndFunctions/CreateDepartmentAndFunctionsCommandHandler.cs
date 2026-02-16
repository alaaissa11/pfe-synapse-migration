using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.CreateDepartmentAndFunctions
{
    public class CreateDepartmentAndFunctionsCommandHandler : IRequestHandler<CreateDepartmentAndFunctionsCommand, List<DepartmentDetails>>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IDepartmentReadRepository _departmentReadRepository;

        public CreateDepartmentAndFunctionsCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IDepartmentReadRepository departmentReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _departmentReadRepository = departmentReadRepository;
        }

        public async Task<List<DepartmentDetails>> Handle(CreateDepartmentAndFunctionsCommand request, CancellationToken cancellationToken)
        {
            Department departement = request.ToEntityDepartement();
            await _synapseUnitOfWork.DepartmentRepository.AddAsync(departement, cancellationToken);
            foreach (var item in request.Functions)
            {
                Function function = new Function
                {
                    Description = item.Description,
                    DepartmentId = departement.Id,
                    ResponsabiltyLevel = item.ResponsabilityLevel
                };
                await _synapseUnitOfWork.FunctionRepository.AddAsync(function, cancellationToken);
            }
            await _synapseUnitOfWork.SaveAsync(cancellationToken);
            return await _departmentReadRepository.ListDepartmentDetails(cancellationToken);


        }
    }
}
