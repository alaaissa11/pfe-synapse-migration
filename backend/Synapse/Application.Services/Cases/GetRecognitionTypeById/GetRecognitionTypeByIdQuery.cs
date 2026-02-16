using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.GetRecognitionTypeById
{
    public class GetRecognitionTypeByIdQuery : IRequest<RecognitionTypeRow>
    {
        public Guid RecognitionTypeId { get; set; }

        public GetRecognitionTypeByIdQuery(Guid recognitionTypeId)
        {
            RecognitionTypeId = recognitionTypeId;
        }
    }
}
