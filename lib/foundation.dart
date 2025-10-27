import 'package:super_raw/raw.dart';

abstract class Packet extends SelfCodec {
  Protocol get protocol;
}

class Protocol {
  const Protocol(this.name, {this.packetFactory, this.ipProtocolNumber});
  final String name;
  final PacketFactory? packetFactory;
  final int? ipProtocolNumber;
}

typedef PacketFactory = Packet Function();
