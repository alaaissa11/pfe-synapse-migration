using Domain.Entities;
using MediatR;
using Microsoft.AspNetCore.Http;
using System;
using System.IO;

namespace Application.Services.Cases.CreateGift
{
    public class CreateGiftCommand : IRequest<Guid>
    {
      
        public  string Libelle { get; set; } 
        public  string Icon { get; set; }
        public  IFormFile IconFile { get; set; }
        public  string Quantity { get; set; } 
        public  int Point { get; set; } 
        public  DateTimeOffset? Deadline { get; set; }  

        internal GiftShop toEntity()
        {
            return new GiftShop
            {
                Id=Guid.NewGuid(),
                Libelle = Libelle,
                Icon = Icon,
                Point=Point,
                Deadline=Deadline,
                Quantity=Quantity
            };
        } 
    }
}
