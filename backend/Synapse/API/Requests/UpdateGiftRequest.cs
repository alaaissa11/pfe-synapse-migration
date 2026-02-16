using Application.Services.Cases.UpdateGift;
using Application.Services.Cases.UpdateGivebalePoint;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class UpdateGiftRequest
    { 
        public Guid giftId { get; set; }
        public string Libelle { get; set; }
        public int Point { get; set; }
        public DateTimeOffset? Deadline { get; set; } 
        public string Quantity { get; set; }
        public IFormFile Icone { get; set; }
        internal UpdateGiftCommand ToCommand()
        {
            return new UpdateGiftCommand(giftId, Libelle,Point,Deadline,Quantity, Icone);
        }
    }
}
