# NewsApp – React News Application

**Developed By:** Roshan Khopade  
**Project Name:** NewsApp  
**Version:** 1.0.0  
**Environment:** Development  
**Framework:** React.js

## Project Overview

NewsApp is a React-based web application designed to display the latest news from different categories. It provides a user-friendly interface for browsing news articles with infinite scrolling and responsive navigation.

## Technology Stack

- React.js – Frontend development
- JavaScript – Application logic
- CSS3 – Styling and responsive design
- React Router DOM – Application routing
- Bootstrap – UI components and layout
- Nginx – Production web server
- Docker – Containerization
- Git & GitHub – Version control

## Application Features

- Browse news articles.
- Navigate between different news categories.
- Infinite scrolling for loading additional articles.
- Responsive user interface.
- Loading progress indicator.
- Component-based architecture.
- Production deployment using Docker and Nginx.

## Prerequisites

Make sure you have the following installed:

- Node.js
- npm
- Git
- Docker (for containerized deployment)

## Installation and Setup

Clone the repository:

```bash
git clone <your-github-repository-url>
```

Navigate to the project directory:

```bash
cd newsapp
```

Install dependencies:

```bash
npm install
```

Start the development server:

```bash
npm start
```

Open http://localhost:3000 in your browser.

## Available Scripts

### `npm start`
Runs the application in development mode.

### `npm test`
Launches the test runner.

### `npm run build`
Creates an optimized production build inside the `build` directory.

### `npm run eject`
Ejects Create React App configuration. This operation is irreversible.

## Docker Deployment

Build the Docker image:

```bash
docker build -t newsapp:v1 .
```

Run the Docker container:

```bash
docker run -d -p 8080:80 --name newsapp newsapp:v1
```

Access the application:

http://localhost:8080

## Version Control

This project uses Git for source code management.

- `master` – Main application branch.
- `ps_devops` – Development branch.
- `cross_pda_dev` – Additional development branch.

Changes are managed through commits, merges, pull requests, and branch management.

## Project Maintenance

- Regular dependency updates.
- Application performance monitoring.
- Docker image version management.
- Bug fixes and feature enhancements.
- Continuous integration and deployment.

## Author

**Roshan Khopade**

DevOps Engineer | React.js | Docker | Kubernetes | Git & GitHub

---

**Project:** NewsApp  
**Version:** 1.0.0  
**Status:** Development