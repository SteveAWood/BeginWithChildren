import 'package:BWC/constant/common_imports.dart';

class EditAccountPage extends StatefulWidget {
  const EditAccountPage({super.key});

  @override
  State<EditAccountPage> createState() => _EditAccountPageState();
}

class _EditAccountPageState extends State<EditAccountPage> {
  final UserDetailsController userController = Get.find();

  final formKey = GlobalKey<FormState>();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  final TextEditingController childBirthdayController = TextEditingController();
  final TextEditingController addressController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  String? selectedState;

  @override
  void initState() {
    super.initState();
    _populateUserData();
  }

  void _populateUserData() {
    final user = userController.user;
    firstNameController.text = user['firstName'] ?? '';
    lastNameController.text = user['lastName'] ?? '';
    phoneController.text = user['phone'] ?? '';
    addressController.text = user['address'] ?? '';
    cityController.text = user['city'] ?? '';
    childBirthdayController.text =
        formatDateFromUserDetails(user['childBirth'] ?? '');
    // selectedState = user['state'] ?? 'ALABAMA';
    selectedState = stateList.contains(user['state']?.toUpperCase()?.trim())
        ? user['state']?.toUpperCase()?.trim()
        : null;

    print(user['state']);
  }

  String formatDateFromUserDetails(String dateOfBirth) {
    if (dateOfBirth.isNotEmpty) {
      print("Date of Birth from Api $dateOfBirth}");
      DateTime parsedDate = DateTime.parse(dateOfBirth);
      print("Parsed Date $parsedDate");
      return "${parsedDate.year}-${parsedDate.month.toString().padLeft(2, '0')}-${parsedDate.day.toString().padLeft(2, '0')}";
    } else {
      return "Not Found";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: customAppBar(
        context,
        'Edit Account',
        const Icon(Icons.arrow_back_ios, color: AppColors.arrowBackColor),
      ),
      body: GestureDetector(
        onTap: () => FocusScope.of(context).unfocus(),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppRes.h10(context),
              vertical: AppRes.h10(context) * 2,
            ),
            child: Form(
              key: formKey,
              child: Column(
                children: [
                  _buildPersonalInfoCard(),
                  SizedBox(height: AppRes.h10(context) * 2),
                  _buildAddressCard(),
                  SizedBox(height: AppRes.h10(context) * 2),
                  Obx(() {
                    return userController.isLoading.value
                        ? customLoader()
                        : customAppBtn(
                            btnTxt: 'Save Changes',
                            btnColor: AppColors.yelloBtnColor,
                            onPressed: () => _updateUserDetails(context),
                          );
                  }),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPersonalInfoCard() {
    return Card(
      elevation: 5,
      child: Padding(
        padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
        child: Column(
          children: [
            customTxtFormField(context, firstNameController, 'First Name',
                validator: requiredFieldValidator),
            SizedBox(height: AppRes.h10(context) * 1.5),
            customTxtFormField(context, lastNameController, 'Last Name',
                validator: requiredFieldValidator),
            SizedBox(height: AppRes.h10(context) * 1.5),
            customTxtFormField(context, childBirthdayController, birthTxt,
                readOnly: true, validator: requiredFieldValidator),
            SizedBox(height: AppRes.h10(context) * 1.5),
            customTxtFormField(context, phoneController, 'Phone Number',
                isNumberOnly: true, validator: validatePhone),
          ],
        ),
      ),
    );
  }

  Widget _buildAddressCard() {
    return Card(
      elevation: 5,
      child: Padding(
        padding: EdgeInsets.all(AppRes.h10(context) * 1.5),
        child: Column(
          children: [
            customTxtFormField(context, addressController, 'Address',
                validator: requiredFieldValidator),
            SizedBox(height: AppRes.h10(context) * 1.5),
            customTxtFormField(context, cityController, 'City',
                validator: requiredFieldValidator),
            SizedBox(height: AppRes.h10(context) * 1.5),
            dropdownFormField(
              context: context,
              label: 'State',
              value: selectedState,
              items: stateList,
              onChanged: (value) {
                setState(() {
                  selectedState = value;
                });
              },
            ),
            SizedBox(height: AppRes.h10(context) * 1.5),
          ],
        ),
      ),
    );
  }

  void _updateUserDetails(BuildContext context) async {
    if (!formKey.currentState!.validate()) return;
    userController.isLoading.value = true;

    await userController.updateUserDetails(
      context,
      firstName: firstNameController.text,
      lastName: lastNameController.text,
      phone: phoneController.text,
      address: addressController.text,
      city: cityController.text,
      state: selectedState ?? '',
      childBirth: childBirthdayController.text,
    );

    userController.fetchUserData();
    userController.isLoading.value = false;
  }
}
