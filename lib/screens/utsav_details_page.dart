import 'package:flutter/material.dart';
import '../widgets/banner_widget.dart';
import '../widgets/title_date_widget.dart';
import '../widgets/privacy_tag_widget.dart';
import '../widgets/interested_invite_row_widget.dart';
import '../widgets/attendance_location_row_widget.dart';
import '../widgets/description_widget.dart';
import '../widgets/section_header_widget.dart';
import '../widgets/karyakramam_cards_widget.dart';
import '../widgets/see_all_button_widget.dart';
import '../widgets/facilities_row_widget.dart';
import '../widgets/host_card_widget.dart';
import '../widgets/committee_row_widget.dart';

class UtsavDetailsPage extends StatelessWidget {
  const UtsavDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          color: Colors.black,
          onPressed: () {},
        ),
        centerTitle: false,
        title: const Text(
          'Utsav Details',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            color: Colors.black,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_rounded),
            color: Colors.black87,
            onPressed: () {},
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const BannerWidget(),
              const SizedBox(height: 16),
              const TitleDateWidget(),
              const SizedBox(height: 12),
              const PrivacyTagWidget(),
              const SizedBox(height: 16),
              const InterestedInviteRowWidget(),
              const SizedBox(height: 16),
              const AttendanceLocationRowWidget(),
              const SizedBox(height: 16),
              const DescriptionWidget(),
              const SizedBox(height: 24),
              const SectionHeaderWidget(
                title: 'KARYAKRAMAM',
              ),
              const SizedBox(height: 12),
              const KaryakramamCardsWidget(),
              const SizedBox(height: 16),
              const SeeAllButtonWidget(),
              const SizedBox(height: 24),
              const SectionHeaderWidget(
                title: 'Utsav Facilities',
                trailingIcon: Icons.chevron_right_rounded,
              ),
              const SizedBox(height: 12),
              const FacilitiesRowWidget(),
              const SizedBox(height: 24),
              const SectionHeaderWidget(
                title: 'Hosted By',
                trailingText: 'See all',
              ),
              const SizedBox(height: 12),
              const HostCardWidget(),
              const SizedBox(height: 24),
              const SectionHeaderWidget(
                title: 'Utsav Committee',
                trailingText: 'See all',
              ),
              const SizedBox(height: 12),
              const CommitteeRowWidget(),
              const SizedBox(height: 32),
              Center(
                child: SizedBox(
                  height: 240,
                  width: double.infinity,
                  child: Image.asset(
                    'assets/temple.png',
                    fit: BoxFit.contain,
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

