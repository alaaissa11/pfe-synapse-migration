using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases. GetTopAppreciated
{
    public class  GetTopAppreciatedQuery : IRequest<IEnumerable<UserPointRow>>
    {
        public int? Month { get; set; } 
        public int? Year { get; set; } 

        public GetTopAppreciatedQuery(int month, int year)
        {
            Month = month;
            Year = year;
        }
    }
}
