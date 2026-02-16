using Microsoft.Extensions.Configuration;
using System;
using System.Collections.Generic;
using System.IO;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Application.Services.Helper
{
    public static class PropertyHelper
    {

        /// <summary>
        /// Return True is empty or equal to "string" 
        /// </summary>
        /// <param name="value"></param>
        /// <returns></returns>
        public static bool NullOrEmptyString(string value)
        {
            return string.IsNullOrEmpty(value) || value.Equals("string") ? true : false;
        }

        /// <summary>
        ///  [true]  if the value of the property is  null or equal to "00000000-0000-0000-0000-000000000000" 
        /// </summary>
        /// <param name="value"></param>
        /// <returns> bool </returns>
        public static bool NullOrEmptyGuid(Guid? property)
        {
            return property == null || property == Guid.Empty ? true : false;
        }

        public static string GetFileExtension(string base64String)
        {
            var data = base64String.Substring(0, 5);

            switch (data.ToUpper())
            {
                case "IVBOR":
                    return "png";
                case "/9J/4":
                    return "jpg";
                case "AAAAF":
                    return "mp4";
                case "JVBER":
                    return "pdf";
                case "AAABA":
                    return "ico";
                case "UMFYI":
                    return "rar";
                case "E1XYD":
                    return "rtf";
                case "U1PKC":
                    return "txt";
                case "MQOWM":
                case "77U/M":
                    return "srt";
                default:
                    return string.Empty;
            }
        }
        
  

        public static string FindPicture(string pictureName, IConfiguration _configuration)
        {
            if (pictureName != null)
            {
                string path = "";
                if (Environment.OSVersion.Platform == PlatformID.Unix)
                {
                    path = "/app/assets/";
                }
                else
                {
                    path = _configuration["PicturesPath"];
                }
                string[] files = Directory.GetFiles(path, pictureName, SearchOption.AllDirectories);
                byte[] myfileButes = System.IO.File.ReadAllBytes(files[0]);
                string fileData = Convert.ToBase64String(myfileButes, 0, myfileButes.Length);
                return fileData;
            }
            return "";
        }

    }
}
