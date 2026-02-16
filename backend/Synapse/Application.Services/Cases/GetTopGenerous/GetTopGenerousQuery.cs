using Domain.Entities;
using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetTopGenerous
{
    public class GetTopGenerousQuery : IRequest<IEnumerable<UserPointRow>>
    {
        public int? Month { get; set; }
        public int? Year { get; set; }

        public GetTopGenerousQuery(int month, int year)
        {
            Month = month;
            Year = year;
        }
    }
}
