using System;

namespace Queries.Data
{
    public class UserModel
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }   
        public string PhoneNumber { get; set; }
        public string Bio { get; set; }
        public FunctionData? Function { get; set; }
        public string PhotoProfile { get; set; }
    }

    public class CreateUserResponseModel
    {
        public bool UserExist { get; set; } = false;
        public bool IsActive { get; set; } = false ; 
        public UserModel? User { get; set; }
        public string Message { get; set; }
        public bool IsAdmin { get; set; } = true;


    }

    public class SimpleUser
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Function { get; set; }
        public string ProfilePicture { get; set; }
       
        
    }

    public class UserMutedCkeckData
    {
        public Guid UserId { get; set; }
        public DateTimeOffset? Start { get; set; }
        public DateTimeOffset? End { get; set; }

    }
}
