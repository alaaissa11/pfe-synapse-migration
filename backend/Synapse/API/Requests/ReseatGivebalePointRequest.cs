using Application.Services.Cases.ReseatGivebalePoint;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class ReseatGivebalePointRequest
    {
        public Guid UserId { get; set; }
        internal ReseatGivebalePointCommand ToCommand()
        {
            return new ReseatGivebalePointCommand
            {
                UserId=UserId
            };
        }
    }
}
