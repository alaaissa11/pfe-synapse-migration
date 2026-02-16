//
//  StringsLinker.swift
//  Synapse
//
//  Created by macbook on 21/7/2022.
//

import Foundation


struct StringsLinker {
    struct GeneralButton {
        static let loginButton = "sign_in_button".localized
        static let saveButton = "save_button".localized
        static let cancelButton = "cancel_button".localized
        static let yesButton = "yes_button".localized
        static let noButton = "no_button".localized
        static let seeAllButton = "seeAllButton".localized
        static let backButton = "back_button".localized
        static let ConfirmButton = "confirm_button".localized
        static let ContinueButton = "continue_button".localized
        static let okButton = "OK"
    }
    struct GeneralTextField {
        static let passwordField = "textField_password".localized
    }
    struct errorMessage {
        static let emailError = "error_message_email".localized
        static let passwordError = "error_message_password".localized
        static let missingFieldsError = "error_message_missing_fields".localized
        static let missingSelectedCompany = "error_message_select".localized        
    }
    struct GeneralLabel {
        static let logInAccount = "Log_in_to_your_account_label".localized
        static let recoverPwdTitle = "forget_password_title".localized
        
    }
    struct FilterLabel {
        static let thisWeek = "filter_this_week".localized
        static let thisMonth = "filter_this_month".localized
        static let lastMonth = "filter_last_month".localized
        static let last3Months = "filter_last3_months".localized
    }
    struct LoginView {
        static let loginTitle = "sign_in_title".localized
        static let loginSousTitle = "sign_in_sous_title".localized
        static let forgetPwd = "forget_password_label".localized
        static let loginError = "error_message_error_sign_in".localized
        static let convertingToJsonError = "error_converting_to_json".localized
        static let somethingWentWrongError = "something_went_wrong".localized
    }
    struct RecoverPwdView {
        static let recoverPwdSousTitle = "forget_password_sous_title".localized
        static let recoverPwdButton = "forget_password_button".localized
        static let recoverPwdError = "forget_password_error".localized
        static let recoverPwdMissingError = "error_message_missing_field_email".localized
    }
    struct VerificationCodeView {
        static let verifCodeSousTitle = "verification_code_sous—title".localized
        static let verifCodeButton = "verification_code_button".localized
        static let verifCodeTextField = "verification_code_text_field".localized
        static let verifCodeError = "verification_code_error".localized
        static let missingCodeFieldError = "error_message_missing_code".localized
        static let missingCodeError = "error_message_code".localized
    }
    struct NewPasswordView {
        static let newPwdTitle = "new_password_title".localized
        static let newPwdSousTitle = "new_password_sous_title".localized
        static let textFieldConfirmPwd = "textField_confirm_password".localized
        static let matchingPwd = "new_password_title".localized
        static let pwdError = "new_password_error_message_matching".localized
        
    }
    struct PopUpLoginView {
        static let popUpLoginTitle = "sign_in_title".localized
        static let errorAlertTitle = "Oups!"
    }
    struct HomeView {
        static let homeWelcome = "home_welcome".localized
        static let homeCardHave = "home_card_have".localized
        static let homeCardGive = "home_card_give".localized
        static let homeRecognition = "home_recognition".localized
        static let homeObjectives = "home_objectives".localized
        static let homeNoObjectives = "home_no_objectives".localized
        static let homeNoNotif = "home_no_notification".localized
        static let homeDetailsBtn = "home_details_btn".localized
        static let homeAddRecognition = "home_addRecognition_btn".localized
        static let homeSetGoalBtn = "home_setGoal_btn".localized
    }
    struct TabBarView {
        static let tabHome = "tab_home".localized
        static let tabRecognition = "tab_Recognition".localized
        static let tabMore = "tab_More".localized
        static let tabLeaderBoard = "tab_LeadBoard".localized
    }
    
    struct LeaderBoardView {
        static let generous = "leaderBoard_Generous".localized
        static let appreciated = "LeaderBoard_appreciated".localized
    }
    struct MoreView {
        static let settings = "more_settings".localized
        static let giftShop = "more_giftShop".localized
        static let devPers = "more_DevPer".localized
        static let logout = "more_log_out".localized
        static let logoutMessage = "log_out_message".localized
        
    }
    struct GiftshopView {
        static let unites = "giftshop_units".localized
        static let giftShopBtn = "giftshop_button".localized
        static let days = "giftshop_days".localized
        static let giftshopTitle = "giftshop_title".localized
        static let GiftMessage = "giftshop_message".localized
    }
    struct SettingsView {
        static let settingsLabel = "settings_label".localized
        static let hour = "settings_hour".localized
        static let hours = "settings_hours".localized
        static let until = "settings_until".localized
        static let popupTitle = "settings_Title".localized
    }
    struct ProfilView {
        static let profilGive = "profil_pts_give".localized
        static let profilSpend = "profil_pts_spend".localized
        static let profilBtn = "profil_btn".localized
        static let profilTitle = "profil_Title".localized
        
        
    }
    struct EditProfilView {
        static let editProfilFullName = "Editprofil_fullName".localized
        static let editProfilFirstName = "Editprofil_firstName".localized
        static let editProfilLastName = "Editprofil_LastName".localized
        static let editProfilFunction = "Editprofil_function".localized
        static let editProfilErrorFirstName = "Editprofil_error_firstName".localized
        static let editProfilErrorLastName = "Editprofil_error_lastName".localized
        static let editProfilToast = "Editprofil_success_toast".localized
        static let editProfilTitle = "editProfil_Title".localized
        static let camera = "camera".localized
        static let gallerie = "gallerie".localized
    }
    struct NotificationView {
        static let notificationRecognition = "notification_recognition".localized
        static let notificationGift = "notification_gift".localized
        static let notificationLike = "notification_like".localized
        static let notificationComment = "notification_comment".localized
        static let notificationChallenges = "notification_challenges".localized
    }
    
    struct RecognitionView {
        static let recognitionTitle = "recognition_Title".localized
        static let recognitionSousTitle = "recognition_Sous_Title".localized
        static let recognitionReceived = "recognition_Received".localized
        static let recognitionPointsFor = "recognition_points_for".localized
        static let recognitionComments = "recognition_Comments".localized
        static let recognitionComment = "recognition_Comment".localized
        static let recognitionLikes = "recognition_Likes".localized
        static let recognitionLike = "recognition_Like".localized
        static let recognitionAnd = "recognition_and".localized
        static let recognitionOthers = "recognition_others".localized
        static let recognitionOther = "recognition_other".localized
        static let recognitionFrom = "recognition_from".localized
        static let recognitionPreview = "recognition_preview".localized
        static let recognitionAddComment = "recognition_addComment".localized
    }
    struct AddRecognitionView {
        static let addRecognitionTitle = "addRecognition_Recognize_peer".localized
        static let addRecognitionType = "addRecognition_type".localized
        static let addRecognitionPoints = "addRecognition_points".localized
        static let addRecognitionPointsLeft = "addRecognition_pointsLeft".localized
        static let addRecognitionUpload = "addRecognition_upload".localized
        static let addRecognitionUploadBtn = "addRecognition_upload_btn".localized
        static let addRecognitionComment = "addRecognition_comment".localized
        static let addRecognitionAddComment = "addRecognition_Add_comment".localized
        static let addRecognitionVisibility = "addRecognition_visibilty".localized
        static let addRecognitionRecent = "addRecognition_Recent".localized
        static let addRecognitionReset = "addRecognition_reset".localized
        static let addRecognitionChoosePeer = "addRecognition_Choose_peer".localized
        static let addRecognitionPreviewShowLabel = "addRecognition_show_preview".localized
        static let addRecognitionPreview = "addRecognition_dont_show_preview".localized
        static let addRecognitionNotVisible = "addRecognition_not_visible".localized
        static let addRecognitionVisible = "addRecognition_visible".localized
        static let addRecognitionToast = "addRecognition_toast".localized
        static let addRecognitionErrorPoint = "addRecognition_error_point".localized
        static let addRecognitionErrorSolde = "addRecognition_error_solde_point".localized
        static let addRecognitionErrorPeer = "addRecognition_error_peer".localized
        static let addRecognitionErrorType = "addRecognition_error_type".localized
        static let addRecognitionError = "addRecognition_error".localized
        
    }
    
    struct HistoryView {
        static let historyTitle = "history_Title".localized
        static let historyGifts = "history_Gifts".localized
        static let historyPeriod = "history_Period".localized
        static let historyReceivedPointsTitle = "history_receivedPoints".localized
        static let historySentPointsTitle = "history_sentPoints".localized
        static let historyMessageReceived = "history_received_message".localized
        static let historyMessageSent = "history_sent_message".localized
        static let historyGiftTitle = "history_gift_title".localized
        static let historyGiftMessage = "history_gift_message".localized
        static let historyAllType = "history_all_type".localized
        static let historySentType = "history_sent_type".localized
        static let historyReceivedType = "history_received_type".localized
    }
    
    struct GoalsView {
        static let goalsTitle = "goals_Title".localized
        static let goalsMyTeam = "goals_myTeam".localized
        static let goalsMyGoals = "goals_myGoals".localized
        static let goalsInProgress = "goals_inProgress".localized
        static let goalsDone = "goals_done".localized
        static let goalsAll = "goals_all".localized
        static let goalsBy = "goals_by".localized
    }
    struct DetailsGoals{
        static let detailsGoalsManager = "details_goals_manager".localized
        static let detailsGoalsNote = "details_goals_note".localized
        static let detailsGoalsTasks = "details_goals_tasks".localized
        static let detailsGoalsComment = "details_goals_comment".localized
        static let detailsGoalsAddComent = "details_goals_add_comment".localized
        static let detailsGoalsSubmitBtn = "details_goals_submit_btn".localized
        static let detailsGoalsDoneBtn = "details_goals_done_btn".localized
        static let detailsGoalsCompleteBtn = "details_goals_complete_btn".localized
        static let detailsGoalsCollab = "details_goals_collab".localized
        static let detailsGoalsEndBtn = "details_goals_endObj_btn".localized
        static let detailsGoalsPopUp = "details_goals_popup".localized
        static let detailsGoalsPopUpQuestion = "details_goals_popup_question".localized
        static let detailsGoalsToastTask = "details_goals_Toast_task".localized
        static let detailsGoalsToastGoal = "details_goals_Toast_Goal".localized
        static let noNote = "no_note".localized
        static let points = "points".localized
        static let date = "date".localized
        static let description = "description".localized
        static let bagde = "badge".localized
        static let comments = "recognition_Comments".localized
        static let noComments = "no_comments".localized
    }
    
    struct SetGoal{
        static let setGoalSelectCollab = "set_goal_select_collab".localized
        static let setGoalSearch = "set_goal_search".localized
        static let setGoalNameGoal = "set_goal_Name_Goal".localized
        static let setGoalSkill = "set_goal_skill".localized
        static let setGoalDate = "set_goal_date_title".localized
        static let setGoalAddDate = "set_goal_add_date".localized
        static let setGoalNote = "set_goal_note".localized
        static let setGoalErrorName = "set_goal_error_name".localized
        static let setGoalToast = "set_goal_toast".localized
        static let setGoalErrorCollab = "set_goal_error_collab".localized
        static let setGoalErrorTask = "set_goal_error_task".localized
        static let setGoalErrorDate = "set_goal_error_date".localized
        static let setGoalAddNote = "set_goal_addNote".localized
        static let setGoalTitle = "set_goal_title".localized
    }
    
    struct CompanyView{
        static let companyTitle = "company_title".localized
        static let companySousTitle = "company_sous_title".localized
        static let companyBtn = "company_btn".localized
        
    }
    struct OnboardingView{
        static let nextBtn = "next_btn".localized
        static let SkipBtn = "skip_btn".localized
        static let StartedBtn = "started_btn".localized
        static let onboardingRecognition = "onboarding_Recognition".localized
        static let onboardingTitle1 = "onboarding_title1".localized
        
        static let onboardingdescription1 = "onboarding_sous_title1".localized
        static let onboardingdescription2 = "onboarding_sous_title1_2".localized
        static let onboardingdescription3 = "onboarding_sous_title1_3".localized
        static let onboardingdescription4 = "onboarding_sous_title1_4".localized
        static let onboardingdescription5 = "onboarding_sous_title1_5".localized
        static let onboardingdescription6 = "onboarding_sous_title1_6".localized
        static let onboardingdescription7 = "onboarding_sous_title1_7".localized
        static let onboardingdescription8 = "onboarding_sous_title1_8".localized
        
        static let onboardingTitle21 = "onboarding_title21".localized
        static let onboardingTitle22 = "onboarding_title22".localized
        
        static let onboardingdescription21 = "onboarding_sous_title2_1".localized
        static let onboardingdescription22 = "onboarding_sous_title2_2".localized
        static let onboardingdescription23 = "onboarding_sous_title2_3".localized
        static let onboardingdescription24 = "onboarding_sous_title2_4".localized
        static let onboardingdescription25 = "onboarding_sous_title2_5".localized
        static let onboardingdescription26 = "onboarding_sous_title2_6".localized
        
        
        static let onboardingTitle3 = "onboarding_title3".localized
        
        
        static let onboardingdescription31 = "onboarding_sous_title3_1".localized
        static let onboardingdescription32 = "onboarding_sous_title3_2".localized
        static let onboardingdescription33 = "onboarding_sous_title3_3".localized
        static let onboardingdescription34 = "onboarding_sous_title3_4".localized
        static let onboardingdescription35 = "onboarding_sous_title3_5".localized
        static let onboardingdescription36 = "onboarding_sous_title3_6".localized
        static let onboardingdescription37 = "onboarding_sous_title3_7".localized
    }
    
    struct DetailsGoalManagerView {
        static let endGoal = "end_goal".localized
        static let optComment = "comment_optionnal".localized
    }
    
}

