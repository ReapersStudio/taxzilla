extension ExtensionForTable on (int, int, int) {
  String get getRange {
    int currentPage = this.$1;
    int total = this.$2;
    int limit = this.$3;

    int start = (currentPage - 1) * limit + 1;
    int end = currentPage * limit;

    return total == 0 ? '0' : '$start - ${end > total ? total : end} of $total';
  }

  String get getCurrentIndex {
    int index = this.$1;
    int page = this.$2;
    int limit = this.$3;

    return '${(page - 1) * limit + index}';
  }
}
