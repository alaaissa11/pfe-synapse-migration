using System;

namespace Queries.Data
{
    public class RecognitionEventRow
    {

        public string Code { get; set; }
        public string Libelle { get; set; }
        public string Comment { get; set; }
        public DateTimeOffset Date { get; set; }
        public Guid WriterId { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string PictureUrl { get; set; }
    }
}
