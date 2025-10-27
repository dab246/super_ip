import '../../foundation.dart';
import '../../icmp.dart';
import '../../tcp.dart';
import '../../udp.dart';

const Map<int, Protocol> ipProtocolMap = <int, Protocol>{
  ipProtocolIcmp: icmp,
  ipProtocolTcp: tcp,
  ipProtocolUdp: udp,
};

const int ipProtocolIcmp = 1;
const int ipProtocolTcp = 6;
const int ipProtocolUdp = 17;
