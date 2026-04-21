import 'package:flutter/material.dart';
import 'package:pertemuan5/page/beranda_page.dart';
import 'package:simple_alert_dialog/simple_alert_dialog.dart';
import 'package:cherry_toast/cherry_toast.dart';


class ProfilePage extends StatefulWidget {
  final List<String>jobs;
  final Function(int) onDelete;
  final Function(int) onRespond;
  const ProfilePage({super.key,required this.jobs, required this.onDelete, required this.onRespond,});


  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  List<Widget> _page = [BerandaPage(onAddJob: (_) {}), ProfilePage(jobs: [], onDelete: (_) {}, onRespond: (_) {})];

  int currentPage = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.zero,
          child: Column(
            children: [
              Container(
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: NetworkImage(
                      'https://awsimages.detik.net.id/community/media/visual/2020/11/19/potret-jungkook-sebagai-sexiest-international-man-2020-8_43.jpeg?w=1200'
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Container(
                  width: double.infinity,
                  height: 200,
                  alignment: const Alignment(0.0, 2.5),
                  child: const CircleAvatar(
                    backgroundImage: NetworkImage(
                      'https://awsimages.detik.net.id/community/media/visual/2020/11/19/potret-jungkook-sebagai-sexiest-international-man-2020-8_43.jpeg?w=1200',
                    ),
                    radius: 60.0,
                  ),
                ),
              ),
              SizedBox(height: 60),
              Text(
                "Jeon Jungkook",
                style: TextStyle(
                  fontSize: 25,
                  color: Colors.blueGrey,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Member BTS, Korea",
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.black45,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w300,
                ),
              ),
              SizedBox(height: 10),
              Text(
                "Singer",
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black45,
                  letterSpacing: 2.0,
                  fontWeight: FontWeight.w300,
                ),
              ),
              SizedBox(height: 20),
              Card(
                color: Colors.white,
                margin:  EdgeInsets.symmetric(horizontal: 20, vertical: 8),
                child: Padding(
                  padding:  EdgeInsets.all(8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Expanded(
                        child: Column(
                          children:  [
                            Text(
                              "Height",
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              "179cm",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: Column(
                          children:  [
                            Text(
                              "Weight",
                              style: TextStyle(
                                color: Colors.blueAccent,
                                fontSize: 20,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            SizedBox(height: 7),
                            Text(
                              "70kg",
                              style: TextStyle(
                                color: Colors.black,
                                fontSize: 20,
                                fontWeight: FontWeight.w300,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                "Daftar Pekerjaan",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.blueGrey,
                ),
              ),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: widget.jobs.length,
                itemBuilder: (context, index) {
                  return Card(
                    margin: const EdgeInsets.all(8),
                    child: ListTile(
                      title: Text(widget.jobs[index]),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              SimpleAlertDialog.show(
                                context,
                                assetImagepath: AnimatedImage.warning,
                                buttonsColor: Colors.red,
                                title:  AlertTitleText("Apakah kamu yakin?"),
                                content: AlertContentText("Apakah kamu ingin menghapus pekerjaan ini?"),
                                onConfirmButtonPressed: (ctx) {
                                  widget.onDelete(index); // hapus data
                                  CherryToast.success(
                                    inheritThemeColors: true,
                                    title: const Text("Berhasil menghapus pekerjaan!"),
                                    borderRadius: 0,
                                  ).show(context);
                                  Navigator.pop(context);
                                },
                              );
                            },
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
