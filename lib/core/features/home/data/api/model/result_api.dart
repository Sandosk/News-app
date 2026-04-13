sealed class ResultApi<T> {}

class SuccsessAPI<T> extends ResultApi<T> {
  SuccsessAPI(this.data);
  T? data;
}

class ErrorAPI<T> extends ResultApi<T> {
  ErrorAPI(this.messageError);
  String messageError;
}
