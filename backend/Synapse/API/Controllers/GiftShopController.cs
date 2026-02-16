using API.Requests; 
using Application.Services.Cases.DeleteGift;
using Application.Services.Cases.DemandeGift;
using Application.Services.Cases.GetGiftById;
using Application.Services.Cases.GetListGift;
using Application.Services.Cases.GetListDemande;
using MediatR;
using Microsoft.AspNetCore.Mvc;
using Queries.Data;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading.Tasks;
using Application.Services.Cases.GererDemandeGift;
using Application.Services.Cases.GetListDemandeValiderByUser;
using Application.Services.Cases.GetListGiftFiltred;
using Microsoft.AspNetCore.Http;

namespace API.Controllers
{
    [Route("api/GiftShop")]
    [ApiController]
    public class GiftShopController : Controller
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
        public GiftShopController(IMediator mediator)
        {
            _mediator = mediator;
        }
        #endregion
        #region EndPoints
        #region Commands
        #region CreateGift 
        ///<summary>
        ///Create Gift 
        ///</summary>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<Guid>> CreateGiftShop([FromForm] CreateGiftRequest request)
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
        #region Update Gift
        ///<summary>
        ///Update Gift
        ///</summary>
        ///<param name="giftId"></param>
        ///<param name="request"></param>
        ///<return></return>
        [HttpPost("[action]")]
        public async Task<ActionResult<bool>> UpdateGift([FromForm] UpdateGiftRequest request)
        {
             
            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        #endregion
        #region Delete Gift
        /// <summary>
        ///  Delete Gift
        /// </summary>
        /// <param name="giftId"></param>
        /// <returns></returns>
        [HttpDelete("[action]")]
        public async Task<IActionResult> DeleteGift(Guid giftId)
        {
            var result = await _mediator.Send(new DeleteGiftCommand(giftId));

            return Ok(result);
        }
        #endregion
        #region Demande Gift 
        /// <summary>
        /// Demande Gift 
        /// </summary>
        /// <param name="userId"></param>
        /// <param name="giftId"></param>
        /// <param name="quantity"></param>
        /// <returns></returns>
        [HttpPost("[action]")]
        public async Task<ActionResult<bool>> DemandeGift(Guid userId,Guid giftId,string quantity)
        { 
            var result = await _mediator.Send(new DemandeGiftCommand(userId,giftId, quantity));
            return Ok(result);
        }
        #endregion
        #region Accept/Refus Demande Gift
        /// <summary>
        /// Gerer Demande Gift 
        /// </summary>
        /// <param name="demandeId"></param>
        /// <param name="codeStatus"></param>
        /// <returns></returns>
        [HttpPut("[action]")]
        public async Task<ActionResult<bool>> GererDemandeGift([FromBody] UpdateDemndeGiftRequest request )
        {
            var result = await _mediator.Send(request.ToCommand());
            return Ok(result);
        }
        #endregion
        #endregion
        #region Queries
        #region GetListGiftFiltred
        ///<summary>
        /// Get Gift By Id
        ///</summary>
        ///<param name="giftId"></param>
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<GiftRow>> GetListGiftFiltred()
        {
            var result = await _mediator.Send(new GetListGiftFiltredQuery());
            return Ok(result);
        }
        #endregion
        #region GetGiftById
        ///<summary>
        /// Get Gift By Id
        ///</summary>
        ///<param name="giftId"></param>
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<GiftRow>> GetGiftById([FromQuery] Guid giftId)
        {
            
                if (giftId == Guid.Empty)
                {
                    return BadRequest("giftId ne peut pas être null.");
                }
                var result = await _mediator.Send(new GetGiftByIdQuery(giftId));
                if (result == null)
                {
                    // Retourne un NotFound avec un message explicite si le cadeau n'est pas trouvé
                    return NotFound(new { Message = "Le cadeau avec l'ID spécifié n'existe pas." });
                }

            return Ok(result);
           
        }
        #endregion

        #region Get All Gift
        ///<summary>
        /// Get List Gift  
        ///</summary> 
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<GiftRow>> GetListGift()
        {
            
            var result = await _mediator.Send(new GetListGiftQuery());
            return Ok(result);
        }
        #endregion
        #region Get list Demande
        ///<summary>
        /// Get list Demande  
        ///</summary> 
        ///<returns></returns>
        [HttpGet("[action]")]
        public async Task<ActionResult<DemandeGiftRow>> GetListDemande()
        {

            var result = await _mediator.Send(new GetListDemandeQuery());
            return Ok(result);
        }
        [HttpGet("[action]")]
        public async Task<ActionResult<GiftHistorique>> GetListDemandeValiderByUserId([FromQuery] Guid UserId)
        {

            var result = await _mediator.Send(new GetListDemandeValiderByUserQuery(UserId));
            return Ok(result);
        }
        #endregion
        #endregion
        #endregion
    }
}
