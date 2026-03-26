import 'package:flutter/material.dart';

// 1. Tạo Class SinhVien
class SinhVien {
  String hoTen;
  String maSV;
  double diemChuyenCan;
  double diemThuongXuyen;
  double diemGiuaKy;
  double diemThi; // THÊM MỚI: Điểm thi

  SinhVien({
    required this.hoTen,
    required this.maSV,
    required this.diemChuyenCan,
    required this.diemThuongXuyen,
    required this.diemGiuaKy,
    required this.diemThi, // THÊM MỚI
  });

  // Đã cập nhật lại công thức: CC(10%) + TX(10%) + GK(20%) + Thi(60%)
  double tinhDiemTongKet() {
    return (diemChuyenCan * 0.1) + (diemThuongXuyen * 0.1) + (diemGiuaKy * 0.2) + (diemThi * 0.6);
  }

  bool kiemTraQuaMon() {
    return tinhDiemTongKet() >= 4.0;
  }

  // Phương thức in thông tin ra Console
  void inThongTin() {
    print('\n=======================================');
    print('          THÔNG TIN SINH VIÊN          ');
    print('=======================================');
    print('Họ và tên         : $hoTen');
    print('Mã sinh viên      : $maSV');
    print('Điểm chuyên cần   : $diemChuyenCan');
    print('Điểm thường xuyên : $diemThuongXuyen');
    print('Điểm giữa kỳ      : $diemGiuaKy');
    print('Điểm thi cuối kỳ  : $diemThi'); // THÊM MỚI
    print('---------------------------------------');
    print('Điểm tổng kết     : ${tinhDiemTongKet().toStringAsFixed(2)}');
    print('Đánh giá          : ${kiemTraQuaMon() ? "ĐẠT (Qua môn)" : "TRƯỢT (Học lại)"}');
    print('=======================================\n');
  }
}

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Quản lý điểm',
      theme: ThemeData(
        primarySwatch: Colors.teal,
        scaffoldBackgroundColor: Colors.teal[50], 
      ),
      home: const ManHinhTinhDiem(),
    );
  }
}

// 2. Tạo Giao diện ứng dụng
class ManHinhTinhDiem extends StatefulWidget {
  const ManHinhTinhDiem({super.key});

  @override
  State<ManHinhTinhDiem> createState() => _ManHinhTinhDiemState();
}

class _ManHinhTinhDiemState extends State<ManHinhTinhDiem> {
  final _hoTenCtrl = TextEditingController();
  final _maSVCtrl = TextEditingController();
  final _diemCCCtrl = TextEditingController();
  final _diemTXCtrl = TextEditingController();
  final _diemGKCtrl = TextEditingController();
  final _diemThiCtrl = TextEditingController(); // THÊM MỚI: Controller cho điểm thi

  String _ketQua = '';

  void _xuLyTinhDiem() {
    try {
      double diemCC = double.parse(_diemCCCtrl.text);
      double diemTX = double.parse(_diemTXCtrl.text);
      double diemGK = double.parse(_diemGKCtrl.text);
      double diemThi = double.parse(_diemThiCtrl.text); // THÊM MỚI: Lấy dữ liệu điểm thi

      // Kiểm tra điểm hợp lệ (từ 0 đến 10)
      if (diemCC < 0 || diemCC > 10 || diemTX < 0 || diemTX > 10 || 
          diemGK < 0 || diemGK > 10 || diemThi < 0 || diemThi > 10) {
        setState(() {
          _ketQua = 'Lỗi: Các cột điểm phải nằm trong khoảng từ 0 đến 10!';
        });
        return;
      }

      SinhVien sv = SinhVien(
        hoTen: _hoTenCtrl.text,
        maSV: _maSVCtrl.text,
        diemChuyenCan: diemCC,
        diemThuongXuyen: diemTX,
        diemGiuaKy: diemGK,
        diemThi: diemThi, // THÊM MỚI: Truyền điểm thi vào object
      );

      // Gọi in ra Terminal VS Code
      sv.inThongTin();

      double tongKet = sv.tinhDiemTongKet();
      bool quaMon = sv.kiemTraQuaMon();
      String trangThai = quaMon ? "ĐẠT (Qua môn)" : "TRƯỢT (Học lại)";

      setState(() {
        _ketQua = 'THÔNG TIN SINH VIÊN\n'
            'Họ và tên: ${sv.hoTen}\n'
            'Mã SV: ${sv.maSV}\n'
            '-----------------------\n'
            'Điểm tổng kết: ${tongKet.toStringAsFixed(2)}\n'
            'Đánh giá: $trangThai';
      });
    } catch (e) {
      setState(() {
        _ketQua = 'Lỗi: Vui lòng nhập đầy đủ và chính xác số điểm!';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('QUẢN LÝ ĐIỂM SINH VIÊN'),
        centerTitle: true,
        backgroundColor: Colors.teal[600],
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Column(
                    children: [
                      _buildTextField(_hoTenCtrl, 'Họ và tên', Icons.person),
                      const SizedBox(height: 15),
                      _buildTextField(_maSVCtrl, 'Mã sinh viên', Icons.numbers),
                      const SizedBox(height: 15),
                      
                      // Cập nhật lại % trên nhãn cho đúng với công thức
                      _buildTextField(_diemCCCtrl, 'Điểm chuyên cần (10%)', Icons.rule_folder_outlined, isNumeric: true),
                      const SizedBox(height: 15),
                      _buildTextField(_diemTXCtrl, 'Điểm thường xuyên (10%)', Icons.assignment_ind_outlined, isNumeric: true),
                      const SizedBox(height: 15),
                      _buildTextField(_diemGKCtrl, 'Điểm giữa kỳ (20%)', Icons.grading_outlined, isNumeric: true),
                      const SizedBox(height: 15),
                      
                      // THÊM MỚI: Ô nhập điểm thi
                      _buildTextField(_diemThiCtrl, 'Điểm thi cuối kỳ (60%)', Icons.school_outlined, isNumeric: true),
                      const SizedBox(height: 25),
                      
                      ElevatedButton(
                        onPressed: _xuLyTinhDiem,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal[700],
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                          elevation: 3,
                        ),
                        child: const Text(
                          'TÍNH ĐIỂM & XÉT ĐIỀU KIỆN',
                          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 25),

              Card(
                elevation: 4,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15.0),
                ),
                color: Colors.white,
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: _ketQua.isEmpty
                      ? Center(
                          child: Text(
                            'Chưa có kết quả.',
                            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
                          ),
                        )
                      : Container(
                          alignment: Alignment.centerLeft,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'KẾT QUẢ',
                                style: TextStyle(
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.teal[800],
                                ),
                              ),
                              const SizedBox(height: 15),
                              Text(
                                _ketQua,
                                style: const TextStyle(
                                  fontSize: 18,
                                  height: 1.6,
                                  color: Colors.black87,
                                ),
                              ),
                            ],
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(
      TextEditingController controller, String labelText, IconData icon,
      {bool isNumeric = false}) {
    return TextField(
      controller: controller,
      keyboardType: isNumeric ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon, color: Colors.teal[600]),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(10),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.teal[300]!),
          borderRadius: BorderRadius.circular(10),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.teal[600]!, width: 2),
          borderRadius: BorderRadius.circular(10),
        ),
        contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
      ),
    );
  }
}