# 🎬 Movie Management System

A simple **Java MVC-based web application** that allows users to manage movie records.
The system supports **CRUD operations** such as adding, viewing, editing, and deleting movies.

This project demonstrates the implementation of the **MVC (Model–View–Controller) architecture** using **Java, JSP, Servlets, and Hibernate/JPA**.

---

# 📌 Features

* Add new movies
* View list of movies
* Edit movie details
* Delete movies
* Display movie poster using image link
* Search movies (UI functionality)
* Clean and responsive UI using HTML, CSS, and JavaScript

---

# 🏗️ Architecture

This project follows the **MVC Architecture**.

### Model

Represents the data and business logic.

Example:
Movie.java

### View

Responsible for displaying UI to the user.

Example:
main.jsp
addMovie.jsp
editMovie.jsp
manage.jsp

### Controller

Handles requests and communicates between View and Model.

Example:
AddMovieController
EditMovieController
DeleteMovieController

---

# ⚙️ Technologies Used

* Java
* JSP (Java Server Pages)
* Servlets
* Hibernate / JPA
* MySQL Database
* HTML
* CSS
* JavaScript
* Apache Tomcat
* Eclipse IDE
* Git & GitHub

---

# 📂 Project Structure

MovieManagementSystem

src
    controller
        AddMovieController.java
        EditMovieController.java
        DeleteMovieController.java

    dao
        MovieDAO.java

    entity
        Movie.java

webapp
    main.jsp
    addMovie.jsp
    editMovie.jsp
    manage.jsp

resources
    persistence.xml

---

# 🗄️ Database Structure

Table: **Movie**

| Column    | Description      |
| --------- | ---------------- |
| id        | Unique Movie ID  |
| name      | Movie Name       |
| imageLink | Movie Poster URL |
| ratings   | Movie Rating     |
| genre     | Movie Category   |

---

# 🚀 How to Run the Project

### 1️⃣ Clone the Repository

git clone https://github.com/yourusername/movie-management-system.git

---

### 2️⃣ Import Project in Eclipse

File → Import → Existing Projects into Workspace

---

### 3️⃣ Configure Apache Tomcat

Window → Preferences → Server → Runtime Environment

Add **Apache Tomcat**.

---

### 4️⃣ Configure Database

Create a database in MySQL:

CREATE DATABASE movie_db;

Update database configuration inside:

persistence.xml

---

### 5️⃣ Run the Project

Run the application on **Apache Tomcat Server**

Open in browser:

http://localhost:8080/MovieManagementSystem/

---

# 🎨 User Interface

The application includes:

* Dashboard page
* Movie addition form
* Movie editing form
* Movie management table
* Poster preview images
* Search functionality

---

# 🔮 Future Improvements

Possible enhancements for this project:

* User authentication (Login/Signup)
* Upload movie posters instead of using image links
* Pagination for movie list
* REST API integration
* React or Angular frontend
* Movie filtering by genre or rating

---

# 📸 Screenshots

You can add screenshots here for better understanding.

Example:

Main Dashboard
<img width="1893" height="902" alt="Main-page" src="https://github.com/user-attachments/assets/c850c1cd-e2d4-4ea0-ac10-0ac4b2c35620" />

Add Movie Page
<img width="1892" height="903" alt="Add-movie" src="https://github.com/user-attachments/assets/0ca62129-11fe-48b5-8d29-f96d8449faa8" />

Manage Movies Page
<img width="1867" height="898" alt="Manage-page" src="https://github.com/user-attachments/assets/952877da-b2d9-4b6c-9180-c7054e414975" />

Edit Movie Page
<img width="1896" height="897" alt="Edit-page" src="https://github.com/user-attachments/assets/d6b31e4b-4881-4094-9897-5206bdfe08c4" />

---

# 👨‍💻 Author

Developed as a **practice project to understand Java Web Development and MVC architecture**.

---

# ⭐ Support

If you found this project useful, consider **starring the repository**.
