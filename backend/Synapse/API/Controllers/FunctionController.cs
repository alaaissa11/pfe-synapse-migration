using API.Requests;
using API.Requests.Function;
using Application.Services.Cases.CreateFunction;
using Application.Services.Cases.DeleteFunction;
using Application.Services.Cases.DeleteRecognitionType;
using Application.Services.Cases.GetAllDepartment;
using Application.Services.Cases.GetAllRecognitionType;
using Application.Services.Cases.GetDepartmentbyId;
using Application.Services.Cases.GetFunctionById;
using Application.Services.Cases.GetGivebalePoint;
using Application.Services.Cases.GetRecognitionTypeById;
using MediatR;
using Microsoft.AspNetCore.Http;
using Microsoft.AspNetCore.Mvc;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;


namespace API.Controllers
{
    [Route("api/Function")]
    [ApiController]
    public class FunctionController : Controller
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
        public FunctionController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion

        #region EndPoints

        #region Commands
        #region Create Function
        ///<summary>
        ///Create Department
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> CreateFunction([FromBody] AddFunctionRequest request)
        {
            // Validation des paramètres.
            if (request == null)
            {
                return BadRequest("request ne peut pas être null.");
            }

            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        #endregion
        #endregion

        #region Querries
      
        ///<summary>
        ///Create Department
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpGet("[action]")]
        public async Task<ActionResult<FunctionData>> GetFunctionById([FromQuery] Guid Id)
        {
            // Validation des paramètres.
            if (Application.Services.Helper.PropertyHelper.NullOrEmptyGuid(Id ))
            {
                return BadRequest("ID --- ne peut pas être null.");
            }

            var result = await _mediator.Send(new GetFunctionByIdQuery(Id));
            return Ok(result);
        }
        #endregion



        #region Delete Function 

        /// <summary>
        /// 
        /// <param name="Id"></param>
        /// <returns></returns>
        [HttpDelete("[action]")]
        public async Task<ActionResult<ICollection<DepartmentDetails>>> DeleteFunction([FromQuery] Guid Id)
        {
            // Validation des paramètres.
            if (Id == Guid.Empty)
            {
                return BadRequest("request ne peut pas être null.");
            }

            var result = await _mediator.Send(new DeleteFunctionCommand(Id));
            return Ok(result);
        }
        #endregion

        #endregion


    }





}
 

