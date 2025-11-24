import 'package:shelf_router/shelf_router.dart';
import 'package:shelf/shelf.dart';
import 'package:shelf/shelf_io.dart' as io;
import 'package:http_server/http_server.dart' as http_server;
import 'package:http/http.dart' as http;

Future<void> main() async {
  var app = Router();

  // Home route
  app.get('/', (Request request) {
    return Response.ok('Hello World');
  });

  // Sum route
  app.get('/add/<a>/<b>', (Request request, String a, String b) {
    final sum = http_server.sum(int.parse(a), int.parse(b));
    return Response.ok('Sum: $sum');
  });

  // Return JSON response
  app.get('/json', (Request request) {
    final jsonResponse = {'message': 'Hello, JSON!', 'status': 'success'};
    return Response.ok(
      jsonResponse.toString(),
      headers: {'Content-Type': 'application/json'},
    );
  });

  // Fetch external API data
  app.get('/users', (Request request) async {
    var url = Uri.parse('https://jsonplaceholder.typicode.com/users');
    var response = await http.get(url);
    return Response.ok(
      response.body,
      headers: {'Content-Type': 'application/json'},
    );
  });

  int port = 8080;
  print("Server running on http://localhost:$port");
  await io.serve(app.call, 'localhost', port);
}
