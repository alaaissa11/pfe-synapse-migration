using Application.Services.Cases.AddIcone;
using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class AddIconeRequest
    {
        public IFormFile Icon { get; set; }
        public string Name { get; set; }
        public string Type { get; set; }

        internal AddIconeCommand ToCommand()
        {

            return new AddIconeCommand(Icon, Name,Type);
        }
    }
}
