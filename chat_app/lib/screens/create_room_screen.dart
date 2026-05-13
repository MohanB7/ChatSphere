import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/chat_provider.dart';
import '../services/api_service.dart';
import 'chat_screen.dart';

class CreateRoomScreen extends StatefulWidget {
  @override
  _CreateRoomScreenState createState() => _CreateRoomScreenState();
}

class _CreateRoomScreenState extends State<CreateRoomScreen> {
  final TextEditingController _usernameController = TextEditingController();
  String? generatedRoomId;
  bool isLoading = false;

  void _createRoom() async {
    if (_usernameController.text.isEmpty) return;
    setState(() => isLoading = true);
    try {
      final response = await ApiService.createRoom(_usernameController.text);
      setState(() {
        generatedRoomId = response['roomId'];
        isLoading = false;
      });
      Provider.of<ChatProvider>(context, listen: false).setRoomData(
        response['roomId'],
        response['userId'],
        response['username'],
      );
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error: $e'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  void _copyToClipboard() {
    if (generatedRoomId != null) {
      Clipboard.setData(ClipboardData(text: generatedRoomId!));
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Room ID copied to clipboard!'),
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.cyan.shade700,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F2027),
      appBar: AppBar(
        title: Text('Create Room', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              if (generatedRoomId == null) ...[
                SizedBox(height: 40),
                _buildPhaseIcon(Icons.person_add_rounded, Colors.cyanAccent),
                SizedBox(height: 40),
                Text(
                  'What\'s your name?',
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 12),
                Text(
                  'People in the room will see this name.',
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 16,
                    color: Colors.white.withOpacity(0.5),
                  ),
                ),
                SizedBox(height: 40),
                _buildTextField(
                  controller: _usernameController,
                  label: 'Enter your host name',
                  icon: Icons.badge_outlined,
                ),
                SizedBox(height: 40),
                _buildGradientButton(
                  onPressed: isLoading ? null : _createRoom,
                  child: isLoading
                      ? SizedBox(
                          height: 24,
                          width: 24,
                          child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                        )
                      : Text(
                          'Generate Room',
                          style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                ),
              ] else ...[
                SizedBox(height: 20),
                _buildPhaseIcon(Icons.qr_code_2_rounded, Colors.cyanAccent),
                SizedBox(height: 20),
                Text(
                  'Room Created!',
                  style: GoogleFonts.outfit(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                SizedBox(height: 30),
                Container(
                  padding: EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.cyanAccent.withOpacity(0.2),
                        blurRadius: 20,
                        spreadRadius: 5,
                      ),
                    ],
                  ),
                  child: QrImageView(
                    data: generatedRoomId!,
                    version: QrVersions.auto,
                    size: 200.0,
                    gapless: false,
                  ),
                ),
                SizedBox(height: 30),
                _buildRoomIdCard(),
                SizedBox(height: 40),
                _buildGradientButton(
                  onPressed: () {
                    Provider.of<ChatProvider>(context, listen: false).connectToSocket();
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => ChatScreen()),
                    );
                  },
                  backgroundColor: Colors.greenAccent.shade700,
                  child: Text(
                    'Enter Chat Room',
                    style: GoogleFonts.outfit(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                SizedBox(height: 20),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPhaseIcon(IconData icon, Color color) {
    return Container(
      padding: EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        shape: BoxShape.circle,
        border: Border.all(color: color.withOpacity(0.2), width: 2),
      ),
      child: Icon(icon, color: color, size: 48),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: TextField(
        controller: controller,
        style: GoogleFonts.outfit(color: Colors.white),
        decoration: InputDecoration(
          prefixIcon: Icon(icon, color: Colors.cyanAccent.withOpacity(0.7)),
          labelText: label,
          labelStyle: GoogleFonts.outfit(color: Colors.white.withOpacity(0.5)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildRoomIdCard() {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        children: [
          Text(
            'ROOM ID',
            style: GoogleFonts.outfit(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: Colors.white.withOpacity(0.5),
              letterSpacing: 2,
            ),
          ),
          SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  generatedRoomId!,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.outfit(
                    fontSize: 18,
                    fontWeight: FontWeight.w600,
                    color: Colors.cyanAccent,
                  ),
                ),
              ),
              IconButton(
                icon: Icon(Icons.copy_rounded, color: Colors.white.withOpacity(0.5)),
                onPressed: _copyToClipboard,
                tooltip: 'Copy ID',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildGradientButton({
    required VoidCallback? onPressed,
    required Widget child,
    Color? backgroundColor,
  }) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: onPressed == null
            ? null
            : LinearGradient(
                colors: backgroundColor != null
                    ? [backgroundColor, backgroundColor.withOpacity(0.8)]
                    : [Colors.cyan.shade700, Colors.blue.shade900],
              ),
        color: onPressed == null ? Colors.grey.withOpacity(0.1) : null,
      ),
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: Colors.transparent,
          shadowColor: Colors.transparent,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: child,
      ),
    );
  }
}
