// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'message_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$messageRepositoryHash() => r'8cc1224f60185f2419b7b83ab72aa28242fb7943';

/// See also [messageRepository].
@ProviderFor(messageRepository)
final messageRepositoryProvider =
    AutoDisposeProvider<MessageRepository>.internal(
      messageRepository,
      name: r'messageRepositoryProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$messageRepositoryHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MessageRepositoryRef = AutoDisposeProviderRef<MessageRepository>;
String _$getMessageUseCaseHash() => r'484d1b8c421fcf2520cfa4e57ccb3025e267d81e';

/// See also [getMessageUseCase].
@ProviderFor(getMessageUseCase)
final getMessageUseCaseProvider =
    AutoDisposeProvider<GetMessageUseCase>.internal(
      getMessageUseCase,
      name: r'getMessageUseCaseProvider',
      debugGetCreateSourceHash:
          const bool.fromEnvironment('dart.vm.product')
              ? null
              : _$getMessageUseCaseHash,
      dependencies: null,
      allTransitiveDependencies: null,
    );

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetMessageUseCaseRef = AutoDisposeProviderRef<GetMessageUseCase>;
String _$messageHash() => r'f00fa94dcaef8f36f74d1cdec3f1bd199c5731ee';

/// See also [message].
@ProviderFor(message)
final messageProvider = AutoDisposeFutureProvider<Message>.internal(
  message,
  name: r'messageProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$messageHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MessageRef = AutoDisposeFutureProviderRef<Message>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
