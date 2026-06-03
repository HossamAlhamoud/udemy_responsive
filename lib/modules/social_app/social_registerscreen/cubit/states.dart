
abstract class SocialRegisterStates {}

class SocialRegisterInitialState extends SocialRegisterStates {}

class SocialRegisterLoadingState extends SocialRegisterStates {}

class SocialRegisterSuccessState extends SocialRegisterStates {}

class SocialRegisterErorrState extends SocialRegisterStates
{
  final String error;

  SocialRegisterErorrState(this.error);
}

class SocialCreateUserSuccessState extends SocialRegisterStates {}

class SocialCreateUserErorrState extends SocialRegisterStates
{
  final String error;

  SocialCreateUserErorrState(this.error);
}

class SocialRegisterChangePasswordVisibilityState extends SocialRegisterStates {}
