using API.Requests;
using API.Requests.Function;
using Application.Services.Cases.DeleteDeparteùentAndFunctions;
using Application.Services.Cases.GetAllDepartment;
using Application.Services.Cases.GetDepartmentbyId;
using MediatR;
using Microsoft.AspNetCore.Mvc;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Threading.Tasks;


namespace API.Controllers
{
    [Route("api/Departement")]
    [ApiController]
    public class DepartementController : Controller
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
        public DepartementController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion

        #region Create Department
        ///<summary>
        ///Create Department
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> CreateDepartment([FromBody] CreateDepartmentRequest request)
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

        #region Get  Department by Id 
        /// <summary>
        /// Get Department by Id
        /// </summary>
        /// <param name="departmentId"></param>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<DepartmentRow>> GetDepartmentbyId(Guid departmentId)
        {
            var result = await _mediator.Send(new GetDepartmentbyIdQuery(departmentId));

            return Ok(result);
        }
        #endregion

        #region Get All Department 
        /// <summary>
        /// Get All Department 
        /// </summary> 
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<ICollection<DepartmentDetails>>> GetAllDepartment()
        {
            var result = await _mediator.Send(new GetAllDepartmentQuery());

            return Ok(result);
        }
        #endregion

        #region Create Departement and its Functions 
        /// <summary>
        /// 
        /// </summary>
        /// <remarks>
        /// [0] : Admin
        /// [1] : Manager
        /// [2] : Employee
        /// </remarks>
        /// <param name="request"></param>
        /// <returns></returns>
        [HttpPost("[action]")]
        public async Task<ActionResult<ICollection<DepartmentDetails>>> CreateDepartmentAndFunctions([FromBody] CreateDepartmentAndFunctionsRequest request)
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

        #region Update A department and its Functions 
        //
        /// <summary>
        /// 
        /// </summary>
        /// <remarks>
        /// [0] : Admin
        /// [1] : Manager
        /// [2] : Employee
        /// </remarks>
        /// <param name="request"></param>
        /// <returns></returns>
        [HttpPut("[action]")]
        public async Task<ActionResult<ICollection<DepartmentDetails>>> UpdateDepartmentAndFunctions([FromBody] UpdateDepartmentAndFunctions request)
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
        #region Delete Departement and its Functions 

        /// <summary>
        /// 
        /// <param name="Id"></param>
        /// <returns></returns>
        [HttpDelete("[action]")]
        public async Task<ActionResult<ICollection<DepartmentDetails>>> DeleteDepartmentAndFunctions([FromQuery] Guid Id)
        {
            // Validation des paramètres.
            if (Id == Guid.Empty)
            {
                return BadRequest("request ne peut pas être null.");
            }

            var result = await _mediator.Send(new DeleteDeparteùentAndFunctionsCommand(Id));
            return Ok(result);
        }
        #endregion


    }





}


