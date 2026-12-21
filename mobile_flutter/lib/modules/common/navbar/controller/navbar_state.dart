part of 'navbar_bloc.dart';

class NavbarTabs {
  static const home = 0, shop = 1, saved = 2, bag = 3, account = 4;
}

class NavbarState extends Equatable {
  const NavbarState({this.index = NavbarTabs.home});
  final int index;

  NavbarState copyWith({int? index}) => NavbarState(index: index ?? this.index);

  @override
  List<Object?> get props => [index];
}
