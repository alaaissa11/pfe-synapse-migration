using Application.Services.Cases.UpdateUser;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class UpdateUserRequest
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }
        public string Bio { get; set; }
        public IFormFile PhotoProfile { get; set; }
        public Guid FunctionId { get; set; }
        public string PhoneNumber { get; set; }

        internal UpdateUserCommand ToCommand()
        {
            return new UpdateUserCommand(UserId, Nom, Prenom, Email, Bio, PhotoProfile, FunctionId,PhoneNumber);
        }
    }
}
