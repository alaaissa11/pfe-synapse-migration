using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using Queries.Inferface;
using Queries.Services.Helpers;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetListIconesByType
{
    public class GetListIconesByTypeQueryHandler : IRequestHandler<GetListIconesByTypeQuery, List<IconModel>>
    {
        private readonly IIconeReadRepository _iconeReadRepository;
        private readonly IConnecteurService _connecteurService;
        private readonly IConfiguration _configuration;

        public GetListIconesByTypeQueryHandler(IIconeReadRepository iconeReadRepository, IConnecteurService connecteurService, IConfiguration configuration)
        {
            _iconeReadRepository = iconeReadRepository;
            _connecteurService = connecteurService;
            _configuration = configuration;
        }

        public async Task<List<IconModel>> Handle(GetListIconesByTypeQuery request, CancellationToken cancellationToken)
        {

            #region PATH 
            string path = EnvirementVarriableHelper.GetPath(_configuration, request.type);
            #endregion
            #region New PATH
            string path1 = "LOCAL/ICONESD/"+request.type.ToUpper();
            //string path1 = "/LOCAL/ICONES/METRICS/";
            #endregion

              List <ListObjects> fielsUrls = await _connecteurService.GetListlFile("/"+path1+"/");
            List<IconModel> list1 = new();

            foreach (var item in fielsUrls)
            {
                var typeFile= GetNameFile(item.Url)[(GetNameFile(item.Url).IndexOf(".") + 1)..(GetNameFile(item.Url).IndexOf("?"))];
                IconModel icone = new();
                icone.id = new Guid(GetNameFile(item.Url)[1..(GetNameFile(item.Url).IndexOf("."))]);
                icone.Type = request.type.ToUpper();
                icone.IconeName = GetNameFile(item.Url)[1..(GetNameFile(item.Url).IndexOf("."))] + "." + typeFile;
                icone.Name = path1 +"/"+ icone.IconeName;
                icone.FullPath =item.Url;
               
                list1.Add(icone);
            }
/*
            List<IconModel> list = await _iconeReadRepository.GetIconeByType(request.type, cancellationToken);
            foreach (IconModel item in list)
            {
                ListObjects obj = fielsUrls.Where(x => x.Id == item.id).FirstOrDefault();
                if (obj != null)
                {
                    item.Name = obj.FilePath;
                    item.FullPath = obj.Url;
                }

            }

            */

            return list1;
        }
        public string GetNameFile( string Url)
        {
            var name = Url.Substring(Url.LastIndexOf("/"));
            return name;
        }
    }
}
