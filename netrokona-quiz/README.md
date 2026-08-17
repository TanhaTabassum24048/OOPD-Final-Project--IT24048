# Netrokona District Quiz

A Java web app (JSP + Servlets + MySQL) with 10 quiz questions on the
**geography, main crops, and educational institutions of Netrokona District**,
Bangladesh (upazilas: Netrokona Sadar, Durgapur, Kalmakanda, Kendua, Barhatta,
Atpara, Purbadhala, Madan, Mohanganj, Khaliajuri).

Stack: **Java (Jakarta Servlets + JSP) → Maven → Apache Tomcat → MySQL**,
built and run from **VS Code**.

---

## 1. Prerequisites (install these first)

| Tool | Notes |
|---|---|
| **JDK 17** | `java -version` should show 17.x |
| **Apache Maven** | `mvn -version` should work from a terminal |
| **Apache Tomcat 10.x** | Must be Tomcat **10+** (Jakarta `jakarta.servlet.*` namespace, not old `javax.servlet.*`) |
| **MySQL Server** + **MySQL Workbench** | For creating/inspecting the database |
| **VS Code** | With these extensions: <br>• "Extension Pack for Java" (Microsoft) <br>• "Community Server Connectors" (or "Tomcat for Java") — lets VS Code deploy WARs to Tomcat <br>• (Optional) "MySQL" extension by Weijan Chen, if you want to browse the DB inside VS Code too |

---

## 2. Set up the database (MySQL Workbench)

1. Open **MySQL Workbench**, connect to your local MySQL server.
2. Open the file `sql/schema.sql` from this project (File → Open SQL Script).
3. Run the whole script (the lightning-bolt icon). It will:
   - Create database `netrokona_quiz_db`
   - Create tables `questions` and `results`
   - Insert the 10 Netrokona quiz questions
4. Confirm data loaded: `SELECT * FROM netrokona_quiz_db.questions;` should return 10 rows.

---

## 3. Point the app at your MySQL credentials

Open:
```
src/main/java/com/netrokonaquiz/util/DBUtil.java
```
and edit the `PASSWORD` (and `USER`/`URL` if different) to match your local
MySQL setup:

```java
private static final String URL =
        "jdbc:mysql://localhost:3306/netrokona_quiz_db?useSSL=false&serverTimezone=UTC";
private static final String USER = "root";
private static final String PASSWORD = "your_mysql_password"; // <-- change this
```

---

## 4. Open the project in VS Code

1. `File → Open Folder…` → select the `netrokona-quiz` folder (the one containing `pom.xml`).
2. Wait for the Java extension pack to finish importing the Maven project
   (watch the bottom status bar / "Java Projects" view in the sidebar).
3. If prompted to trust the workspace, accept it.

---

## 5. Build the WAR with Maven

In VS Code's integrated terminal (`` Ctrl+` ``):

```bash
mvn clean package
```

This produces `target/netrokona-district-quiz.war`.

(You can also use the Maven side panel in VS Code — expand
`Lifecycle → package` and click the run icon — instead of the terminal.)

---

## 6. Deploy to Tomcat and run

### Option A — Community Server Connectors extension (recommended, in-VS-Code)
1. Open the **Servers** panel added by the extension.
2. Click **+** → add your local Tomcat installation (point it at your Tomcat home folder).
3. Right-click the Tomcat server → **Add Deployment** → select `target/netrokona-district-quiz.war` (or right-click the project and choose "Run on Server").
4. Start the server from the same panel.
5. Visit: **http://localhost:8080/netrokona-district-quiz/**

### Option B — Manual deploy (no extension needed)
1. Run `mvn clean package` (step 5 above).
2. Copy `target/netrokona-district-quiz.war` into `<TOMCAT_HOME>/webapps/`.
3. Start Tomcat:
   - Windows: `<TOMCAT_HOME>\bin\startup.bat`
   - macOS/Linux: `<TOMCAT_HOME>/bin/startup.sh`
4. Tomcat auto-explodes the WAR. Visit:
   **http://localhost:8080/netrokona-district-quiz/**

---

## 7. Using the app

- `index.jsp` — enter your name → start the 10-question quiz.
- `/quiz` — the quiz form (10 MCQs, loaded from MySQL).
- `/submit` — scores your answers against the DB answer key, saves the
  result to the `results` table, shows your score.
- `/leaderboard` — shows all saved attempts, best score first.

---

## 8. Project structure

```
netrokona-quiz/
├── pom.xml                          # Maven build config (WAR packaging)
├── sql/schema.sql                   # DB schema + 10 Netrokona questions (run in Workbench)
├── src/main/java/com/netrokonaquiz/
│   ├── model/      Question.java, Result.java
│   ├── dao/        QuestionDAO.java, ResultDAO.java   (JDBC queries)
│   ├── util/       DBUtil.java                        (JDBC connection — edit your password here)
│   └── servlet/    QuizServlet.java, SubmitServlet.java, LeaderboardServlet.java
└── src/main/webapp/
    ├── index.jsp
    └── WEB-INF/
        ├── web.xml
        └── views/  quiz.jsp, result.jsp, leaderboard.jsp
```

---

## 9. Question bank content

The 10 seeded questions (`sql/schema.sql`) cover three categories about
**Netrokona District**:

- **Geography** — upazila count, division, bordering Indian state (Meghalaya),
  Durgapur/Susang Durgapur & the Someshwari river, year Netrokona became a district (1984).
- **Crops** — Netrokona's nickname as a rice "grain bowl," Durgapur's main
  crops (paddy, jute, wheat, mustard, peanut, garlic, corn, cotton), the
  aman-aus-boro cropping pattern.
- **Education** — Netrokona Government College (est. 1949), Netrokona Datta
  High School (est. 1889).

To add more questions, just `INSERT INTO questions (...)` more rows via
MySQL Workbench — the app reads every row automatically, no code changes needed.
