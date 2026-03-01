import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Navbar extends StatefulWidget {
  final Function(String)? onItemClick;
  final bool isScrolled;

  const Navbar({
    super.key,
    required this.onItemClick,
    required this.isScrolled,
  });

  @override
  State<Navbar> createState() => _NavbarState();
}

class _NavbarState extends State<Navbar> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;
  late Animation<double> _fade;
  bool _isMenuOpen = false;

  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _slide = Tween<Offset>(
      begin: const Offset(0, -0.5),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fade = Tween<double>(begin: 0, end: 1).animate(_controller);

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  // void _openMenu() {
  //   final navbarHeight = 80.0;

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: navbarHeight,
  //       left: 0,
  //       right: 0,
  //       bottom: 0,
  //       child: Material(
  //         color: const Color(0xFF2F6F55),
  //         child: SafeArea(
  //           child: Padding(
  //             padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 40),
  //             child: Column(
  //               crossAxisAlignment: CrossAxisAlignment.start,
  //               children: [
  //                 Align(
  //                   alignment: Alignment.topRight,
  //                   child: IconButton(
  //                     icon: const Icon(Icons.close, color: Colors.white),
  //                     onPressed: _closeMenu,
  //                   ),
  //                 ),
  //                 const SizedBox(height: 20),
  //                 _menuItem("Home"),
  //                 _menuItem("About"),
  //                 _menuItem("Services"),
  //                 _menuItem("Tool & Tech"),
  //                 _menuItem("Open Source"),
  //                 _menuItem("Contact"),
  //               ],
  //             ),
  //           ),
  //         ),
  //       ),
  //     ),
  //   );

  //   Overlay.of(context).insert(_overlayEntry!);
  // }

  // void _openMenu() {
  //   final navbarHeight = 80.0;

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: navbarHeight,
  //       right: 20,
  //       child: Material(
  //         borderRadius: BorderRadius.circular(12),
  //         elevation: 10,
  //         color: const Color(0xFF2F6F55),
  //         child: Container(
  //           width: 220,
  //           padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 20),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               _menuItem("Home"),
  //               _menuItem("About"),
  //               _menuItem("Services"),
  //               _menuItem("Tool & Tech"),
  //               _menuItem("Open Source"),
  //               _menuItem("Contact"),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );

  //   Overlay.of(context).insert(_overlayEntry!);
  // }

  // void _openMenu() {
  //   final navbarHeight = 80.0;

  //   _overlayEntry = OverlayEntry(
  //     builder: (context) => Positioned(
  //       top: navbarHeight,
  //       left: 0,
  //       right: 0,
  //       child: Material(
  //         elevation: 8,
  //         color: const Color(0xFF2F6F55),
  //         child: Container(
  //           padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
  //           child: Column(
  //             mainAxisSize: MainAxisSize.min,
  //             crossAxisAlignment: CrossAxisAlignment.start,
  //             children: [
  //               _menuItem("Home"),
  //               _menuItem("About"),
  //               _menuItem("Services"),
  //               _menuItem("Tool & Tech"),
  //               _menuItem("Open Source"),
  //               _menuItem("Contact"),
  //             ],
  //           ),
  //         ),
  //       ),
  //     ),
  //   );

  //   Overlay.of(context).insert(_overlayEntry!);
  // }

  void _openMenu() {
    if (_isMenuOpen) return;

    final navbarHeight = 0.0;

    _overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: navbarHeight,
        left: 0,
        right: 0,
        child: Material(
          elevation: 8,
          color: Colors.transparent,
          // color: const Color(0xFF2F6F55),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Align(
                  alignment: Alignment.topRight,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: _closeMenu,
                  ),
                ),

                const SizedBox(height: 10),

                _menuItem("Home"),
                _menuItem("About"),
                _menuItem("Services"),
                _menuItem("Tool & Tech"),
                _menuItem("Open Source"),
                _menuItem("Contact"),
              ],
            ),
          ),
        ),
      ),
    );

    Overlay.of(context).insert(_overlayEntry!);
    _isMenuOpen = true;
  }

  void _closeMenu() {
    if (!_isMenuOpen) return;

    _overlayEntry?.remove();
    _overlayEntry = null;
    _isMenuOpen = false;
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slide,
      child: FadeTransition(opacity: _fade, child: _navbarContent(context)),
    );
  }

  Widget _navbarContent(BuildContext context) {
    final isDesktop = MediaQuery.of(context).size.width > 900;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      height: 80,
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        color: widget.isScrolled ? const Color(0xFF0F172A) : Colors.transparent,
      ),
      child: isDesktop ? _desktopNav() : _mobileNav(),
    );
  }

  Widget _desktopNav() {
    return Row(
      children: [
        const Text(
          "Ratnesh Pandey",
          style: TextStyle(color: Colors.white, fontSize: 20),
        ),
        const Spacer(),
        Row(
          children: [
            _navItem("Home"),
            _navItem("About"),
            _navItem("Services"),
            _navItem("Tool & Tech"),
            _navItem("Open Source"),
            _navItem("Contact"),
          ],
        ),
      ],
    );
  }

  Widget _mobileNav() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text(
          "Ratnesh Pandey",
          style: TextStyle(color: Colors.white, fontSize: 18),
        ),
        IconButton(
          icon: const Icon(Icons.menu, color: Colors.white),
          onPressed: _openMenu,
        ),
      ],
    );
  }

  Widget _menuItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: GestureDetector(
        onTap: () {
          widget.onItemClick?.call(title);
        },
        child: Text(
          title.toUpperCase(),
          style: GoogleFonts.inter(
            color: Colors.white,
            fontSize: 16,
            letterSpacing: 1,
          ),
        ),
      ),
    );
  }

  // Widget _menuItem(String title) {
  //   return Padding(
  //     padding: const EdgeInsets.symmetric(vertical: 16),
  //     child: GestureDetector(
  //       onTap: () {
  //         widget.onItemClick?.call(title);
  //         _closeMenu();
  //       },
  //       child: Text(
  //         title.toUpperCase(),
  //         style: GoogleFonts.inter(
  //           color: Colors.white,
  //           fontSize: 16,
  //           letterSpacing: 1,
  //         ),
  //       ),
  //     ),
  //   );
  // }

  Widget _navItem(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      child: HoverNavItem(
        title: title,
        onTap: () => widget.onItemClick?.call(title),
      ),
    );
  }
}

class HoverNavItem extends StatefulWidget {
  final String title;
  final VoidCallback? onTap;

  const HoverNavItem({super.key, required this.title, this.onTap});

  @override
  State<HoverNavItem> createState() => _HoverNavItemState();
}

class _HoverNavItemState extends State<HoverNavItem> {
  bool isHovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => isHovered = true),
      onExit: (_) => setState(() => isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              widget.title.toUpperCase(),
              style: GoogleFonts.inter(
                color: Colors.white,
                fontSize: 17,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(height: 6),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              height: 2,
              width: isHovered ? _textWidth(context) : 0,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  double _textWidth(BuildContext context) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: widget.title.toUpperCase(),
        style: GoogleFonts.inter(fontSize: 17, letterSpacing: 0.5),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    return textPainter.width;
  }
}
