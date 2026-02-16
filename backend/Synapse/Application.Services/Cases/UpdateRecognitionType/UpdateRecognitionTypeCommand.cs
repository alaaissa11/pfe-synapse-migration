using MediatR;
using Queries.Data;
using System;

namespace Application.Services.Cases.UpdateRecognitionType
{
    public class UpdateRecognitionTypeCommand : IRequest<bool>
    {

        public Guid Id { get; set; }
        public string Code { get; set; }
        public string Libelle { get; set; }
        public string IconPath { get; set; }

        public UpdateRecognitionTypeCommand(Guid id, string code, string libelle, string iconPath)
        {
            Id = id;
            Code = code;
            Libelle = libelle;
            IconPath = iconPath;
        }
    }
}
