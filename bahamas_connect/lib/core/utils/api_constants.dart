
class BhamasaApiConstant {
  static String BASE_URL = "http://103.189.173.7:7200/api/";
  static String BASE_URL_DOMAIN = "";

  final imageBaseUrl =
      "https://api-ap-south-mum-1.openstack.acecloudhosting.com:8080/invent-colab-obj-bucket/";



  static final login = "${BASE_URL}mp/auth/login";
  static final register = "${BASE_URL}mp/auth/sign-up";
  static final socialLogin = "";
  static final forgotPassword = "app/auth/forget-password";
  static final otpVerify = "app/auth/verify-otp";
  static final reSendOtpVerify = "app/auth/resend-otp";
  //Send and verify Otp
  static final sendOtpApi = "${BASE_URL}mp/auth/send-otp";
  static final verifyOtpApi = "${BASE_URL}mp/auth/verify-otp";
  static final resetPassword = "${BASE_URL}mp/auth/reset-password";
  static final mpTeamList = "${BASE_URL}mp/mp-team/list";
  static final deleteMpTeamMember = "${BASE_URL}mp/mp-team/delete/";
  static final memberStatusChange = "${BASE_URL}mp/mp-team/status-change/";
  static final addEditMpTeam = "${BASE_URL}mp/mp-team/add-edit/";
  static final addStudent = "app/students/add";
  static final changePassword = "app/user/change-password";
  static final getStudentsList = "app/students/list";
  static final deleteStudent = "app/students/delete-account";
  static final updateParentProfile = "app/user/update-parent-profile";
  static final studentCreateUpdateProfile = "app/user/update-profile";
  static final occupationApiEndPoint = "app/common/occupation";
  static final deleteAccount = "app/user/delete-account";
  static final termsContent = "app/content/list-app?slug=";
  static final getProfile = "${BASE_URL}mp/auth/get-profile";
  static final updateStudentProfile = "app/user/update-profile";
  static final occupationGetApi = "app/common/occupation";
  static final notificationGetApi = "app/notification/get-list";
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
  static final confirmAssignMeetingDate = "app/meeting/getStudentMeetingAssignDate";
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