import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:provider/provider.dart';
import 'package:mokhatabs/details/details.dart';
import 'package:mokhatabs/home/bloc/mokhatab_bloc.dart';
import 'package:mokhatabs/modal/contact_model.dart';
import 'package:mokhatabs/repo/repository.dart';
import 'package:mokhatabs/save_mokhatab/save_mokhatab.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedindex = 1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton.extended(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(54)),
            backgroundColor: const Color(0xff424769),
            onPressed: () {
              Navigator.of(context)
                  .push(MaterialPageRoute(builder: (context) => SaveScreen()));
            },
            label: SvgPicture.asset(
              'assets/icon/contact.svg',
              color: Colors.white,
            )),
        backgroundColor: const Color(0xff2D3250),
        body: BlocProvider<MokhatabBloc>(
          create: (context) =>
              MokhatabBloc(context.read<Repository<ContactModel>>()),
          child: Column(children: [
            const Padding(
              padding: EdgeInsets.only(top: 80, left: 0),
              child: Text(
                'Contacts',
                style: TextStyle(
                    fontSize: 25,
                    fontWeight: FontWeight.w500,
                    color: Colors.white),
              ),
            ),
            const SizedBox(
              height: 60,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedindex = 1;
                    });
                  },
                  child: Text(
                    'All',
                    style: TextStyle(
                        fontSize: 25,
                        color: selectedindex == 1 ? Colors.blue : Colors.white),
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      selectedindex = 2;
                    });
                  },
                  child: Text(
                    'Favorites',
                    style: TextStyle(
                        fontSize: 25,
                        color: selectedindex == 2 ? Colors.blue : Colors.white),
                  ),
                )
              ],
            ),
            Container(
              height: 2,
              width: double.infinity,
              decoration: BoxDecoration(color: Colors.white),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    flex:1,
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                          color: selectedindex == 1 ? Colors.blue : Colors.white),
                    ),
                  ),
                  Expanded(
                    flex: 1,
                    child: Container(
                      height: 3,
                      decoration: BoxDecoration(
                          color: selectedindex == 2 ? Colors.blue : Colors.white),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: Consumer<Repository<ContactModel>>(
              builder: (context, repository, child) {
                return  BlocBuilder<MokhatabBloc, MokhatabState>(
                    builder: (context, state) {
                      context.read<MokhatabBloc>().add(MokhatabStart());
                      if (state is MokhatabSoccess) {
                        final fav =
                        state.items.where((e) => e.isFavorite == true).toList();
                        final all = state.items.toList();
                        final items = selectedindex == 1 ? all : fav;
                        return ContectList(
                            contects: items, selectedindex: selectedindex);
                      } else if (state is MokhatabEmpity) {
                        return Center(child: Text(state.Emtymassage,style: TextStyle(fontSize: 20,color: Colors.white),));
                      } else if (state is MokhatabError) {
                        return Center(
                          child: Text(state.ErrorMassage),
                        );
                      }
                      return SizedBox();
                    });
              },

            ))
          ]),
        ));
  }
}

class ContectList extends StatelessWidget {
  final List<ContactModel> contects;
  final int selectedindex;

  const ContectList(
      {super.key, required this.contects, required this.selectedindex});

  @override
  Widget build(BuildContext context) {
    if (contects.isEmpty) {
      return Center(
          child: Text(
        'هیچ مخاطبی وجود ندارد',
        style: TextStyle(fontSize: 25, color: Colors.white),
      ));
    }
    return ListView.separated(
      itemCount: contects.length,
      itemBuilder: (context, index) {
        final contect = contects[index];
        return ListTile(
          contentPadding: EdgeInsets.only(top: 10, bottom: 10, left: 20),
          leading: CircleAvatar(
            radius: 25,
            backgroundColor: Color(0xff7077A1),
            backgroundImage:
                contect.avatar != null ? MemoryImage(contect.avatar!) : null,
            child: contect.avatar == null
                ? Text(
                    contect.firstName[0],
                    style: TextStyle(fontSize: 30, color: Colors.white),
                  )
                : null,
          ),
          title: Text(
            '${contect.firstName} ${contect.lastName}',
            style: TextStyle(fontSize: 20, color: Colors.white),
          ),
          onTap: () {
            Navigator.of(context).push(MaterialPageRoute(
                builder: (context) => DetailsScreen(contect: contect)));
          },
        );
      },
      separatorBuilder: (BuildContext context, int index) => const Divider(
        color: Color(0xff424769),
        height: 3,
        indent: 20,
        endIndent: 20,
      ),
    );
  }
}
