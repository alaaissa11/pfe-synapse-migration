using Domain.Entities;
using MediatR;
using Microsoft.AspNetCore.Http;
using Queries.Data;
using System;
using System.Collections.Generic;

namespace Application.Services.Cases.AddRecognition
{
    public class AddRecognitionCommand : IRequest<List<Guid>>
    {
        public Guid SenderId { get; set; }
        public Guid RecognitionTypeId { get; set; }
        public int Points { get; set; }
        public List<IFormFile> Files { get; set; }
        public string Comment { get; set; }
        public bool Visible { get; set; }
        public List<Guid> RecepiantUsers { get; set; }

        public AddRecognitionCommand(Guid senderId, Guid recognitionTypeId, int points, List<IFormFile> files, string comment, bool visible, List<Guid> recepianttUsers)
        {
            SenderId = senderId;
            RecognitionTypeId = recognitionTypeId;
            Points = points;
            Files = files;
            Comment = comment;
            Visible = visible;
            RecepiantUsers = recepianttUsers;
        }

        internal Recognition toEntityRecognition()
        {
            return new Recognition
            {
                Visible = Visible,
                PointsNumber = Points,
                RecognitionTypeId = RecognitionTypeId,
                Message = Comment,
                SenderId = SenderId,
                CreatedDate = DateTime.UtcNow

            };
        }

        internal GiftedPoints toEntityGiftedPoint(Guid userId, Guid pointId, RecognitionRequest request)
        {
            return new GiftedPoints
            {
                SenderID = SenderId,
                RecepientID = userId,
                PointsNumber = request.Points,
                PointId = pointId
            };
        }

       
    }
}