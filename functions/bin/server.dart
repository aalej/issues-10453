import 'package:firebase_functions/firebase_functions.dart';

void main(List<String> args) {
  fireUp(args, (firebase) {
    firebase.https.onRequest(
      name: 'helloWorld',
      options: const HttpsOptions(
        region: DeployOption(
          .asiaEast1,
        ), // SupportedRegion.asiaEast1 works
      ),
      (req) async {
        return Response.ok('Hello from Dart Functions!');
      },
    );
  });
}
