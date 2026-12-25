import 'package:flutter/material.dart';
import 'package:my_money/pages/widgets/profile_quick_card.dart';
import 'package:my_money/pages/widgets/profile_setting_button.dart';
import 'package:my_money/pages/widgets/top_bar.dart';

class FintechProfile extends StatefulWidget {
  const FintechProfile({super.key});

  @override
  State<FintechProfile> createState() => _FintechProfileState();
}

class _FintechProfileState extends State<FintechProfile> {
  final List<Map<String, dynamic>> data = [
    {
      'section': 'ACCOUNT & SECURITY',
      'data': [
        {
          'label': 'Personal Information',
          'icon': Icons.person,
          'labeldesc': '',
          'border': 'top',
          'callback': () {},
        },
        {
          'label': 'Security & Biometrics',
          'icon': Icons.lock,
          'labeldesc': '',
          'border': 'none',
          'callback': () {},
        },
        {
          'label': 'Linked Bank Accounts',
          'icon': Icons.person,
          'labeldesc': '4 Connected',
          'border': 'bottom',
          'callback': () {},
        },
      ],
    },
    {
      'section': 'PREFERENCES',
      'data': [
        {
          'label': 'Notifications & Alerts',
          'icon': Icons.notifications_active_rounded,
          'labeldesc': '',
          'border': 'top',
          'callback': () {},
        },
        {
          'label': 'Categories & Tags',
          'icon': Icons.local_offer_rounded,
          'labeldesc': '',
          'border': 'none',
          'callback': () {},
        },
        {
          'label': 'Apperance',
          'icon': Icons.palette_rounded,
          'labeldesc': 'Light/Dark Mode',
          'border': 'bottom',
          'callback': () {},
        },
      ],
    },
    {
      'section': 'SUPPORT & LEGAL',
      'data': [
        {
          'label': 'Help Center & Chat',
          'icon': Icons.help,
          'labeldesc': '',
          'border': 'top',
          'callback': () {},
        },
        {
          'label': 'Export Data',
          'icon': Icons.file_download_outlined,
          'labeldesc': '',
          'border': 'none',
          'callback': () {},
        },
        {
          'label': 'Privacy Policy',
          'icon': Icons.privacy_tip_rounded,
          'labeldesc': '',
          'border': 'bottom',
          'callback': () {},
        },
      ],
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            FintechTopBar(title: "Profile", subtitle: "your profile"),
            Container(
              padding: EdgeInsets.all(5),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(100),
                border: Border.all(
                  width: 3,
                  color: Theme.of(context).colorScheme.primary,
                ),
              ),
              child: CircleAvatar(
                radius: 40,
                foregroundImage: AssetImage('assets/images/profile.jpg'),
              ),
            ),
            Text(
              "Yosef Sahle",
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 10),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                FintechProfileQuickCard(name: 'Credit Score', value: '729'),
                FintechProfileQuickCard(name: 'Streak', value: '12'),
                FintechProfileQuickCard(name: 'Monthly Saving', value: '32'),
              ],
            ),
            SizedBox(height: 15),

            Expanded(
              child: ListView.separated(
                itemCount: data.length,
                separatorBuilder: (_, __) => const SizedBox(height: 15),
                itemBuilder: (BuildContext context, int index) {
                  final section = data[index];

                  return SizedBox(
                    width: double.infinity,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(section['section']),
                        SizedBox(height: 10),
                        Container(
                          width: double.infinity,
                          decoration: BoxDecoration(
                            color: Theme.of(context).colorScheme.surface,
                            border: Border.all(
                              color: Colors.grey.withValues(alpha: 0.5),
                            ),
                            borderRadius: BorderRadius.circular(15),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              for (
                                int i = 0;
                                i < section['data'].length;
                                i++
                              ) ...[
                                FintechProfileSettingButton(
                                  label: section['data'][i]['label'],
                                  icon: section['data'][i]['icon'],
                                  border: section['data'][i]['border'],
                                  callback: section['data'][i]['callback'],
                                  labeldesc: section['data'][i]['labeldesc'],
                                ),
                                if (i < section['data'].length - 1)
                                  Container(
                                    width:
                                        MediaQuery.of(context).size.width * 0.7,
                                    height: 1,
                                    color: Colors.grey.withValues(alpha: 0.5),
                                  ),
                              ],
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
