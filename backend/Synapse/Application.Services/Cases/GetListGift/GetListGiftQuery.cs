using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetListGift
{
    public class GetListGiftQuery : IRequest<IEnumerable<GiftRow>>
    { 
    }
}
