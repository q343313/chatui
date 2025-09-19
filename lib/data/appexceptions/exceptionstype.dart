


import 'package:chat/data/appexceptions/appexceptions.dart';

class BadRequestException extends AppExceptions{
  BadRequestException([String?message]):super(message,"Bad request exceptions");
}

class UnAuthorizedException extends AppExceptions{
  UnAuthorizedException([String?message]):super(message,"Un Authorized exception");
}

class ForbidenExceptione extends AppExceptions{
  ForbidenExceptione([String?message]):super(message,"Forbidenn exceptions");
}
class UserNotFoundExceptione extends AppExceptions{
  UserNotFoundExceptione([String?message]):super(message,"User Not found");
}


class RequestTimeoutexception extends AppExceptions{
  RequestTimeoutexception([String?message]):super(message,"Timeout exceptions");
}

class NoInernetExceptione extends AppExceptions{
  NoInernetExceptione([String?message]):super(message,"No Internet exception");
}

class DefaultExceptione extends AppExceptions{
  DefaultExceptione([String?message]):super(message,"Default exception occure");
}