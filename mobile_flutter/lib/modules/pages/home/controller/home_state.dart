part of 'home_bloc.dart';

class HomeState extends Equatable {
  const HomeState({
    this.status = RequestStatus.loading,
    this.banners = const [],
    this.categories = const [],
    this.featured = const [],
    this.latest = const [],
  });

  final RequestStatus status;
  final List<PromoBanner> banners;
  final List<Category> categories;
  final List<Product> featured;
  final List<Product> latest;

  HomeState copyWith({RequestStatus? status}) =>
      HomeState(status: status ?? this.status, banners: banners, categories: categories, featured: featured, latest: latest);

  @override
  List<Object?> get props => [status, banners, categories, featured, latest];
}
