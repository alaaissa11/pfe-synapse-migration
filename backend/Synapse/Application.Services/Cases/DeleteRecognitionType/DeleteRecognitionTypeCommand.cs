using Domain.Entities;
using MediatR; 
using System; 

namespace Application.Services.Cases.DeleteRecognitionType
{
    public class DeleteRecognitionTypeCommand : IRequest<bool>
    {
        public Guid RecognitionTypeId { get; set; }
        public DeleteRecognitionTypeCommand(Guid recognitionTypeId)
        {
            RecognitionTypeId = recognitionTypeId;
        }

    }
}
