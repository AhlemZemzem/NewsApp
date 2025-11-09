class ResultApi<T>{
  final bool isDone;
  final T ResultOrError;
  ResultApi({
  required this.isDone,
  required this.ResultOrError,
  });
}