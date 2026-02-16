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
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteDeparteùentAndFunctions
{
    public class DeleteDeparteùentAndFunctionsCommandHandler : IRequestHandler<DeleteDeparteùentAndFunctionsCommand, DepartementDetailsResponseBody>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IDepartmentReadRepository _departmentReadRepository;
        private ISynapseContext _synapseContext;

        public DeleteDeparteùentAndFunctionsCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IDepartmentReadRepository departmentReadRepository, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _departmentReadRepository = departmentReadRepository;
            _synapseContext = synapseContext;
        }

        public async Task<DepartementDetailsResponseBody> Handle(DeleteDeparteùentAndFunctionsCommand request, CancellationToken cancellationToken)
        {
            var Users =  _synapseContext.Functions.Include(x => x.Users)
                                                                      .Where(x => x.DepartmentId == request.Id && x.Users.Count > 0)
                                                                      .Select(x => x.Users.Count)
                                                                      .Sum();
                                                                     // .ToListAsync(cancellationToken);

            bool deleted = false;

            if (Users== 0)
            {
                try
                {
                    List<Function> functions = await _synapseContext.Functions.Include(x=>x.Department)
                                               .Where(x => x.DepartmentId == request.Id).ToListAsync(cancellationToken);
                    Department department = await  _synapseUnitOfWork.DepartmentRepository.FindAsync(cancellationToken, request.Id);
                    _synapseUnitOfWork.FunctionRepository.Remove(functions);
                    _synapseUnitOfWork.DepartmentRepository.Remove(functions.First().Department);

                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    deleted = true;

                }
                catch (Exception)
                {

                    throw;
                }
            }
            var Departments = await _departmentReadRepository.ListDepartmentDetails(cancellationToken);
            return new DepartementDetailsResponseBody
            {
                IsDeleted = deleted,
                Departments = Departments
            };
        }
    }
}
