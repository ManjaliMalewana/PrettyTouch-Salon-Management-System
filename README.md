<div align="center">

# 🌸 PrettyTouch

### Salon Management System

**A modern beauty and wellness web application built with Java.**

!\[Java](https://img.shields.io/badge/Java-21-B07219?style=flat-square)
!\[Jakarta](https://img.shields.io/badge/Jakarta-Servlets-5764C6?style=flat-square)
!\[Maven](https://img.shields.io/badge/Maven-Build-C71A36?style=flat-square)
!\[Tomcat](https://img.shields.io/badge/Tomcat-10.1-F8DC75?style=flat-square)
!\[Status](https://img.shields.io/badge/Status-Academic%20Demo-A65D75?style=flat-square)

[Overview](#overview) · [Features](#features) · [Screenshots](#screenshots) · [Getting Started](#getting-started)

</div>

!\[PrettyTouch homepage](screenshots/homepage.png)

## Overview

PrettyTouch simplifies salon appointment booking and service management through a customer-facing website and an administrator interface. Originally developed as an Object-Oriented Programming group project at SLIIT, it was subsequently revisited and modernized for my portfolio.

## Features

|Customer|Administrator|
|-|-|
|Registration and login|Administrator login|
|Browse services and special offers|Manage services and offers|
|Book and view appointments|View and manage customer appointments|
|Edit notes and cancel appointments|Search and filter appointments|
|Ratings and feedback|Appointment report export options|

## My Portfolio Enhancements

* Redesigned the interface with a luxury salon aesthetic, custom imagery, slideshows and scroll animations.
* Improved service cards, special offers, navigation, footer and branding.
* Troubleshot authentication and application deployment.
* Externalized the data directory configuration and prepared fictional sample records.
* Built the application with Maven and tested it using an isolated Apache Tomcat instance.
* Verified the customer booking workflow, CSV persistence and administrator appointment viewing.

## Technology Stack

|Layer|Technologies|
|-|-|
|Backend|Java 21, Jakarta Servlets|
|Frontend|JSP, HTML, CSS, JavaScript, Bootstrap, AJAX|
|Data storage|CSV, OpenCSV|
|Build and runtime|Maven Wrapper, Apache Tomcat 10.1|
|Version control|Git, GitHub|

## Screenshots

|Services|Special Offers|
|-|-|
|!\[Services](screenshots/services.png)|!\[Offers](screenshots/offers.png)|
|**About**|**Customer Feedback**|
|!\[About](screenshots/about.png)|!\[Feedback](screenshots/feedback.png)|
|**Login**|**Customer Appointments**|
|!\[Login](screenshots/login.png)|!\[Customer appointments](screenshots/customer-appointments.png)|

<details>
<summary>View administrator dashboard</summary>

!\[Administrator dashboard](screenshots/admin-dashboard.png)

</details>

## Architecture

```text
Browser (JSP, HTML, CSS, JavaScript)
                 |
          Jakarta Servlets
                 |
       Java Services and Models
                 |
           CSV Data Storage
```

## Getting Started

**Requirements:** JDK 21, Apache Tomcat 10.1 and Git. The Maven Wrapper is included.

### 1\. Clone the repository

```powershell
git clone https://github.com/ManjaliMalewana/PrettyTouch-Salon-Management-System.git
cd PrettyTouch-Salon-Management-System
```

### 2\. Initialize local demo data

On a fresh clone, in Windows PowerShell:

```powershell
New-Item -ItemType Directory -Path ".\\dataFile" -Force
Copy-Item ".\\demo-data\\\*.csv" ".\\dataFile"
$env:PRETTYTOUCH\_DATA\_PATH = (Resolve-Path ".\\dataFile").Path
```

The `dataFile` directory is excluded from Git. Do not overwrite existing runtime records when initializing data.

### 3\. Build and deploy

```powershell
.\\mvnw.cmd clean package
```

Set `JAVA\_HOME` and `CATALINA\_HOME` to your local installations. With a dedicated Tomcat instance stopped and configured for port 8080, copy the WAR and start Tomcat from the same terminal so it inherits the data path:

```powershell
Copy-Item ".\\target\\PrettyTouch-1.0-SNAPSHOT.war" "$env:CATALINA\_HOME\\webapps\\PrettyTouch.war"
\& "$env:CATALINA\_HOME\\bin\\startup.bat"
```

Open [http://localhost:8080/PrettyTouch/](http://localhost:8080/PrettyTouch/). Use your configured port if different.

### Demo accounts

|Role|Username|Password|
|-|-|-|
|Administrator|`demo\_admin`|`DemoAdmin123!`|
|Customer|`demo\_customer`|`DemoUser123!`|

These fictional credentials are intended only for local demonstration.

## Manual Testing

|Workflow|Result|
|-|-|
|Maven build and Tomcat deployment|Passed|
|Customer authentication|Passed|
|Appointment booking and CSV persistence|Passed|
|Administrator login and appointment viewing|Passed|

Automated tests and comprehensive security testing have not been completed.

## Future Improvements

* Relational database integration and secure password hashing
* Input validation and automated testing
* CI/CD, Docker containerization and cloud deployment

## Credits



\## 🤝 Credits \& Acknowledgements



PrettyTouch was originally developed as an academic Object-Oriented Programming (OOP) group project at \*\*Sri Lanka Institute of Information Technology (SLIIT)\*\*.



\### Original Development Team



| Member | Name |

|:------:|------|

| 01 | Malewana G.I.D.M |

| 02 | Herath H.M.V.P |

| 03 | Wijesinghe Y.A.H.D |

| 04 | Liyanage J.A.K |



\### Portfolio Enhancement \& Maintenance



\[Manjali Malewana](https://github.com/ManjaliMalewana) — IT Undergraduate, SLIIT.



This portfolio edition showcases my subsequent contributions, including UI modernization, application debugging, configurable data storage, demo data preparation, deployment and functional testing, with AI-assisted development support.



Special thanks to all original team members for their collaboration and contributions to the initial application.



> Educational and portfolio demonstration purposes only. CSV storage and demonstration credentials are not suitable for production use.



