using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Microsoft.EntityFrameworkCore;
using System;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteFunction
{
    public class DeleteFunctionCommandHandler : IRequestHandler<DeleteFunctionCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public DeleteFunctionCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(DeleteFunctionCommand request, CancellationToken cancellationToken)
        {
            Function fonction = await _synapseContext.Functions.Include(x => x.Users).Where(x => x.Id == request.Id).FirstOrDefaultAsync(cancellationToken);

            if (fonction.Users.Count == 0)
            {
                try
                {
                    Function functionToDelete = await _synapseUnitOfWork.FunctionRepository.FindAsync(cancellationToken, request.Id);
                    _synapseUnitOfWork.FunctionRepository.Remove(functionToDelete);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);
                    return true;
                }
                catch (Exception)
                {
                    throw;

                }
            }
            return false;
        }
    }
}
