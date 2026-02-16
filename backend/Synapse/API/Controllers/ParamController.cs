using API.Requests;
using Application.Services.Cases.AddIcone;
using Application.Services.Cases.DeleteRecognitionType;
using Application.Services.Cases.GetAllDepartment;
using Application.Services.Cases.GetAllRecognitionType;
using Application.Services.Cases.GetDepartmentbyId;
using Application.Services.Cases.GetGivebalePoint;
using Application.Services.Cases.GetListIconesByType;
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
    [Route("api/Param")]
    [ApiController]
    public class ParamController : Controller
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
        public ParamController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion


        #region EndPoints
        #region Commands

        #region CreateRecognitionType
        ///<summary>
        ///Create Recognition Type
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> CreateRecognitionType([FromBody] CreateRecognitionTypeRequest request)
        {
            // Validation des paramètres.
            if (request == null)
            {
                return BadRequest("CreateRecognitionTypeRequest ne peut pas être null.");
            }

            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        #endregion
        #region UpdateRecognitionType
        /// <summary>
        /// Updates the Recognition Type.
        /// </summary>
        /// <param name="id">The identifier.</param>
        /// <param name="request">The request.</param>
        /// <returns>IActionResult.</returns>
        [HttpPost("[action]")]
        [ProducesResponseType(StatusCodes.Status200OK)]
        public async Task<ActionResult<bool>> UpdateRecognitionType([FromQuery] Guid id, [FromBody] UpdateRecognitionTypeRequest request)
        {
            // Validation des paramètres.
            if (id == Guid.Empty)
            {
                return BadRequest("The recognition type id is mandatory");
            }
            if (request == null)
            {
                return BadRequest("The request's body is not correctly formatted");
            }

            bool result = await _mediator.Send(request.ToCommand(id));
            return Ok(result);
        }


        #endregion
        #region DeleteRecognitionType
        ///<summary>
        ///Delete Recognition Type
        ///</summary> 
        ///<param name="recognitionType"></param>
        ///<return></return>
        [HttpDelete("[action]")]
        public async Task<ActionResult<bool>> DeleteRecognitionType(Guid recognitionTypeId)
        {
            // Validation des paramètres.
            if (recognitionTypeId == Guid.Empty) { return BadRequest("recognitionTypeId ne peut pas être null."); }
            var result = await _mediator.Send(new DeleteRecognitionTypeCommand(recognitionTypeId));
            return Ok(result);
        }
        #endregion
        #region Reseat GivebalePoint
        ///<summary>
        ///Reseat GivebalePoint
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> ReseatGivebalePoint([FromBody] ReseatGivebalePointRequest request)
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
        #region Create GivebalePoint
        ///<summary>
        ///Create GivebalePoint
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> CreateGivebalePoint([FromBody] CreateGivebalePointRequest request)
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
        #region Update GivebalePoint
        ///<summary>
        ///Update GivebalePoint
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> UpdateGivebalePoint([FromBody] UpdateGivebalePointRequest request)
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
        #region Queries

        #region GetRecognitionTypeById
        ///<summary>
        ///Get Recognition Type by Id
        ///</summary>
        ///<param name="recognitionTypeId"></param>
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<RecognitionTypeRow>> GetRecognitionTypeById([FromQuery] Guid recognitionTypeId)
        {
            if (recognitionTypeId == Guid.Empty)
            {
                return BadRequest("recognitionTypeId ne peut pas être null.");
            }
            var result = await _mediator.Send(new GetRecognitionTypeByIdQuery(recognitionTypeId));
            return Ok(result);
        }
        #endregion
        #region ListRecognitionType 
        /// <summary>
        /// Get All recognition type
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<IEnumerable<RecognitionTypeRow>>> GetAllRecognitionType()
        {
            var result = await _mediator.Send(new GetAllRecognitionTypeQuery());

            return Ok(result);
        }
        #endregion

        #region Get GivebalePoint 
        /// <summary>
        /// Get GivebalePoint
        /// </summary>
        /// <returns></returns>
        [HttpGet("[action]")]
        public async Task<IActionResult> GetGivebalePoint()
        {
            var result = await _mediator.Send(new GetGivebalePointQuery());

            return Ok(result);
        }
        #endregion




        //#region Get  Department by Id 
        ///// <summary>
        ///// Get Department by Id
        ///// </summary>
        ///// <param name="departmentId"></param>
        ///// <returns></returns>
        //[HttpGet("[action]")]
        //public async Task<IActionResult> GetDepartmentbyId(Guid departmentId)
        //{
        //    var result = await _mediator.Send(new GetDepartmentbyIdQuery(departmentId));

        //    return Ok(result);
        //}
        //#endregion
        //#region Get All Department 
        ///// <summary>
        ///// Get All Department 
        ///// </summary> 
        ///// <returns></returns>
        [HttpPost("[action]")]
        public async Task<IActionResult> AddIcone([FromForm] AddIconeRequest request)
        {
            var result = await _mediator.Send(request.ToCommand());

            return Ok(result);
        }
        /// <summary>
        /// Upload File to Storage Provider with metadata parameters
        /// </summary>
        /// <remarks>
        ///  0 - UNKNOWN    Pour les fichiers non identifiés
        ///  1 - Conducteur pour les fichiers C1B 
        ///  2 - Vehicule   pour les fichiers V1B 
        ///  3 - Incorrect  Pour les fichiers presentants des erreur dans la phase d'intégration
        ///  4 - Legaux     Pour les fichiers  legaux dans le cas des envoies des driver 
        ///  5 - Fichiers   Pour les Factures
        ///  6 - Commande,  Pour les commandes 
        ///  7 - BLivraison, Bon de Livraison 
        ///  8 - PLivraison, Preuve de Livraison
        ///  9 - Permis,     Permis
        /// 10 - DocAnnexe  Document Annexe
        /// </remarks>
        /// <param name="type"></param>
        /// <returns></returns>
        [HttpGet("[action]")]

        public async Task<IActionResult> GetIconeByType([FromQuery] string type)
        {
            var result = await _mediator.Send(new GetListIconesByTypeQuery(type));

            return Ok(result);
        }
        //#endregion
        #endregion
        #endregion


    }





}
 

