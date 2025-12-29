import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:mokhatabs/repo/repository.dart';
import 'package:mokhatabs/save_mokhatab/save_mokhatab.dart';
import 'package:url_launcher/url_launcher.dart';

import '../modal/contact_model.dart';

class DetailsScreen extends StatefulWidget {
  final ContactModel contect;

  DetailsScreen({super.key, required this.contect});

  @override
  State<DetailsScreen> createState() => _DetailsScreenState();
}

class _DetailsScreenState extends State<DetailsScreen>{


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff2D3250),
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: const Color(0xff2D3250),
        title: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: SvgPicture.asset('assets/icon/back.svg'),
        ),
        actions: [
          IconButton(
            onPressed: () async{
              setState(() {
                widget.contect.isFavorite =! (widget.contect.isFavorite);
              });
              await widget.contect.save();
            },
            icon: widget.contect.isFavorite?SvgPicture.asset(
              'assets/icon/favorite.svg',
              width: 25,
              height: 25,
            ):SvgPicture.asset('assets/icon/unfavorite.svg',width: 25,height: 25,),
          ),
          PopupMenuButton(
            color: const Color(0xff2D3250),
            icon: Padding(
                padding: const EdgeInsets.only(bottom: 0),
                child: Icon(
                  Icons.more_vert_outlined,
                  color: Colors.white,
                  size: 35,
                )),
            onSelected: (value) async{
              if (value == 'edit') {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => SaveScreen(contect: widget.contect,)));
              } else if (value == 'delete') {
                final repository = Provider.of<Repository<ContactModel>>(context,listen: false);
               await repository.delete(widget.contect);
                Navigator.pop(context);
              }
            },
            itemBuilder: (context) {
              return [
                const PopupMenuItem(
                  value: 'edit',
                  child: Text(
                    'Edit',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                ),
                const PopupMenuItem(
                  value: 'delete',
                  child: Text(
                    'Delete',
                    style: TextStyle(color: Colors.white, fontSize: 18),
                  ),
                )
              ];
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Container(
              margin: EdgeInsets.only(top: 10),
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                  color: Color(0xff7077A1),
                  borderRadius: BorderRadius.circular(100)),
              child: CircleAvatar(
                radius: 200,
                backgroundColor: Color(0xff7077A1),
                backgroundImage: widget.contect.avatar != null
                    ? MemoryImage(widget.contect.avatar!)
                    : null,
                child: widget.contect.avatar == null
                    ? Text(
                        widget.contect.firstName[0],
                        style: TextStyle(color: Colors.white, fontSize: 80),
                      )
                    : null,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 30),
            child: Text(
              "${widget.contect.firstName} ${''} ${widget.contect.lastName}",
              style: TextStyle(
                  fontSize: 25,
                  color: Colors.white,
                  fontWeight: FontWeight.w600),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 30, left: 90),
            child: Row(
              children: [
                IconButton(
                    onPressed: () {
                      launchUrl(Uri.parse('sms:${widget.contect.phone}'));
                    },
                    icon: SvgPicture.asset(
                      'assets/icon/message.svg',
                      width: 55,
                      height: 55,
                    )),
                SizedBox(
                  width: 10,
                ),
                IconButton(
                    onPressed: () {
                      launchUrl(Uri.parse('tel:${widget.contect.phone}'));
                    },
                    icon: SvgPicture.asset(
                      'assets/icon/circular_call.svg',
                      width: 55,
                      height: 55,
                    )),
                SizedBox(
                  width: 10,
                ),
                IconButton(
                  onPressed: () {
                    launchUrl(Uri.parse('mailto:${widget.contect.email}'));
                  },
                  icon: SvgPicture.asset(
                    'assets/icon/circular_email.svg',
                    width: 55,
                    height: 55,
                  ),
                )
              ],
            ),
          ),
          SizedBox(height: 40,),
          Container(
            width: 400,
            height: 230,
            decoration: BoxDecoration(
              color: Color(0xff424769),
              borderRadius: BorderRadius.circular(25)
            ),
            child: Padding(
              padding: const EdgeInsets.only(right: 30,left: 30),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset('assets/icon/call.svg',width: 28,height: 28,),
                      SizedBox(width: 20,),
                      Text(widget.contect.phone,style: TextStyle(fontSize: 20,color: Colors.white),)
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icon/calender.svg',width: 28,height: 28,),
                      SizedBox(width: 20,),
                      Text(widget.contect.birthdayDate,style: TextStyle(fontSize: 20,color: Colors.white))
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset('assets/icon/email.svg',width: 28,height: 28,),
                      SizedBox(width: 20,),
                      Text(widget.contect.email,style: TextStyle(fontSize: 20,color: Colors.white))
                    ],
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
