using MediatR;
using Microsoft.AspNetCore.Http;
using Queries.Data;
using System;

namespace Application.Services.Cases.UpdateUser
{
    public class UpdateUserCommand : IRequest<UserModelData>
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }
        public string Bio { get; set; }
        public IFormFile PhotoProfile { get; set; }
        public Guid? FunctionId { get; set; }
        public string PhoneNumber { get; set; }

        public UpdateUserCommand(Guid userId, string nom, string prenom, string email, string bio, IFormFile photoProfile, Guid functionId, string phoneNumber)
        {
            UserId = userId;
            Nom = nom;
            Prenom = prenom;
            Email = email;
            Bio = bio;
            PhotoProfile = photoProfile;
            FunctionId = functionId;
            PhoneNumber = phoneNumber;
        }
    }
}
