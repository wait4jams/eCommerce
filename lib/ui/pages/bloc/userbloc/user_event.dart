abstract class UserEvent{}

class UserRegisterEvent extends UserEvent{
  String name;
  String email;
  String password;
  String mobileNo;
  UserRegisterEvent({required this.name,required this.email,required this.password,required this.mobileNo});
}
class UserLoginEvent extends UserEvent {
  String email;
  String password;

  UserLoginEvent({required this.email, required this.password});
}