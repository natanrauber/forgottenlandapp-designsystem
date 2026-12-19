import 'package:flutter/material.dart';
import 'package:forgottenlandapp_designsystem/designsystem.dart';

/// Portfolio built from the actual design-system widgets and tokens —
/// nothing here is recreated in another technology. Only the page
/// scaffolding (header, headings, cards, grid) is portfolio layout,
/// styled with the same tokens so it reads as one system; every
/// component shown is the real DS widget, rendered by appTheme().
void main() => runApp(const PortfolioApp());

class PortfolioApp extends StatefulWidget {
  const PortfolioApp({super.key});

  @override
  State<PortfolioApp> createState() => _PortfolioAppState();
}

class _PortfolioAppState extends State<PortfolioApp> {
  Brightness _brightness = Brightness.dark;
  String _segment = 'All';
  String _world = 'All worlds';
  final TextEditingController _search = TextEditingController();

  bool get _light => _brightness == Brightness.light;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => MaterialApp(
        debugShowCheckedModeBanner: false,
        title: 'Forgotten Land — Design System',
        theme: appTheme(_brightness),
        themeAnimationDuration: const Duration(milliseconds: 250),
        home: Scaffold(
          appBar: AppBar(
            centerTitle: false,
            titleSpacing: AppSpacing.xl,
            title: const Row(
              children: <Widget>[
                Text('Forgotten Land',
                    style: TextStyle(
                        color: AppColors.black,
                        fontSize: AppTypography.title,
                        fontWeight: FontWeight.w700,
                        height: 1.2)),
                SizedBox(width: AppSpacing.md),
                Flexible(
                  child: Text('Design System',
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                          color: Color(0xA6000000),
                          fontSize: AppTypography.body,
                          height: 1.2)),
                ),
              ],
            ),
            actions: <Widget>[
              _themeSwitch(),
              const SizedBox(width: AppSpacing.xl),
            ],
          ),
          body: Builder(
            builder: (BuildContext context) => SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(
                  AppSpacing.xl, AppSpacing.xxxl, AppSpacing.xl, 64),
              child: Center(
                child: ConstrainedBox(
                  constraints:
                      const BoxConstraints(maxWidth: AppBreakpoints.wide),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      _hero(context),
                      _section(
                          context,
                          'Color',
                          'AppColors — warm-harmonized palette, shared by '
                              'both themes. Primary unchanged.',
                          _colors(context)),
                      _section(
                          context,
                          'Surfaces',
                          'AppThemeTokens — the only values that differ '
                              'per theme.',
                          _surfaces(context)),
                      _section(context, 'Typography',
                          'AppTypography · Martian Mono', _typography(context)),
                      _section(
                          context,
                          'Spacing · Radius · Breakpoints · Icons',
                          null,
                          _tokens(context)),
                      _section(
                          context,
                          'Components',
                          'Real DS widgets. Buttons, text field, dropdown '
                              'and segmented control share AppSize.control = 48.',
                          _components(context)),
                      _section(
                          context,
                          'EventStyle',
                          'Level up green · level down and death share the '
                              'same red · provisional clock orange.',
                          _events(context)),
                      _footer(context),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      );

  /// Sun/moon switch in the app header style: dark track, primary
  /// thumb, same in both themes.
  Widget _themeSwitch() => Semantics(
        button: true,
        label: 'Toggle light/dark theme',
        child: GestureDetector(
          onTap: () => setState(
              () => _brightness = _light ? Brightness.dark : Brightness.light),
          child: Container(
            width: 44,
            height: 24,
            decoration: BoxDecoration(
              color: AppColors.bgDefault,
              borderRadius: BorderRadius.circular(AppRadius.pill),
            ),
            child: AnimatedAlign(
              duration: const Duration(milliseconds: 200),
              alignment: _light ? Alignment.centerRight : Alignment.centerLeft,
              child: Container(
                width: 20,
                height: 20,
                margin: const EdgeInsets.all(AppSpacing.xxs),
                decoration: const BoxDecoration(
                    color: AppColors.primary, shape: BoxShape.circle),
                child: Icon(_light ? Icons.wb_sunny : Icons.nightlight_round,
                    size: 12, color: AppColors.black),
              ),
            ),
          ),
        ),
      );

  Widget _hero(BuildContext context) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          const Text('FORGOTTENLANDAPP-DESIGNSYSTEM · FEATURE/DS-VALUES-REVIEW',
              style: TextStyle(
                  color: AppColors.yellow,
                  fontSize: 9,
                  letterSpacing: 1.4,
                  height: 1.6)),
          const SizedBox(height: AppSpacing.sm),
          Text('One system,\ntwo themes.',
              style: TextStyle(
                  fontSize: 32,
                  height: 1.2,
                  fontWeight: FontWeight.w700,
                  color: context.colors.textPrimary)),
          const SizedBox(height: AppSpacing.sm),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
                'Accents harmonized with the primary amber (unchanged), '
                'surfaces warm charcoal / parchment. Only panel/card '
                'surfaces and the text on them change between light and '
                'dark; header and background stay identical. Flip the switch ↑',
                style: _sub(context)),
          ),
        ],
      );

  TextStyle _sub(BuildContext context) => TextStyle(
      fontSize: AppTypography.body,
      height: 1.6,
      color: context.colors.textSecondary);

  Widget _section(
          BuildContext context, String title, String? sub, Widget child) =>
      Padding(
        padding: const EdgeInsets.only(top: 40),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title,
                style: TextStyle(
                    fontSize: 18,
                    height: 1.3,
                    fontWeight: FontWeight.w700,
                    color: context.colors.textPrimary)),
            if (sub != null) ...<Widget>[
              const SizedBox(height: AppSpacing.xs),
              Text(sub, style: _sub(context)),
            ],
            const SizedBox(height: AppSpacing.lg),
            child,
          ],
        ),
      );

  Color _line(BuildContext context) =>
      context.colors.textPrimary.withValues(alpha: 0.08);

  Widget _card(BuildContext context, String title, Widget child) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.bgPaper,
          border: Border.all(color: _line(context)),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(title,
                style: TextStyle(
                    fontSize: AppTypography.subtitle,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: context.colors.textPrimary)),
            const SizedBox(height: AppSpacing.sm),
            child,
          ],
        ),
      );

  /// Responsive grid like the HTML auto-fill minmax(240px, 1fr):
  /// equal-width columns, equal-height rows.
  Widget _grid(List<Widget> children, {double minWidth = 240}) => LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int columns = ((constraints.maxWidth + AppSpacing.md) /
                  (minWidth + AppSpacing.md))
              .floor()
              .clamp(1, children.length)
              .toInt();
          return Column(
            children: <Widget>[
              for (int i = 0; i < children.length; i += columns) ...<Widget>[
                if (i > 0) const SizedBox(height: AppSpacing.md),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      for (int j = 0; j < columns; j++) ...<Widget>[
                        if (j > 0) const SizedBox(width: AppSpacing.md),
                        Expanded(
                            child: i + j < children.length
                                ? children[i + j]
                                : const SizedBox()),
                      ],
                    ],
                  ),
                ),
              ],
            ],
          );
        },
      );

  String _hex(Color color) =>
      '#${color.toARGB32().toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';

  Widget _swatch(BuildContext context, String name, Color color,
          [String? note]) =>
      Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.bgPaper,
          border: Border.all(color: _line(context)),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              height: 56,
              decoration: BoxDecoration(
                color: color,
                border: Border.all(color: _line(context)),
                borderRadius: BorderRadius.circular(AppRadius.row),
              ),
            ),
            const SizedBox(height: AppSpacing.sm),
            Text(name,
                style: TextStyle(
                    fontSize: AppTypography.body,
                    height: 1.4,
                    fontWeight: FontWeight.w600,
                    color: context.colors.textPrimary)),
            Text(note ?? _hex(color),
                style: TextStyle(
                    fontSize: AppTypography.small,
                    height: 1.6,
                    color: context.colors.textSecondary)),
          ],
        ),
      );

  Widget _colors(BuildContext context) => _grid(<Widget>[
        _swatch(context, 'primary', AppColors.primary),
        _swatch(context, 'blue', AppColors.blue),
        _swatch(context, 'green', AppColors.green),
        _swatch(context, 'red', AppColors.red),
        _swatch(context, 'yellow', AppColors.yellow),
        _swatch(context, 'lightBlue', AppColors.lightBlue),
        _swatch(context, 'orange', AppColors.orange),
        _swatch(context, 'black87', AppColors.black87, '#000000DD'),
      ]);

  Widget _surfaces(BuildContext context) {
    final String theme = _light ? 'light' : 'dark';
    return _grid(<Widget>[
      _swatch(context, 'bgDefault', context.colors.bgDefault,
          '${_hex(context.colors.bgDefault)} · $theme'),
      _swatch(context, 'bgPaper', context.colors.bgPaper,
          '${_hex(context.colors.bgPaper)} · $theme'),
      _swatch(context, 'bgHover', context.colors.bgHover,
          '${_hex(context.colors.bgHover)} · $theme'),
      _swatch(context, 'textPrimary', context.colors.textPrimary,
          '${_hex(context.colors.textPrimary)} · $theme'),
      _swatch(context, 'textSecondary', context.colors.textSecondary,
          '${_hex(context.colors.textSecondary)} · $theme'),
    ]);
  }

  Widget _typography(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.bgPaper,
          border: Border.all(color: _line(context)),
          borderRadius: BorderRadius.circular(AppRadius.card),
        ),
        child: Column(
          children: <Widget>[
            for (final (String, double) t in <(String, double)>[
              ('small', AppTypography.small),
              ('body', AppTypography.body),
              ('bodyLarge', AppTypography.bodyLarge),
              ('subtitle', AppTypography.subtitle),
              ('title', AppTypography.title),
              ('heading', AppTypography.heading),
            ])
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: AppSpacing.legacy5),
                decoration: BoxDecoration(
                    border: Border(bottom: BorderSide(color: _line(context)))),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.baseline,
                  textBaseline: TextBaseline.alphabetic,
                  children: <Widget>[
                    Expanded(
                      child: Text('Rookgaard ${t.$1}',
                          style: TextStyle(
                              fontSize: t.$2,
                              height: 1.4,
                              color: context.colors.textPrimary)),
                    ),
                    Text('${t.$2.toInt()}px',
                        style: TextStyle(
                            fontSize: AppTypography.small,
                            color: context.colors.textSecondary)),
                  ],
                ),
              ),
          ],
        ),
      );

  Widget _tokenRow(
          BuildContext context, Widget leading, String name, String value) =>
      Padding(
        padding: const EdgeInsets.symmetric(vertical: AppSpacing.xs),
        child: Row(
          children: <Widget>[
            leading,
            const SizedBox(width: AppSpacing.md),
            Expanded(
                child: Text(name,
                    style: TextStyle(
                        fontSize: AppTypography.body,
                        height: 1.4,
                        color: context.colors.textPrimary))),
            Text(value,
                style: TextStyle(
                    fontSize: AppTypography.small,
                    color: context.colors.textSecondary)),
          ],
        ),
      );

  Widget _tokens(BuildContext context) => _grid(<Widget>[
        _card(
            context,
            'AppSpacing',
            Column(children: <Widget>[
              for (final (String, double) s in <(String, double)>[
                ('xxs', AppSpacing.xxs),
                ('xs', AppSpacing.xs),
                ('sm', AppSpacing.sm),
                ('md', AppSpacing.md),
                ('lg', AppSpacing.lg),
                ('xl', AppSpacing.xl),
                ('xxl', AppSpacing.xxl),
                ('xxxl', AppSpacing.xxxl),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(children: <Widget>[
                    SizedBox(
                        width: 36,
                        child: Text(s.$1,
                            style: TextStyle(
                                fontSize: AppTypography.small,
                                color: context.colors.textSecondary))),
                    Container(
                        width: s.$2 * 3,
                        height: AppSpacing.sm,
                        decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(2))),
                    const SizedBox(width: AppSpacing.md),
                    Text('${s.$2.toInt()}',
                        style: TextStyle(
                            fontSize: AppTypography.small,
                            color: context.colors.textSecondary)),
                  ]),
                ),
            ])),
        _card(
            context,
            'AppRadius',
            Column(children: <Widget>[
              for (final (String, double) r in <(String, double)>[
                ('card', AppRadius.card),
                ('panel', AppRadius.panel),
                ('row', AppRadius.row),
                ('pill', AppRadius.pill),
              ])
                _tokenRow(
                    context,
                    Container(
                        width: 44,
                        height: 28,
                        decoration: BoxDecoration(
                            color: AppColors.primary,
                            borderRadius: BorderRadius.circular(r.$2))),
                    r.$1,
                    '${r.$2.toInt()}'),
            ])),
        _card(
            context,
            'AppBreakpoints',
            Column(children: <Widget>[
              for (final (String, double) b in <(String, double)>[
                ('narrow', AppBreakpoints.narrow),
                ('menu', AppBreakpoints.menu),
                ('sidebar', AppBreakpoints.sidebar),
                ('wide', AppBreakpoints.wide),
              ])
                _tokenRow(context, const SizedBox(width: AppSpacing.xs), b.$1,
                    '${b.$2.toInt()}'),
            ])),
        _card(
            context,
            'AppIconSize · AppSize',
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                for (final (String, double) i in <(String, double)>[
                  ('md', AppIconSize.md),
                  ('lg', AppIconSize.lg),
                ]) ...<Widget>[
                  Column(children: <Widget>[
                    Icon(Icons.star, size: i.$2, color: AppColors.primary),
                    const SizedBox(height: AppSpacing.xs),
                    Text('${i.$1} ${i.$2.toInt()}',
                        style: TextStyle(
                            fontSize: AppTypography.small,
                            color: context.colors.textSecondary)),
                  ]),
                  const SizedBox(width: AppSpacing.lg),
                ],
                Text('control ${AppSize.control.toInt()}',
                    style: TextStyle(
                        fontSize: AppTypography.small,
                        color: context.colors.textSecondary)),
              ],
            )),
      ]);

  Widget _components(BuildContext context) => _grid(<Widget>[
        _card(
            context,
            'PrimaryButton / SecondaryButton',
            Row(children: <Widget>[
              Expanded(child: PrimaryButton(text: 'Search', onTap: () {})),
              const SizedBox(width: AppSpacing.sm),
              Expanded(child: SecondaryButton(text: 'Clear', onTap: () {})),
            ])),
        _card(context, 'CustomTextField',
            CustomTextField(label: 'Search character…', controller: _search)),
        _card(
            context,
            'CustomDropdown',
            CustomDropdown<String>(
              labelText: 'World',
              itemList: const <String>['All worlds', 'Antica', 'Refugia'],
              selectedItem: _world,
              onChanged: (String? v) => setState(() => _world = v ?? _world),
            )),
        _card(
            context,
            'AppSegmentedControl',
            AppSegmentedControl<String>(
              segments: const <AppSegment<String>>[
                AppSegment<String>(value: 'All', label: 'All'),
                AppSegment<String>(value: 'Normal', label: 'Normal'),
                AppSegment<String>(value: 'Bosses', label: 'Bosses'),
                AppSegment<String>(value: 'Quest', label: 'Quest'),
              ],
              selected: _segment,
              onChanged: (String? v) =>
                  setState(() => _segment = v ?? _segment),
            )),
        _card(
            context,
            'SectionHeader · LiveDot',
            const Row(children: <Widget>[
              LiveDot(),
              SizedBox(width: AppSpacing.sm),
              Expanded(child: SectionHeader('Online now')),
              Text('320', style: TextStyle(fontSize: AppTypography.small)),
            ])),
        _card(
            context,
            'LoadingIndicator · Shimmer',
            Shimmer(
              child: Row(children: <Widget>[
                const SizedBox(
                    width: 20, height: 20, child: LoadingIndicator()),
                const SizedBox(width: AppSpacing.lg),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      ShimmerLoading(
                        isLoading: true,
                        child: Container(
                            height: AppSpacing.md,
                            decoration: BoxDecoration(
                                color: context.colors.bgHover,
                                borderRadius:
                                    BorderRadius.circular(AppRadius.row))),
                      ),
                      const SizedBox(height: AppSpacing.sm),
                      FractionallySizedBox(
                        alignment: Alignment.centerLeft,
                        widthFactor: 0.6,
                        child: ShimmerLoading(
                          isLoading: true,
                          child: Container(
                              height: AppSpacing.md,
                              decoration: BoxDecoration(
                                  color: context.colors.bgHover,
                                  borderRadius:
                                      BorderRadius.circular(AppRadius.row))),
                        ),
                      ),
                    ],
                  ),
                ),
              ]),
            )),
        _card(
            context,
            'EmptyState',
            const Padding(
              padding: EdgeInsets.symmetric(vertical: AppSpacing.xxl),
              child: EmptyState(
                  message: 'No results found',
                  leading: Icon(Icons.search, size: 26)),
            )),
        _card(
            context,
            'ClickableContainer',
            Column(children: <Widget>[
              _clickRow(context, Icons.star, 'Highscores'),
              _clickRow(context, Icons.schedule, 'Events'),
            ])),
        _card(
            context,
            'BetterText',
            const BetterText(
                '<b>John Doe<b> reached <primary>level 40<primary>')),
        _card(context, 'ErrorBuilder',
            ErrorBuilder('Something went wrong', onTapReload: () {})),
      ]);

  Widget _clickRow(BuildContext context, IconData icon, String label) =>
      ClickableContainer(
        onTap: () {},
        height: 36,
        padding: const EdgeInsets.symmetric(horizontal: AppSpacing.sm),
        alignment: Alignment.centerLeft,
        hoverColor: context.colors.bgHover,
        decoration:
            BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.row)),
        child: Row(children: <Widget>[
          Icon(icon, size: AppIconSize.md, color: AppColors.primary),
          const SizedBox(width: AppSpacing.sm),
          Expanded(
              child: Text(label,
                  style: TextStyle(
                      fontSize: AppTypography.body,
                      height: 1.4,
                      color: context.colors.textPrimary))),
          Text('›', style: TextStyle(color: context.colors.textSecondary)),
        ]),
      );

  Widget _events(BuildContext context) => Container(
        padding: const EdgeInsets.all(AppSpacing.lg),
        decoration: BoxDecoration(
          color: context.colors.bgPaper,
          border: Border.all(color: _line(context)),
          borderRadius: BorderRadius.circular(AppRadius.panel),
        ),
        child: Column(
          children: <Widget>[
            _eventRow(context, 'advancement', '+1 level', 'Antica · Today',
                provisional: true),
            _eventRow(context, 'regression', '-1 level', 'Antica · Today',
                provisional: true),
            _eventRow(
                context, 'death', 'Death', 'Died at Level 39 by minotaur.'),
          ],
        ),
      );

  Widget _eventRow(BuildContext context, String type, String value, String sub,
      {bool provisional = false}) {
    final EventStyle style = EventStyle.of(type);
    return ClickableContainer(
      onTap: () {},
      padding: const EdgeInsets.all(AppSpacing.sm),
      hoverColor: context.colors.bgHover,
      decoration:
          BoxDecoration(borderRadius: BorderRadius.circular(AppRadius.row)),
      child: Row(
        children: <Widget>[
          Icon(style.icon, size: AppIconSize.lg, color: style.color),
          const SizedBox(width: AppSpacing.md),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text('John Doe',
                    style: TextStyle(
                        fontSize: AppTypography.body,
                        height: 1.4,
                        fontWeight: FontWeight.w700,
                        color: context.colors.textPrimary)),
                Row(children: <Widget>[
                  Flexible(
                    child: Text(sub,
                        style: TextStyle(
                            fontSize: AppTypography.small,
                            height: 1.6,
                            color: context.colors.textSecondary)),
                  ),
                  if (provisional) ...<Widget>[
                    const SizedBox(width: AppSpacing.xs),
                    const Icon(Icons.schedule,
                        size: 12, color: AppColors.orange),
                  ],
                ]),
              ],
            ),
          ),
          Text(value,
              style: TextStyle(
                  fontSize: AppTypography.body,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                  color: style.color)),
        ],
      ),
    );
  }

  Widget _footer(BuildContext context) => Container(
        margin: const EdgeInsets.only(top: 48),
        padding: const EdgeInsets.only(top: AppSpacing.lg),
        decoration: BoxDecoration(
            border: Border(top: BorderSide(color: _line(context)))),
        child: Row(children: <Widget>[
          Expanded(
            child: Text('Forgotten Land DS · tokens, components, light/dark',
                style: _sub(context)),
          ),
          const Text('forgottenland.com.br',
              style: TextStyle(
                  fontSize: AppTypography.body,
                  height: 1.6,
                  color: AppColors.blue)),
        ]),
      );
}
