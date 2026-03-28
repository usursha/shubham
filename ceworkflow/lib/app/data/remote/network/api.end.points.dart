class ApiEndPoints {
  // final String sslCertificatePathNew = "assets/certificate/ssl_hitachipayments_com_2024.pem";
  final String sslCertificatePathProd = "assets/certificate/certificate.pem";
  final String sampattiSslCertificatePathProd =
      "assets/certificate/sampatti_certificate.pem";
  final String sslCertificatePathDev = "assets/certificate/certificate_dev.pem";

  final String LOGIN_PROD_URL = '/sampatti/get-token';
  final String CREATE_USER_URL = "/createUser";
  final String Home_screen_URL = "/dashboard/details";
  final String All_Machines_URL = "/task/ce-machine-up-down-count";
  final String Update_Work_Mode_URL = "/ticket/update-work-mode";
  final String Task_Summery_Filter_URL = "/ticket/filters";
  final String Travel_Status_URL = "/ticket/travel/message";
  final String Check_Ticket_Closure_URL = "/ticket/check-closure";
  final String Global_Travel_Status_URL = "/ticket/travel/status";
  final String Update_ticket_Down_Call_URL = "/ticket/getTicketDetailsByNumber";
  final String Update_ticket_Cash_Indent_URL = "/dashboard/atmIndentDetails";
  final String Update_ticket_ATM_History_Down_Call_URL =
      "/atm/nticketAtmHistory";
  final String Update_ticket_Remark_Owner_URL = "/owner/list";
  final String Logout_URL = "/oauth/logout";
  final String Update_ticket_Remark_Broad_Category_URL =
      "/owner/broad-category";
  final String Update_ticket_Remark_customer_URL = "/customer/remark/list";
  final String Update_Ticket_Hpy_Matrix_URL = "/matrix/hpyMatrix/list";
  final String Update_Ticket_Vendor_Matrix_URL = "/matrix/vendorMatrix/list";
  final String Update_ticket_Vendor_Matrix_Knowlarity_Call_URL =
      "/matrix/call-vendor";
  final String Common_Knowlarity_Call_URL = "/matrix/call-agent";
  final String Update_ticket_HPY_Matrix_Knowlarity_Call_URL =
      "/matrix/call-hpy";
  final String Target_Mtd_Assigned_Atm_URL = "/atm/assigned/mtd";
  final Down_Call_Start_Travel_URL = "/ticket/travel/create";
  final Assigned_Atm_URL = "/atm/assigned/list";
  final Assigned_Atm_Filter_URL = "/ticket/getAssignAtmFiltersFor_CE";
  final Create_Task_Atmid_list_URL = "/atm/atmId/list";
  final Create_Task_Reasons_list_URL = "/ticket/reason";
  final Create_Taskt_URL = '/ticket/createTicket';
  final Profile_Privacy_policy_URL = "/privacy/policy";
  // final Profile_Image_URL = "/user-service/profilePicture";
  final Profile_Image_URL = "/feign-client/get-picture";
  final Manual_Ticket_URL = "/ticket/manualTicketDetails";
  // final Manual_Ticket_URL = "/kafka_api/history";
  // final Profile_Image_Add_URL = "/user-service/addProfilePhoto";
  final Profile_Image_Add_URL = "/feign-client/save-picture";
  final Handler_Details_URL = "/helpdesk/details";
  final Contact_List_URL = "/contacts/contact-list";
  final Save_Contact_URL = "/contacts/add-contact";
  final Telemetry_URL = "/telemetry/createAll";

  final ADD_Remark_URL = '/ticket/addCommentWithEta';
  final String Assigned_Atm_Details_URL = "/atm/getAtmDetails";
  final String Assigned_Atm_Ticket_History_URL = "/task/ce-n-tickets-history";
  final String Remark_History_URL = "/ticket/getRemarkHistory";

  final String Search_Bank_URL = "/atm/getSearchBankLocationList";
  final String Search_Location_URL = "/atm/getSearchBankLocationList";
  final String Update_Ticket_Prompte_URL = "/prompts/getPromptMessages";

  final Change_Password_URL = "/oauth/updatePassword";
  // final Change_Password_URL = "/oauth2/updatePassword2";

  //---- language url ======
  final String Language_URL = "/language-service";

  //----customer care ====
  final String Customer_Care_No = "/help/details";

  // ----atm owner filter===
  final String Atm_Owner_Detail = '/ticket/Owner_atmTicketHistoryFilter';

//---atm subcategory
  final String Atm_Sub_Category = '/ticket/sub-category_atmTicketHistoryFilter';
}
