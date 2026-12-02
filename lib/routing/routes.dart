abstract final class Routes {
  static const login = '/login';
  static const calendar = '/calendar';
  static const home = '/';
  static const statistics = '/statistics';
  static const settings = '/settings';
  static const social = '/social';

  // used by context.go
  static const groupJoin = '/social/join';
  static const groupCreate = '/social/create';

  // used inside GoRoute child (child path should not start with '/')
  static const groupJoinRelative = 'join';
  static const groupCreateRelative = 'create';

  // only used for the example Mattias made
  static const example = '/example';
}