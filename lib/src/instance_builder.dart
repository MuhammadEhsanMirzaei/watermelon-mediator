typedef InstanceBuilderCallback<I> = I Function();

/// This class keeps dependency type and dependency builder.
class InstanceBuilder<I> {
  InstanceBuilder({required this.builder});

  I? dependency;
  InstanceBuilderCallback<I> builder;
}
