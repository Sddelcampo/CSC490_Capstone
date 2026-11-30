# Political Pioneer

Political Pioneer is a Spring Boot web application that helps voters learn about
local independent political parties, register their political views, explore voter
resources, and participate in community discussions.

The project includes a guided political alignment questionnaire, party exploration tools,
party and party-member management, administrator tools, announcements, forums, comments,
and voter information pages. It was developed as a senior capstone project.

## Demo Video

[![Watch the Political Pioneer demo on YouTube](https://img.youtube.com/vi/wr1__DpHSO8/0.jpg)](https://youtu.be/wr1__DpHSO8)

## Features

### For Users

- Create an account and sign in securely
- Complete the political alignment questionnaire and view alignment results
- Search for political parties and explore party pages
- Join parties and participate in party communities
- Comment on party forum posts
- Read party announcements
- Find voter registration, voter lookup, and polling-place resources

### For Party Owners

- Create and manage a political party
- Review and manage party members
- Publish, edit, and remove party announcements
- Create and moderate party forum posts
- Customize the party's public presence
- View party alignment information

## Functional Requirements

| ID | Requirement |
| --- | --- |
| FR-01 | Admins can create an account, log in, and view flagged content. |
| FR-02 | Admins can manage parties which includes, but is not limited to, deleting parties. |
| FR-03 | Admins can delete users if necessary. |
| FR-04 | Party owners can create an account, log in, and create a political party. |
| FR-05 | Party owners can answer questions about the party’s stance on different political issues through the Political Pioneer questionnaire. |
| FR-06 | Party owners can send out announcements to users who are part of their political party. |
| FR-07 | Party owners can create and moderate forum posts within their political party. |
| FR-08 | Users can create an account, log in, and view potential political parties near them. |
| FR-09 | Users can answer questions about their stance on various political issuesthrough the Political Pioneer questionnaire to get a better understanding of their political beliefs. |
| FR-10 | Users can search for parties, sorting them by how closely their political beliefs align with the user's, their distance from the user's location, or both. |
| FR-11 | Users can join political parties that they are interested in. |
| FR-12 | Users can view announcements made by parties that they are members of. |
| FR-13 | Users can comment on forum posts and announcements of parties that they are members of. |
| FR-14 | Users can view resources to check their voter registration status, register to vote, and search for polling locations in upcoming elections. |

## Technology

- Java 21
- Spring Boot 4.1.1
- Spring MVC and Spring Security
- Spring Data JPA and Hibernate Spatial
- PostgreSQL with PostGIS
- FreeMarker
- Maven
- JTS 1.19

### APIs

- Nominatim
- OpenStreetMap
- Rock the Vote APIs

## Project Structure

```text
CSC490_Capstone/
|-- README.md                         Project overview and setup instructions
|-- Documentation/
|   `-- Diagrams/                     Use-case diagram and questionnaire materials
`-- MVC-APP/
    `-- Political-Pioneer/            Spring Boot application
        |-- pom.xml                   Maven dependencies and build configuration
        |-- mvnw, mvnw.cmd            Maven Wrapper scripts
        `-- src/
            `-- main/
                |-- java/com/politicalpioneer/
                |   |-- Admin/        Administrator features
                |   |-- Announcement/ Announcements
                |   |-- Comment/      Forum comments
                |   |-- ForumPost/    Forum posts
                |   |-- Party/        Parties and party alignment
                |   |-- PartyMember/  Party membership
                |   |-- Security/     Authentication and authorization
                |   `-- User/         Accounts and user alignment
                `-- resources/
                    |-- static/       CSS, JavaScript, and images
                    |-- templates/   FreeMarker page templates
                    `-- application*.properties
                                    Application and local database settings
```

## Getting Started

### Prerequisites

- Java 21 or newer
- PostgreSQL database access
- Maven is optional because the project includes the Maven Wrapper

### Clone the Repository

```bash
git clone https://github.com/Sddelcampo/CSC490_Capstone.git
cd CSC490_Capstone/MVC-APP/Political-Pioneer
```

### Configure the Database

Create `src/main/resources/application-local.properties` and provide your own
database credentials:

```properties
spring.datasource.url=jdbc:postgresql://<host>:<port>/<database>
spring.datasource.username=<username>
spring.datasource.password=<password>
```

The local properties file is intentionally ignored by Git. Do not commit database
passwords or other credentials.

The default configuration is:

| Property | Value |
| --- | --- |
| `server.port` | `8081` |
| `spring.jpa.hibernate.ddl-auto` | `update` |
| `spring.jpa.show-sql` | `true` |

The JPA setting `update` creates or updates database tables on startup. It does
not clear existing data.

### Run the Application

Windows:

```powershell
.\mvnw.cmd spring-boot:run "-Dspring-boot.run.profiles=local"
```

macOS or Linux:

```bash
./mvnw spring-boot:run "-Dspring-boot.run.profiles=local"
```

Open <http://localhost:8081>.

## Diagrams

The project documentation includes a use-case diagram, ER diagram, and supporting design
materials in [Documentation/Diagrams](Documentation/Diagrams).

## Contributing

Before submitting a significant change, open an issue to describe the proposed
work. Keep pull requests focused, update relevant documentation, and run the
test suite before requesting review.
