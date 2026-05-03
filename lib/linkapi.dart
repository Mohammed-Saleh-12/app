class AppLink {
  static const String server = "http://10.166.49.231:8000/api";
  // Auth
  static const String signUp = "$server/register";
  static const String login = "$server/login";
  static const String logout = "$server/logout";
  static const String postPhone = "$server/phone";
  static const String postPassword = "$server/password";
  //Image
  static const String image = "http://10.166.49.231:8000/storage/";
  //Owner
  static const String updateProfile = "$server/profile";
  static const String addApartment = "$server/apartment";
  static const String getApartment = "$server/getAllApartments";
  static const String getApproved = "$server/approved/reservation";
  static const String getPending = "$server/pending/reservation";
  //Renter
  static const String getALLApartment = "$server/apartmentAll";
  static const String getFilterApartment = "$server/FilterApartment";
  static const String getFavoriteApartment = "$server/favorite/AllICAR";
  static const String getConfided = "$server/reservations/confirmed";
  static const String getCanceled = "$server/reservations/cancelled";
  static const String getFinished = "$server/reservations/finished";
  //Notification
  static const String getNotification = "$server/notifications";
}
