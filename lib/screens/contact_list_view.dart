import 'package:contacts_service/contacts_service.dart';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helpers/shared_value_helper.dart';

class ContactListScreen extends StatefulWidget {
  final List<Contact> mobileDeviceContactsList;

  ContactListScreen({required this.mobileDeviceContactsList});

  @override
  _ContactListScreenState createState() => _ContactListScreenState();
}

class _ContactListScreenState extends State<ContactListScreen> {
  late TextEditingController _edContactNumController = TextEditingController();
  List<Contact> _filteredContacts = [];

  @override
  void initState() {
    super.initState();
    _edContactNumController = TextEditingController();
    _filteredContacts = widget.mobileDeviceContactsList;
    _edContactNumController.addListener(_filterContacts);
  }

  @override
  void dispose() {
    _edContactNumController.dispose();
    super.dispose();
  }

  void _filterContacts() {
    final query = _edContactNumController.text.toLowerCase();
    setState(() {
      _filteredContacts = widget.mobileDeviceContactsList.where((contact) {
        final displayName = contact.displayName?.toLowerCase() ?? '';
        final phoneNumbers = contact.phones
                ?.map((e) => e.value?.toLowerCase() ?? '')
                .join(' ') ??
            '';
        return displayName.contains(query) || phoneNumbers.contains(query);
      }).toList();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: Text(
          "Contacts List",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            child: SizedBox(
              height: 48,
              child: TextField(
                controller: _edContactNumController,
                decoration: InputDecoration(
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                  disabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(4)),
                    borderSide: BorderSide(width: 1, color: Colors.black),
                  ),
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      borderSide: BorderSide(
                        width: 1,
                      )),
                  errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      borderSide: BorderSide(width: 1, color: Colors.black)),
                  focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.all(Radius.circular(4)),
                      borderSide: BorderSide(width: 1, color: Colors.black)),
                  prefixIcon: Icon(Icons.search),
                  hintText: 'Search Contact Number',
                  hintStyle: TextStyle(
                      fontWeight: FontWeight.normal,
                      fontSize: 14,
                      color: Colors.grey),
                ),
              ),
            ),
          ),
          _filteredContacts.isEmpty
              ? Center(child: CircularProgressIndicator())
              : Expanded(
                  child: ListView.builder(
                    padding: EdgeInsets.only(bottom: 30),
                    itemCount: _filteredContacts.length,
                    itemBuilder: (context, index) {
                      final contact = _filteredContacts[index];
                      String displayName =
                          contact.displayName?.trim() ?? 'Unknown';
                      String initial = '';
                      if (displayName.isNotEmpty &&
                          !RegExp(r'^[0-9+]').hasMatch(displayName)) {
                        initial = displayName[0].toUpperCase();
                      } else if (displayName.isNotEmpty &&
                          RegExp(r'^[0-9]').hasMatch(displayName)) {
                        initial = displayName[0];
                      }
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: _getInitialColor(initial),
                          child: initial.isNotEmpty
                              ? Text(initial,
                                  style: TextStyle(color: Colors.white))
                              : Icon(Icons.person, color: Colors.white),
                        ),
                        title: Text(displayName),
                        subtitle: Text(
                          contact.phones?.map((e) => e.value).join(' ') ?? '',
                        ),
                        trailing: TextButton(
                          onPressed: () {
                            _inviteContact(contact);
                          },
                          child: Text("Invite",
                              style: TextStyle(color: Colors.blue)),
                        ),
                      );
                    },
                  ),
                ),
        ],
      ),
    );
  }

  final Map<String, Color> _initialColors = {
    'A': Colors.red,
    'B': Colors.green,
    // ... (other initial colors)
  };

  final Map<String, Color> _numberColors = {
    '0': Colors.grey,
    '1': Colors.blueAccent,
    // ... (other number colors)
  };

  Color _getInitialColor(String initial) {
    if (RegExp(r'^[0-9]').hasMatch(initial)) {
      return _numberColors[initial] ?? Colors.grey;
    }
    return _initialColors[initial] ?? Colors.grey;
  }

  void _inviteContact(Contact contact) {
    final phoneNumber = contact.phones
            ?.map((e) => e.value?.replaceAll(RegExp(r'\D'), ''))
            .join('') ??
        '';

    if (phoneNumber.isNotEmpty) {
      _sendWhatsAppInvite(phoneNumber);
    } else {
      _sendSMSInvite(phoneNumber);
    }
  }

  void _sendWhatsAppInvite(String phoneNumber) async {
    final String referralCode = referral_code.$;
    final String message =
        "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://bestmart.in/ \n📞 Contact: 99888 22888";

    final url =
        'https://wa.me/${phoneNumber}?text=${Uri.encodeComponent(message)}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      _sendSMSInvite(phoneNumber);
    }
  }

  void _sendSMSInvite(String phoneNumber) async {
    final String referralCode = referral_code.$;
    final String message =
        "I’m inviting you to use BestMart, a platform that connects you with nearby sellers and businesses for all your needs. Here’s my code ( *$referralCode* ) – just enter it when you sign up. For every successful referral, you will receive 51 Reward Points. Start exploring now! \nApp Link: https://bestmart.in/ \n📞 Contact: 99888 22888";
    final url = 'sms:${phoneNumber}?body=${Uri.encodeComponent(message)}';
    if (await canLaunch(url)) {
      await launch(url);
    } else {
      throw 'Could not launch $url';
    }
  }
}
