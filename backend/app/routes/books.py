from fastapi import APIRouter
from app.database import get_connection
from app.models import Book

router = APIRouter()

# ---------------- GET ALL BOOKS ----------------
@router.get("/books")
def get_books():
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT * FROM books")
    books = cursor.fetchall()

    cursor.close()
    conn.close()

    return books


# ---------------- ADD BOOK ----------------
@router.post("/books")
def add_book(book: Book):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("""
        INSERT INTO books (title, author, genre, published_year)
        VALUES (%s, %s, %s, %s)
    """, (book.title, book.author, book.genre, book.published_year))

    conn.commit()
    cursor.close()
    conn.close()

    return {"message": "Book added"}


# ---------------- DELETE BOOK ----------------
@router.delete("/books/{book_id}")
def delete_book(book_id: int):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("DELETE FROM books WHERE id=%s", (book_id,))

    conn.commit()
    cursor.close()
    conn.close()

    return {"message": "Book deleted"}


# ---------------- UPDATE BOOK ----------------
@router.put("/books/{book_id}")
def update_book(book_id: int, book: Book):
    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute("""
        UPDATE books
        SET title=%s, author=%s, genre=%s, published_year=%s
        WHERE id=%s
    """, (book.title, book.author, book.genre, book.published_year, book_id))

    conn.commit()
    cursor.close()
    conn.close()

    return {"message": "Book updated"}


# ---------------- SEARCH BOOKS ----------------
@router.get("/books/search")
def search_books(title: str):
    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("""
        SELECT * FROM books
        WHERE title LIKE %s
    """, (f"%{title}%",))

    books = cursor.fetchall()

    cursor.close()
    conn.close()

    return books

#------borrow book---
@router.put("/books/{book_id}/borrow")
def borrow_book(book_id: int):

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute(
        """
        UPDATE books
        SET status='Borrowed'
        WHERE id=%s
        """,
        (book_id,)
    )

    conn.commit()

    cursor.close()
    conn.close()

    return {"message": "Book borrowed"}

#--------return book -------
@router.put("/books/{book_id}/return")
def return_book(book_id: int):

    conn = get_connection()
    cursor = conn.cursor()

    cursor.execute(
        """
        UPDATE books
        SET status='Available'
        WHERE id=%s
        """,
        (book_id,)
    )

    conn.commit()

    cursor.close()
    conn.close()

    return {"message": "Book returned"}

#---------statistics---
@router.get("/statistics")
def get_statistics():

    conn = get_connection()
    cursor = conn.cursor(dictionary=True)

    cursor.execute("SELECT COUNT(*) as total FROM books")
    total = cursor.fetchone()["total"]

    cursor.execute(
        "SELECT COUNT(*) as available FROM books WHERE status='Available'"
    )
    available = cursor.fetchone()["available"]

    cursor.execute(
        "SELECT COUNT(*) as borrowed FROM books WHERE status='Borrowed'"
    )
    borrowed = cursor.fetchone()["borrowed"]

    cursor.close()
    conn.close()

    return {
        "total_books": total,
        "available_books": available,
        "borrowed_books": borrowed
    }
