using MediatR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.AddFcmToken
{
    public  class AddFcmTokenCommand :IRequest<bool>
    {
        public Guid UserId { get; set; }
      
        public string Token  { get; set; }

        public AddFcmTokenCommand(Guid userId,string token)
        {
            UserId = userId;
          
            Token = token;
        }
    }
}
