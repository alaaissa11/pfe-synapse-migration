using Application.Services.Cases.UpdateGivebalePoint;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class UpdateGivebalePointRequest
    {
        public Guid Id { get; set; }
        public int NumberPoint { get; set; }
        internal UpdateGivebalePointCommand ToCommand()
        {
            return new UpdateGivebalePointCommand(Id, NumberPoint);
        }
    }
}
