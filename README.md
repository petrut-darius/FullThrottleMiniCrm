This is an api rails app. Think about it as your company.
- give them roles via the "rolify" gem 
- the authentication is made with JWT
- you can create a companies, like the companies that you make business with
- you can create a contact, explicit for that company
- you can create a deal, explicit for that user and company
- The admin can see everything, and the simple user can only see the things that he created


To create an admin first you need to create the user, and after that in the DB you select that user and you run this command ".add_role: :admin"
