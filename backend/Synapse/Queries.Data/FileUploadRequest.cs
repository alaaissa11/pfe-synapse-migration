using Microsoft.AspNetCore.Http;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Data
{
    public class FileUploadRequest
    {
        /// <summary>
        /// the path of the file 
        /// Exp : /LOCAL/ICONES/, /LOCAL/USERS/
        /// </summary>
        public string Path { get; set; }
        /// <summary>
        /// 
        /// </summary>
        public string NewName { get; set; }

        /// <summary>
        /// The  file .
        /// </summary>
        public IFormFile? File { get; set; }
        public string FileName { get; set; }
        /// <summary>
        /// The  file .
        /// </summary>
        public byte[] FileData { get; set; }
    }
}
