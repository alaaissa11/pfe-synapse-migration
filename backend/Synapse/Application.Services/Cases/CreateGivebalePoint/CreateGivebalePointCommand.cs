using Domain.Entities;
using MediatR; 
using System; 

namespace Application.Services.Cases.CreateGivebalePoint
{
    public class CreateGivebalePointCommand : IRequest<Guid>
    {
      
        public  int NumberPoint { get; set; } 

        internal GivebalePoint toEntity()
        {
            return new GivebalePoint
            {
             NumberPoint=NumberPoint
            };
        } 
    }
}
