import os
import pymysql
import certifi
from flask import Flask, jsonify
from flask_cors import CORS

app = Flask(__name__)
# Public read-only product catalogue; no customer/order information is exposed.
CORS(app, resources={r'/api/*': {'origins': '*'}})

@app.get('/')
def index():
    return jsonify(service='Clothing Store API', products='/api/products')

@app.get('/api/products')
def products():
    conn = None
    try:
        conn = pymysql.connect(host=os.environ['DB_HOST'], port=int(os.environ.get('DB_PORT','4000')),
            user=os.environ['DB_USER'], password=os.environ['DB_PASSWORD'],
            database='clothing_store', charset='utf8mb4', ssl_ca=certifi.where(),
            ssl_verify_cert=True, ssl_verify_identity=True, connect_timeout=15, read_timeout=30,
            cursorclass=pymysql.cursors.DictCursor)
        with conn.cursor() as cur:
            cur.execute("""SELECT p.product_id,p.product_name,c.category_name,b.brand_name,
                p.color,p.size,p.price,p.stock_qty,p.listed_date,p.image_url
                FROM clothing p JOIN categories c ON p.category_id=c.category_id
                JOIN brands b ON p.brand_id=b.brand_id ORDER BY p.product_id""")
            data = cur.fetchall()
        for row in data:
            row['price'] = float(row['price'])
            row['listed_date'] = row['listed_date'].isoformat()
        return jsonify(data)
    except Exception:
        app.logger.exception('Database request failed')
        return jsonify(error='Database unavailable. Check server configuration.'), 503
    finally:
        if conn is not None:
            conn.close()

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=int(os.environ.get('PORT','5000')))
