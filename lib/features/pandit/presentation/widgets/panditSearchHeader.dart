import 'package:flutter/material.dart';

class Panditsearchheader extends StatelessWidget {
  final TextEditingController controller;
  final bool isListening;
  final ValueChanged<String> onChanged;
  final VoidCallback onMicTap;
  final VoidCallback onClearTap;
  final VoidCallback onProfileTap;

  const Panditsearchheader({
    super.key,
    required this.controller,
    required this.isListening,
    required this.onChanged,
    required this.onMicTap,
    required this.onClearTap,
    required this.onProfileTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 14),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 46,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.48),
                borderRadius: BorderRadius.circular(24),
                border: Border.all( color: Colors.white.withValues(alpha: 0.55),
                  width: 1.1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFFE65100).withValues(alpha: 0.08),
                    blurRadius: 10,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.search_rounded,
                    color: Color(0xFF4A3B32),
                    size: 21,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: TextField(
                      controller: controller,
                      onChanged: onChanged,
                      style: const TextStyle(
                        fontSize: 14,
                        color: Color(0xFF212121),
                        fontWeight: FontWeight.w500,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Search',
                        hintStyle: TextStyle(
                          fontSize: 14,
                          color: Color(0xFF7B695D),
                          fontWeight: FontWeight.w400,
                        ),
                        filled: false,
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        errorBorder: InputBorder.none,
                        isDense: true,
                        contentPadding: EdgeInsets.zero,
                      ),
                    ),
                  ),
                  TextField(controller: controller,
                  onChanged: onChanged,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.red,
                    fontWeight: FontWeight(12),
                   ),
                   decoration: InputDecoration(hintText: "show all search results....",
                   hintStyle: TextStyle(fontSize: 11,color: Colors.limeAccent,fontWeight: FontWeight.w400
                   ),border: InputBorder.none,
                   focusColor: Colors.lightGreen,
                   focusedBorder: InputBorder.none,
                   disabledBorder: InputBorder.none,
                   contentPadding: EdgeInsets.zero,
                   error: Text('no data found in search bar....'),
                   errorBorder: InputBorder.none,isDense: true,
                   helperText: 'no data found please search again...',
                   hintMaxLines: 11,hintTextDirection: TextDirection.rtl,
                   maintainHintHeight: true, maintainLabelSize: false,
                   
                   ),
                   ),
                  if (controller.text.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(right: 6),
                      child: InkWell(
                        onTap: onClearTap,
                        borderRadius: BorderRadius.circular(12),
                        child: const Icon(Icons.close_rounded,
                          size: 18,
                          color: Color(0xFF5D4C42),
                        ),
                      ),
                    ),
                  InkWell(onTap: onMicTap,
                    borderRadius: BorderRadius.circular(16),
                    child: Icon(
                      isListening ? Icons.mic : Icons.mic_none_outlined,
                      color: isListening
                          ? const Color(0xFFD32F2F)
                          : const Color(0xFF4A3B32),
                      size: 21,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: onProfileTap,
            borderRadius: BorderRadius.circular(24),
            child: Container(width: 44,
              height: 44, 
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.45),
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.55),
                  width: 1.1,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.04),
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: const Center(
                child: Icon(Icons.person_outline_rounded,
                  color: Color(0xFF3A2D25),size: 22,
                ),
              ),
            ),
          ),
          Center(
            child:Column(
              children: [Text('data ',style: TextStyle(fontSize: 11),)],
            ),
          )
        ],
      ),
    );
  }
}
