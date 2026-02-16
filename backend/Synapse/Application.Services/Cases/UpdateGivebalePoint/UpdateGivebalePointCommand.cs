using Domain.Entities;
using MediatR; 
using System; 

namespace Application.Services.Cases.UpdateGivebalePoint
{
    public class UpdateGivebalePointCommand : IRequest<bool>
    {
        public Guid Id { get; set; }
        public int NumberPoint { get; set; }
        public UpdateGivebalePointCommand(Guid id, int numberPoint)
        {
            Id = id;
            NumberPoint = numberPoint;
        }

         
    }
}
