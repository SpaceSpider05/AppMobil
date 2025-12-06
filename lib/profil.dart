import 'package:flutter/material.dart';

class ProfilePageRedesign extends StatefulWidget {
  @override
  _ProfilePageRedesignState createState() => _ProfilePageRedesignState();
}

class _ProfilePageRedesignState extends State<ProfilePageRedesign> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = false;
  bool _privateAccount = false;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        children: [
          // En-tête du profil
          Container(
            height: 250,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [Color(0xFF6A11CB), Color(0xFF2575FC)],
              ),
              borderRadius: BorderRadius.only(
                bottomLeft: Radius.circular(30),
                bottomRight: Radius.circular(30),
              ),
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 40,
                  right: 20,
                  child: IconButton(
                    icon: Icon(Icons.edit, color: Colors.white),
                    onPressed: () {},
                  ),
                ),
                Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Photo de profil
                      Stack(
                        alignment: Alignment.bottomRight,
                        children: [
                          Container(
                            width: 100,
                            height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 3),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black26,
                                  blurRadius: 10,
                                  offset: Offset(0, 5),
                                ),
                              ],
                            ),
                            child: CircleAvatar(
                              backgroundImage: NetworkImage(
                                'https://scontent.cdninstagram.com/v/t51.82787-15/551965568_18304757353247060_6934066949477996771_n.webp?stp=dst-webp_s640x640&_nc_cat=101&ig_cache_key=MzcyNjgwNDQ2MzI5NTI0NDc1Nw%3D%3D.3-ccb7-5&ccb=7-5&_nc_sid=58cdad&efg=eyJ2ZW5jb2RlX3RhZyI6InhwaWRzLjE0NDB4MTkyMC5zZHIuQzMifQ%3D%3D&_nc_ohc=85vC8zw-kJAQ7kNvwE5YZdV&_nc_oc=AdlagF8tD_TsaJ1MHGC4RUT-iJwz5iSVg6oXgcckklHrXqkn_pytV52i68OfxBbSUwg&_nc_ad=z-m&_nc_cid=1404&_nc_zt=23&_nc_ht=scontent.cdninstagram.com&_nc_gid=JgYP-NlOKfCn1QxFxCcwlA&oh=00_AflSuHOcg6rIjGu69J-D5ZsyniuguWVrHSxbLLukRN2i7g&oe=6939F5E8',
                              ),
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: Colors.green,
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 14,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Mohamed BAKHALID',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        'Développeur Full Stack',
                        style: TextStyle(
                          color: Colors.white.withOpacity(0.9),
                          fontSize: 16,
                        ),
                      ),
                      SizedBox(height: 15),
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.white70,
                            ),
                            SizedBox(width: 5),
                            Text(
                              'Barcelone, Espagne',
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Statistiques du profil
          Container(
            margin: EdgeInsets.all(20),
            padding: EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 15,
                  offset: Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildProfileStat('51', 'Projets', Color(0xFF6A11CB)),
                _buildProfileStat('2.4k', 'Followers', Color(0xFF2575FC)),
                _buildProfileStat('156', 'Following', Color(0xFF00B09B)),
              ],
            ),
          ),

          // Section Informations
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                _buildInfoSection(
                  icon: Icons.info_outline,
                  title: 'À propos',
                  content:
                      'Développeur passionné avec plus de 2 ans d\'expérience '
                      'dans le développement mobile et Web. Spécialisé en Laravel et les nouveaux Framework.',
                ),

                SizedBox(height: 20),

                // Section Compétences
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Color(0xFF2575FC).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(Icons.code, color: Color(0xFF2575FC)),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Compétences',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildSkillChip('Flutter', Color(0xFF02569B)),
                          _buildSkillChip('Dart', Color(0xFF00B4AB)),
                          _buildSkillChip('Firebase', Color(0xFFFFCA28)),
                          _buildSkillChip('UI/UX Design', Color(0xFF9C27B0)),
                          _buildSkillChip('API REST', Color(0xFF4CAF50)),
                          _buildSkillChip('Git', Color(0xFFF4511E)),
                          _buildSkillChip('Bloc Pattern', Color(0xFF2196F3)),
                          _buildSkillChip('Animation', Color(0xFFFF9800)),
                        ],
                      ),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Section Paramètres
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black12,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Color(0xFF00B09B).withOpacity(0.1),
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              Icons.settings,
                              color: Color(0xFF00B09B),
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            'Paramètres',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.black87,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 20),
                      ..._buildSettingsList(),
                    ],
                  ),
                ),

                SizedBox(height: 20),

                // Boutons d'action
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {},
                        style: OutlinedButton.styleFrom(
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                          side: BorderSide(color: Color(0xFF6A11CB), width: 2),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.edit, color: Color(0xFF6A11CB)),
                            SizedBox(width: 8),
                            Text(
                              'Modifier le profil',
                              style: TextStyle(
                                fontSize: 16,
                                color: Color(0xFF6A11CB),
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    SizedBox(width: 15),
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Color(0xFF2575FC),
                          padding: EdgeInsets.symmetric(vertical: 16),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(15),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.share, color: Colors.white),
                            SizedBox(width: 8),
                            Text(
                              'Partager',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 40),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildProfileStat(String value, String label, Color color) {
    return Column(
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        SizedBox(height: 5),
        Text(label, style: TextStyle(color: Colors.grey[600], fontSize: 14)),
      ],
    );
  }

  Widget _buildInfoSection({
    required IconData icon,
    required String title,
    required String content,
  }) {
    return Container(
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black12,
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Color(0xFF6A11CB).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Icon(icon, color: Color(0xFF6A11CB)),
              ),
              SizedBox(width: 10),
              Text(
                title,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 15),
          Text(
            content,
            style: TextStyle(
              color: Colors.grey[700],
              fontSize: 16,
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSkillChip(String skill, Color color) {
    return Chip(
      label: Text(
        skill,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
      ),
      backgroundColor: color,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    );
  }

  List<Widget> _buildSettingsList() {
    return [
      _buildSettingsItem(
        icon: Icons.notifications,
        title: 'Notifications',
        subtitle: 'Recevoir des notifications',
        trailing: Switch(
          value: _notificationsEnabled,
          onChanged: (value) {
            setState(() {
              _notificationsEnabled = value;
            });
          },
          activeColor: Color(0xFF2575FC),
        ),
      ),
      Divider(),
      _buildSettingsItem(
        icon: Icons.security,
        title: 'Compte privé',
        subtitle: 'Rendre votre profil privé',
        trailing: Switch(
          value: _privateAccount,
          onChanged: (value) {
            setState(() {
              _privateAccount = value;
            });
          },
          activeColor: Color(0xFF2575FC),
        ),
      ),
      Divider(),
      _buildSettingsItem(
        icon: Icons.dark_mode,
        title: 'Mode sombre',
        subtitle: 'Activer le thème sombre',
        trailing: Switch(
          value: _darkModeEnabled,
          onChanged: (value) {
            setState(() {
              _darkModeEnabled = value;
            });
          },
          activeColor: Color(0xFF2575FC),
        ),
      ),
      Divider(),
      _buildSettingsItem(
        icon: Icons.help_outline,
        title: 'Aide & Support',
        subtitle: 'Centre d\'aide et FAQ',
        trailing: Icon(Icons.chevron_right, color: Colors.grey[400]),
      ),
      Divider(),
      _buildSettingsItem(
        icon: Icons.logout,
        title: 'Déconnexion',
        subtitle: 'Se déconnecter du compte',
        isLogout: true,
        trailing: Icon(Icons.chevron_right, color: Colors.red),
      ),
    ];
  }

  Widget _buildSettingsItem({
    required IconData icon,
    required String title,
    required String subtitle,
    required Widget trailing,
    bool isLogout = false,
  }) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isLogout
              ? Colors.red.withOpacity(0.1)
              : Color(0xFF6A11CB).withOpacity(0.1),
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: isLogout ? Colors.red : Color(0xFF6A11CB)),
      ),
      title: Text(
        title,
        style: TextStyle(
          fontWeight: FontWeight.w600,
          color: isLogout ? Colors.red : Colors.black87,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: TextStyle(
          color: isLogout ? Colors.red.withOpacity(0.8) : Colors.grey[600],
        ),
      ),
      trailing: trailing,
      onTap: () {},
    );
  }
}
