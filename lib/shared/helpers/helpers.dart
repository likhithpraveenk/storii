import 'package:intl/intl.dart';
import 'package:material_ui/material_ui.dart';
import 'package:storii/app/config/constants.dart';
import 'package:storii/app/init.dart';
import 'package:url_launcher/url_launcher.dart';

final _formatter = NumberFormat('#.#');

const _kib = 1024, _mib = _kib * 1024, _gib = _mib * 1024;
const _kb = 1000, _mb = _kb * 1000, _gb = _mb * 1000;

const _binaryUnits = [(_gib, 'GiB'), (_mib, 'MiB'), (_kib, 'KiB')];
const _decimalUnits = [(_gb, 'GB'), (_mb, 'MB'), (_kb, 'kB')];
const _bitrateUnits = [(_gb, 'Gbps'), (_mb, 'Mbps'), (_kb, 'kbps')];

String _formatValue(int value, List<(int, String)> units, String fallback) {
  for (final (size, label) in units) {
    if (value >= size) return '${_formatter.format(value / size)}$kNbsp$label';
  }
  return '$value$kNbsp$fallback';
}

String formatBytes(int? bytes, {bool useBinary = true}) {
  if (bytes == null) return '-';
  final units = useBinary ? _binaryUnits : _decimalUnits;
  return _formatValue(bytes, units, 'B');
}

String formatBitrate(int? bitrate) {
  if (bitrate == null) return '-';
  return _formatValue(bitrate, _bitrateUnits, 'bps');
}

Future<void> launchUrlHelper(BuildContext context, String url) async {
  final uri = Uri.parse(url);
  if (!await launchUrl(uri, mode: .externalApplication) && context.mounted) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(l10n.couldNotUrl(url))));
  }
}
