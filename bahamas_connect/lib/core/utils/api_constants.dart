class BhamasaApiConstant {
  static String BASE_URL = "http://103.189.173.7:7200/api/";
  static String BASE_URL_DOMAIN = "";

  final imageBaseUrl ="https://api-ap-south-mum-1.openstack.acecloudhosting.com:8080/invent-colab-obj-bucket/";

  static final login = "${BASE_URL}mp/auth/login";
  static final register = "${BASE_URL}mp/auth/sign-up";
  static final socialLogin = "";
  static final forgotPassword = "app/auth/forget-password";
  static final otpVerify = "app/auth/verify-otp";
  static final reSendOtpVerify = "app/auth/resend-otp";

  // home data and Dashboard endpoint
  static final getHomeData = "${BASE_URL}mp/home/home-list?date=";
  static final getProfile = "${BASE_URL}mp/auth/get-profile";
  static final updateProfile = "${BASE_URL}mp/auth/update-profile";

  //Manage Policy
  static final fetchPolicyList = "${BASE_URL}mp/policy/list";
  static final fetchPolicyDetail = "${BASE_URL}mp/policy/view/";
  static final changePolicyStatus = "${BASE_URL}mp/policy/status-change/";
  static final createNewPolicy = "${BASE_URL}mp/policy/add-edit/";

  //calender - Event endpoints
  static final eventList = "${BASE_URL}mp/event/list?";
  static final eventDetail = "${BASE_URL}mp/event/view/";
  static final submitRsvp = "${BASE_URL}mp/event/submit-rsvp/";
  static final joinLiveEvent = "${BASE_URL}mp/join-event/join";
  static final createEvent = "${BASE_URL}mp/event/add-edit";
  static final createFeedBackQuestion = "${BASE_URL}mp/event/create-feedback";
  static final eventCategoryList = "${BASE_URL}common/category-list";
  static final getFeedBackQuestion = "${BASE_URL}mp/event/get-feedback/";
  static final submitEventFeedBack = "${BASE_URL}mp/event/submit-feedback/";
  static final getCategoryList = "${BASE_URL}common/category-list";
  static final getAttendeeList = "${BASE_URL}mp/join-event/attendees-list/";
  static final getRsvpList = "${BASE_URL}mp/event/RSVP-list/";
  static final getFeedBackList = "${BASE_URL}mp/event/feedback-list/";

  //Polls & Survey endpoints
  static final pollsSurveyListApi = "${BASE_URL}mp/polls-surveys/list?type=";
  static final deletePollSurveyApi = "${BASE_URL}mp/polls-surveys/delete/";
  static final createPollApi = "${BASE_URL}mp/polls-surveys/add-edit/";
  static final editPollSurveyApi = "${BASE_URL}mp/polls-surveys/add-edit/";
  static final changeStatusPollSurveyApi ="${BASE_URL}mp/polls-surveys/status-change/";
  static final pollSurveyQuestionListApi ="${BASE_URL}mp/polls-surveys/questions-list/";
  static final pollResultApi ="${BASE_URL}mp/polls-surveys/question-options-average/";
  static final submitQnaResponseApi ="${BASE_URL}mp/polls-surveys/submit-response/";

  //forum endpoints
  static final accessFormList = "${BASE_URL}mp/forum/list";
  static final threadList = "${BASE_URL}mp/forum/thread-list/";
  static final threadDetail = "${BASE_URL}mp/forum/thread-view/";
  static final editThread = "${BASE_URL}mp/forum/thread-add-edit/";
  static final deleteThread = "${BASE_URL}mp/forum/thread-delete/";

  //comments Section
  static final commentOnThread = "${BASE_URL}mp/forum/comment-add-edit/";
  static final deleteComment = "${BASE_URL}mp/forum/comment-delete/";
  static final editComment = "${BASE_URL}mp/forum/comment-add-edit/";
  static final threadWithComment = "${BASE_URL}mp/forum/thread-with-comments/";

  //term Content
  static final termContent = "${BASE_URL}common/content/";
  //Bill Proposed
  static final billProposalList = "${BASE_URL}mp/bill-propose/list";
  static final billProposalDetail = "${BASE_URL}mp/bill-propose/view/";
  static final changeProposalStatus =
      "${BASE_URL}mp/bill-propose/change-stage/";
  static final assignProposal =
      "${BASE_URL}mp/bill-propose/assign-bill-propose/";
  //analytics
  static final analytics = "${BASE_URL}mp/dashboard/analytics";
  static final metrics = "${BASE_URL}mp/dashboard/performance-metrics";

  //Issue report Endpoints
  static final issueReportList = "${BASE_URL}mp/issue-reported/list";
  static final issueReportDetail = "${BASE_URL}mp/issue-reported/view/";
  static final changeIssueStatus = "${BASE_URL}mp/issue-reported/change-stage/";
  static final assignIssue = "${BASE_URL}mp/issue-reported/assign-issue/";

  //Send and verify Otp
  static final sendOtpApi = "${BASE_URL}mp/auth/send-otp";
  static final verifyOtpApi = "${BASE_URL}mp/auth/verify-otp";
  static final resetPassword = "${BASE_URL}mp/auth/reset-password";
  static final mpTeamList = "${BASE_URL}mp/mp-team/list";
  static final deleteMpTeamMember = "${BASE_URL}mp/mp-team/delete/";
  static final memberStatusChange = "${BASE_URL}mp/mp-team/status-change/";
  static final addEditMpTeam = "${BASE_URL}mp/mp-team/add-edit/";
  static final editMpTeam = "${BASE_URL}mp/mp-team/add-edit/";
  static final addStudent = "app/students/add";
  static final changePassword = "${BASE_URL}mp/auth/change-password";
  static final getStudentsList = "app/students/list";
  static final deleteStudent = "app/students/delete-account";
  static final updateParentProfile = "app/user/update-parent-profile";
  static final studentCreateUpdateProfile = "app/user/update-profile";
  static final occupationApiEndPoint = "app/common/occupation";
  static final deleteAccount = "app/user/delete-account";
  // static final termsContent = "app/content/list-app?slug=";

  static final occupationGetApi = "app/common/occupation";

  //Notifcation
  static final notificationGetApi = "${BASE_URL}mp/notification/all-list";
  static final readAllNotificationGetApi = "${BASE_URL}mp/notification/read/";
  static final unReadAllNotificationGetApi =
      "${BASE_URL}mp/notification/unread/";
  static final deleteNotificationGetApi = "${BASE_URL}mp/notification/delete/";
  static final turnOnOffApiPostApi = "${BASE_URL}mp/notification/turn-on-off";
  static final readNotificationPutApi =
      "app/notification/read-notification?notificationId=";
  static final notificationDeleteApi =
      "app/notification/delete-notification?notificationId=";

  //get constituency-list
  static final constituencyListApi = "${BASE_URL}common/constituency-list";
  // here 101 is the country of india
  static final stateGetApi = "app/common/state/101";
  static final cityGetApi = "app/common/city/";
  static final standardGetApi = "app/common/standard?schoolId=";
  static final schoolGetApi = "app/common/schools";
  static final streamGetApi = "app/common/stream";
  static final sectionGetApi = "app/common/section";
  static final uploadImage = "${BASE_URL}common/file-upload";
  static final getTamnnaReport = "app/studentsDetail/tammanna";
  static final getSocialReport = "app/studentsDetail/socialReport";
  static final getPeerReport = "app/studentsDetail/classMateReport";
  static final getPCMReport = "app/studentsDetail/pcmReport";
  static final getUniversityReport = "app/studentsDetail/universityReport";
  static final getHealthReport = "app/studentsDetail/healthReport";
  static final getSubjectReport = "app/studentsDetail/subjectReport";
  static final getCourseReport = "app/studentsDetail/courseReport";
  static final getTeacherReport = "app/studentsDetail/teacherReport";
  static final getMCMFReport = "app/studentsDetail/mcmf";
  static final mcmfSkills = "app/studentsDetail/mcmf/improve-skill";
  static final getDMITReport = "app/studentsDetail/dmit";
  static final getPrizeList = "app/prize/list";
  static final redeemPrize = "app/prize/redeem";
  static final getSubjectList = "app/subject/list";
  static final favouriteSubject = "app/subject/like";
  static final getMentorClubList = "app/club/list";
  static final joinClub = "app/club/join";
  static final getUniversity = "app/university/list";
  static final getUniversityCourse = "app/university/list";
  static final likeUniversity = "app/university/like";
  static final getCoursesDegrees = "app/course/list";

  static final likeCourses = "app/course/like";
  static final universityCourses = "app/course/university";
  static final getIndustries = "app/industry/list";
  static final likeIndustries = "app/industry/like";
  static final getSessions = "app/session/list";
  static final getExpert = "app/common/expert-list";
  static final getExpertSessions = "app/common/expert-session";
  static final enrollWantAgain = "app/session/enroll";
  static final joinLive = "app/session/join";
  static final sdtReport = "app/studentsDetail/sdt";
  static final mbtiReport = "app/studentsDetail/mbti";
  static final tour = "app/tour/list";
  static final studentInfo = "app/students/info";
  static final studentEntityUpdate = "app/students/info";
  static final videos = "app/video/list";
  static final news = "app/news/list";
  static final tourInterest = "app/tour/interest";
  static final futureSkills = "app/studentsDetail/futureSkills";
  static final financialReport = "app/studentsDetail/financialReport";
  static final rankBoardList = "app/studentRank/list";
  static final classRankList = "app/studentRank/classRank";
  static final videoLike = "app/video/like";
  static final event = "app/event/list";
  static final eventEnroll = "app/event/like";
  static final contactUs = "app/common/contact-us";
  static final notificationToggle = "app/user/notification-toggle";
  static final meetingQuery = "app/meeting/createMeetingQuery";
  static final schoolInvitation = "app/invitation/createSchoolInvitation";
  static final inviteFriend = "common/app-links";
  static final confirmAssignMeetingDate =
      "app/meeting/getStudentMeetingAssignDate";
  static final newsLikeDislike = "app/news/likeDislike";
  static final dashboard = "app/students/dashboard";
  static final subjectDescription = "app/subject/description";
  static final representative = "app/students/representative-list";
  static final mentorChat = "app/club/clubChat";
  static final newsCategory = "app/common/news-category-list";
  static final videoCategory = "app/common/video-category-list";
  static final newsCategoryFilter = "app/news/newsCategory-list";
  static final quizSubmission = "app/session/submit-test";
  static final socketURL = "http://45.198.13.225:9800";
}
