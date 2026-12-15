# Student Management System — JSP + Spring Boot + Git Lab

A beginner-friendly Spring Boot MVC project using JSP, Spring JDBC (`JdbcTemplate`) and H2.

## Requirements

- JDK 17 or later
- Maven 3.6+
- VS Code (Extension Pack for Java recommended)

## Open and run in VS Code

1. Extract the ZIP file.
2. In VS Code, choose **File → Open Folder**.
3. Select the extracted `student-management-jsp-git-lab` folder.
4. Open **Terminal → New Terminal**.
5. Run:

   ```bash
   mvn spring-boot:run
   ```

6. Open `http://localhost:8080` in a browser.
7. Enter a name, email and course, then click **Save student**.

The project is packaged as a WAR because JSP is not supported by Spring Boot's executable-JAR packaging. The WAR packaging is also suitable for deployment to a compatible external servlet container.

## H2 database console

Open `http://localhost:8080/h2-console` and enter:

- JDBC URL: `jdbc:h2:mem:studentdb`
- User Name: `sa`
- Password: leave blank

## Project flow

Browser → StudentController → StudentService → StudentRepository → JdbcTemplate → H2

- `Student` is a simple Java model/entity class. It is not a JPA entity.
- `StudentRepository` uses SQL through `JdbcTemplate`; there is no `JpaRepository`.
- `schema.sql` creates the table at application startup.
- `application.yml` contains database and JSP view resolver settings.
- JSP page: `src/main/webapp/WEB-INF/views/index.jsp`.

## First Git practice

Run these commands in the project folder:

```bash
git init
git status
git add .
git status
git commit -m "Initial student management application"
```

If Git asks for your identity, configure it once:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

After changing code:

```bash
git status
git diff
git add .
git commit -m "Add student search feature"
git log --oneline
```

## Important classroom note

H2 is an in-memory database. Student records disappear when the application stops. This is expected for this introductory project.

Bootstrap is loaded from its public CDN, so the page needs an internet connection to display Bootstrap styling. The application itself and its Java dependencies are run locally.
