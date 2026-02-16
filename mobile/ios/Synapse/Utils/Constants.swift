//
//  Constants.swift
//  Sing Pay
//
//  Created by Mohamed Sadok  Krichen on 25/2/2022.
//

import UIKit

let Application = UIApplication.shared.delegate as! AppDelegate
var AppName: String {return Bundle.main.infoDictionary!["CFBundleName"] as! String}
var AppDisplayName: String {return Bundle.main.infoDictionary!["CFBundleDisplayName"] as! String}
var AppVersion: String {return Bundle.main.infoDictionary!["CFBundleShortVersionString"] as! String}
var buildVersion: String {return Bundle.main.infoDictionary!["CFBundleVersion"] as! String}

struct KeyChainConstants {
    static  let auth0: String = "Auth0"
    static  let accessToken: String = "accesstoken"
    static  let idToken: String = "idtoken"
    static  let expiresIn: String = "expiresIn"
    static  let refreshToken: String = "refreshToken"
    static  let tokenType: String = "tokentype"
    static  let userInfo: String = "userInfo"
    static  let touchId: String = "touchId"
    static  let touchIdTrue: String = "true"
    static  let notificationActive: String = "notificationActive"
    static  let firstTimeLaunchOccurred: String = "firstTimeLaunchOccurred"
    static  let connectedDate: String = "connectedDate"
}

struct APIURL {
    static let loginURL = "api/User/LoginUser"
    static let forgotPwdURL = "api/User/ForgetPassword"
    static let updateUser = "api/User/UpdateUser"
    static let topGenerous = "api/Recognition/GetTopGenerous"
    static let topAppreciated = "api/Recognition/GetTopAppreciated"
    static let getFunctionById = "api/Function/GetFunctionById"
    static let userPoints = "api/Recognition/GetPointByUserId"
    static let getListGift = "api/GiftShop/GetListGiftFiltred"
    static let getNotification = "api/User/GetListNotificationByUserId"
    static let getHistoryPoints = "api/Recognition/GetHistoricPoint"
    static let getHistoryGifts = "api/GiftShop/GetListDemandeValiderByUserId"
    static let DemandeGift = "api/GiftShop/DemandeGift"
    static let getTeam = "api/User/GetListCollabByUserId"
    static let getAllSkill = "api/Skill/GetAllSkill"
    static let setGoal = "api/Param/AddObjectif"
    static let getAllReconnaissaance = "api/Recognition/GetRecognitionFeed"
    static let getGoalsByCollab = "api/Param/GetObjectifByIdCollab"
    static let addComment = "api/Recognition/AddCommentOrLikRecognition"
    static let updateTasks = "api/Param/UpdateStatutTask"
    static let updateGoal = "api/Param/UpdateStatutObjectif"
    static let getListBadges = "api/Param/GetListBadges"
    static let getGoalsByManager = "api/Param/GetObjectifByIdManager"
    static let resetPwd = "api/User/ResetPassword"
    static let reseatGivebalePoint = "api/Param/ReseatGivebalePoint"
    static let addFCMToken = "api/Auth/AddFcmToken"
    static let updateStatutUser = "api/User/UpdateStatutUser"
    static let getUserByID = "api/User/GetUserUserById"
    static let addObjectifComment = "api/Param/AddObjectifComment"
    static let getObjectifById = "api/Param/GetObjectifById"
    static let getAllUsers = "api/User/GetAllUsers"
    static let getRecentlyRecognized = "api/Recognition/GetListRecentlyRecognized"
    static let getAllRecognitionType = "api/Param/GetAllRecognitionType"
    static let addRecognition = "api/Recognition/AddRecognition"
}

struct Cells {
    // managerGoals cells
    static let sectionManagerGoalsTableViewCell = "SectionManagerGoalsTableViewCell"
    static let teamTableViewCell = "TeamTableViewCell"
    static let filtrageButonsTableViewCell = "FiltrageButonsTableViewCell"
    static let listeGoalsTeamTableViewCell = "ListeGoalsTeamTableViewCell"
    static let secondFiltrageTableViewCell = "SecondFiltrageTableViewCell"
    static let goalTeamTableViewCell = "GoalTeamTableViewCell"
    
    //editProfil cells
    static let editProfilSectionTableViewCell = "EditProfilSectionTableViewCell"
    static let editPhotoTableViewCell = "EditPhotoTableViewCell"
    static let editProfilTextFieldTableViewCell = "EditProfilTextFieldTableViewCell"
    static let editBioTableViewCell = "EditBioTableViewCell"
    static let editPtofilButtonTableViewCell = "EditPtofilButtonTableViewCell"
    
    //Goals cells
    static let goalsTableViewCell = "GoalsTableViewCell"
    
    //DetailsGoal cells
    static let sectionDetailsGoalTableViewCell = "SectionDetailsGoalTableViewCell"
    static let titleDetailsGoalTableViewCell = "TitleDetailsGoalTableViewCell"
    static let managerTableViewCell = "ManagerTableViewCell"
    static let taskTableViewCell = "TaskTableViewCell"
    static let saveBtnTableViewCell = "SaveBtnTableViewCell"
    static let commentDetailsGoalTableViewCell = "CommentDetailsGoalTableViewCell"
    static let badgeDetailsGoalTableViewCell = "BadgeDetailsGoalTableViewCell"
    static let descriptionGoalTableViewCell = "DescriptionGoalTableViewCell"
    
    //DetailsGoalManager cells
    static let statutTaskTableViewCell  = "StatutTaskTableViewCell"
    static let sectionHomeTableViewCell = "SectionHomeTableViewCell"
    static let notificationTableViewCell = "NotificationTableViewCell"
    static let noDataTableViewCell = "NoDataTableViewCell"
    
    // Notification cells
    static let challengeNotifTableViewCell = "ChallengeNotifTableViewCell"
    
    //company cells
    static let companyTableViewCell = "CompanyTableViewCell"
    
    //More cells
    static let moreTableViewCell = "MoreTableViewCell"
    
    //Comment cells
    static let commentTableViewCell = "CommentTableViewCell"
    
    //SetGoal cells
    static let dueDateTableViewCell = "DueDateTableViewCell"
    static let skillTableViewCell = "SkillTableViewCell"
    static let badgeSwitcherTableViewCell = "BadgeSwitcherTableViewCell"
    static let adedNoteTableViewCell = "AdedNoteTableViewCell"
    static let titleSetGoalTableViewCell = "titleSetGoalTableViewCell"
    static let detaisSkillTableViewCell = "DetaisSkillTableViewCell"
    static let skillTasksTableViewCell = "SkillTasksTableViewCell"
    static let pointsTotalTableViewCell = "PointsTotalTableViewCell"
    static let skillCollectionViewCell = "SkillCollectionViewCell"
    static let addTasksTableViewCell = "AddTasksTableViewCell"
    
    //PhotoRecognition cells
    static let photoTableViewCell = "PhotoTableViewCell"
    
    //LikeRecognition cells
    static let likeRecognitionTableViewCell = "LikeRecognitionTableViewCell"
    
    //ListOthers-module cells
    static let othersTableViewCell = "OthersTableViewCell"
}

struct Images {
    // Notification images
    static let reconnaissance1 = UIImage(named: "reconnaissance-1")
    static let challenge = UIImage(named: "challenge")
    static let heart = UIImage(named: "heart")
    static let chatBubble  = UIImage(named: "chat-bubble")
    static let greenGift = UIImage(named: "GreenGift")

    //more images
    static let goal = UIImage(named: "goal")
    static let gift = UIImage(named: "Gift")
    static let settings = UIImage(named:"settings")
    
    //company images
    static let bleuCompany = UIImage(named: "bleuCompany")
    static let greenCompany = UIImage(named: "greenCompany")
    
    //comment images
    static let commentChatBubble = UIImage(named: "Icon material-chat-bubble")
    
    static let defaultUser = UIImage(named: "defaultUser")
}


let Error_title = "Oups !"
let Error_empty_msg = "Un ou plusieurs champs manquants, merci de saisir toutes les informations nécessaires."
let Error_amount_missing = "Merci de saisir le montant à envoyer"
