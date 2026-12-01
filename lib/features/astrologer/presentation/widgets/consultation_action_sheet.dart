import 'package:flutter/material.dart';
import '../../domain/entities/astrologer.dart';
import 'astrologer_avatar.dart';

Future<void> showConsultationActionSheet(
  BuildContext context, {
  required Astrologer astrologer,
  required bool isCall,
}) {
  final modeLabel = isCall ? 'Call' : 'Chat';
  const accentOrange = Color(0xFFF36B21);

  return showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
    ),
    builder: (sheetContext) {
      return SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 14, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 40,
                  height: 4,
                  decoration: BoxDecoration(
                    color: const Color(0xFFE0D7CE),
                    borderRadius: BorderRadius.circular(4),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              Row(
                children: [
                  AstrologerAvatar(
                    imageUrl: astrologer.imageUrl,
                    size: 62,
                    borderRadius: 12,
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '$modeLabel with ${astrologer.name}',
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF1E1E1E),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${astrologer.specialties.join(' • ')} • ₹${astrologer.ratePerMin}/min',
                          style: const TextStyle(
                            fontSize: 13,
                            color: Color(0xFF616161),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFF6EE),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: const Color(0xFFF7DFC8)),
                ),
                child: Row(
                  children: [
                    Icon(
                      isCall
                          ? Icons.call_rounded
                          : Icons.chat_bubble_outline_rounded,
                      size: 18,
                      color: accentOrange,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        'Available now in ${astrologer.languages.join(', ')}. Charges apply per minute after connecting.',
                        style: const TextStyle(
                          fontSize: 12.5,
                          color: Color(0xFF4A3B32),
                          height: 1.35,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                height: 46,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          'Connecting $modeLabel session with ${astrologer.name} (₹${astrologer.ratePerMin}/min)...',
                        ),
                        backgroundColor: const Color(0xFFE65100),
                      ),
                    );
                  },
                  icon: Icon(
                    isCall ? Icons.call_rounded : Icons.chat_rounded,
                    size: 18,
                  ),
                  label: Text(
                    'Start $modeLabel Now',
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: accentOrange,
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(24),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    },
  );
}
