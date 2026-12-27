class Employee {
  final String companyName;
  final String cardSubtitle;
  final String companyLogoAsset;
  final String avatarAsset;
  final String fullName;
  final String role;
  final String employeeCode;
  final String department;
  final String email;
  final String phone;
  final String status;

  const Employee({
    required this.companyName,
    required this.cardSubtitle,
    required this.companyLogoAsset,
    required this.avatarAsset,
    required this.fullName,
    required this.role,
    required this.employeeCode,
    required this.department,
    required this.email,
    required this.phone,
    required this.status,
  });

  static const Employee sample = Employee(
    companyName: 'ABC TECHNOLOGY',
    cardSubtitle: 'EMPLOYEE ID CARD',
    companyLogoAsset: 'assets/images/abc_logo.jpg',
    avatarAsset: 'assets/images/employee_avatar.jpg',
    fullName: 'Nguyễn Văn Minh',
    role: 'Flutter Developer',
    employeeCode: 'NV001',
    department: 'Engineering',
    email: 'minh@abc.com',
    phone: '0987654321',
    status: 'Đang làm việc',
  );
}
