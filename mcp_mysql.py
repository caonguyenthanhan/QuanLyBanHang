from mcp.server.fastmcp import FastMCP
import mysql.connector
import os
import json

# Initialize FastMCP server
mcp = FastMCP("MySQL Server")

# Get connection details from environment variables
DB_HOST = os.getenv("MYSQL_HOST", "localhost")
DB_USER = os.getenv("MYSQL_USER", "root")
DB_PASSWORD = os.getenv("MYSQL_PASSWORD", "")
DB_PORT = int(os.getenv("MYSQL_PORT", "3306"))
DB_NAME = os.getenv("MYSQL_DATABASE", "")

def get_connection():
    return mysql.connector.connect(
        host=DB_HOST,
        user=DB_USER,
        password=DB_PASSWORD,
        port=DB_PORT,
        database=DB_NAME
    )

@mcp.tool()
def read_query(query: str) -> str:
    """Run a read-only SQL query (SELECT). Returns JSON string."""
    try:
        conn = get_connection()
        cursor = conn.cursor(dictionary=True)
        cursor.execute(query)
        result = cursor.fetchall()
        cursor.close()
        conn.close()
        # Convert date objects to string to ensure json serialization
        return json.dumps(result, default=str, indent=2)
    except Exception as e:
        return f"Error: {str(e)}"

@mcp.tool()
def write_query(query: str) -> str:
    """Run a write SQL query (INSERT, UPDATE, DELETE). Returns status message."""
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute(query)
        conn.commit()
        affected = cursor.rowcount
        cursor.close()
        conn.close()
        return f"Success. Rows affected: {affected}"
    except Exception as e:
        return f"Error: {str(e)}"

@mcp.tool()
def list_tables() -> str:
    """List all tables in the database"""
    try:
        conn = get_connection()
        cursor = conn.cursor()
        cursor.execute("SHOW TABLES")
        tables = [row[0] for row in cursor.fetchall()]
        cursor.close()
        conn.close()
        return ", ".join(tables)
    except Exception as e:
        return f"Error: {str(e)}"

if __name__ == "__main__":
    mcp.run()
