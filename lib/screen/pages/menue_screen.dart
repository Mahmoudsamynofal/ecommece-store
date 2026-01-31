import 'package:electronic_app/screen/pages/import_pages.dart';

class MenueScreen extends StatelessWidget {
  const MenueScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 233, 236, 240),
        leading: BackButton(
          onPressed: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => HomeScreen()),
            );
            BottomNaveBars.index = 0;
          },
        ),
        title: Text("Menu Screen"),
      ),
      body: ListView.builder(
        itemCount: 9,
        itemBuilder: (context, index) {

        return ListTile(
          title: GestureDetector(
            onTap: () {},
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
              Text("Menu Item $index"),
              Icon( Icons.arrow_forward_ios,size: 15,),
            ]),
          ),
        );
      }),
    );
  }
}
