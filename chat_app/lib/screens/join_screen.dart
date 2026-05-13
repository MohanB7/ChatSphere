import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:google_fonts/google_fonts.dart';
import '../providers/chat_provider.dart';
import '../services/api_service.dart';
import 'chat_screen.dart';
import 'scan_screen.dart';

class JoinRoomScreen extends StatefulWidget {
  final String? roomId;
  JoinRoomScreen({this.roomId});

  @override
  _JoinRoomScreenState createState() => _JoinRoomScreenState();
}

class _JoinRoomScreenState extends State<JoinRoomScreen> {
  late final TextEditingController _roomIdController;
  final TextEditingController _usernameController = TextEditingController();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
    _roomIdController = TextEditingController(text: widget.roomId);
  }

  void _joinRoom() async {
    if (_usernameController.text.isEmpty || _roomIdController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Please enter both name and Room ID'),
        backgroundColor: Colors.pinkAccent,
      ));
      return;
    }
    
    setState(() => isLoading = true);
    try {
      final response = await ApiService.joinRoom(_roomIdController.text, _usernameController.text);
      if (response['message'] == 'Room is full') {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(
          content: Text('Room is full (max 2 participants)'),
          backgroundColor: Colors.orangeAccent,
        ));
        setState(() => isLoading = false);
        return;
      }
      Provider.of<ChatProvider>(context, listen: false).setRoomData(
        response['roomId'],
        response['userId'],
        response['username'],
      );
      Provider.of<ChatProvider>(context, listen: false).connectToSocket();
      Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ChatScreen()));
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        content: Text('Error: $e'),
        backgroundColor: Colors.redAccent,
      ));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0F2027),
      appBar: AppBar(
        title: Text('Join Room', style: GoogleFonts.outfit(fontWeight: FontWeight.w600)),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
      ),
      body: Container(
        padding: EdgeInsets.symmetric(horizontal: 24),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 40),
              _buildPhaseIcon(Icons.group_add_rounded, Colors.pinkAccent),
              SizedBox(height: 40),
              Text(
                'Join the Conversation',
                style: GoogleFonts.outfit(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              SizedBox(height: 12),
              Text(
                'Enter the Room ID shared with you or scan a QR code.',
                textAlign: TextAlign.center,
                style: GoogleFonts.outfit(
                  fontSize: 16,
                  color: Colors.white.withOpacity(0.5),
                ),
              ),
              SizedBox(height: 40),
              _buildTextField(
                controller: _usernameController,
                label: 'Your Name',
                icon: Icons.person_outline,
              ),
              SizedBox(height: 20),
              _buildRoomIdField(),
              SizedBox(height: 40),
              _buildGradientButton(
                onPressed: isLoading ? null : _joinRoom,
                child: isLoading
                    ? SizedBox(
                        height: 24,
                        width: 24,
                        child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                      )
                    : Text(
                        'Join Chat',
                        style: GoogleFonts.outfit(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
              ),
              SizedBox(height: 20),
              if (widget.roomId == null)
                TextButton.icon(
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => ScanScreen()),
                  ),
                  icon: Icon(Icons.qr_code_scanner_rounded, color: Colors.pinkAccent),
                  label: Text(
                    'Scan QR Code instead',
                    style: GoogleFonts.outfit(color: Colors.pinkAccent, fontWeight: FontWeight.w600),
                  ),
                ),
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
          prefixIcon: Icon(icon, color: Colors.pinkAccent.withOpacity(0.7)),
          labelText: label,
          labelStyle: GoogleFonts.outfit(color: Colors.white.withOpacity(0.5)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildRoomIdField() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: TextField(
        controller: _roomIdController,
        style: GoogleFonts.outfit(color: Colors.cyanAccent, fontWeight: FontWeight.w600),
        decoration: InputDecoration(
          prefixIcon: Icon(Icons.vpn_key_outlined, color: Colors.pinkAccent.withOpacity(0.7)),
          labelText: 'Room ID',
          labelStyle: GoogleFonts.outfit(color: Colors.white.withOpacity(0.5)),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        ),
      ),
    );
  }

  Widget _buildGradientButton({
    required VoidCallback? onPressed,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      height: 60,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: onPressed == null
            ? null
            : LinearGradient(
                colors: [Colors.pink.shade700, Colors.purple.shade900],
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
