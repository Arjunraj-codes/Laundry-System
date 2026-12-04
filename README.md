# Laundry Order & Billing System  (Maven WAR - Tomcat 10.1 / Jakarta EE 10)

Servlets 6.0 + JSP/JSTL 3.0 (jakarta.*) + JDBC + MySQL.   Needs Java 11+ and Tomcat 10.1.

## Setup
1. Run database/laundry_db.sql in MySQL.
2. Set MySQL user/password in src/main/java/com/laundry/util/DBUtil.java.
3. Eclipse: File > Import > Maven > Existing Maven Projects. Wait for dependencies to download.
   Right-click project > Maven > Update Project... (tick Force Update of Snapshots/Releases) > OK.
4. Right-click project > Properties > Targeted Runtimes > tick Apache Tomcat v10.1.
5. Right-click project > Run As > Run on Server (Tomcat 10.1).
6. Open http://localhost:8080/LaundrySystem  - login admin / admin123

Command line:  mvn clean package   -> target/LaundrySystem.war -> copy to Tomcat 10.1 webapps.

Remove mysql-connector jar from Eclipse build path / Tomcat lib if you added it manually - Maven supplies it.


