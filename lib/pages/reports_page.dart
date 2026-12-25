import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:my_money/pages/widgets/text_button.dart';
import 'package:my_money/pages/widgets/top_bar.dart';

class FintechReports extends StatefulWidget {
  const FintechReports({super.key});

  @override
  State<FintechReports> createState() => _FintechReportsState();
}

class _FintechReportsState extends State<FintechReports>
    with SingleTickerProviderStateMixin {
  late final TabController _controller;

  final List<String> _locations = ['Weekly', 'Monthly', 'Yearly', 'Custom'];
  int? _touchedIndex;

  final List<(String label, double value, Color color)> _items = const [
    ('Rent', 45, Colors.indigo),
    ('Food', 25, Colors.teal),
    ('Transit', 15, Colors.amber),
    ('Savings', 15, Colors.pink),
  ];

  @override
  void initState() {
    super.initState();
    _controller = TabController(length: _locations.length, vsync: this);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          FintechTopBar(
            title: "Reports & Analytics",
            subtitle: "Insights & Spending Trends",
            leading: IconButton(
              onPressed: () {},
              icon: Icon(Icons.sim_card_download_rounded),
            ),
          ),
          SizedBox(height: 15),
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary,
              borderRadius: BorderRadius.circular(15),
            ),
            child: TabBar(
              controller: _controller,
              isScrollable: true,
              tabAlignment: TabAlignment.start,

              dividerColor: Colors.transparent,
              indicatorSize: TabBarIndicatorSize.tab,
              indicator: BoxDecoration(
                borderRadius: BorderRadius.circular(11),
                color: Theme.of(context).colorScheme.secondary,
              ),

              labelPadding: const EdgeInsets.symmetric(horizontal: 16),
              tabs: _locations
                  .map((loc) => Tab(height: 40, text: loc))
                  .toList(),
            ),
          ),
          SizedBox(height: 15),
          SizedBox(
            height: 520,
            child: TabBarView(
              controller: _controller,
              children: _locations
                  .map(
                    (loc) => Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "$loc overview",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 15,
                          ),
                        ),
                        SizedBox(height: 10),
                        Container(
                          padding: EdgeInsets.all(15),
                          width: double.infinity,

                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            border: Border.all(
                              color: Colors.grey.withValues(alpha: 0.6),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                height:
                                    MediaQuery.of(context).size.width * 0.35,
                                width: MediaQuery.of(context).size.width * 0.35,
                                child: PieChart(
                                  duration: const Duration(milliseconds: 200),
                                  PieChartData(
                                    startDegreeOffset:
                                        -90, // Start at 12 o'clock instead of 3 o'clock
                                    sectionsSpace: 1,
                                    centerSpaceRadius: 20, // Donut hole radius
                                    pieTouchData: PieTouchData(
                                      touchCallback:
                                          (
                                            FlTouchEvent event,
                                            PieTouchResponse? response,
                                          ) {
                                            setState(() {
                                              if (!event
                                                      .isInterestedForInteractions ||
                                                  response == null ||
                                                  response.touchedSection ==
                                                      null) {
                                                _touchedIndex = null;
                                                return;
                                              }
                                              _touchedIndex = response
                                                  .touchedSection!
                                                  .touchedSectionIndex;
                                            });
                                          },
                                    ),
                                    sections: List.generate(_items.length, (i) {
                                      final (label, value, color) = _items[i];
                                      final isTouched = i == _touchedIndex;

                                      return PieChartSectionData(
                                        value: value,
                                        color: color,
                                        radius: isTouched ? 60 : 50,
                                        title:
                                            '$label\n${value.toStringAsFixed(0)}%',
                                        titleStyle: TextStyle(
                                          fontSize: isTouched ? 13 : 11,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                        titlePositionPercentageOffset: 0.55,
                                      );
                                    }),
                                  ),
                                ),
                              ),
                              Expanded(
                                child: SizedBox(
                                  height:
                                      MediaQuery.of(context).size.width * 0.35,

                                  child: ListView.separated(
                                    itemCount: _items.length,
                                    separatorBuilder: (_, __) =>
                                        const SizedBox(height: 5),
                                    itemBuilder: (BuildContext context, int index) {
                                      final (label, value, color) =
                                          _items[index];
                                      return Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.end,
                                        children: [
                                          Container(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                0.42,
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text(
                                                  label,
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                                Text(
                                                  '${value.toStringAsFixed(0)}%',
                                                  style: const TextStyle(
                                                    fontSize: 12,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),

                                          const SizedBox(height: 2),
                                          SizedBox(
                                            width:
                                                MediaQuery.of(
                                                  context,
                                                ).size.width *
                                                0.42,
                                            height: 10,

                                            child: LinearProgressIndicator(
                                              value:
                                                  value /
                                                  100, // Fixed at 0.8 (80%)
                                              minHeight: 12,
                                              color: color, // 80% filled part
                                              backgroundColor: Colors
                                                  .grey
                                                  .shade300, // 20% remaining part
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 15),
                        Expanded(
                          child: SizedBox(
                            height: MediaQuery.of(context).size.width * 0.8,

                            child: ListView.separated(
                              itemCount: _items.length,
                              separatorBuilder: (_, __) =>
                                  const SizedBox(height: 10),
                              itemBuilder: (BuildContext context, int index) {
                                final (label, value, color) = _items[index];
                                return Column(
                                  children: [
                                    Container(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.9,
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            label,
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.bold,
                                            ),
                                          ),
                                          Text(
                                            '${value.toStringAsFixed(0)}%',
                                            style: const TextStyle(
                                              fontSize: 14,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    const SizedBox(height: 2),
                                    SizedBox(
                                      width:
                                          MediaQuery.of(context).size.width *
                                          0.9,
                                      height: 15,
                                      child: LinearProgressIndicator(
                                        value:
                                            value / 100, // Fixed at 0.8 (80%)
                                        minHeight: 12,
                                        color: color, // 80% filled part
                                        backgroundColor: Colors
                                            .grey
                                            .shade300, // 20% remaining part
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                  .toList(),
            ),
          ),
          FintechTextButton(text: 'Download PDF', onPressed: () {}),
        ],
      ),
    );
  }
}
