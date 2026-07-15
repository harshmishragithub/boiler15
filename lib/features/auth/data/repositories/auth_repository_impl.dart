import '../../domain/entities/user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../datasources/auth_remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl({required this.remoteDataSource});

  @override
  Future<User> login(String email, String password) async {
    try {
      final userModel = await remoteDataSource.login(email, password);
      return userModel;
    } catch (e) {
      // Handle exception and return Failure in real app (using Either from fpdart/dartz)
      // Since it's a simple setup, just throwing for now, or you can use Either.
      rethrow; 
    }
  }
}
