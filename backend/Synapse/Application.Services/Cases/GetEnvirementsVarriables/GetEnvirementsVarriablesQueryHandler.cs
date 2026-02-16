using Application.Services.Helper;
using MediatR;
using Microsoft.Extensions.Configuration;
using Queries.Data;
using System.Collections.Generic;
using System.Threading;
using System.Threading.Tasks;

namespace Application.Services.Cases.GetEnvirementsVarriables
{
    public class GetEnvirementsVarriablesQueryHandler : IRequestHandler<GetEnvirementsVarriablesQuery, EnvirementVarriablesData>
    {
        private readonly IConfiguration _configuration;

        public GetEnvirementsVarriablesQueryHandler(IConfiguration configuration)
        {
            _configuration = configuration;
        }

        public async Task<EnvirementVarriablesData> Handle(GetEnvirementsVarriablesQuery request, CancellationToken cancellationToken)
        {
            EnvirementVarriablesData Result = new EnvirementVarriablesData();
            string organisationId = EnvirementVarriableHelper.GetOrganisationId();
            string minioURL = EnvirementVarriableHelper.GetMinioURL(_configuration);
            string domain = EnvirementVarriableHelper.GetDomain(_configuration);


            PathRow p1 = new PathRow { Name = "Icones Skills", path = EnvirementVarriableHelper.GetPath(_configuration, "IS") };
            PathRow p2 = new PathRow { Name = "Icones Metrics", path = EnvirementVarriableHelper.GetPath(_configuration, "IM") };
            PathRow p3 = new PathRow { Name = "Icones Recognition types", path = EnvirementVarriableHelper.GetPath(_configuration, "R") };
            PathRow p4 = new PathRow { Name = "Icones Gifts", path = EnvirementVarriableHelper.GetPath(_configuration, "G") };
            PathRow p5 = new PathRow { Name = "Users photo de profile", path = EnvirementVarriableHelper.GetPath(_configuration, "U") };
            List<PathRow> listPaths = new List<PathRow> { p1, p2 , p3 ,p4, p5};
            Result.Domain = domain;
            Result.GetMinioURL = minioURL;
            Result.ListPaths = listPaths;
            Result.GetOrganisationId = organisationId;

            //if (Entiy.ToUpper().Equals("IS")) { return path + "ICONES/SKILLS/"; }
            //if (Entiy.ToUpper().Equals("IM")) { return path + "ICONES/METRICS/"; }
            //if (Entiy.ToUpper().Equals("R")) { return path + "RECS/"; }
            //if (Entiy.ToUpper().Equals("G")) { return path + "GIFTS/"; }
            //if (Entiy.ToUpper().Equals("U")) { return path + "USERS/"; }
            return Result;
        }
    }
}
