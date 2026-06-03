abstract class SocialLoginStates {}

class SocialLoginInitialState extends SocialLoginStates {}

class SocialLoginLoadingState extends SocialLoginStates {}

class SocialLoginSuccessState extends SocialLoginStates
{
  final String uId;

  SocialLoginSuccessState(this.uId);
}

class SocialLoginErorrState extends SocialLoginStates
{
  final String error;

  SocialLoginErorrState(this.error);
}

class SocialLoginChangePasswordVisibilityState extends SocialLoginStates {}
