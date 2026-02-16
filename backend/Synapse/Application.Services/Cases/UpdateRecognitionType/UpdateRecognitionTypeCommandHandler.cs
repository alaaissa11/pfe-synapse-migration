using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using System;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.UpdateRecognitionType
{
    public class UpdateRecognitionTypeCommandHandler : IRequestHandler<UpdateRecognitionTypeCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;

        public UpdateRecognitionTypeCommandHandler(ISynapseUnitOfWork synapseUnitOfWork)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
        }

        public async Task<bool> Handle(UpdateRecognitionTypeCommand request, CancellationToken cancellationToken)
        {
            RecognitionType entity = await _synapseUnitOfWork.recognitionTypeRepository.FindAsync(cancellationToken, request.Id);
           
            if (entity == null)
            {
                return false;
            }
            else
            {
                 
                entity.Code = request.Code;
                entity.Libelle = request.Libelle;
                entity.IconPath = request.IconPath;
                await _synapseUnitOfWork.recognitionTypeRepository.UpdateAsync(entity, cancellationToken);
                await _synapseUnitOfWork.SaveAsync(cancellationToken); 
                return true;
            }

        } 
    }
}
