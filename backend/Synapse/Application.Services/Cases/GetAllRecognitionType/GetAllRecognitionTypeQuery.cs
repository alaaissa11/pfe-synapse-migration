using MediatR;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.GetAllRecognitionType
{
    public class GetAllRecognitionTypeQuery : IRequest<IEnumerable<RecognitionTypeRow>>
    {
        
    }
}
