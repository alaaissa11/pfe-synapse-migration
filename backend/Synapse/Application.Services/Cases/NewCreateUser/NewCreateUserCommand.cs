using Domain.Entities;
using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.NewCreateUser
{
    public class NewCreateUserCommand : IRequest<CreateUserResponseModel>
    {

        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }
        public string Password { get; set; }
        public string PhoneNumber { get; set; }
        public Guid FunctionId { get; set; }
        public Guid IdOrganisation { get; set; }

        public Boolean IsAdmin { get; set; }

        
        public NewCreateUserCommand(string nom, string prenom, string email, string password, string phoneNumber, Guid functionId, Guid idOrganisation,  bool isAdmin)
        {
            Nom = nom;
            Prenom = prenom;
            Email = email.ToLower();
            Password = password;
            PhoneNumber = phoneNumber;
            FunctionId = functionId;
            IdOrganisation = idOrganisation;
            IsAdmin = isAdmin;
        }

        internal User toEntityUser()
        {
            return new User
            {
                Id = Guid.NewGuid(),
                Nom = Nom,
                Prenom = Prenom,
                FunctionId = FunctionId,
                PhoneNumber = PhoneNumber,
                StartMute = null,
                EndMute = null,
                Point = new Point
                {
                    GiftedPointsSum = 0,
                    CollectedPointsSum = 0,

                }
                
            };
        }

        internal UserAuth toEntityUserAuth(User user,bool isAdmin)
        {
            return new UserAuth
            {
               
                Email = Email.ToLower(),
                UserId = user.Id,
                User = user,
                CreatedBy = isAdmin ? "admin" : "user"

            };

        }
    }
}
