# 🎓 Student Management System

A web-based **Student Management System** developed using **Java Servlets, JSP, JDBC, and MySQL**.
This project allows users to manage student records with full CRUD operations along with secure authentication.

---

## 🚀 Features

* 🔐 User Registration & Login (Authentication)
* ➕ Add Student Details
* 📋 View Student Records
* ✏️ Update Student Information
* 🗑️ Delete Student Records
* 📊 Dashboard Interface
* 💬 Success & Error Notifications
* 🔒 Session Management (Secure Access)

---

## 🛠️ Tech Stack

| Layer        | Technology                |
| ------------ | ------------------------- |
| Frontend     | JSP, HTML, CSS, Bootstrap |
| Backend      | Java Servlets             |
| Database     | MySQL                     |
| Connectivity | JDBC                      |
| Server       | Apache Tomcat             |
| Build Tool   | Maven                     |

---

## 📂 Project Structure

```
src/main/java/com/studentmanagement
│
├── dao
│   ├── DBConnection.java
│   ├── StudentDAO.java
│   └── UserDAO.java
│
├── model
│   ├── Student.java
│   └── User.java
│
├── servlet
│   ├── LoginServlet.java
│   ├── RegisterServlet.java
│   ├── LogoutServlet.java
│   ├── AddStudentServlet.java
│   ├── UpdateStudentServlet.java
│   ├── DeleteStudentServlet.java
│   └── ViewStudentServlet.java
│
└── webapp
    ├── login.jsp
    ├── register.jsp
    ├── dashboard.jsp
    ├── add-student.jsp
    ├── view-students.jsp
    └── edit-student.jsp
```

---

## ⚙️ Setup & Installation

### 1️⃣ Clone the Repository

```bash
git clone https://github.com/your-username/student-management-system.git
cd student-management-system
```

---

### 2️⃣ Setup MySQL Database

Run the following SQL:

```sql
CREATE DATABASE elearning;

USE elearning;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE,
    password VARCHAR(255)
);

CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    email VARCHAR(100),
    course VARCHAR(100),
    phone VARCHAR(20),
    address VARCHAR(255)
);
```

---

### 3️⃣ Configure Database

Update in `DBConnection.java`:

```java
private static final String URL = "jdbc:mysql://localhost:3306/elearning";
private static final String USER = "root";
private static final String PASSWORD = "root";
```

---

### 4️⃣ Build Project

```bash
mvn clean install
```

---

### 5️⃣ Deploy on Tomcat

* Copy WAR file from `target/`
* Paste into `tomcat/webapps/`
* Start Tomcat server

---

### 6️⃣ Run Application

Open browser:

```
http://localhost:8080/student-management-system
```

---

## 👨‍💻 Usage

1. Register a new account
2. Login using credentials
3. Add student details
4. View student list
5. Update or delete records
6. Logout securely

---

## 📸 Screenshots (Optional)

*Add your project screenshots here*

---

## 🔮 Future Enhancements

* 🔍 Search & Filter students
* 📄 Pagination
* 📊 Dashboard analytics
* 📥 Export data (PDF/Excel)
* 📱 Mobile-friendly UI
* 🔐 Role-based access (Admin/User)

---

## 🤝 Contributing

Contributions are welcome!
Feel free to fork this repo and submit a pull request.

---

## 📜 License

This project is for educational purposes.

---

## ⭐ Author

**Nikhil Kumawat**
MCA Student | Full Stack Learner 🚀
