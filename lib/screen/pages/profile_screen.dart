import 'package:electronic_app/screen/pages/import_pages.dart';

// ignore: must_be_immutable
class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});
  TextEditingController nameController = TextEditingController();
  TextEditingController phoneController = TextEditingController();
  var formKey = GlobalKey<FormState>();
  Color bouttonColr = grey;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Scaffold(
        appBar: AppBarHedder(nameController: nameController, isHomeScreen: false,),
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "login or singup!",
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                SizedBox(height: 10),

                Row(
                  children: [
                    Icon(Icons.ad_units_sharp, color: orange),
                    Text("experince price easy"),
                  ],
                ),
                Row(
                  children: [
                    Icon(Icons.home, color: orange),
                    Text("add your title one time and and easy found it "),
                  ],
                ),
                SizedBox(height: 15),
                Padding(
                  padding: EdgeInsets.all(10),
                  child: SizedBox(
                    width: double.infinity,
                    child: ElvatedButonText(
                      onpressed: () {
                        showModalBottomSheet(
                          context: context,
                          builder: (context) {
                            return Container(
                              width: double.infinity,
                              height: 200,
                              child: Padding(
                                padding: const EdgeInsets.all(8.0),
                                child: Column(
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: GestureDetector(
                                        onTap: () {
                                          Navigator.pop(context);
                                        },
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: black,
                                            borderRadius: BorderRadius.circular(
                                              15,
                                            ),
                                          ),

                                          height: 8,
                                          width: 50,
                                        ),
                                      ),
                                    ),
                                    Align(
                                      alignment: Alignment.topLeft,
                                      child: Text(
                                        "Enter mobile phone for login or singup",
                                        style: title2Bold.merge(
                                          TextStyle(color: black),
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: 10),
                                    StatefulBuilder(
                                      builder: (context, setState) =>
                                          TextFormField(
                                            keyboardType: TextInputType.phone,
                                            validator: (value) {
                                              if (value == null ||
                                                  value.isEmpty) {
                                                return "Email must not be empty";
                                              } else if (value.isNotEmpty) {
                                                bouttonColr = orange;
                                                setState(() {});
                                                return "is not an Email ";
                                              }
                                              return null;
                                            },
                                            controller: phoneController,
                                            decoration: InputDecoration(
                                              prefix: Text("+2",style: TextStyle(color: orange),),
                                              hint: Text(
                                                " Enter a number phone",
                                              ),
                                              suffixIcon: Icon(Icons.phone,color: orange,),
                                              focusedBorder: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Colors.orange,
                                                  width: 2,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                              border: OutlineInputBorder(
                                                borderSide: BorderSide(
                                                  color: Colors.orange,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                              ),
                                            ),
                                          ),
                                    ),
                                    SizedBox(height: 10),
                                    SizedBox(
                                      width: double.infinity,
                                      child: ElevatedButton(
                                        style: ButtonStyle(
                                          backgroundColor:
                                              WidgetStatePropertyAll(
                                               orange
                                              ),
                                        ),
                                        onPressed: () {},
                                        child: Text(
                                          "Continue",
                                          style: TextStyle(
                                            color: black,
                                            fontSize: 30,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            );
                          },
                        );
                      },

                      butonText: 'Login or Singup', buttonColor: orange,
                    ),
                  ),
                ),
                CardFwryProfile(),
                ButtonWithAndText(
                  titleButton: 'langush',
                  continBoutton: 'Arabic',
                  iconButton: Icon(Icons.arrow_back, color: lightRed),
                  onperssed: () {},
                ),
                SizedBox(height: 10),
                ButtonWithAndText(
                  titleButton: 'phone me',
                  continBoutton: '01995',
                  iconButton: Icon(Icons.phone, color: lightRed),
                  onperssed: () {},
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: BottomNaveBars(),
      ),
    );
  }
}
