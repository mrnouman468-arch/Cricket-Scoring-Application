import 'package:flutter/material.dart';

// Player Selection Screen
class PlayerSelectionScreen extends StatefulWidget {
  final String team1;
  final String team2;
  final String stadium;
  final int overs;
  final String tossWinner;
  final String tossDecision;

  PlayerSelectionScreen({
    required this.team1,
    required this.team2,
    required this.stadium,
    required this.overs,
    required this.tossWinner,
    required this.tossDecision,
  });

  @override
  _PlayerSelectionScreenState createState() => _PlayerSelectionScreenState();
}

class _PlayerSelectionScreenState extends State<PlayerSelectionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _strikerController = TextEditingController();
  final _nonStrikerController = TextEditingController();
  final _bowlerController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Select Players'),
        centerTitle: true,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color(0xFF667EEA),
                Color(0xFF764BA2),
              ],
            ),
          ),
        ),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF0A1628),
              Color(0xFF000000),
            ],
          ),
        ),
        child: Form(
          key: _formKey,
          child: ListView(
            padding: EdgeInsets.all(20),
            children: [
              Center(
                child: Column(
                  children: [
                    Container(
                      padding: EdgeInsets.all(15),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: LinearGradient(
                          colors: [
                            Color(0xFF11998E),
                            Color(0xFFF6D365),
                          ],
                        ),
                      ),
                      child: Icon(
                        Icons.people,
                        size: 50,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    ShaderMask(
                      shaderCallback: (bounds) => LinearGradient(
                        colors: [
                          Color(0xFF667EEA),
                          Color(0xFF764BA2),
                        ],
                      ).createShader(bounds),
                      child: Text(
                        'Select Players',
                        style: TextStyle(
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                    Text(
                      'Choose batsmen and bowler to start',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white60,
                      ),
                    ),
                    SizedBox(height: 30),
                  ],
                ),
              ),
              Container(
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF667EEA).withOpacity(0.2),
                      Color(0xFF764BA2).withOpacity(0.2),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(
                    color: Color(0xFF667EEA).withOpacity(0.3),
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      '${widget.team1} vs ${widget.team2}',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 8),
                    Text(
                      '${widget.stadium} • ${widget.overs} Overs',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 30),
              _buildSectionTitle('Batsmen', [Color(0xFF667EEA), Color(0xFF764BA2)]),
              SizedBox(height: 15),
              _buildPlayerField(
                controller: _strikerController,
                label: 'Striker (On Strike)',
                icon: Icons.sports_cricket,
                hint: 'Enter striker name',
                gradientColors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              SizedBox(height: 15),
              _buildPlayerField(
                controller: _nonStrikerController,
                label: 'Non-Striker',
                icon: Icons.sports_cricket,
                hint: 'Enter non-striker name',
                gradientColors: [Color(0xFF667EEA), Color(0xFF764BA2)],
              ),
              SizedBox(height: 30),
              _buildSectionTitle('Bowler', [Color(0xFFFF6B6B), Color(0xFFFFE66D)]),
              SizedBox(height: 15),
              _buildPlayerField(
                controller: _bowlerController,
                label: 'Opening Bowler',
                icon: Icons.sports_baseball,
                hint: 'Enter bowler name',
                gradientColors: [Color(0xFFFF6B6B), Color(0xFFFFE66D)],
              ),
              SizedBox(height: 40),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF11998E),
                      Color(0xFFF6D365),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: [
                    BoxShadow(
                      color: Color(0xFF11998E).withOpacity(0.5),
                      blurRadius: 20,
                      offset: Offset(0, 10),
                    ),
                  ],
                ),
                child: ElevatedButton(
                  onPressed: _startMatch,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.transparent,
                    shadowColor: Colors.transparent,
                    padding: EdgeInsets.symmetric(vertical: 18),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.play_arrow, size: 28, color: Colors.white),
                      SizedBox(width: 10),
                      Text(
                        'Start Match',
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          letterSpacing: 1,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title, List<Color> gradientColors) {
    return ShaderMask(
      shaderCallback: (bounds) => LinearGradient(
        colors: gradientColors,
      ).createShader(bounds),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
          letterSpacing: 0.5,
        ),
      ),
    );
  }

  Widget _buildPlayerField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    required String hint,
    required List<Color> gradientColors,
  }) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            gradientColors[0].withOpacity(0.1),
            gradientColors[1].withOpacity(0.1),
          ],
        ),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(
          color: gradientColors[0].withOpacity(0.3),
          width: 1,
        ),
      ),
      child: TextFormField(
        controller: controller,
        style: TextStyle(color: Colors.white),
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(color: Colors.white70),
          hintText: hint,
          hintStyle: TextStyle(color: Colors.white38),
          prefixIcon: ShaderMask(
            shaderCallback: (bounds) => LinearGradient(
              colors: gradientColors,
            ).createShader(bounds),
            child: Icon(icon, color: Colors.white),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(15),
            borderSide: BorderSide.none,
          ),
          filled: false,
        ),
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'This field is required';
          }
          return null;
        },
      ),
    );
  }

  void _startMatch() {
    if (_formKey.currentState!.validate()) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Row(
            children: [
              Icon(Icons.check_circle, color: Colors.white),
              SizedBox(width: 10),
              Text('Players selected! Match is ready to start.'),
            ],
          ),
          backgroundColor: Color(0xFF11998E),
          duration: Duration(seconds: 2),
        ),
      );

      // Here you can navigate to scoring screen
      print('Match Details:');
      print('Team 1: ${widget.team1}');
      print('Team 2: ${widget.team2}');
      print('Stadium: ${widget.stadium}');
      print('Overs: ${widget.overs}');
      print('Toss Winner: ${widget.tossWinner}');
      print('Toss Decision: ${widget.tossDecision}');
      print('Striker: ${_strikerController.text}');
      print('Non-Striker: ${_nonStrikerController.text}');
      print('Bowler: ${_bowlerController.text}');
      
      // TODO: Navigate to scoring screen with all match data
    }
  }

  @override
  void dispose() {
    _strikerController.dispose();
    _nonStrikerController.dispose();
    _bowlerController.dispose();
    super.dispose();
  }
}