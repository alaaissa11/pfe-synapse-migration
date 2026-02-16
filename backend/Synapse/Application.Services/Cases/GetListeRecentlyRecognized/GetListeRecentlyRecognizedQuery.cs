using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetListeRecentlyRecognized
{
    public class GetListeRecentlyRecognizedQuery : IRequest<IEnumerable<UserRow>>
    { 

    }
}
