using Domain.Entities;
using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.ReseatGivebalePoint
{
   public class ReseatGivebalePointCommand:IRequest<bool>
    {
        public Guid UserId { get; set; } 
        internal Point toEntity(int givebalePoint)
        {
            return new Point
            {
                UserId = UserId,
                GiftedPointsSum=givebalePoint,
                CollectedPointsSum=0,
            };
        }
    }
  
}
