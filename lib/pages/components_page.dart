import 'package:flutter/material.dart';
import '../models/component_model.dart';
import '../main.dart';

// Import file-file asli Anda dari folder pages
import 'alert_page.dart';
import 'badge_page.dart';
import 'button_group_page.dart';
import 'button_page.dart';
import 'card_page.dart';
import 'divider_page.dart';
import 'dropdown_page.dart';
import 'input_page.dart';
import 'language_page.dart';
import 'light_gallery_page.dart';
import 'list_group_page.dart';
import 'modal_page.dart';
import 'progress_bar_page.dart';
import 'social_button_page.dart';
import 'typography_page.dart';
import 'toast_page.dart';
import 'treeview_page.dart';
import 'switch_page.dart';
import 'swiper_page.dart';
import 'steppers_page.dart';
import 'spinner_page.dart';
import 'range_slider_page.dart';

class ComponentsPage extends StatelessWidget {
  const ComponentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final List<ComponentItem> components = [
      // Jika muncul error 'Not a constant expression', hapus kata 'const' di depan nama Page
      ComponentItem(title: 'Alert', icon: Icons.notifications_active, color: Colors.amber, page: const AlertPage()),
      ComponentItem(title: 'Button', icon: Icons.smart_button, color: Colors.orange, page: const ButtonPage()),
      ComponentItem(title: 'Badge', icon: Icons.local_offer, color: Colors.pink, page: const BadgePage()),
      ComponentItem(title: 'Button Group', icon: Icons.view_column, color: Colors.lightBlue, page: const ButtonGroupPage()),
      ComponentItem(title: 'Card', icon: Icons.credit_card, color: Colors.blueGrey, page: const CardPage()),
      ComponentItem(title: 'Divider', icon: Icons.horizontal_rule, color: Colors.pink, page: const DividerPage()),
      ComponentItem(title: 'Dropdown', icon: Icons.arrow_drop_down_circle, color: Colors.teal, page: const DropdownPage()),
      ComponentItem(title: 'Input', icon: Icons.input, color: Colors.deepOrange, page: const InputPage()),
      ComponentItem(title: 'Language', icon: Icons.language, color: Colors.brown, page: const LanguagePage()),
      ComponentItem(title: 'Lightgallery', icon: Icons.collections, color: Colors.purple, page: const LightGalleryPage()),
      ComponentItem(title: 'List Group', icon: Icons.format_list_bulleted, color: Colors.pinkAccent, page: const ListGroupPage()),
      ComponentItem(title: 'Modal', icon: Icons.web_asset, color: Colors.blue, page: const ModalPage()),
      ComponentItem(title: 'Progressbar', icon: Icons.bar_chart, color: Colors.redAccent, page: const ProgressBarPage()),
      ComponentItem(title: 'Spinner', icon: Icons.cached, color: Colors.blue, page: const SpinnerPage()),
      ComponentItem(title: 'RangeSlider', icon: Icons.linear_scale, color: Colors.pinkAccent, page: const RangeSliderPage()),
      ComponentItem(title: 'Social', icon: Icons.share, color: Colors.indigo, page: const SocialButtonPage()),
      ComponentItem(title: 'Typography', icon: Icons.text_fields, color: Colors.amber, page: const TypographyPage()),
      ComponentItem(title: 'Toast', icon: Icons.announcement, color: Colors.lightBlueAccent, page: const ToastPage()),
      ComponentItem(title: 'Treeview', icon: Icons.account_tree, color: Colors.red, page: const TreeviewPage()),
      ComponentItem(title: 'Switch', icon: Icons.toggle_on, color: Colors.pink, page: const SwitchPage()),
      ComponentItem(title: 'Swiper', icon: Icons.swipe, color: Colors.orange, page: const SwiperPage()),
      ComponentItem(title: 'Stepper', icon: Icons.format_list_numbered, color: Colors.orangeAccent, page: const SteppersPage()),
    ];

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(title: const Text('Components'), centerTitle: true),
      drawer: const AppDrawer(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white, 
            borderRadius: BorderRadius.circular(12),
          ),
          child: ListView.separated(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: components.length,
            separatorBuilder: (context, index) => const Divider(height: 1, indent: 16, endIndent: 16),
            itemBuilder: (context, index) {
              final item = components[index];
              return ListTile(
                leading: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: item.color.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Icon(item.icon, color: item.color, size: 20),
                ),
                title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 14)),
                trailing: const Icon(Icons.chevron_right, color: Colors.grey, size: 20),
                onTap: () {
                  // Navigasi otomatis ke item.page
                  Navigator.push(
                    context, 
                    MaterialPageRoute(builder: (context) => item.page),
                  );
                },
              );
            },
          ),
        ),
      ),
    );
  }
}