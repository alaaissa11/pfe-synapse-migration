using API.Requests;
using Application.Services.Cases.AddSkill;
using Application.Services.Cases.DeleteSkill;
using Application.Services.Cases.GetAllSkills;
using Application.Services.Cases.GetlistSkill;
using Application.Services.Cases.UpdateSkills;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;

namespace API.Controllers
{
    [Route("api/Skill")]
    [ApiController]
    public class SkillController : Controller
    {
        #region Varriables
        /// <summary>
        /// The mediator
        /// </summary>
        private readonly IMediator _mediator;
        #endregion
        #region Constructeur
        /// <summary>
        /// 
        /// </summary>
        /// <param name="mediator"></param>
        public SkillController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion
        #region EndPoints

        /// <summary>
        /// Get List skills
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetSkillById(Guid Id)
        {
            var result = await _mediator.Send(new GetListSkillCommand(Id));

            return Ok(result);
        }
        /// <summary>
        /// add skill
        /// </summary>
        /// <returns></returns>
        [HttpPost("[action]")]
        [Consumes("multipart/form-data")]
        public async Task<IActionResult> AddSkill([FromForm] AddSkillCommand cmd)
        {
            var result = await _mediator.Send(cmd);

            return Ok(result);
        }
        /// <summary>
        /// add skill
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetAllSkill()
        {
            var result = await _mediator.Send(new GetAllSkillsQuery());

            return Ok(result);
        }
        /// <summary>
        /// add skill
        /// </summary>
        /// <returns></returns>
        [HttpDelete("[action]")]
        public async Task<IActionResult> DeleteSkill(Guid Id)
        {
            var result = await _mediator.Send(new DeleteSkillCommand(Id));

            return Ok(result);
        }
        /// <summary>
        /// add skill
        /// </summary>
        /// <returns></returns>
        [HttpPut("[action]")]
        public async Task<IActionResult> UpdateSkill(UpdateSkillCommand cmd)
        {
            var result = await _mediator.Send(cmd);

            return Ok(result);
        }

        #endregion
    }
}
