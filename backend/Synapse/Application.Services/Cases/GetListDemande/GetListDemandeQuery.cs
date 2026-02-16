using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetListDemande
{
    public class GetListDemandeQuery : IRequest<IEnumerable<DemandeGiftRow>>
    { 
    }
}
