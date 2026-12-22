# Blueberries Shop

A Maven Java Servlet/JSP storefront for men's clothing, backed by MySQL.

**Live demo:** [Deployment link to be added](#)

## Features

- Browse products by category and search by product or category name.
- Filter the catalog by category and sort by price or rating.
- Register and sign in to manage a shopping cart.
- Place orders with transactional stock checks and view order status.
- Submit contact messages and review them in the admin area.
- Admin pages for products, categories, orders, users, and contact messages.
- A small JAX-RS ping resource at `/resources/rest`.

**Payment is a demo. No real money is charged, and the app does not collect or store card details.**

## Technology

- Java 17, Maven, Servlet/JSP (`javax.servlet`)
- JAX-RS (`javax.ws.rs`) with Jersey 2.48
- Tomcat 9
- MySQL 8 and MySQL Connector/J
- BCrypt password hashing for customer registration and login
- Docker multi-stage build

## Setup with MySQL and Tomcat

1. Install Java 17, Maven, MySQL 8, and Tomcat 9.
2. Create the schema and sample catalog by running `schema.sql` with your MySQL client. The script creates the `blueberries_store` database but does not create an admin account. Create the admin account separately; admin credentials are not published. Register customer accounts through the app.
   - For an existing database, apply `db/migrations/2026-12-23-create-contact-messages.sql` before deploying this version.
3. Set the database environment variables for the Tomcat process:
   - `DB_URL`: JDBC URL, such as `jdbc:mysql://localhost:3306/blueberries_store`
   - `DB_USER`: a MySQL account with access to `blueberries_store`
   - `DB_PASSWORD`: that account's password
4. Build the WAR with `mvn clean package`.
5. Copy `target/BlueberriesShop-1.0-SNAPSHOT.war` to Tomcat's `webapps` directory and start Tomcat.
6. Open `http://localhost:8080/`. The JAX-RS ping endpoint is `http://localhost:8080/resources/rest` and should return `ping`.

For local development only, `DBConnect` falls back to its localhost database URL, MySQL user `root`, and an empty password when the corresponding environment variable is unset. Set the variables explicitly for deployment.

## Run with Docker

Build the image from the project root:

```sh
docker build -t blueberries-shop .
```

Run it with a MySQL server reachable from the container. Set `DB_URL`, `DB_USER`, and `DB_PASSWORD` in your environment; point `DB_URL` at the database host reachable by Docker (for Docker Desktop, `host.docker.internal` can address a MySQL server on the host):

```sh
docker run --rm -p 8080:8080 \
  -e DB_URL="jdbc:mysql://host.docker.internal:3306/blueberries_store" \
  -e DB_USER="$DB_USER" \
  -e DB_PASSWORD="$DB_PASSWORD" \
  blueberries-shop
```

The container serves the WAR as the Tomcat root application at `http://localhost:8080/`.

## Demo payment

The payment screen only simulates selecting a payment method. It does not connect to a payment provider, charge money, or ask for card numbers, expiry dates, or security codes.
