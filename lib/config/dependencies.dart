import 'package:momentum/data/repositories/auth/auth_repository.dart';
import 'package:momentum/data/repositories/example/example_repository.dart';
import 'package:momentum/data/repositories/example/example_repository_mock.dart';
import 'package:momentum/data/repositories/social/social_repository.dart';
import 'package:momentum/data/repositories/social/social_repository_mock.dart';
import 'package:momentum/data/repositories/social/social_repository_remote.dart';
import 'package:momentum/data/repositories/statistics/statistics_repository_remote.dart';
import 'package:momentum/data/repositories/task/task_repository_mock.dart';
import 'package:momentum/data/repositories/task/task_repository_remote.dart';
import 'package:momentum/data/services/auth/auth_apis/auth_api_client.dart';
import 'package:momentum/data/services/auth/secure_storage_service.dart';
import 'package:momentum/data/services/example/example_service.dart';
import 'package:momentum/data/services/example/example_service_mock.dart';
import 'package:momentum/data/services/social/social_service.dart';
import 'package:momentum/data/services/social/social_service_mock.dart';
import 'package:momentum/data/services/social/social_service_remote.dart';
import 'package:momentum/data/services/statistics/statistics_service_remote.dart';
import 'package:momentum/data/services/task/task_service_mock.dart';
import 'package:momentum/data/services/task/task_service.dart';
import 'package:momentum/data/services/task/task_service_remote.dart';
import 'package:provider/provider.dart';
import 'package:provider/single_child_widget.dart';
import 'package:momentum/data/repositories/task/task_repository.dart';
import 'package:momentum/data/repositories/statistics/statistics_repository.dart';
import 'package:momentum/data/repositories/statistics/statistics_repository_mock.dart';
import 'package:momentum/data/services/statistics/statistics_service.dart';
import 'package:momentum/data/services/statistics/statistics_service_mock.dart';

import 'package:momentum/data/services/auth/auth_apis/auth_api_prod_client.dart';

import '../data/services/auth/auth_apis/auth_api_mock_client.dart';

/*
* these getters are used in main by MultiProvider.
* create services, and then create repositories with the services as argument.
*
* Services should normally be abstract, and have a Remote and Mock version
* Repositories should be abstract, and have a Remote and Mock version.
* view models should take the abstract type of a repository as argument
* in the constructor.
* This is so that we can use providersRemote and providersMock, without changing
* anything in the view model.
 */

// This is the real providers list
// Use provider to create services and repositories here
List<SingleChildWidget> get providersRemote {
  return [
    Provider<AuthApiClient>(create: (context) => AuthApiClientProd()),
    Provider<SecureStorageService>(create: (context) => SecureStorageService()),
    ChangeNotifierProvider(create: (context) => AuthRepository(
      context.read<AuthApiClient>(),
      context.read<SecureStorageService>(),
    ),
    ),

    Provider<TaskService>(create: (context) => TaskServiceRemote(
      context.read<AuthRepository>()
    )),
    ChangeNotifierProvider<TaskRepository>(
      create: (context) => TaskRepositoryRemote(
          taskService: context.read<TaskService>()),
    ),

    Provider<SocialService>(create: (context) => SocialServiceRemote(
      context.read<AuthRepository>(),
    )),
    ChangeNotifierProvider<SocialRepository>(
      create: (context) => SocialRepositoryRemote(
          socialService: context.read<SocialService>()),
    ),

    Provider<StatisticsService>(create: (context) => StatisticsServiceRemote(
      context.read<AuthRepository>()
    )),
    ChangeNotifierProvider<StatisticsRepository>(
      create: (context) => StatisticsRepositoryRemote(
        statisticsService: context.read<StatisticsService>(),
      ),
    ),

    Provider<ExampleService>(create: (context) => ExampleServiceMock()),
    Provider<ExampleRepository>(
      create: (context) =>
          ExampleRepositoryMock(exampleService: context.read<ExampleService>()),
    ),
  ];
}

// This is the mock providers list, used for testing
// Use provider to create mock services and mock repositories here
List<SingleChildWidget> get providersMock {
  return [
    Provider<AuthApiClient>(create: (context) => AuthApiClientMock()),
    Provider<SecureStorageService>(create: (context) => SecureStorageService()),
    ChangeNotifierProvider(create: (context) => AuthRepository(
        context.read<AuthApiClient>(),
        context.read<SecureStorageService>(),
      ),
    ),

    Provider<TaskService>(create: (context) => TaskServiceMock()),
    ChangeNotifierProvider<TaskRepository>(
      create: (context) => TaskRepositoryMock(
          taskService: context.read<TaskService>()),
    ),

    Provider<SocialService>(create: (context) => SocialServiceMock()),
    ChangeNotifierProvider<SocialRepository>(
      create: (context) => SocialRepositoryMock(
          socialService: context.read<SocialService>()),
    ),

    Provider<StatisticsService>(create: (context) => StatisticsServiceMock()),
    ChangeNotifierProvider<StatisticsRepository>(
      create: (context) => StatisticsRepositoryMock(
        statisticsService: context.read<StatisticsService>(),
      ),
    ),

    Provider<ExampleService>(create: (context) => ExampleServiceMock()),
    Provider<ExampleRepository>(
      create: (context) =>
          ExampleRepositoryMock(exampleService: context.read<ExampleService>()),
    ),
  ];
}

