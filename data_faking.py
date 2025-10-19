import random
import mysql.connector
from faker import Faker

def generate_owners(fake: Faker) -> tuple:
    name = fake.name()
    is_good_person = random.choice(["Good", "Bad"])
    return (name, is_good_person)

def generate_vets(fake: Faker) -> tuple:
    name = fake.name()
    doctor_type = random.choice(["surgery","dentistry","dermatology","oncology","cardiology",
                                 "neurology","radiology","ophthalmology","orthopedics","nutrition"])
    return (name, doctor_type)

def generate_pets(fake: Faker) -> tuple:
    name = fake.name()
    owner_id = random.randint(1, 1000000)
    vet_id = random.randint(1, 1000000)
    animal = random.choice(["dog", "cat", "hampter", "parrot", "umamusume"])
    species = random.choice(["britain", "german", "white", "black", "ginger"])
    return (name, owner_id, vet_id, animal, species)

def insert_rows(
    host: str,
    user: str,
    password: str,
    database: str,
    total_rows: int = 1_000_000,
    batch_size: int = 10_000
) -> None:

    connection = mysql.connector.connect(
        host='127.0.0.1',
        user='root',
        password='MySQL_Student123',
        database='PAWBASE'
    )
    cursor = connection.cursor()

    fake = Faker()

    insert_query_owners = """
        INSERT INTO owners
        (name, is_good_person)
        VALUES (%s, %s)
    """
    insert_query_vets = """
        INSERT INTO vets
        (name, doctor_type)
        VALUES (%s, %s)
    """
    insert_query_pets = """
        INSERT INTO pets
        (name, owner_id, vet_id, animal, species)
        VALUES (%s, %s, %s, %s, %s)
    """

    for i in range(0, total_rows, batch_size):
        batch_owner = [generate_owners(fake) for _ in range(batch_size)]
        cursor.executemany(insert_query_owners, batch_owner)
        connection.commit()
        print(f"Inserted {min(i + batch_size, total_rows)} / {total_rows} rows")

        batch_vet = [generate_vets(fake) for _ in range(batch_size)]
        cursor.executemany(insert_query_vets, batch_vet)
        connection.commit()
        print(f"Inserted {min(i + batch_size, total_rows)} / {total_rows} rows")

    for i in range(0, total_rows, batch_size):
        batch_pets = [generate_pets(fake) for _ in range(batch_size)]
        cursor.executemany(insert_query_pets, batch_pets)
        connection.commit()
        print(f"Inserted {min(i + batch_size, total_rows)} / {total_rows} rows")

    cursor.close()
    connection.close()
    print("✅ Data insertion complete!")

if __name__ == "__main__":
    insert_rows(
        host="localhost",
        user="root",
        password="MySQL_Student123",
        database="PAWBASE",
        total_rows = 1_000_000,  # Change here if needed
        batch_size = 100_000
    )
