using Domain.Entities;
using Domain.Interfaces;
using MediatR;
using Queries.Inferface;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.ReseatGivebalePoint
{
    public class ReseatGivebalePointCommandHandler : IRequestHandler<ReseatGivebalePointCommand, bool>
    {
        private readonly ISynapseUnitOfWork _synapseUnitOfWork;
        private readonly IPointReadRepository  _pointReadRepository;

        public ReseatGivebalePointCommandHandler(ISynapseUnitOfWork synapseUnitOfWork, IPointReadRepository pointReadRepository)
        {
            _synapseUnitOfWork = synapseUnitOfWork;
            _pointReadRepository = pointReadRepository;
        }

        public async  Task<bool> Handle(ReseatGivebalePointCommand request, CancellationToken cancellationToken)
        {
           
            var givebalePoint = await _pointReadRepository.GetGivebalePoint(cancellationToken);
            if (givebalePoint == null)
            {
                return false;
            }
            else
            {
                Point entityPoint = await _pointReadRepository.GetPointbyUserId(request.UserId, cancellationToken);
                if (entityPoint == null)
                {
                    var entity = request.toEntity(givebalePoint.NumberPoint);
                    await _synapseUnitOfWork.pointRepository.AddAsync(entity, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken); 
                }
                else
                { 
                    entityPoint.GiftedPointsSum = givebalePoint.NumberPoint;
                    await _synapseUnitOfWork.pointRepository.UpdateAsync(entityPoint, cancellationToken);
                    await _synapseUnitOfWork.SaveAsync(cancellationToken);  
                }
                return true;
            }
               
        }
    }
}
