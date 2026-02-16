using Application.Services.Cases.CreateGivebalePoint;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class CreateGivebalePointRequest
    {
        public int NumberPoint { get; set; }
        internal CreateGivebalePointCommand ToCommand()
        {
            return new CreateGivebalePointCommand
            {
                NumberPoint = NumberPoint
            };
        }
    }
}
