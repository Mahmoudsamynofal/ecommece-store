import 'package:electronic_app/provider/languag_provider.dart';
import 'package:electronic_app/screen/pages/import_pages.dart';
import 'package:provider/provider.dart';

// ...

// ignore: must_be_immutable
class AppBarHedder extends StatelessWidget implements PreferredSizeWidget {
  AppBarHedder({
    super.key,
    required this.nameController,
    required this.isHomeScreen,
  });
  TextEditingController nameController = TextEditingController();
  @override
  Size get preferredSize => Size.fromHeight(153);
  bool isHomeScreen;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        FocusScope.of(context).requestFocus(FocusNode());
      },
      child: AppBar(
        backgroundColor: black,
        elevation: 0,
        automaticallyImplyLeading: false,
        flexibleSpace: SafeArea(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  isHomeScreen == true
                      ? Icon(Icons.home, color: white, size: 30)
                      : IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          icon: Icon(Icons.arrow_back, color: white),
                        ),
                  Text("E.electronic", style: h5Bold),
                  Row(
                    children: [
                      IconButton(
                        onPressed: () {
                          Provider.of<LanguagProvider>(
                            context,
                            listen: false,
                          ).toggelLanguge();
                        },
                        icon: Icon(Icons.language, color: white),
                      ),

                      IconButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => FavoriteScreen(),
                            ),
                          );
                        },
                        icon: Icon(Icons.favorite_border, color: white),
                      ),
                    ],
                  ),
                ],
              ),
              Padding(
                padding: EdgeInsets.only(left: 12, right: 12),
                child: TextFormField(
                  textAlign: TextAlign.right,

                  onFieldSubmitted: (value) {
                    FocusScope.of(context).requestFocus(FocusNode());
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => SearshResult()),
                    );
                  },
                  controller: nameController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: orange, width: 2),
                    ),
                    hintText: "whate are you looking for?",
                    hintStyle: TextStyle(color: black),
                    prefixIcon: Icon(Icons.search, size: 20, color: orange),
                    fillColor: white,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: orange),

                      borderRadius: BorderRadius.circular(5),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  Text(
                    " Delivery within cairo",
                    style: title1Bold.merge(TextStyle(color: white)),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(Icons.arrow_outward, color: white, size: 16),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
