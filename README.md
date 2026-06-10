# Home Library Management System

A full-stack Library Management System built using Flutter, FastAPI, and MySQL. This application allows users to manage books in a home library, search for books, borrow and return books, and view library statistics.

## Features

### Book Management

* Add new books
* View all books
* Delete books
* Search books by title

### Borrowing System

* Borrow available books
* Return borrowed books
* Track book availability status

### Statistics Dashboard

* Total number of books
* Available books count
* Borrowed books count

## Tech Stack

### Frontend

* Flutter
* Dart

### Backend

* FastAPI
* Python

### Database

* MySQL

## Installation

### Clone Repository

git clone https://github.com/your-username/home-library-management-system.git

cd home-library-management-system

## Backend Setup

Navigate to backend directory:

cd backend

Create virtual environment:

python3 -m venv venv

Activate virtual environment:

Linux/Mac:

source venv/bin/activate

Install dependencies:

pip install -r requirements.txt

Run FastAPI server:

uvicorn app.main:app --reload

Backend will run at:

http://127.0.0.1:8000

Swagger Documentation:

http://127.0.0.1:8000/docs

## Frontend Setup

Navigate to frontend directory:

cd frontend

Install packages:

flutter pub get

Run application:

flutter run

## API Endpoints

### Books

GET /books

POST /books

DELETE /books/{id}

GET /books/search?title=bookname

PUT /books/{id}/borrow

PUT /books/{id}/return

### Statistics

GET /statistics

## Future Enhancements

* User authentication
* Borrower management
* Borrow history tracking
* Due date reminders
* Fine calculation system
* Book categories and filtering
* Cloud deployment

## Author

Niriksha Kamath

Bachelor of Engineering (Computer and Communication Engineering)

Passionate about Software Development, Data Engineering, Cloud Technologies, and Full Stack Development.

## License

This project is created for learning and portfolio purposes.
