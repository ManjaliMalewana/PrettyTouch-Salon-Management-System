

\# 🌸 PrettyTouch — Salon Management System



> A modern beauty and wellness management web application built using Java and Jakarta EE technologies.



\## 📖 Project Overview



PrettyTouch is a web-based salon management system designed to simplify salon operations and improve the customer experience.



Originally developed as a university Object-Oriented Programming (OOP) group project at SLIIT, the application was later revisited and enhanced as a personal portfolio project.



\## ✨ Key Features



\### Customer Features



\- User registration and login

\- Browse salon services and special offers

\- Online appointment booking

\- View personal appointments

\- Edit appointment notes

\- Cancel appointments

\- Customer feedback and ratings

\- User profile management



\### Administrator Features



\- Administrator authentication

\- Customer appointment management

\- Service and offer management

\- Customer record management

\- Search and filter appointments

\- Appointment report export options



\## 🎨 Portfolio Enhancements



\- Modern luxury salon-inspired user interface

\- Custom beauty and wellness imagery

\- Automatic homepage image slideshow

\- Scroll-based animations

\- Redesigned service and offer cards

\- Improved navigation and footer

\- Redesigned customer feedback section

\- Custom branding and favicon

\- Configurable data storage location

\- Sanitized demonstration data

\- Maven build and Apache Tomcat deployment

\- Manual end-to-end functionality testing



\## 🛠️ Technology Stack



| Technology | Purpose |

|------------|---------|

| Java 21 | Backend development |

| Jakarta Servlets | Request processing |

| JSP | Dynamic web pages |

| HTML5 | Website structure |

| CSS3 | Styling and animations |

| JavaScript | Client-side functionality |

| AJAX | Asynchronous communication |

| Bootstrap | UI components |

| OpenCSV | CSV data management |

| Maven | Build and dependency management |

| Apache Tomcat 10.1 | Application server |

| Git \& GitHub | Version control |



\## 🏗️ Application Architecture



Browser

&#x20;   ↓

JSP / HTML / CSS / JavaScript

&#x20;   ↓

Jakarta Servlets

&#x20;   ↓

Java Service and Model Classes

&#x20;   ↓

CSV-based Data Storage



\## 📁 Project Structure



\- `src/main/java` — Java backend source code

\- `src/main/webapp` — Frontend resources and JSP pages

\- `demo-data` — Fictional demonstration records

\- `dataFile` — Local runtime data (Git ignored)

\- `pom.xml` — Maven configuration

\- `.gitignore` — Version control exclusions



\## 🚀 Getting Started



\### Prerequisites



\- Java JDK 21

\- Apache Tomcat 10.1

\- Git



The Maven Wrapper is included in the project.



\### 1. Clone the Repository



```bash

git clone https://github.com/ManjaliMalewana/PrettyTouch-Salon-Management-System.git

cd PrettyTouch-Salon-Management-System

```



\### 2. Prepare the Demo Database



For Windows PowerShell:



```powershell

New-Item -ItemType Directory -Path ".\\dataFile" -Force

Copy-Item ".\\demo-data\\\*.csv" ".\\dataFile"

$env:PRETTYTOUCH\_DATA\_PATH = (Resolve-Path ".\\dataFile").Path

```



\### 3. Build the Application



```powershell

.\\mvnw.cmd clean package

```



\### 4. Deploy to Apache Tomcat



Copy the generated WAR file to the Tomcat webapps directory and name it `PrettyTouch.war`.



Start Tomcat from the environment where the database path has been configured.



\### 5. Access the Application



Open:



http://localhost:8080/PrettyTouch/



\## 🔑 Demo Accounts



| Role | Username | Password |

|------|----------|----------|

| Administrator | demo\_admin | DemoAdmin123! |

| Customer | demo\_customer | DemoUser123! |



These fictional credentials are provided for local demonstration purposes only.



\## ✅ Manual Testing



The following workflows were demonstrated successfully:



\- Maven application build

\- Apache Tomcat deployment

\- Customer authentication

\- Appointment booking

\- CSV data persistence

\- Administrator authentication

\- Administrator appointment viewing



\## 📚 Learning Outcomes



\- Object-Oriented Programming

\- Java web application development

\- Frontend UI modernization

\- File-based data persistence

\- Application debugging

\- Externalized configuration

\- Maven build management

\- Apache Tomcat deployment

\- Git and GitHub version control

\- Manual functional testing



\## 🔮 Future Improvements



\- Database integration using MySQL

\- Secure password hashing

\- Automated unit and integration testing

\- Improved input validation

\- CI/CD pipeline integration

\- Docker containerization

\- Cloud deployment



\## 👩‍💻 Portfolio Maintainer



\*\*Manjali Malewana\*\*



IT Undergraduate — Sri Lanka Institute of Information Technology (SLIIT)



GitHub: https://github.com/ManjaliMalewana



\## 🤝 Acknowledgements



PrettyTouch was originally developed as an academic group project at SLIIT.



Credit belongs to all original team members for their contributions to the initial application.



This portfolio version showcases my subsequent modernization, configuration, debugging, deployment and testing work, with AI-assisted development support.



\## ⚠️ Disclaimer



This application is intended for educational and portfolio demonstration purposes.



It uses CSV-based storage and demonstration credentials. It is not intended for production use without further security, data storage and testing improvements.




## 📸 Application Screenshots

### Homepage
![PrettyTouch Homepage](screenshots/homepage.png)

### About PrettyTouch
![About PrettyTouch](screenshots/about.png)

### Salon Services
![Salon Services](screenshots/services.png)

### Special Offers
![Special Offers](screenshots/offers.png)

### Customer Feedback
![Customer Feedback](screenshots/feedback.png)

### Login Interface
![Login Interface](screenshots/login.png)

### Customer Appointment Management
![Customer Appointments](screenshots/customer-appointments.png)

### Administrator Dashboard
![Administrator Dashboard](screenshots/admin-dashboard.png)

