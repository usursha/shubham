import 'package:ceworkflow/app/data/local/shared_preference.dart';
import 'package:ceworkflow/app/models/phone_book_model/contact_request_model.dart';
import 'package:ceworkflow/app/utils/dialog_utils.dart';
import 'package:ceworkflow/app/utils/res/colors.dart';
import 'package:ceworkflow/app/utils/res/size.dart';
import 'package:ceworkflow/app/view/screens/Dashboard/homeScreen/Widget/promot_animated_bottom_modal.dart';
import 'package:ceworkflow/app/view_model/LanguageController/language_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/Profile_Controllers/profile_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/phone_book_controller/phone_book_controller.dart';
import 'package:ceworkflow/app/view_model/dashboard_controller/update_ticket_down_time_controller.dart';
import 'package:ceworkflow/bootstrap.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_svg_provider/flutter_svg_provider.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:mailto/mailto.dart';
import 'package:url_launcher/url_launcher.dart';

class PhoneBook extends ConsumerStatefulWidget {
  const PhoneBook({super.key});

  @override
  ConsumerState<PhoneBook> createState() => _PhoneBookState();
}

class _PhoneBookState extends ConsumerState<PhoneBook> {

  AnimationController? _controller;
  TextEditingController nameTEC = TextEditingController();
  TextEditingController emailTEC = TextEditingController();
  TextEditingController contactTEC = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  String username = '';

  @override
  void initState() {
    //-------- hide keyboard ------------
    SystemChannels.textInput.invokeMethod('TextInput.hide');
    super.initState();
    // _controller = AnimationController(
    //   vsync: Scaffold.of(context),
    //   duration: Duration(milliseconds: 300),
    // );
    getDetails();
  }
  getDetails() async {
    username = await SharedPrefUtils.getString('username') ?? '';

    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      ref.watch(phoneBookController).getContactList(userName: username);
    });

    // setState(() {});
  }


  @override
  Widget build(BuildContext context) {

    final phoneBookControllerData = ref.watch(phoneBookController);

    return Scaffold(
      backgroundColor: Color(0XFFF2F2F2),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        centerTitle: true,
        leading: GestureDetector(
          onTap: ()
          {
            Navigator.pop(context);
          },
          child: Icon(Icons.arrow_back_ios,size: 17,),
        ),
        title: Text(
          'Phone Book',
          style: GoogleFonts.lato(
            textStyle: const TextStyle(
              fontSize: 17,
              fontWeight: AppSize.fw600,
              color: Color(0XFF2D2D2D),
            ),
          ),
        ),
        actions: [
          IconButton(onPressed: () {
            _showBottomSheet();
          }, icon: Icon(Icons.add))
        ],
      ),
      body: phoneBookControllerData.isContactLoading ? Center(child: const CircularProgressIndicator(color: Colors.red,)) : GestureDetector(
        onTap: () {
          FocusScopeNode currentFocus = FocusScope.of(context);
          if (!currentFocus.hasPrimaryFocus &&
              currentFocus.focusedChild != null) {
            currentFocus.focusedChild!.unfocus();
          }
        },
        child: Container(
          color: Color(0XFFF2F2F2),
          child: ListView.builder(
            itemCount: phoneBookControllerData.contactList.length,
            itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.symmetric(horizontal: 10,vertical: 4),
              decoration: BoxDecoration(
                  color: Colors.white,
                borderRadius: BorderRadius.all(Radius.circular(4))
              ),
              child: ListTile(
                leading: CircleAvatar(
                  child: Text(
                    phoneBookControllerData.contactList[index].name[0].toUpperCase(),
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 17,
                        fontWeight: AppSize.fw600,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),
                ),
                title: Text(
                  phoneBookControllerData.contactList[index].name,
                  style: GoogleFonts.lato(
                    textStyle: const TextStyle(
                      fontSize: 17,
                      fontWeight: AppSize.fw600,
                      color: Color(0XFF2D2D2D),
                    ),
                  ),
                ),
                subtitle: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 6,),
                    Row(
                      children: [
                        GestureDetector(
                            onTap: () {
                              _launchEmail(phoneBookControllerData.contactList[index].email);
                            },
                            child: Image(image: Svg("assets/images/mail_icon.svg"))),
                        SizedBox(
                          width: 10,
                        ),
                        Text(
                          phoneBookControllerData.contactList[index].email,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 6,),

                    Row(
                      children: [
                        GestureDetector(
                          onTap: () async
                          {
                            DialogUtils.showLoader(NavigationService.navigatorKey.currentState!.context);
                            //await ref.read(updateTicketDownTimeController).postCommonKnowlarityCall(agentContactNumber: phoneBookControllerData.contactList[index].phoneNumber);
                            final Uri phoneUri = Uri(scheme: 'tel', path: phoneBookControllerData.contactList[index].phoneNumber);
                            if (await canLaunch(phoneUri.toString())) {
                              await launch(phoneUri.toString());
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(
                                  backgroundColor: Colors.red,
                                  content: Text('Could not launch $phoneUri'),
                                ),
                              );
                              throw 'Could not launch $phoneUri';
                            }
                            Navigator.of(NavigationService.navigatorKey.currentState!.context).pop();
                          },
                          child: Image(image: Svg("assets/images/phone_icon.svg")),
                        ),

                        const SizedBox(width: 10,),

                        Text(
                          phoneBookControllerData.contactList[index].phoneNumber,
                          style: GoogleFonts.lato(
                            textStyle: const TextStyle(
                              fontSize: 17,
                              fontWeight: AppSize.fw400,
                              color: Color(0XFF2D2D2D),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },),
        ),
      ),
    );
  }

  void _showBottomSheet() {
    nameTEC.clear();
    emailTEC.clear();
    contactTEC.clear();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      transitionAnimationController: _controller,
      builder: (context) {
        return Container(
          height: MediaQuery.of(context).size.height * 0.9,
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            child: Form(
              key: _formKey,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
            
                  const SizedBox(height: 20,),
            
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text(
                      "Create Phone Book User",
                      style: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 17,
                          fontWeight: AppSize.fw600,
                          color: Color(0XFF2D2D2D),
                        ),
                      ),
                    ),
            
                      const SizedBox(height: 20,),
            
                    GestureDetector(
                      onTap: ()
                      {
                        Navigator.pop(context);
                      },
                      child: Icon(
                        Icons.close,
                        size: 22,
                      ),
                    )
                  ],),
            
                  const SizedBox(height: 20,),

                  Text(
                    "Name",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6,),
                  TextFormField(
                    controller: nameTEC,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter name";
                      }
                      return null;
                    },
                    decoration: InputDecoration(
                      fillColor: Color(0XFFF2F2F2),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      border: new OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(),
                      ),
                      hintText: 'Enter Name here',
                      hintStyle: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyDarkColor,
                        ),
                      ),
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 15,
                        bottom: 15,
                      ),
                    ),
                  ),
            
                  const SizedBox(height: 20,),

                  Text(
                    "Email",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6,),
            
                  TextFormField(
                    controller: emailTEC,
                    // validator: (value) {
                    //   String emailPattern = r'^[a-zA-Z0-9.a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+';
                    //   RegExp emailRegex = RegExp(emailPattern);
                    //   if (value!.isEmpty) {
                    //     return "Please enter Email";
                    //   }else if(!emailRegex.contains(value))
                    //   {
                    //     return "Email is not valid";
                    //   }
                    //   return null;
                    // },

                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter an email';
                      }
                      String emailPattern = r'^[a-zA-Z0-9.a-zA-Z0-9.!#$%&’*+/=?^_`{|}~-]+@[a-zA-Z0-9]+\.[a-zA-Z]+'; RegExp emailRegex = RegExp(emailPattern);
                      if (!emailRegex.hasMatch(value)) {
                        return 'Enter a valid email address';
                      }
                      return null;
                    },
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      fillColor: Color(0XFFF2F2F2),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      border: new OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(),
                      ),
                      hintText: 'Enter Email here',
                      hintStyle: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyDarkColor,
                        ),
                      ),
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 15,
                        bottom: 15,
                      ),
                    ),
                  ),
            
                  const SizedBox(height: 20,),

                  Text(
                    "Contact Number",
                    style: GoogleFonts.lato(
                      textStyle: const TextStyle(
                        fontSize: 15,
                        fontWeight: AppSize.fw400,
                        color: Color(0XFF2D2D2D),
                      ),
                    ),
                  ),

                  const SizedBox(height: 6,),
                  TextFormField(
                    controller: contactTEC,
                    validator: (value) {
                      if (value!.isEmpty) {
                        return "Please enter Contact Number";
                      } else if(value.length < 10)
                      {
                        return "Mobile number should be 10 digit";
                      }

                      return null;
                    },
                    keyboardType: TextInputType.number,
                    maxLength: 10,
                    decoration: InputDecoration(
                      fillColor: Color(0XFFF2F2F2),
                      filled: true,
                      enabledBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(
                            color: Color(0XFFB3B3B3)),
                      ),
                      border: new OutlineInputBorder(
                        borderRadius:
                        new BorderRadius.circular(10.0),
                        borderSide: new BorderSide(),
                      ),
                      hintText: 'Enter Contact Number here',
                      hintStyle: GoogleFonts.lato(
                        textStyle: const TextStyle(
                          fontSize: 16,
                          fontWeight: AppSize.fw400,
                          color: AppColor.greyDarkColor,
                        ),
                      ),
                      contentPadding: const EdgeInsets.only(
                        left: 15,
                        right: 15,
                        top: 15,
                        bottom: 15,
                      ),
                    ),
                  ),
            
                  const SizedBox(height: 20,),
            
                  Row(
                    children: [
                      Expanded(
                        child: OutlinedButton(
                          child: Text('Reset'),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(10)))),
                          onPressed: () {
                            // ref.watch(createTaskController).reset();
                            //
                            // ref
                            //     .watch(createTaskController)
                            //     .notifyListeners();
                            // Navigator.of(context).push(
                            //   MaterialPageRoute(builder: (context) => const NewScreen()));
                          },
                        ),
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Expanded(
                        child: OutlinedButton(
                          child: Text(
                              'Submit'),
                          style: OutlinedButton.styleFrom(
                              side: BorderSide(
                                width: 1.0,
                                color: Color(0XFFFF0026),
                                style: BorderStyle.solid,
                              ),
                              foregroundColor: Colors.white,
                              backgroundColor: Color(0XFFFF0026),
                              textStyle: GoogleFonts.lato(
                                textStyle: const TextStyle(
                                  fontSize: 17,
                                  fontWeight: AppSize.fw600,
                                  color: Color(0XFF2D2D2D),
                                ),
                              ),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.all(
                                      Radius.circular(10)))),
                                onPressed: () async{
                                  if(_formKey.currentState!.validate())
                                  {
                                    DialogUtils.showLoader(
                                        NavigationService.navigatorKey
                                            .currentState!.context);
                                    await ref.watch(phoneBookController).saveContact(model: ContactRequestModel(name: nameTEC.text, phoneNumber: contactTEC.text, email: emailTEC.text, username: username));
                                    await getDetails();
                                    Navigator.pop(NavigationService.navigatorKey.currentState!.context);
                                    Navigator.of(NavigationService
                                        .navigatorKey
                                        .currentState!
                                        .context)
                                        .pop();
                                  }
                                },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  void _launchEmail(String email, [String subject = '']) async {
    final mailtoLink = Mailto(
      to: ['$email'],
      cc: [],
      subject: '',
      body: '',
    );
    await launch('$mailtoLink');
  }
}
