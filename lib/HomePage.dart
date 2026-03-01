import 'package:flutter/material.dart';
import 'package:my_new_portfolio/Shared/widgets/aboutsection.dart';
import 'package:my_new_portfolio/Shared/widgets/contactSection.dart';
import 'package:my_new_portfolio/Shared/widgets/footersection.dart';
import 'package:my_new_portfolio/Shared/widgets/mainTextSection.dart';
import 'package:my_new_portfolio/Shared/widgets/navbar.dart';
import 'package:my_new_portfolio/Shared/widgets/opensourcesection.dart';
import 'package:my_new_portfolio/Shared/widgets/servicessection.dart';
import 'package:my_new_portfolio/Shared/widgets/toolandtech.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final ScrollController _scrollController = ScrollController();
  bool isScrolled = false;

  final aboutKey = GlobalKey();
  final servicesKey = GlobalKey();
  final toolsKey = GlobalKey();
  final openSourceKey = GlobalKey();
  final contactKey = GlobalKey();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      if (_scrollController.offset > 50 && !isScrolled) {
        setState(() => isScrolled = true);
      } else if (_scrollController.offset <= 50 && isScrolled) {
        setState(() => isScrolled = false);
      }
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            expandedHeight: MediaQuery.of(context).size.height,
            backgroundColor: Colors.transparent,
            elevation: 0,
            automaticallyImplyLeading: false,

            title: Navbar(onItemClick: scrollToSection, isScrolled: isScrolled),

            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset("assets/galaxy3.jpg", fit: BoxFit.cover),
                  Container(color: Colors.black.withOpacity(0.55)),
                  Maintextsection(
                    onMyWorkClick: () {
                      final context = openSourceKey.currentContext;
                      if (context == null) return;

                      Scrollable.ensureVisible(
                        context,
                        duration: const Duration(milliseconds: 700),
                        curve: Curves.easeInOut,
                        alignment: 0.05,
                      );
                    },
                  ),
                ],
              ),
            ),
          ),

          SliverToBoxAdapter(key: aboutKey, child: AboutSection()),
          SliverToBoxAdapter(key: servicesKey, child: ServicesSection()),
          SliverToBoxAdapter(key: toolsKey, child: Toolandtech()),
          SliverToBoxAdapter(key: openSourceKey, child: OpenSourceSection()),
          SliverToBoxAdapter(key: contactKey, child: ContactSection()),
          SliverToBoxAdapter(child: Footersection()),
        ],
      ),
    );
  }

  // void scrollToSection(String section) {
  //   if (section == "Home") {
  //     _scrollController.animateTo(
  //       0,
  //       duration: const Duration(milliseconds: 700),
  //       curve: Curves.easeInOut,
  //     );
  //     return;
  //   }
  //   GlobalKey? key;

  //   switch (section) {
  //     case "About":
  //       key = aboutKey;
  //       break;
  //     case "Services":
  //       key = servicesKey;
  //       break;
  //     case "Tool & Tech":
  //       key = toolsKey;
  //       break;
  //     case "Open Source":
  //       key = openSourceKey;
  //       break;
  //     case "Contact":
  //       key = contactKey;
  //       break;
  //     default:
  //       return;
  //   }

  //   final context = key.currentContext;
  //   if (context == null) return;

  //   Scrollable.ensureVisible(
  //     context,
  //     duration: const Duration(milliseconds: 600),
  //     curve: Curves.easeInOut,
  //     alignment: 0.05,
  //   );
  // }

  void scrollToSection(String section) {
    if (section == "Home") {
      _scrollController.animateTo(
        0,
        duration: const Duration(milliseconds: 700),
        curve: Curves.easeInOut,
      );
      return;
    }

    GlobalKey? key;

    switch (section) {
      case "About":
        key = aboutKey;
        break;
      case "Services":
        key = servicesKey;
        break;
      case "Tool & Tech":
        key = toolsKey;
        break;
      case "Open Source":
        key = openSourceKey;
        break;
      case "Contact":
        key = contactKey;
        break;
      default:
        return;
    }

    final context = key.currentContext;
    if (context == null) return;

    Scrollable.ensureVisible(
      context,
      duration: const Duration(milliseconds: 700),
      curve: Curves.easeInOut,
      alignment: 0.1, 
    );
  }
}
