class CustomUser {

 late String id, name, email;
 late DateTime createdAt;

 CustomUser({
   required this.id,
   required this.name,
   required this.email,
   required this.createdAt,
});


 factory CustomUser.fromMap(map) => CustomUser(
   id: map['id'],
   name: map['name'],
   email: map['email'],
   createdAt: DateTime.parse(map['createdAt']),
 );


 Map<String, dynamic> toMap() => {
   'id': id,
   'name': name,
   'email': email,
   'createdAt': createdAt.toString(),
 };

}