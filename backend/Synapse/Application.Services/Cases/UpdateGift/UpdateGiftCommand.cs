using Domain.Entities;
using MediatR;
using Microsoft.AspNetCore.Http;
using System; 

namespace Application.Services.Cases.UpdateGift
{
    public class UpdateGiftCommand : IRequest<bool>
    {
        public Guid Id { get; set; }
        public string Libelle { get; set; }
        public int Point { get; set; }
        public DateTimeOffset? Deadline { get; set; } 
        public string Quantity { get; set; }
        public IFormFile Icone { get; set; }

        public UpdateGiftCommand(Guid id, string libelle, int point, DateTimeOffset? deadline, string quantity, IFormFile icone)
        {
            Id = id;
            Libelle = libelle;
            Point = point;
            Deadline = deadline;
            Quantity = quantity;
            Icone = icone;
        }
    }
}
