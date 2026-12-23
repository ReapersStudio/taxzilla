import 'dart:html' as html;

class ChangeRoute {
  void change(String title, String route) {
    html.window.history.pushState(null, title, route);
  }
}
