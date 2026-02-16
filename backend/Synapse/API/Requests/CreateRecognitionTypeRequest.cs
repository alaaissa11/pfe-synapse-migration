using Application.Services.Cases.CreateRecognitionType;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class CreateRecognitionTypeRequest
    {
        public string Code { get; set; }
        public string Libelle { get; set; }
        public string IconPath { get; set; }
        internal CreateRecognitionTypeCommand ToCommand()
        {
            return new CreateRecognitionTypeCommand
            {
                Code = Code,
                Libelle = Libelle,
                IconPath=IconPath
            };
        }
    }
}
