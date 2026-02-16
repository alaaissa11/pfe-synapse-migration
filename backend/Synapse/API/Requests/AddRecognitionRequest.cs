using Application.Services.Cases.AddRecognition;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;

namespace API.Requests
{
    public class AddRecognitionRequest
    {
        public Guid senderId { get; set; }
        public Guid recognitionTypeId { get; set; }
        public int points { get; set; }      
        public string comment { get; set; }
        public bool visible { get; set; }
        public List<Guid> recepiantUsers { get; set; }
        public List<IFormFile> files { get; set; }
        internal AddRecognitionCommand ToCommand()
        {
            return new AddRecognitionCommand(senderId, recognitionTypeId, points, files, comment, visible, recepiantUsers);
        }
    }
}
