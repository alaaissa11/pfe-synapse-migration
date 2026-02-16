using Domain.Entities;
using MediatR;
using System;

namespace Application.Services.Cases.CreateRecognitionType
{
    public class CreateRecognitionTypeCommand : IRequest<Guid>
    {

        public string Code { get; set; }
        public string Libelle { get; set; }
        public string IconPath { get; set; }

        internal RecognitionType toEntity()
        {
            return new RecognitionType
            {
                Code = Code,
                Libelle = Libelle,
                IconPath = IconPath
            };
        }
    }
}
