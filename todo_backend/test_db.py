import psycopg2

conn = psycopg2.connect(
    host="localhost",
    database="todo_db",
    user="postgres",
    password="@Jinan607"
)

print("Database Connected Successfully")