using Domain.Entities;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Text;
using System.Threading;
using System.Threading.Tasks;

namespace Queries.Inferface
{
    public interface ISkillReadRepository
    {
        Task<GetListSkillRow> GetSkillById(Guid SkillId, CancellationToken cancellationToken);
        Task<IEnumerable<GetListSkillRow>> GetAllSkills(CancellationToken cancelatioToken);
    }
}
