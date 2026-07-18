import pandas as pd
import sqlite3
from pathlib import Path
from sqlalchemy import create_engine, text

# Gerenciamento de caminhos
pasta_atual = Path(__file__).parent.absolute()
pasta_raiz = pasta_atual.parent.parent
pasta_database = pasta_raiz/"database"
pasta_data_raw = pasta_raiz/"data/raw"
pasta_data_processed = pasta_raiz/"data/processed"

# Leitura dos dados
clientes = pd.read_csv(pasta_data_raw/"olist_customers_dataset.csv")

pedidos_itens = pd.read_csv(pasta_data_raw/"olist_order_items_dataset.csv",
                            parse_dates=['shipping_limit_date'])

produtos = pd.read_csv(pasta_data_raw/"olist_products_dataset.csv")

pedidos = pd.read_csv(pasta_data_processed/"pedidos.csv",
                                  parse_dates=['order_purchase_timestamp','order_approved_at','order_delivered_carrier_date','order_delivered_customer_date','order_estimated_delivery_date'])

vendedores = pd.read_csv(pasta_data_raw/'olist_sellers_dataset.csv')

geolocalizacao = pd.read_csv(pasta_data_raw/'olist_geolocation_dataset.csv')

pedidos_itens = pedidos_itens[pedidos_itens['order_id'].isin(pedidos['order_id'])]

db = 'database.db'
caminho_db = pasta_database / db

connection = sqlite3.connect(f'{pasta_database}/{db}')
cursor = connection.cursor()

cursor.execute("PRAGMA foreign_keys = ON;")

# Gera tabela de clientes 
cursor.execute("""
CREATE TABLE IF NOT EXISTS clientes (
    customer_id TEXT PRIMARY KEY,
    customer_unique_id TEXT,
    customer_zip_code_prefix INTEGER,
    customer_city TEXT,
    customer_state TEXT
);
""")

# Gera tabela de produtos
cursor.execute("""
CREATE TABLE IF NOT EXISTS produtos (
    product_id TEXT PRIMARY KEY,
    product_category_name TEXT,
    product_name_lenght INTEGER,       
    product_description_lenght INTEGER, 
    product_photos_qty INTEGER, 
    product_weight_g INTEGER, 
    product_length_cm INTEGER,          
    product_height_cm INTEGER, 
    product_width_cm INTEGER
);
""")

# Gera tabela de vendedores
cursor.execute("""
CREATE TABLE IF NOT EXISTS vendedores (
    seller_id TEXT PRIMARY KEY,
    seller_zip_code_prefix INTEGER,
    seller_city TEXT,
    seller_state TEXT
);
""")

# Gera tabela de geolocalizacao
cursor.execute("""
CREATE TABLE IF NOT EXISTS geolocalizacao (
    geolocation_zip_code_prefix INTEGER,
    geolocation_lat REAL,
    geolocation_lng REAL,
    geolocation_city TEXT,
    geolocation_state TEXT
);
""")


# Gera tabela de pedidos
cursor.execute("""
CREATE TABLE IF NOT EXISTS pedidos (
    order_id TEXT PRIMARY KEY,
    customer_id TEXT,
    order_status TEXT,
    order_purchase_timestamp DATETIME,
    order_approved_at DATETIME,
    order_delivered_carrier_date DATETIME,
    order_delivered_customer_date DATETIME,
    order_estimated_delivery_date DATETIME,
    FOREIGN KEY (customer_id) REFERENCES clientes(customer_id)
);
""")

# Gera tabela de pedidos_itens
cursor.execute("""
CREATE TABLE IF NOT EXISTS pedidos_itens (
    order_id TEXT,
    order_item_id INTEGER, 
    product_id TEXT,
    seller_id TEXT,
    shipping_limit_date DATETIME,
    price REAL,
    freight_value REAL,
    PRIMARY KEY (order_id, order_item_id), 
    FOREIGN KEY (order_id) REFERENCES pedidos(order_id),
    FOREIGN KEY (product_id) REFERENCES produtos(product_id)
    FOREIGN KEY (seller_id) REFERENCES vendedores(seller_id)
);
""")





connection.commit()
connection.close()
print("Banco de dados e tabelas criados")

engine = create_engine(f'sqlite:///{caminho_db}')

with engine.connect() as con:
    con.execute(text("PRAGMA foreign_keys = ON;"))

clientes.to_sql(
    name='clientes', 
    con=engine, 
    if_exists='append', 
    index=False
)

vendedores.to_sql(
    name='vendedores', 
    con=engine, 
    if_exists='append', 
    index=False
)

geolocalizacao.to_sql(
    name='geolocalizacao', 
    con=engine, 
    if_exists='append', 
    index=False
)

produtos.to_sql(
    name='produtos', 
    con=engine, 
    if_exists='append', 
    index=False
)

pedidos.to_sql(
    name='pedidos', 
    con=engine, 
    if_exists='append', 
    index=False
)

pedidos_itens.to_sql(
    name='pedidos_itens', 
    con=engine, 
    if_exists='append', 
    index=False
)



print("Dados inseridos com sucesso")
