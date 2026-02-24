class Biodata {
  String name;
  int age;
  String address;
  String phoneNumber;
  String email;
  String hobby;
  String gender;

  Biodata({
    required this.name,
    required this.age,
    required this.address,
    required this.phoneNumber,
    required this.email,
    required this.hobby,
    required this.gender,
  });
}
void main() {
  Biodata biodataSaya = Biodata(
    name: "Muhammad Naafi",
    age: 18,
    address: "Malang, Jawa Timur",
    phoneNumber: "081234567890",
    email: "naafi@gmail.com",
    hobby: "Ngoding dan menulis",
    gender: "Laki-laki",
  );

  print("Nama: ${biodataSaya.name}");
  print("Umur: ${biodataSaya.age}");
  print("Alamat: ${biodataSaya.address}");
  print("No HP: ${biodataSaya.phoneNumber}");
  print("Email: ${biodataSaya.email}");
  print("Hobi: ${biodataSaya.hobby}");
  print("Jenis Kelamin: ${biodataSaya.gender}");
}
