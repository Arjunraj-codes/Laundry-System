# Laundry Order & Billing System

A web-based Laundry Order and Billing Management System developed using Java technologies. The application uses JSP and Servlets for the web layer, JDBC for database connectivity, and MySQL for data storage.

## 🚀 Technologies Used

| Technology | Purpose |
|---|---|
| Java | Backend Development |
| JSP | Dynamic Web Pages |
| Jakarta Servlets 6.0 | Request Handling |
| JDBC | Database Connectivity |
| MySQL | Database Management |
| HTML & CSS | Frontend Development |
| Apache Maven | Dependency Management & Build |
| Apache Tomcat 10.1 | Application Server |
| Eclipse IDE | Development Environment |

## ✨ Key Features

- Web-based laundry management application
- Java Servlet-based request processing
- JSP-based user interface
- MySQL database integration using JDBC
- Maven-based project configuration
- WAR packaging for deployment

## 🛠️ Prerequisites

Make sure the following software is installed:

- JDK 11 or later
- Eclipse IDE
- Apache Maven
- MySQL Server
- Apache Tomcat 10.1

## 📂 Project Structure

```text
LaundryJakarta/
│
├── database/
│   └── laundry_db.sql
│
├── src/
│   └── main/
│       ├── java/
│       │   └── com/laundry/
│       │       ├── dao/
│       │       ├── model/
│       │       ├── servlet/
│       │       └── util/
│       │
│       └── webapp/
│           ├── WEB-INF/
│           ├── css/
│           └── JSP files
│
├── pom.xml
└── README.md
```

*Note: The structure above is a representative overview. Adjust it to match the actual folders and files in your repository.*

## ⚙️ Installation & Setup

**1. Clone the Repository**

```bash
git clone https://github.com/Arjunraj-codes/Laundry-System.git
```

**2. Import into Eclipse**

- Open Eclipse IDE.
- Select File → Import.
- Choose Maven → Existing Maven Projects.
- Select the cloned project folder.
- Wait for Maven dependencies to download.

**3. Configure the Database**

- Open MySQL Workbench.
- Execute `database/laundry_db.sql`.
- Open `DBUtil.java`.
- Configure your MySQL database name, username and password.

**4. Configure Apache Tomcat**

- Open project Properties.
- Select Targeted Runtimes.
- Choose Apache Tomcat v10.1.
- Apply and save the configuration.

**5. Update Maven Dependencies**

Right-click the project → Maven → Update Project.

Select Force Update of Snapshots/Releases and click OK.

**6. Run the Application**

- Right-click the project.
- Select Run As → Run on Server.
- Choose Apache Tomcat 10.1.
- Start the server.

**7. Access the Application**

```text
http://localhost:8080/LaundrySystem
```

## 📦 Build & Deployment

To generate a WAR file using Maven:

```bash
mvn clean package
```

The generated WAR file will be available inside:

```text
target/LaundrySystem.war
```

Deploy the WAR file to the `webapps` directory of Apache Tomcat 10.1.

## 🔐 Database Configuration

Update the database connection details in:

```text
src/main/java/com/laundry/util/DBUtil.java
```

**Important:** Do not commit actual database passwords or sensitive credentials to a public GitHub repository.

## 👨‍💻 Developer

**Arjun Raj**

Java Developer | Java Full Stack Developer

GitHub: [Arjunraj-codes](https://github.com/Arjunraj-codes)

---

⭐ If you find this project useful, feel free to explore the repository.