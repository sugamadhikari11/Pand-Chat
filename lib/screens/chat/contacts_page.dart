import 'package:flutter/material.dart';

class ContactsPage extends StatelessWidget {
  final List<Contact> contacts = [
    Contact(
      name: 'Alice Brown',
      phone: '+1 234 567 8901',
      email: 'alice@email.com',
      avatar: 'A',
    ),
    Contact(
      name: 'Bob Davis',
      phone: '+1 234 567 8902',
      email: 'bob@email.com',
      avatar: 'B',
    ),
    Contact(
      name: 'Charlie Evans',
      phone: '+1 234 567 8903',
      email: 'charlie@email.com',
      avatar: 'C',
    ),
    Contact(
      name: 'Diana Green',
      phone: '+1 234 567 8904',
      email: 'diana@email.com',
      avatar: 'D',
    ),
    Contact(
      name: 'Edward Harris',
      phone: '+1 234 567 8905',
      email: 'edward@email.com',
      avatar: 'E',
    ),
    Contact(
      name: 'Fiona Lee',
      phone: '+1 234 567 8906',
      email: 'fiona@email.com',
      avatar: 'F',
    ),
    Contact(
      name: 'George Miller',
      phone: '+1 234 567 8907',
      email: 'george@email.com',
      avatar: 'G',
    ),
    Contact(
      name: 'Hannah Taylor',
      phone: '+1 234 567 8908',
      email: 'hannah@email.com',
      avatar: 'H',
    ),
    Contact(
      name: 'Ian Wilson',
      phone: '+1 234 567 8909',
      email: 'ian@email.com',
      avatar: 'I',
    ),
    Contact(
      name: 'Julia Young',
      phone: '+1 234 567 8910',
      email: 'julia@email.com',
      avatar: 'J',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Contacts'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: Icon(Icons.search),
            onPressed: () {
              // Implement search functionality
            },
          ),
          IconButton(
            icon: Icon(Icons.person_add),
            onPressed: () {
              // Implement add contact functionality
            },
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: contacts.length,
        itemBuilder: (context, index) {
          final contact = contacts[index];
          return Card(
            margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Colors.green,
                child: Text(
                  contact.avatar,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              title: Text(
                contact.name,
                style: TextStyle(fontWeight: FontWeight.w500),
              ),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(contact.phone),
                  Text(
                    contact.email,
                    style: TextStyle(color: Colors.grey[600]),
                  ),
                ],
              ),
              trailing: PopupMenuButton<String>(
                onSelected: (value) {
                  switch (value) {
                    case 'call':
                      _makeCall(contact.phone);
                      break;
                    case 'message':
                      _sendMessage(context, contact.name);
                      break;
                    case 'email':
                      _sendEmail(contact.email);
                      break;
                  }
                },
                itemBuilder: (BuildContext context) => [
                  PopupMenuItem<String>(
                    value: 'call',
                    child: Row(
                      children: [
                        Icon(Icons.phone, color: Colors.green),
                        SizedBox(width: 8),
                        Text('Call'),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'message',
                    child: Row(
                      children: [
                        Icon(Icons.message, color: Colors.blue),
                        SizedBox(width: 8),
                        Text('Message'),
                      ],
                    ),
                  ),
                  PopupMenuItem<String>(
                    value: 'email',
                    child: Row(
                      children: [
                        Icon(Icons.email, color: Colors.red),
                        SizedBox(width: 8),
                        Text('Email'),
                      ],
                    ),
                  ),
                ],
              ),
              onTap: () {
                // Show contact details
                _showContactDetails(context, contact);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Implement add new contact functionality
          _showAddContactDialog(context);
        },
        child: Icon(Icons.person_add),
        backgroundColor: Colors.green,
      ),
    );
  }

  void _makeCall(String phone) {
    // Implement call functionality
    print('Calling $phone');
  }

  void _sendMessage(BuildContext context, String name) {
    // Navigate to chat with this contact
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ChatDetailPage(contactName: name),
      ),
    );
  }

  void _sendEmail(String email) {
    // Implement email functionality
    print('Sending email to $email');
  }

  void _showContactDetails(BuildContext context, Contact contact) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(contact.name),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Phone: ${contact.phone}'),
              SizedBox(height: 8),
              Text('Email: ${contact.email}'),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Close'),
            ),
          ],
        );
      },
    );
  }

  void _showAddContactDialog(BuildContext context) {
    final nameController = TextEditingController();
    final phoneController = TextEditingController();
    final emailController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text('Add New Contact'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: InputDecoration(labelText: 'Name'),
              ),
              TextField(
                controller: phoneController,
                decoration: InputDecoration(labelText: 'Phone'),
                keyboardType: TextInputType.phone,
              ),
              TextField(
                controller: emailController,
                decoration: InputDecoration(labelText: 'Email'),
                keyboardType: TextInputType.emailAddress,
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                // Add contact logic here
                Navigator.pop(context);
              },
              child: Text('Add'),
            ),
          ],
        );
      },
    );
  }
}

class Contact {
  final String name;
  final String phone;
  final String email;
  final String avatar;

  Contact({
    required this.name,
    required this.phone,
    required this.email,
    required this.avatar,
  });
}

class ChatDetailPage extends StatelessWidget {
  final String contactName;

  ChatDetailPage({required this.contactName});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(contactName),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Center(child: Text('Chat with $contactName')),
    );
  }
}
