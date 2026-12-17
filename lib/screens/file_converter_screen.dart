import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class FileConverterScreen extends StatefulWidget {
  final ValueChanged<String>? onNotify;

  const FileConverterScreen({super.key, this.onNotify});

  @override
  State<FileConverterScreen> createState() => _FileConverterScreenState();
}

class _FileConverterScreenState extends State<FileConverterScreen> {
  String _format = 'MP4';
  String _msg = 'Select target format and run conversion';

  void _convert() {
    setState(() => _msg = 'Converted sample file to $_format');
    widget.onNotify?.call('File converted to $_format');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text('File Converter', style: Theme.of(context).textTheme.headlineSmall),
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          DropdownButtonFormField<String>(
            value: _format,
            dropdownColor: LinksfareTheme.surfaceDark,
            decoration: InputDecoration(
              labelText: 'Target Format',
              filled: true,
              fillColor: LinksfareTheme.surfaceDark,
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
            ),
            items: const [
              DropdownMenuItem(value: 'MP4', child: Text('MP4')),
              DropdownMenuItem(value: 'MP3', child: Text('MP3')),
              DropdownMenuItem(value: 'PNG', child: Text('PNG')),
            ],
            onChanged: (v) {
              if (v != null) setState(() => _format = v);
            },
          ),
          const SizedBox(height: 12),
          FilledButton(onPressed: _convert, child: const Text('Convert Local File')),
          const SizedBox(height: 12),
          Text(_msg, style: const TextStyle(color: LinksfareTheme.mintSoft)),
        ],
      ),
    );
  }
}
