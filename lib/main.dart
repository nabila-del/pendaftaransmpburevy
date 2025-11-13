import 'package:flutter/material.dart';

void main() {
  runApp(PendaftaranSMPApp());
}

class PendaftaranSMPApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final Color pastelBlue = Color(0xFFE3F2FD); // biru pastel lembut
    final Color whiteCard = Colors.white;
    final Color primaryBlue = Color(0xFF1565C0); // biru utama

    return MaterialApp(
      title: 'Form Pendaftaran SMP',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: pastelBlue,
        primaryColor: primaryBlue,
        appBarTheme: AppBarTheme(
          backgroundColor: whiteCard,
          elevation: 2,
          iconTheme: IconThemeData(color: primaryBlue),
          titleTextStyle: TextStyle(
            color: primaryBlue,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: Colors.blue.shade100),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(10),
            borderSide: BorderSide(color: primaryBlue, width: 1.5),
          ),
          contentPadding:
              EdgeInsets.symmetric(vertical: 14, horizontal: 12),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: primaryBlue,
            foregroundColor: Colors.white,
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
        outlinedButtonTheme: OutlinedButtonThemeData(
          style: OutlinedButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: primaryBlue,
            side: BorderSide(color: primaryBlue),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
            padding: EdgeInsets.symmetric(vertical: 14),
          ),
        ),
      ),
      home: RegistrationFormPage(),
    );
  }
}

class RegistrationFormPage extends StatefulWidget {
  @override
  _RegistrationFormPageState createState() => _RegistrationFormPageState();
}

class _RegistrationFormPageState extends State<RegistrationFormPage> {
  final _formKey = GlobalKey<FormState>();

  String _nama = '';
  String _nisn = '';
  String _asalSekolah = '';
  String _jenisKelamin = 'Laki-laki';
  DateTime? _tanggalLahir;
  String _alamat = '';
  String _nomorWali = '';
  String _kelasTujuan = '7';

  Future<void> _pickDate() async {
    DateTime initial = _tanggalLahir ?? DateTime(2013, 1, 1);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2005),
      lastDate: DateTime.now(),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: ColorScheme.light(primary: Color(0xFF1565C0)),
          dialogBackgroundColor: Colors.white,
        ),
        child: child!,
      ),
    );
    if (picked != null) {
      setState(() => _tanggalLahir = picked);
    }
  }

  void _submit() {
    if (_formKey.currentState?.validate() ?? false) {
      _formKey.currentState?.save();

      final summary = '''Nama            : $_nama
NISN            : $_nisn
Asal Sekolah    : $_asalSekolah
Jenis Kelamin   : $_jenisKelamin
Tanggal Lahir   : ${_tanggalLahir != null ? _tanggalLahir!.toLocal().toString().split(' ')[0] : '-'}
Alamat          : $_alamat
No. Wali        : $_nomorWali
Kelas Tujuan    : $_kelasTujuan
''';

      showDialog(
        context: context,
        builder: (context) => AlertDialog(
          backgroundColor: Colors.white,
          title: Text('Konfirmasi Pendaftaran',
              style: TextStyle(color: Colors.blue[900])),
          content: SingleChildScrollView(
              child: Text(summary, style: TextStyle(color: Colors.black87))),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child:
                  Text('Batal', style: TextStyle(color: Colors.grey[700])),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).pop();
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Form berhasil dikirim (demo).')),
                );
              },
              child: Text('Kirim'),
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Form Pendaftaran SMP')),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Card(
          color: Colors.white,
          elevation: 4,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Nama Lengkap'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Isi nama lengkap' : null,
                    onSaved: (v) => _nama = v ?? '',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'NISN'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Isi NISN' : null,
                    onSaved: (v) => _nisn = v ?? '',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Asal Sekolah'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Isi asal sekolah' : null,
                    onSaved: (v) => _asalSekolah = v ?? '',
                  ),
                  SizedBox(height: 12),

                  // Dua field sejajar: Jenis Kelamin & Kelas Tujuan
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _jenisKelamin,
                          decoration:
                              InputDecoration(labelText: 'Jenis Kelamin'),
                          items: ['Laki-laki', 'Perempuan']
                              .map((e) => DropdownMenuItem(
                                  value: e, child: Text(e)))
                              .toList(),
                          onChanged: (v) => setState(
                              () => _jenisKelamin = v ?? 'Laki-laki'),
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<String>(
                          value: _kelasTujuan,
                          decoration:
                              InputDecoration(labelText: 'Kelas Tujuan'),
                          items: ['7', '8', '9']
                              .map((e) => DropdownMenuItem(
                                  value: e, child: Text('Kelas $e')))
                              .toList(),
                          onChanged: (v) =>
                              setState(() => _kelasTujuan = v ?? '7'),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 12),
                  TextFormField(
                    readOnly: true,
                    decoration: InputDecoration(
                      labelText: 'Tanggal Lahir',
                      suffixIcon: Icon(Icons.calendar_today_rounded,
                          color: Colors.blueGrey),
                    ),
                    controller: TextEditingController(
                        text: _tanggalLahir != null
                            ? _tanggalLahir!
                                .toLocal()
                                .toString()
                                .split(' ')[0]
                            : ''),
                    onTap: _pickDate,
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration: InputDecoration(labelText: 'Alamat'),
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Isi alamat' : null,
                    onSaved: (v) => _alamat = v ?? '',
                  ),
                  SizedBox(height: 12),
                  TextFormField(
                    decoration:
                        InputDecoration(labelText: 'Nomor HP Wali'),
                    keyboardType: TextInputType.phone,
                    validator: (v) =>
                        v == null || v.isEmpty ? 'Isi nomor wali' : null,
                    onSaved: (v) => _nomorWali = v ?? '',
                  ),
                  SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton(
                          onPressed: _submit,
                          child: Text('Kirim'),
                        ),
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton(
                          onPressed: () => _formKey.currentState?.reset(),
                          child: Text('Reset'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}