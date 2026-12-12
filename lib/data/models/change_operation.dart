/// Pending-change operations and the rule for coalescing several local
/// changes of the same file into ONE pending record.
class ChangeOp {
  ChangeOp._();
  static const create = 'CREATE';
  static const update = 'UPDATE';
  static const delete = 'DELETE';

  static String merge(String? existing, String incoming) {
    if (existing == null) return incoming;
    if (incoming == delete) return delete;
    if (existing == create) return create; // server has not seen it yet
    return update; // existing UPDATE, or DELETE followed by re-appearance
  }
}
