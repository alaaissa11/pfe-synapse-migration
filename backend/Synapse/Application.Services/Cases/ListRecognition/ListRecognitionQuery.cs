using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Cases.ListRecognition
{
    public class ListRecognitionQuery : IRequest<List<RecognitionFeedRow>>
    {
        public Guid? UserId { get; set; }
        public ListRecognitionQuery(Guid? userId)
        {
            UserId = userId;
        }

    }
}
