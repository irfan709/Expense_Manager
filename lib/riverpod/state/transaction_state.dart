class TransactionState {
  final bool isLoading;
  final bool isSuccess;
  final String error;

  TransactionState({
    required this.isLoading,
    required this.isSuccess,
    required this.error,
  });

  TransactionState copyWith({
    bool? isLoading = false,
    bool? isSuccess = false,
    String? error,
  }) {
    return TransactionState(
      isLoading: isLoading ?? false,
      isSuccess: isSuccess ?? false,
      error: error ?? '',
    );
  }

  TransactionState.initial() : isLoading = false, isSuccess = false, error = '';
}
