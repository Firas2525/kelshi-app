part of 'save_bloc.dart';

sealed class SaveEvent extends Equatable {
  const SaveEvent();

  @override
  List<Object> get props => [];
}

class SavePropEvent extends SaveEvent {
  final SavePropParameters savePropParameters;

  const SavePropEvent({required this.savePropParameters});

  @override
  List<Object> get props => [savePropParameters];
}

class GetSavePropEvent extends SaveEvent {
  final NoParameters noParameters;

  const GetSavePropEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}

class GetSaveCarEvent extends SaveEvent {
  final NoParameters noParameters;

  const GetSaveCarEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}

class SaveCarEvent extends SaveEvent {
  final SaveCarParameters saveCarParameters;

  const SaveCarEvent({required this.saveCarParameters});

  @override
  List<Object> get props => [saveCarParameters];
}

class SaveSalonEvent extends SaveEvent {
  final SaveSalonParameters saveSalonParameters;

  const SaveSalonEvent({required this.saveSalonParameters});

  @override
  List<Object> get props => [saveSalonParameters];
}

class SaveHomeServiceEvent extends SaveEvent {
  final SaveHsParameters saveHsParameters;

  const SaveHomeServiceEvent({required this.saveHsParameters});

  @override
  List<Object> get props => [saveHsParameters];
}

class GetSaveHsEvent extends SaveEvent {
  final NoParameters noParameters;

  const GetSaveHsEvent({required this.noParameters});

  @override
  List<Object> get props => [noParameters];
}
