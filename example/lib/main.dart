import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_design_icons_flutter/material_design_icons_flutter.dart';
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
        home: SelectionArea(child: Scaffold(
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
                          'PlayerEntryCard',
                          'One base for events and highscores — only the '
                              'leading (icon / rank) and accent colors differ.',
                          _playerRows(context)),
                      _section(
                          context,
                          'EventCalendarCard',
                          'Titled panel of two-line event rows. The DS '
                              'renders strings only; dates and status stay '
                              'in the client.',
                          _eventCalendar(context)),
                      _section(context, 'Icons',
                          'Every icon used in app + DS.', _icons(context)),
                      _footer(context),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
        ),
      );

  Widget _themeSwitch() => ThemeSwitch(
        isLight: _light,
        onChanged: (bool v) =>
            setState(() => _brightness = v ? Brightness.light : Brightness.dark),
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
        padding: const EdgeInsets.only(top: 56),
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
            const SizedBox(height: AppSpacing.xl),
            child,
          ],
        ),
      );

  Color _line(BuildContext context) =>
      context.colors.textPrimary.withValues(alpha: 0.08);

  Widget _card(BuildContext context, String title, Widget child) => Container(
        padding: const EdgeInsets.all(AppSpacing.xl),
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
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      );

  /// Responsive grid like the HTML auto-fill minmax(240px, 1fr):
  /// equal-width columns, equal-height rows.
  Widget _grid(List<Widget> children, {double minWidth = 240}) => LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          final int columns = ((constraints.maxWidth + AppSpacing.lg) /
                  (minWidth + AppSpacing.lg))
              .floor()
              .clamp(1, children.length)
              .toInt();
          return Column(
            children: <Widget>[
              for (int i = 0; i < children.length; i += columns) ...<Widget>[
                if (i > 0) const SizedBox(height: AppSpacing.lg),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: <Widget>[
                      for (int j = 0; j < columns; j++) ...<Widget>[
                        if (j > 0) const SizedBox(width: AppSpacing.lg),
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
      '#${color.value.toRadixString(16).padLeft(8, '0').substring(2).toUpperCase()}';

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
                    const EdgeInsets.symmetric(vertical: AppSpacing.compact),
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
                ('compact', AppSpacing.compact),
              ])
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 3),
                  child: Row(children: <Widget>[
                    SizedBox(
                        width: 56,
                        child: Text(s.$1,
                            textAlign: TextAlign.right,
                            maxLines: 1,
                            softWrap: false,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                                fontSize: AppTypography.small,
                                color: context.colors.textSecondary))),
                    const SizedBox(width: AppSpacing.md),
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
            Wrap(
              crossAxisAlignment: WrapCrossAlignment.end,
              children: <Widget>[
                for (final (String, double) i in <(String, double)>[
                  ('xs', AppIconSize.xs),
                  ('sm', AppIconSize.sm),
                  ('md', AppIconSize.md),
                  ('lg', AppIconSize.lg),
                  ('xl', AppIconSize.xl),
                  ('xxl', AppIconSize.xxl),
                  ('menu', AppIconSize.menu),
                  ('feature', AppIconSize.feature),
                  ('empty', AppIconSize.empty),
                ]) ...<Widget>[
                  Column(children: <Widget>[
                    Icon(CupertinoIcons.star_fill, size: i.$2, color: AppColors.primary),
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

  Widget _components(BuildContext context) => _grid(minWidth: 340, <Widget>[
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
              isScrollable: true,
              segments: const <AppSegment<String>>[
                AppSegment<String>(value: 'All', label: 'All'),
                AppSegment<String>(value: 'Normal', label: 'Normal'),
                AppSegment<String>(value: 'Bosses', label: 'Bosses'),
                AppSegment<String>(value: 'Quest', label: 'Quest'),
                AppSegment<String>(value: 'Inaccessible', label: 'Inaccessible'),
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
                  leading: Icon(CupertinoIcons.search, size: AppIconSize.xxl)),
            )),
        _card(
            context,
            'ClickableContainer',
            Column(children: <Widget>[
              _clickRow(context, CupertinoIcons.star_fill, 'Highscores'),
              _clickRow(context, CupertinoIcons.clock, 'Events'),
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
        height: 44,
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

  Widget _playerRows(BuildContext context) => _grid(minWidth: 340, <Widget>[
        _card(
            context,
            'Events',
            Column(children: <Widget>[
              _eventRow(context, 0, 'advancement', '+1 level', 'Antica · Today',
                  provisional: true),
              _eventRow(context, 1, 'regression', '-1 level', 'Antica · Today',
                  provisional: true),
              _eventRow(context, 2, 'death', 'Death',
                  'Died at Level 39 by minotaur.'),
            ])),
        _card(
            context,
            'Highscores',
            Column(children: <Widget>[
              _highscoreRow(context, 0, '1', 'Experience <blue>1,234,567<blue>'),
              _highscoreRow(context, 1, '2', 'Online time <yellow>3h20m<yellow>'),
              _highscoreRow(context, 2, '3', 'Total points <green>+42<green>'),
            ])),
      ]);

  Widget _eventCalendar(BuildContext context) =>
      const EventCalendarCard(
        title: 'Events calendar',
        spacing: 0,
        entries: <EventCalendarEntry>[
          EventCalendarEntry(
            name: 'Winterlight Solstice',
            detail: 'Then 1 week of 2x respawn & regen',
            range: 'Dec 22 - Jan 10',
            status: 'Tomorrow',
            icon: CupertinoIcons.snow,
            color: AppColors.lightBlue,
          ),
          EventCalendarEntry(
            name: 'Double XP & Skill',
            detail: 'Offline training also doubled',
            range: 'Dec 23-28',
            status: 'In 2 days',
            icon: CupertinoIcons.bolt_fill,
            color: AppColors.yellow,
          ),
        ],
      );

  Widget _rowText(BuildContext context, String title, String sub) => Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(title,
              style: TextStyle(
                  fontSize: AppTypography.body,
                  height: 1.4,
                  fontWeight: FontWeight.w700,
                  color: context.colors.textPrimary)),
          BetterText(sub,
              selectable: false,
              style: TextStyle(
                  fontSize: AppTypography.small,
                  height: 1.6,
                  color: context.colors.textSecondary)),
        ],
      );

  Widget _eventRow(BuildContext context, int index, String type, String value,
      String sub,
      {bool provisional = false}) {
    final EventStyle style = EventStyle.of(type);
    return PlayerEntryCard(
      index: index,
      itemCount: 3,
      onTap: () {},
      leading: Icon(style.icon, size: AppIconSize.lg, color: style.color),
      child: Row(children: <Widget>[
        Expanded(
            child: _rowText(context, 'John Doe',
                provisional ? '$sub  ◷' : sub)),
        Text(value,
            style: TextStyle(
                fontSize: AppTypography.body,
                height: 1.4,
                fontWeight: FontWeight.w700,
                color: style.color)),
      ]),
    );
  }

  Widget _highscoreRow(
          BuildContext context, int index, String rank, String value) =>
      PlayerEntryCard(
        index: index,
        itemCount: 3,
        onTap: () {},
        child: Row(children: <Widget>[
          RankBadge(rank),
          const SizedBox(width: AppSpacing.sm),
          Expanded(child: _rowText(context, 'John Doe', '40 Antica')),
          BetterText(value, selectable: false),
        ]),
      );

  Widget _icons(BuildContext context) {
    final List<(String, IconData)> icons = <(String, IconData)>[
      ('house_fill', CupertinoIcons.house_fill),
      ('chart_bar', CupertinoIcons.chart_bar_alt_fill),
      ('bolt_fill', CupertinoIcons.bolt_fill),
      ('snow', CupertinoIcons.snow),
      ('trophy', FontAwesomeIcons.trophy),
      ('clock_fill', CupertinoIcons.clock_fill),
      ('bell', CupertinoIcons.bell_fill),
      ('check', CupertinoIcons.check_mark_circled_solid),
      ('person', CupertinoIcons.person_fill),
      ('money', CupertinoIcons.money_dollar_circle_fill),
      ('book_fill', CupertinoIcons.book_fill),
      ('doc', CupertinoIcons.doc_text_fill),
      ('paw_solid', CupertinoIcons.paw_solid),
      ('shield', CupertinoIcons.shield_lefthalf_fill),
      ('search', CupertinoIcons.search),
      ('share_solid', CupertinoIcons.share_solid),
      ('chevron_down', CupertinoIcons.chevron_down),
      ('chevron_up', CupertinoIcons.chevron_up),
      ('chevron_right', CupertinoIcons.chevron_right),
      ('eye', CupertinoIcons.eye_fill),
      ('link', CupertinoIcons.link),
      ('photo', CupertinoIcons.photo_on_rectangle),
      ('arrow_up_right_square', CupertinoIcons.arrow_up_right_square),
      ('sun', CupertinoIcons.sun_max_fill),
      ('moon', CupertinoIcons.moon_fill),
      ('arrow_up_right', CupertinoIcons.arrow_up_right),
      ('arrow_down_right', CupertinoIcons.arrow_down_right),
      ('skull', MdiIcons.skull),
      ('clock', CupertinoIcons.clock),
      ('refresh', CupertinoIcons.refresh),
      ('info', CupertinoIcons.info_circle),
      ('copy', CupertinoIcons.doc_on_doc),
      ('circle', CupertinoIcons.circle),
    ];
    return _grid(minWidth: 150, <Widget>[
      for (final (String, IconData) i in icons)
        Container(
          padding: const EdgeInsets.all(AppSpacing.lg),
          decoration: BoxDecoration(
            color: context.colors.bgPaper,
            border: Border.all(color: _line(context)),
            borderRadius: BorderRadius.circular(AppRadius.card),
          ),
          child: Column(children: <Widget>[
            Icon(i.$2, size: AppIconSize.lg, color: AppColors.primary),
            const SizedBox(height: AppSpacing.sm),
            Text(i.$1,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                textAlign: TextAlign.center,
                style: TextStyle(
                    fontSize: AppTypography.small,
                    height: 1.4,
                    color: context.colors.textSecondary)),
          ]),
        ),
    ]);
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
