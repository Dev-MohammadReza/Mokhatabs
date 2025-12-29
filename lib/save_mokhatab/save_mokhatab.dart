import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:persian_datetime_picker/persian_datetime_picker.dart';
import 'package:provider/provider.dart';
import 'package:mokhatabs/home/home.dart';
import 'package:mokhatabs/repo/repository.dart';
import '../modal/contact_model.dart';

class SaveScreen extends StatefulWidget {
  final ContactModel? contect;
  const SaveScreen({super.key, this.contect});

  @override

  State<SaveScreen> createState() => _SaveMokhatabState();
}

class _SaveMokhatabState extends State<SaveScreen> {
  File? _image;
  late TextEditingController _birthdayController;
  late TextEditingController _firstnamecontroller;
  late TextEditingController _lastnamecontroller;
  late TextEditingController _phonecontroller;
  late TextEditingController _emailcontroller;

  @override
  void initState() {
    super.initState();
    _birthdayController = TextEditingController(text: widget.contect?.birthdayDate ?? '');
    _firstnamecontroller = TextEditingController(text: widget.contect?.firstName ?? '');
    _lastnamecontroller = TextEditingController(text: widget.contect?.lastName ?? '');
    _phonecontroller = TextEditingController(text: widget.contect?.phone ?? '');
    _emailcontroller = TextEditingController(text: widget.contect?.email ?? '');
  }

  @override
  void dispose() {
    _birthdayController.dispose();
    _firstnamecontroller.dispose();
    _lastnamecontroller.dispose();
    _phonecontroller.dispose();
    _emailcontroller.dispose();
    super.dispose();
  }

  Future<void> _pickImage() async {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: <Widget>[
              ListTile(
                leading: const Icon(Icons.photo_library),
                title: const Text('گالری'),
                onTap: () async {
                  Navigator.of(context).pop();
                  final pickedFile = await ImagePicker().pickImage(source: ImageSource.gallery);
                  if (pickedFile != null) {
                    setState(() {
                      _image = File(pickedFile.path);
                    });
                  }
                },
              ),
              ListTile(
                leading: const Icon(Icons.camera_alt),
                title: const Text('دوربین'),
                onTap: () async {
                  Navigator.of(context).pop();
                  final pickedFile = await ImagePicker().pickImage(source: ImageSource.camera);
                  if (pickedFile != null) {
                    setState(() {
                      _image = File(pickedFile.path);
                    });
                  }
                },
              ),
            ],
          ),
        );
      },
    );
  }


  Future<void> _pickPersianDate(BuildContext context) async {
    final Jalali? picked = await showPersianDatePicker(
      context: context,
      initialDate: Jalali.now(),
      firstDate: Jalali(1300, 1, 1),
      lastDate: Jalali(1450, 12, 29),

      locale: const Locale('fa', 'IR'),
      helpText: 'انتخاب تاریخ',
      confirmText: 'تأیید',
      cancelText: 'انصراف',

      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
    );

    if (picked != null) {
      setState(() {
        final f = picked.formatter;
        _birthdayController.text = _toPersianNumber('${f.yyyy}/${f.mm}/${f.dd}');
      });
    }
  }
  String _toPersianNumber(String input) {
    const english = ['0','1','2','3','4','5','6','7','8','9'];
    const persian = ['۰','۱','۲','۳','۴','۵','۶','۷','۸','۹'];
    for (int i = 0; i < english.length; i++) {
      input = input.replaceAll(english[i], persian[i]);
    }
    return input;
  }
  @override
  Widget build(BuildContext context) {
    final repository = Provider.of<Repository<ContactModel>>(context, listen: false);

    return Scaffold(
      backgroundColor: const Color(0xff2D3250),
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: SvgPicture.asset(
            'assets/icon/back.svg',
            width: 60,
            height: 60,
          ),
        ),
        backgroundColor: const Color(0xff2D3250),
        title: const Padding(
          padding: EdgeInsets.only(left: 70),
          child: Text(
            'Create contact',
            style: TextStyle(color: Colors.white, fontSize: 25),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 10),
            child: IconButton(
              onPressed: () async {
                if (_firstnamecontroller.text.trim().isEmpty ||
                    _phonecontroller.text.trim().isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text(
                        'نام و شماره الزامی است ',
                        style: TextStyle(fontSize: 20, color: Colors.white),
                      ),
                      duration: Duration(seconds: 2),
                    ),

                  );
                  return;
                }

                if (widget.contect == null) {
                  final contect = ContactModel(
                    firstName: _firstnamecontroller.text.trim(),
                    lastName: _lastnamecontroller.text.trim(),
                    phone: _phonecontroller.text.trim(),
                    email: _emailcontroller.text.trim(),
                    birthdayDate: _birthdayController.text.trim(),
                    avatar: _image != null ? await _image!.readAsBytes() : null,
                  );
                  repository.create(contect);
                  Navigator.pop(context);
                } else {
                  widget.contect!.birthdayDate = _birthdayController.text;
                  widget.contect!.firstName = _firstnamecontroller.text;
                  widget.contect!.lastName = _lastnamecontroller.text;
                  widget.contect!.email = _emailcontroller.text;
                  widget.contect!.phone = _phonecontroller.text;
                  widget.contect!.avatar =
                  _image != null ? await _image!.readAsBytes() : widget.contect!.avatar;
                  repository.create(widget.contect!);
                }

                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const HomeScreen()));
              },
              icon: SvgPicture.asset(
                'assets/icon/save.svg',
                color: Colors.white,
              ),
            ),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.only(right: 30, left: 30),
        child: SingleChildScrollView(
          child: Column(
            children: [
              Center(
                child: InkWell(
                  onTap: _pickImage,
                  child: _image != null
                      ? ClipOval(
                    child: Image.file(
                      _image!,
                      width: 180,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  )
                      : widget.contect?.avatar != null
                      ? ClipOval(
                    child: Image.memory(
                      widget.contect!.avatar!,
                      width: 180,
                      height: 180,
                      fit: BoxFit.cover,
                    ),
                  )
                      : Container(
                    margin: const EdgeInsets.only(top: 30),
                    width: 180,
                    height: 180,
                    decoration: const BoxDecoration(
                      color: Color(0xff7077A1),
                      shape: BoxShape.circle,
                    ),
                    child: IconButton(
                      icon: SvgPicture.asset(
                        'assets/icon/add_photo.svg',
                        width: 45,
                        height: 45,
                      ),
                      onPressed: _pickImage,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 60),
              TextField(
                controller: _firstnamecontroller,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                decoration: const InputDecoration(
                  label: Text('First Name'),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _lastnamecontroller,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                decoration: const InputDecoration(label: Text('Last Name')),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _phonecontroller,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                decoration: const InputDecoration(
                  label: Text('Phone'),
                ),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _emailcontroller,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                decoration: const InputDecoration(label: Text('Email')),
              ),
              const SizedBox(height: 20),
              TextField(
                controller: _birthdayController,
                style: const TextStyle(color: Colors.white, fontSize: 20),
                readOnly: true,
                decoration: const InputDecoration(label: Text('Birthday')),
                onTap: () => _pickPersianDate(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}