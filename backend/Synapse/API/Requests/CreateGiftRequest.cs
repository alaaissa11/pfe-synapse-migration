using Application.Services.Cases.CreateGift;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class CreateGiftRequest
    {
        public string Libelle { get; set; }
        public string Icon { get; set; }
        public IFormFile IconFile { get; set; }
        public int Point { get; set; }
        public DateTimeOffset? Deadline { get; set; } 
        public string Quantity { get; set; }
        internal CreateGiftCommand ToCommand()
        {
            return new CreateGiftCommand
            {
                Libelle = Libelle,
                Icon = Icon,
                Point = Point,
                IconFile=IconFile,
                Deadline = Deadline,
                Quantity=Quantity
            };
        }
    }
}
