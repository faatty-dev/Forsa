class AdressModel {
  String adress;
  String location;
  String street;

  AdressModel({
    required this.adress,
    required this.location,
    required this.street,
  });

  @override
  String toString() {
    return 'AdressModel(adress: $adress, location: $location, street: $street)';
  }
}
