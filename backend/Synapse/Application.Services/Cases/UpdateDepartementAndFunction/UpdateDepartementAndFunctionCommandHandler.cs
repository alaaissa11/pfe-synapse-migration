using Application.Services.Helper;
using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using Queries.Data;
using Queries.Inferface;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateDepartementAndFunction
{
    public class UpdateDepartementAndFunctionCommandHandler : IRequestHandler<UpdateDepartementAndFunctionCommand, List<DepartmentDetails>>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IDepartmentReadRepository _departmentReadRepository;
        private ISynapseContext _synapseContext;

        public UpdateDepartementAndFunctionCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IDepartmentReadRepository departmentReadRepository, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _departmentReadRepository = departmentReadRepository;
            _synapseContext = synapseContext;
        }

        public async Task<List<DepartmentDetails>> Handle(UpdateDepartementAndFunctionCommand request, CancellationToken cancellationToken)
        {
            Department departement = await _synapseContext.Departments.Include(x => x.Functions).Where(x => x.Id == request.DepartementId).FirstOrDefaultAsync();
            if (departement != null)
            {
                #region departement Region 
                
                    departement.Libelle = request.Description;
                    departement.Code = request.Code;
                
                await _synapseUnitOfWork.DepartmentRepository.UpdateAsync(departement, cancellationToken);
                #endregion

                #region Functions Update 
                if (request.Functions.Count() != 0)
                {
                    List<Function> functions = await _synapseContext.Functions.Include(x=>x.Users)
                                                                  .Where(x => x.DepartmentId == request.DepartementId).ToListAsync();
                
                    //update 
                    foreach (var item in request.Functions)
                    {

                        if (item.Id == null)
                        {
                            Function NewFunction = new Function
                            {
                                Description = item.Description,
                                ResponsabiltyLevel = item.ResponsabilityLevel,
                                DepartmentId = request.DepartementId
                            };
                            await _synapseUnitOfWork.FunctionRepository.AddAsync(NewFunction, cancellationToken);

                        }
                        else
                        {
                            Function function = functions.Where(x => x.Id == item.Id).FirstOrDefault();

                            if (function != null)
                            {

                                function.Description = item.Description;
                                function.ResponsabiltyLevel = item.ResponsabilityLevel;
                                await _synapseUnitOfWork.FunctionRepository.UpdateAsync(function, cancellationToken);
                            }
                        }

                    }

                    //Delete Function(s)


                    var requestFunctiondsIds = request.Functions.Where(x => x.Id != null).ToList();
                    if (functions.Count > requestFunctiondsIds.Count)
                    {
                        List<Function> deletes = functions.Where(x => !requestFunctiondsIds.Select(y => y.Id).ToList().Contains(x.Id)).ToList();
                        if (deletes.Count != 0)
                        {
                            foreach (var d in deletes)
                            {
                                if (d.Users.Count == 0 )
                                {
                                    _synapseUnitOfWork.FunctionRepository.Remove(d);
                                }
                            }
                          
                        }

                    }



                }

                await _synapseUnitOfWork.SaveAsync(cancellationToken);

                #endregion
                return await _departmentReadRepository.ListDepartmentDetails(cancellationToken);
            }
            return null;
        }
    }
}
