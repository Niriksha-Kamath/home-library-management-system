import mysql.connector

def get_connection():
    return mysql.connector.connect(
        host="localhost",
        user="library_user",
        password="Library@123",
        database="home_library"
    )
