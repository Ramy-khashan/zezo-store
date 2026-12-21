part of 'search_bloc.dart';

class SearchState extends Equatable {
  const SearchState({this.query = '', this.status = RequestStatus.init, this.results = const []});
  final String query;
  final RequestStatus status;
  final List<Product> results;

  @override
  List<Object?> get props => [query, status, results];
}
