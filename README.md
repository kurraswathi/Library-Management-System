# Library Management System

A simple web application that performs CRUD (Create, Read, Update, Delete) operations on users and books. Built using JSP, HTML and CSS, and runs on Apache Tomcat.

## Features

**User Management**
- Add a new user
- View all users
- Update user details
- Delete a user

**Book Management**
- Add a new book
- View all books
- Update book details
- Delete a book

## Tech Stack
 Layer | Technology |
 Frontend | HTML, CSS |
| Backend | JSP |
| Server | Apache Tomcat  
| IDE | Eclipse |

## Project Structure

```
Library-Management-System
├── src/main/webapp
│   ├── *.jsp            s
│   └── WEB-INF
│       └── web.xml     
└── README.md
```

## How to Run

1. Clone the repository
   ```
   git clone https://github.com/kurraswathi/Library-Management-System.git
   ```
2. In Eclipse, go to **File → Import → Existing Projects into Workspace** and select the cloned folder.
3. Add the Tomcat server in Eclipse.
4. Right-click the project and choose **Run As → Run on Server**.
5. Open `http://localhost:8080/Library-Management-System/` in your browser.

 

## Future Improvements

- Rebuild the backend using Spring Boot and Hibernate (REST APIs)
- Add client-side validation with JavaScript
- Add search and pagination

## Author

**Swathi Kurra**
GitHub: [kurraswathi](https://github.com/kurraswathi)
