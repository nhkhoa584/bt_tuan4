import 'dart:isolate';
import 'dart:math';

void worker(SendPort mainPort) async {
  final random = Random();
  final receivePort = ReceivePort();

  mainPort.send(receivePort.sendPort);

  await for (var msg in receivePort) {
    if (msg == "stop") {
      Isolate.exit();
    }

    int value = random.nextInt(20) + 1;
    mainPort.send(value);

    await Future.delayed(Duration(seconds: 1));
  }
}

void main() async {
  final receivePort = ReceivePort();
  await Isolate.spawn(worker, receivePort.sendPort);

  SendPort? workerPort;
  int sum = 0;

  await for (var msg in receivePort) {
    if (msg is SendPort) {
      workerPort = msg;
    } else if (msg is int) {
      sum += msg;
      print("Received: $msg | Sum = $sum");

      if (sum > 100) {
        workerPort!.send("stop");
        print("Stopped isolate.");
        break;
      }
    }
  }
}
