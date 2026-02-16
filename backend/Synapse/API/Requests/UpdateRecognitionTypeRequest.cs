using Application.Services.Cases.UpdateRecognitionType;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Requests
{
    public class UpdateRecognitionTypeRequest
    { 
        public string Code { get; set; }
        public string Libelle { get; set; }
        public string IconPath { get; set; }
        internal UpdateRecognitionTypeCommand ToCommand(Guid id)
        {
            return new UpdateRecognitionTypeCommand(id, Code, Libelle,IconPath);
        }
    }
}
