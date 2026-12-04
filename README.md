<h1 align="center">🌸 PrettyTouch</h1>

<h3 align="center">Salon Management System</h3>

<p align="center">
  A modern beauty and wellness web application built with Java.
</p>

<p align="center">
  <img src="https://img.shields.io/badge/Java-21-B07219?style=flat-square" alt="Java">
  <img src="https://img.shields.io/badge/Jakarta-Servlets-5764C6?style=flat-square" alt="Jakarta">
  <img src="https://img.shields.io/badge/Maven-Build-C71A36?style=flat-square" alt="Maven">
  <img src="https://img.shields.io/badge/Tomcat-10.1-F8DC75?style=flat-square" alt="Tomcat">
  <img src="https://img.shields.io/badge/Status-Academic%20Demo-A65D75?style=flat-square" alt="Status">
</p>

<p align="center">
  <a href="#overview">Overview</a> |
  <a href="#features">Features</a> |
  <a href="#screenshots">Screenshots</a> |
  <a href="#getting-started">Getting Started</a>
</p>

<p align="center">
  <img src="screenshots/homepage.png" alt="PrettyTouch Homepage" width="100%">
</p>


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

## UI Transformation - Before & After

The following comparisons demonstrate the visual improvements made to the original academic group project during its portfolio modernization.

### Homepage Redesign

<table>
<tr>
<th>Before - Original UI</th>
<th>After - Redesigned UI</th>
</tr>
<tr>
<td><img src="screenshots/before-homepage.png" width="400" alt="Original Homepage"></td>
<td><img src="screenshots/homepage.png" width="400" alt="Redesigned Homepage"></td>
</tr>
</table>

### Service Catalogue Redesign

<table>
<tr>
<th>Before - Original UI</th>
<th>After - Redesigned UI</th>
</tr>
<tr>
<td><img src="screenshots/before-services.png" width="400" alt="Original Services"></td>
<td><img src="screenshots/services.png" width="400" alt="Redesigned Services"></td>
</tr>
</table>

### Login Interface Redesign

<table>
<tr>
<th>Before - Original UI</th>
<th>After - Redesigned UI</th>
</tr>
<tr>
<td><img src="screenshots/before-login.png" width="400" alt="Original Login"></td>
<td><img src="screenshots/login.png" width="400" alt="Redesigned Login"></td>
</tr>
</table>

### Key Design Improvements

- Modern luxury-inspired visual identity
- Improved navigation and page layouts
- Customized beauty and wellness imagery
- Redesigned service and offer cards
- Interactive slideshows and scroll animations
- Improved typography and visual consistency

---


## Screenshots

<table>
  <tr>
    <th>Salon Services</th>
    <th>Special Offers</th>
  </tr>
  <tr>
    <td><img src="screenshots/services.png" width="400" alt="Services"></td>
    <td><img src="screenshots/offers.png" width="400" alt="Offers"></td>
  </tr>
  <tr>
    <th>About PrettyTouch</th>
    <th>Customer Feedback</th>
  </tr>
  <tr>
    <td><img src="screenshots/about.png" width="400" alt="About"></td>
    <td><img src="screenshots/feedback.png" width="400" alt="Feedback"></td>
  </tr>
  <tr>
    <th>Login Interface</th>
    <th>Customer Appointments</th>
  </tr>
  <tr>
    <td><img src="screenshots/login.png" width="400" alt="Login"></td>
    <td><img src="screenshots/customer-appointments.png" width="400" alt="Appointments"></td>
  </tr>
</table>

### Administrator Dashboard

<img src="screenshots/admin-dashboard.png" alt="Administrator Dashboard">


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

## Credits & Acknowledgements

Originally developed as an academic OOP group project at **Sri Lanka Institute of Information Technology (SLIIT)**.

### Original Development Team

| Member | Name |
| :---: | :--- |
| 01 | Malewana G.I.D.M |
| 02 | Herath H.M.V.P |
| 03 | Wijesinghe Y.A.H.D |
| 04 | Liyanage J.A.K |

### Portfolio Enhancement & Maintenance

**Manjali Malewana** — IT Undergraduate, SLIIT.

This portfolio edition highlights my subsequent UI modernization, application debugging, externalized configuration, deployment and functional testing, with AI-assisted development support.

---

> Educational demonstration only. CSV storage and demonstration credentials are not suitable for production use.