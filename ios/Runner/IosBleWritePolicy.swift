import CoreBluetooth
import Foundation

enum IosBleWritePolicy {
  static func type(for frame: Data, properties: CBCharacteristicProperties) -> CBCharacteristicWriteType? {
    let canWriteWithoutResponse = properties.contains(.writeWithoutResponse)
    let canWriteWithResponse = properties.contains(.write)
    guard canWriteWithoutResponse || canWriteWithResponse else { return nil }

    // SYNC_NEXT removes a queued item on ordinary firmware. Prefer a GATT
    // acknowledgement, including when the command carries a fragment ACK.
    // This acknowledges the write, not persistence of the received message.
    let isQueueRead = frame.first == 0x0A
    if canWriteWithResponse && (isQueueRead || !canWriteWithoutResponse) {
      return .withResponse
    }
    return .withoutResponse
  }
}
