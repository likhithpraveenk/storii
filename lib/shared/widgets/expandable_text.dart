import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/shared/widgets/html_text.dart';

class ExpandableHtml extends StatefulWidget {
  final String data;
  final double collapsedHeight;

  const new({super.key, required this.data, this.collapsedHeight = 80});

  @override
  State<ExpandableHtml> createState() => _ExpandableHtmlState();
}

class _ExpandableHtmlState extends State<ExpandableHtml> {
  bool isExpanded = false;
  String? _selectedText;
  final _regionKey = GlobalKey<SelectableRegionState>();

  void _toggle() {
    if (_selectedText?.isNotEmpty ?? false) {
      _selectedText = null;
      _regionKey.currentState?.clearSelection();
      return;
    }
    setState(() => isExpanded = !isExpanded);
  }

  @override
  Widget build(BuildContext context) {
    return SelectableRegion(
      key: _regionKey,
      selectionControls: MaterialTextSelectionControls(),
      onSelectionChanged: (content) => _selectedText = content?.plainText,
      child: GestureDetector(
        onTap: _toggle,
        behavior: .translucent,
        child: AnimatedSize(
          duration: kDurationMd,
          curve: Curves.fastOutSlowIn,
          alignment: .topCenter,
          child: Column(
            mainAxisSize: .min,
            children: [
              ConstrainedBox(
                constraints: BoxConstraints(
                  maxHeight: isExpanded
                      ? double.infinity
                      : widget.collapsedHeight,
                ),
                child: ShaderMask(
                  blendMode: .dstIn,
                  shaderCallback: (bounds) => LinearGradient(
                    begin: .topCenter,
                    end: .bottomCenter,
                    colors: [
                      Colors.black,
                      if (isExpanded) Colors.black else Colors.transparent,
                    ],
                    stops: const [0.8, 1.0],
                  ).createShader(bounds),
                  child: HtmlText(
                    data: widget.data,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: Theme.of(context).colorScheme.onSurface,
                    ),
                  ),
                ),
              ),
              Icon(
                isExpanded
                    ? Icons.keyboard_arrow_up
                    : Icons.keyboard_arrow_down,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
