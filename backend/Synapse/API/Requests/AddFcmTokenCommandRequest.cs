using Application.Services.Cases.AddFcmToken;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class AddFcmTokenCommandRequest
    {
        public Guid UserId { get; set; }
        public string Token { get; set; }


        internal AddFcmTokenCommand ToCommand() {
            return new AddFcmTokenCommand(UserId,Token
                );
        }
    }
}
