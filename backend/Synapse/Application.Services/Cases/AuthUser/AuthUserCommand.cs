using MediatR;
using Queries.Data;

namespace Application.Services.Cases.AuthUser
{
    public class AuthUserCommand : IRequest<LoginResponse>
    {
        public AuthUserCommand(string email, string password)
        {
            Email = email;
            Password = password;
            
        }

        public string Email { get; set; }
        public string Password { get; set; }
        
    }
    public class LoginResponse
    {
        public bool FirstLogin { get; set; }
        public string token { get; set; }
        public UserModel user { get; set; }
    }
}
