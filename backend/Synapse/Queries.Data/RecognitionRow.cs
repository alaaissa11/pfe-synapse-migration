using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
   public class RecognitionRow
    {
        public Guid Id { get; set; }
        public Guid? Code { get; set; }
        public UserModelData User { get; set; }
        public int PointNumber { get; set; }
        public string Message { get; set; }
        public string DateCreation { get; set; }
        public UserModelData Sender { get; set; }
        public RecognitionTypeRow RecognitionType { get; set; }
        public List<string>  Files { get; set; }
        public int Like { get; set; }
        
        public List<RecognitionEventRow>   Comments { get; set; }
    }
    public class RecognitionFeedRow
    {
        public Guid Id { get; set; }
       
        public Guid? Code { get; set; }
        public int PointNumber { get; set; }
        public string Message { get; set; }
        public string DateCreation { get; set; }
        public UserRecognitionFeedRow Sender { get; set; }
        public List<UserRecognitionFeedRow> Recepiants { get; set; }
        public RecognitionTypeRow RecognitionType { get; set; }
        public List<string> UrlFiles { get; set; }
        public List<Guid> UserLikes { get; set; }
        public List<UserRecognitionFeedRow> UserLikesInfo { get; set; }
        public bool Visible { get; set; }
        public List<RecognitionEventRow> Comments { get; set; }
    }
    public class UserRecognitionFeedRow
    {
       

        public Guid UserId { get; set; }
        public string Function { get; set; }
        public string Nom { get; set; }
        public string Prenom { get; set; }
        public string UrlPhotoProfile { get; set; }

      
    }
    
}
