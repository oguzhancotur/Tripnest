import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tripnest/features/profile/bloc/profile_event.dart';
import 'package:tripnest/features/profile/bloc/profile_state.dart';
import 'package:tripnest/features/profile/repository/profile_repository.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileRepository _profileRepository;

  ProfileBloc(this._profileRepository) : super(ProfileInitial()) {
    on<LoadUserProfile>((event, emit) async {
      emit(ProfileLoading());
      try {
        final user = await _profileRepository.getUserDetails(event.uid);
        if (user != null) {
          emit(ProfileLoaded(user));
        } else {
          emit(ProfileError('Kullanıcı bulunamadı.'));
        }
      } catch (e) {
        emit(ProfileError(e.toString()));
      }
    });
  }
}
