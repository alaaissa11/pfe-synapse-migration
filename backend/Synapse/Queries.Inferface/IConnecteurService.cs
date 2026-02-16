using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface IConnecteurService
    {
        Task<bool> UploadFile(FileUploadRequest request);
        Task<string> GetUrlFile(string fileName);
        Task<List<ListObjects>> GetListlFile(string path);
        Task<bool> RemoveFile(string path);
    }
}
