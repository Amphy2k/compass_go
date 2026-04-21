import 'package:compass_go_project/models/collection_tabs.dart';

class CollectionTabController {
  static CollectionTab next(CollectionTab current) {
    return CollectionTab.values[(current.index + 1) %
        CollectionTab.values.length];
  }

  static CollectionTab previous(CollectionTab current) {
    return CollectionTab.values[(current.index -
            1 +
            CollectionTab.values.length) %
        CollectionTab.values.length];
  }
}
