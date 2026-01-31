
import '../../screen/pages/import_pages.dart';
class CardFwryProfile extends StatelessWidget {
  const CardFwryProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Card(
        elevation: 2,
        color: white,
        child: SizedBox(
          width: double.infinity,
          height: 280,
          child: Padding(
            padding: EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Mini Cach installments",
                      style: TextStyle(
                        color: black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Icon(Icons.cached, color: orange),
                  ],
                ),
                Text(
                  "pay the remaining installments of your mini cach through the fawry app :",
                ),
                Text(".Open the fawry application"),
                Text(".choose finance or bankining"),
                Text(".choose other installments"),
                Text(".press on electronic"),
                Text(".choose to pay one  or more installment "),
                Text(".enter the code sent to you"),

                SizedBox(height: 10),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {},

                    style: ButtonStyle(
                      side: WidgetStatePropertyAll(
                        BorderSide(color: black, width: 2),
                      ),
                      backgroundColor: WidgetStatePropertyAll(white),
                    ),
                    child: Text(
                      "pay on fawry",
                      style: TextStyle(
                        color: black,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
