using Domain.Entities;
using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.CreateUser
{
    public class CreateUserCommand : IRequest<UserModel>
    {

        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }
        public string Password { get; set; }
        public string PhoneNumber { get; set; }
        public Guid FunctionId { get; set; }

        public CreateUserCommand(string nom, string prenom, string email, string password, string phoneNumber, Guid functionId)
        {
            Nom = nom;
            Prenom = prenom;
            Email = email;
            Password = password;
            PhoneNumber = phoneNumber;
            FunctionId = functionId;
        }

        internal User toEntityUser()
        {
            return new User
            {
                Nom = Nom,
                Prenom = Prenom,
                FunctionId = FunctionId,
                PhoneNumber = PhoneNumber,
                Point = new Point
                {
                    GiftedPointsSum = 0,
                    CollectedPointsSum = 0,

                }
            };
        }

        internal UserAuth toEntityUserAuth(User user)
        {
            return new UserAuth
            {
                Email = Email,
                UserId = user.Id,
                User = user,
            };

        }
    }
}
