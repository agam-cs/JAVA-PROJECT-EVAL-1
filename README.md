# Student Club Activity Organizer (JAVA-P064)

A Maven console application for registering students and clubs, enforcing membership and participant limits, recording attendance, and generating reports.

## Requirements

- Windows, Java 17 (JDK)
- Maven 3.8+
- No database or MySQL server is required for the console application

The application starts with sample in-memory data and stores changes only for the current run. JDBC DAO classes and SQL scripts are included for future database integration, but the menu does not connect to MySQL.

## Project location

Open `C:\Users\agamj\Desktop\Java_Project` in VS Code.

Main source folders:

- `src/main/java/com/cluborganizer/model` — domain models and OOP concepts
- `src/main/java/com/cluborganizer/dao` — JDBC CRUD access
- `src/main/java/com/cluborganizer/service` — business rules and reports
- `src/main/java/com/cluborganizer/exception` — custom exceptions
- `src/main/java/com/cluborganizer/app/Main.java` — menu entry point
- `src/main/resources/db.properties` — database connection settings
- `sql/schema.sql` — database and table creation
- `sql/sample_data.sql` — sample records
- `src/test/java` — JUnit tests

## Open and run

In VS Code:

1. Open the workspace folder.
2. Wait for Java Projects to import Maven dependencies.
3. Open `src/main/java/com/cluborganizer/app/Main.java`.
4. Use **Run Java** above `main`, or press **F5**.

From the VS Code terminal in the project root, compile and run without Maven:

```powershell
powershell -NoProfile -ExecutionPolicy Bypass -File .\run.ps1
```

This compiles the app for Java 17, copies resources, and starts the menu. You can also run **Terminal → Run Task → Run Student Club Organizer** in VS Code.

To run the JUnit tests, install Maven 3.8+ and use:

```powershell
mvn clean test
mvn exec:java
```

To stop the menu, choose `0`.

## Menu tests

Test this sequence using the sample in-memory data:

1. Choose `1`, add a student, then list students.
2. Choose `2`, list clubs.
3. Choose `3`, enroll a student in a club.
4. Choose `4`, create or list activities.
5. Choose `5`, register an enrolled student and update attendance.
6. Choose `6`, verify membership and participation reports.
7. Choose `7`, test Streams filtering and OOP output.
8. Choose `0`, exit.

## Main concepts demonstrated

- Encapsulation: private fields and public getters/setters
- Inheritance: `Student` and `FacultyCoordinator` extend `Person`
- Polymorphism: overridden `getRole()` methods
- Abstraction: abstract `Person` class
- Collections: `ArrayList`, `HashMap`, `HashSet`
- Streams: filter, map, sorted, collect, groupingBy
- Exceptions: custom club, duplicate, limit, record-not-found and database exceptions
- JDBC: optional MySQL DAO implementation included separately
