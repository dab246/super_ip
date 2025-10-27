import 'package:super_raw/raw.dart';
import 'package:test/test.dart';

void main() {
  group('StructWriter: ', () {
    test('==', () {
      final a = _ExampleStructWriter([1, 2]);
      var b = _ExampleStructWriter([1, 2]);
      expect(a, equals(b));

      // Non-equal value
      b = _ExampleStructWriter([1, 3]);
      expect(a, isNot(equals(b)));

      // Non-equal length
      b = _ExampleStructWriter([1]);
      expect(a, isNot(equals(b)));
      b = _ExampleStructWriter([1, 2, 3]);
      expect(a, isNot(equals(b)));
    });

    test('hashCode', () {
      final a = _ExampleStructWriter([1, 2]);
      var b = _ExampleStructWriter([1, 2]);
      expect(a.hashCode, equals(b.hashCode));

      // Non-equal value
      b = _ExampleStructWriter([1, 3]);
      expect(a.hashCode, isNot(equals(b.hashCode)));

      // Non-equal length
      b = _ExampleStructWriter([1]);
      expect(a.hashCode, isNot(equals(b.hashCode)));
    });
  });
}

class _ExampleStructWriter extends SelfEncoder {
  _ExampleStructWriter(this.bytes);
  final List<int> bytes;

  @override
  void encodeSelf(RawWriter writer) {
    writer.writeBytes(bytes);
  }

  @override
  int encodeSelfCapacity() => bytes.length;
}
