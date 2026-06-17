class QuotationModel {
  final String companyName;
  final String contactPerson;
  final String phone;
  final String email;
  final String businessType;
  final String location;
  final String estimatedCapacity;
  final String additionalNotes;
  final DateTime submittedAt;

  const QuotationModel({
    required this.companyName,
    required this.contactPerson,
    required this.phone,
    required this.email,
    required this.businessType,
    required this.location,
    required this.estimatedCapacity,
    required this.additionalNotes,
    required this.submittedAt,
  });
}
