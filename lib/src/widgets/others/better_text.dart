import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher_string.dart';

import '../../theme/tokens.dart';

/// Tag styles resolved from the ambient brightness tokens (Phase E),
/// so `<primary>`/`<blue>`/`<red>` etc. pass AA in light mode too.
/// `<white>` means primary text (white on dark, near-black on light).
Map<String, Map<String, dynamic>> _tagsFor(AppThemeTokens colors) =>
    <String, Map<String, dynamic>>{
      '<sb>': <String, dynamic>{
        'regex': '<sb>(.*?)<sb>',
        'style': const TextStyle(fontWeight: FontWeight.w600),
      },
      '<b>': <String, dynamic>{
        'regex': '<b>(.*?)<b>',
        'style': const TextStyle(fontWeight: FontWeight.w700),
      },
      '<primary>': <String, dynamic>{
        'regex': '<primary>(.*?)<primary>',
        'style': TextStyle(
            color: colors.primary, decorationColor: colors.primary),
      },
      '<p>': <String, dynamic>{
        'regex': '<p>(.*?)<p>',
        'style': TextStyle(
            color: colors.primary, decorationColor: colors.primary),
      },
      '<blue>': <String, dynamic>{
        'regex': '<blue>(.*?)<blue>',
        'style': TextStyle(color: colors.link, decorationColor: colors.link),
      },
      '<lBlue>': <String, dynamic>{
        'regex': '<lBlue>(.*?)<lBlue>',
        'style': TextStyle(color: colors.info, decorationColor: colors.info),
      },
      '<green>': <String, dynamic>{
        'regex': '<green>(.*?)<green>',
        'style':
            TextStyle(color: colors.success, decorationColor: colors.success),
      },
      '<yellow>': <String, dynamic>{
        'regex': '<yellow>(.*?)<yellow>',
        'style':
            TextStyle(color: colors.warning, decorationColor: colors.warning),
      },
      '<orange>': <String, dynamic>{
        'regex': '<orange>(.*?)<orange>',
        'style': TextStyle(
            color: colors.orangeText, decorationColor: colors.orangeText),
      },
      '<red>': <String, dynamic>{
        'regex': '<red>(.*?)<red>',
        // Text token: the danger red fails AA for small text on
        // bgPaper in both modes; dangerText is the audited value.
        'style': TextStyle(
            color: colors.dangerText, decorationColor: colors.dangerText),
      },
      '<white>': <String, dynamic>{
        'regex': '<white>(.*?)<white>',
        'style': TextStyle(
            color: colors.textPrimary,
            decorationColor: colors.textPrimary),
      },
      '<small>': <String, dynamic>{
        'regex': '<small>(.*?)<small>',
        'style': const TextStyle(fontSize: 12),
      },
      '<u>': <String, dynamic>{
        'regex': '<u>(.*?)<u>',
        'style': const TextStyle(decoration: TextDecoration.underline),
      },
      '<a>': <String, dynamic>{
        'regex': '<a>(.*?)<a>',
        'style': TextStyle(
          color: colors.link,
          decorationColor: colors.link,
          decoration: TextDecoration.underline,
        ),
      },
    };

/// This text support tags to change text style
///
/// * usage:
///   * `<tag>text<tag>`, e.g., `<b>text<b>`
/// * tags:
///   * semi-bold (w600): `<sb>text<sb>`
///   * bold (w700): `<b>text<b>`
///   * primary color: `<primary>text<primary>`
///   * blue: `<blue>text<blue>`
///   * green: `<green>text<green>`
///   * size 16: `<small>text<small>` TODO: make size tags dynamic
class BetterText extends StatelessWidget {
  const BetterText(
    this.text, {
    super.key,
    this.style,
    this.textAlign,
    this.textDirection,
    this.maxLines,
    this.selectable = true,
    this.hyperlink,
  });

  final String text;
  final TextStyle? style;
  final TextAlign? textAlign;
  final TextDirection? textDirection;
  final int? maxLines;
  final bool selectable; // overflow does not work with selectable
  final String? hyperlink;

  @override
  Widget build(BuildContext context) => selectable
      ? SelectableText.rich(
          _buildTextSpan(context),
          textAlign: textAlign,
          textDirection: textDirection,
          maxLines: maxLines,
          style: style,
          scrollPhysics: const NeverScrollableScrollPhysics(),
        )
      : Text.rich(
          _buildTextSpan(context),
          textAlign: textAlign,
          textDirection: textDirection,
          maxLines: maxLines,
          style: style,
        );

  TextSpan _buildTextSpan(BuildContext context) {
    final Map<String, Map<String, dynamic>> tags = _tagsFor(context.colors);
    Pattern pattern;
    List<InlineSpan> children;

    pattern = RegExp(
      tags.keys.map((String key) => tags[key]!['regex'] as String).join('|'),
      multiLine: true,
    );
    children = <InlineSpan>[];

    _applyStyles(pattern, children, tags);

    return TextSpan(style: style, children: children);
  }

  String _applyStyles(Pattern pattern, List<InlineSpan> children,
          Map<String, Map<String, dynamic>> tags) =>
      text.splitMapJoin(
        pattern,
        onMatch: (Match match) {
          String? formattedText = match[0];
          TextStyle newStyle = const TextStyle();
          GestureRecognizer? recognizer;

          for (final String tag in tags.keys) {
            if (RegExp(tags[tag]!['regex']! as String).hasMatch(match[0]!)) {
              formattedText = formattedText?.replaceAll(tag, '');
              newStyle = newStyle.merge(tags[tag]!['style'] as TextStyle);
              if (tag == '<a>' && hyperlink != null) {
                recognizer = TapGestureRecognizer()..onTap = () => launchUrlString(hyperlink!);
              }
            }
          }

          if (formattedText != null && formattedText.isNotEmpty) {
            children.add(
              TextSpan(
                text: formattedText,
                style: newStyle,
                recognizer: recognizer,
              ),
            );
          }

          return '';
        },
        onNonMatch: (String text) {
          if (text.isNotEmpty) children.add(TextSpan(text: text, style: style));
          return '';
        },
      );
}
