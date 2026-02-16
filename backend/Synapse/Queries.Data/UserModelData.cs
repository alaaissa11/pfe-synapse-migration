using System;

namespace Queries.Data
{
    public class UserModelData
    {
        public Guid UserId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string Email { get; set; }
        public string Bio { get; set; }      
        public string PhoneNumber { get; set; }
        public FunctionData Function { get; set; }
        public string PhotoProfile { get; set; }
    }
}
