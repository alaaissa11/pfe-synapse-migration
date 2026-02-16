using Domain.Entities;
using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.GetGiftById
{
    public class GetGiftByIdQuery : IRequest<GiftRow>
    {
        public Guid GiftId { get; set; }

        public GetGiftByIdQuery(Guid giftId)
        {
            GiftId = giftId;
        }
    }
}
