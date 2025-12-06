
import 'package:flutter/material.dart';
import 'package:project_62i/profile_page.dart';

void main() {
  runApp(const MaterialApp(home: HomePage()));
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("HOMEPAGE"),
        backgroundColor: Colors.lightBlue,
        actions: [
          IconButton(onPressed: () {}, icon: const Icon(Icons.settings)),
          IconButton(onPressed: () {}, icon: const Icon(Icons.person)),
        ],
      ),
      drawer: NavigationDrawer(
        children: [
          
          DrawerHeader(
            child: UserAccountsDrawerHeader(
              decoration: const BoxDecoration(color: Colors.lightBlueAccent),
              accountName: const Text("Tasmia Haque"),
              accountEmail: const Text("tasmiahaque@gmail.com"),
            ),
          ),
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.home),
            title: const Text("Homepage"),
          ),
          const Divider(),
          ListTile(
            onTap: () {},
            leading: const Icon(Icons.person),
            title: const Text("Profile"),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: Colors.lightBlue,
        foregroundColor: Colors.white,
        shape: const CircleBorder(),
        child: const Icon(Icons.add),
      ),
      body: 
      Column(mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Image.asset("assests/image/5724.WEBP",height: 200,width:200),
        Text(
          "Homepage",
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 30,
            color: Colors.red,      
            fontStyle: FontStyle.italic,
            fontWeight: FontWeight.bold,
          ),
        ),
        Row(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20,0,10,0),
              child: ElevatedButton(
                onPressed:(){
                  Navigator.push(context,MaterialPageRoute(builder:(context){
                    return ProfilePage();
                  },
              
                  
                  ),
                  );
                },style: ElevatedButton.styleFrom(
              
               backgroundColor: Colors.blueGrey, 
               foregroundColor: Colors.blueAccent,          
              
                fixedSize: Size(150, 50),
                ),
              child: Text("Elevated"),
              ),
            ),
            
            OutlinedButton(onPressed: () {}, child: Text("Outlined")),
            SizedBox(width:20),
            TextButton(onPressed:() {}, child: Text("Hello")),
          ],

        )
        ],
      ),
    );
  }
}
