import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class HtmlText extends StatelessWidget {
  final String data;
  final TextStyle? style;

  const new({super.key, required this.data, this.style});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const NeverScrollableScrollPhysics(),
      child: HtmlWidget(
        data,
        textStyle: style,
        onTapUrl: (url) async {
          final link = Uri.tryParse(url);
          if (link != null) {
            return launchUrl(link);
          }
          return false;
        },
      ),
    );
  }
}
