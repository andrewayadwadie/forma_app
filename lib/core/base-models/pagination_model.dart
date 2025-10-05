class PaginationModel<T> {
  final int totalCount;
  final int paginationCount;
  final List<T> items;
  final String? errroMsg;
  PaginationModel(
      {required this.totalCount,
      required this.paginationCount,
      required this.items,
      this.errroMsg});

  factory PaginationModel.withError(String errorMsg) {
    return PaginationModel(
      totalCount: 0,
      paginationCount: 0,
      items: [],
      errroMsg: errorMsg,
    );
  }
}
