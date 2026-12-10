import 'package:flutter/material.dart';
import 'package:forsa_plus/core/constants/filters_options.dart';
import 'package:forsa_plus/core/utils/assets.dart';
import 'package:forsa_plus/features/profile/profile/data/enums/gender.dart';
import 'package:forsa_plus/features/profile/profile/data/models/adress_model.dart';
import 'package:forsa_plus/features/profile/profile/data/models/personal_information_model.dart';
import 'package:forsa_plus/features/profile/profile/data/models/select_information_model.dart';
import 'package:get/get.dart';

class InformationProfileController extends GetxController {
  List<String> gendersList = ["Female", "Male"];
  RxString genderMenuValue = "Male".obs;
  RxInt selectedCounryIndex = (-1).obs;
  RxString country = "".obs;
  RxString gouvernorat = "".obs;
  RxInt selectedGouvernoratIndex = (-1).obs;
  static var countrysList = <SelectInformationModel>[
    SelectInformationModel(image: Assets.imagesTunisia, title: "Tunisia"),
    SelectInformationModel(image: Assets.imagesAlgeria, title: "Algeria"),
    SelectInformationModel(image: Assets.imagesLibya, title: "Libya"),
    SelectInformationModel(image: Assets.imagesEgypt, title: "Egypt"),
    SelectInformationModel(image: Assets.imagesMaroc, title: "Maroc"),
    SelectInformationModel(image: Assets.imagesMoritanya, title: "Mauritania"),
  ];
  static List<SelectInformationModel> gouverneratList = kGovernorates
      .map(
        (e) => SelectInformationModel(title: e),
      )
      .toList();
  Rx<AutovalidateMode> autovalidateMode = AutovalidateMode.disabled.obs;

  PersonalInformationModel personalInformationModel = PersonalInformationModel(
    firstName: "",
    lastName: "",
    age: 0,
    gender: Gender.male,
    phoneNumber: "",
    email: "",
  );

  AdressModel adressModel = AdressModel(
    adress: "",
    location: "",
    street: "",
  );

  void setCounryValue() {
    country.value = countrysList[selectedCounryIndex.value].title;
    adressModel.location = country.value;
  }

  void setGouvernoratValue() {
    gouvernorat.value = gouverneratList[selectedGouvernoratIndex.value].title;
    adressModel.adress = gouvernorat.value;
  }
}
