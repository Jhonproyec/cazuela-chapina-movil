class SupplierModel {
  final int? supplierId;
  final String? name;
  final String? nit;
  final String? email;
  final String? phone;
  final String? address;

  SupplierModel({
    this.supplierId,
    this.name,
    this.nit,
    this.email,
    this.phone,
    this.address,
  });

  factory SupplierModel.fromJson(Map<String, dynamic> json) {
    return SupplierModel(
      supplierId: json['supplierId'] as int?,
      name: json['name'] as String?,
      nit: json['nit']?.toString(),
      email: json['email'] as String?,
      phone: json['phone']?.toString(),
      address: json['address'] as String?,
    );
  }
}
