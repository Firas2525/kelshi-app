part of 'entain_bloc.dart';

abstract class EntainEvent extends Equatable {
  const EntainEvent();

  @override
  List<Object> get props => [];
}

class GetEntainCategoriesEvent extends EntainEvent {
  final NoParameters noParameters;

  const GetEntainCategoriesEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}
