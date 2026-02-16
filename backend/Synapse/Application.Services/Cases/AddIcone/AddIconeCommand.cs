using MediatR;
using Microsoft.AspNetCore.Http;
using Queries.Data;
using System.Collections.Generic;

namespace Application.Services.Cases.AddIcone
{
    public class AddIconeCommand : IRequest<string>
    {
        public IFormFile Icon { get; set; }
        public string Name { get; set; }
        public string Type { get; set; }

        public AddIconeCommand(IFormFile icon, string name, string type)
        {
            Icon = icon;
            Name = name;
            Type = type;
        }
    }
}
