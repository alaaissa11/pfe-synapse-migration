using Domain.Entities;
using Domain.Interfaces;
using Infrastructure.Persistence;
using MediatR;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.DeleteRecognitionType
{
    public class DeleteRecognitionTypeCommandHandler : IRequestHandler<DeleteRecognitionTypeCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private ISynapseContext _synapseContext;

        public DeleteRecognitionTypeCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, ISynapseContext synapseContext)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _synapseContext = synapseContext;
        }

        public async Task<bool> Handle(DeleteRecognitionTypeCommand request, CancellationToken cancellationToken)
        {
           
            List<Recognition> recognitions = _synapseContext.Recognitions.Where(x => x.RecognitionTypeId == request.RecognitionTypeId).ToList();
            if (recognitions.Count >0 )
            {
                return false;
            }
            else
            {
                RecognitionType entity = await _synapseUnitOfWork.recognitionTypeRepository.FindAsync(cancellationToken, request.RecognitionTypeId);
                _synapseUnitOfWork.recognitionTypeRepository.Remove(entity);
                await _synapseUnitOfWork.SaveAsync(cancellationToken); 
                return true;

            }
        }
    }
}
