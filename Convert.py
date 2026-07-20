# -*- coding: utf-8 -*-
"""
Chinook SQLite → MySQL migration
Final version: row-by-row inserts to avoid MySQL lock timeouts.
"""

from sqlalchemy import (
    create_engine, Column, Integer, Float, String, DateTime, ForeignKey
)
from sqlalchemy.ext.declarative import declarative_base
from sqlalchemy.orm import sessionmaker

Base = declarative_base()

# -----------------------------
# Models
# -----------------------------

class Artist(Base):
    __tablename__ = "Artist"
    ArtistId = Column(Integer, primary_key=True)
    Name = Column(String(255), nullable=False)

class Album(Base):
    __tablename__ = "Album"
    AlbumId = Column(Integer, primary_key=True)
    Title = Column(String(255), nullable=False)
    ArtistId = Column(Integer, ForeignKey("Artist.ArtistId"))

class Genre(Base):
    __tablename__ = "Genre"
    GenreId = Column(Integer, primary_key=True)
    Name = Column(String(255), nullable=False)

class MediaType(Base):
    __tablename__ = "MediaType"
    MediaTypeId = Column(Integer, primary_key=True)
    Name = Column(String(255), nullable=False)

class Employee(Base):
    __tablename__ = "Employee"
    EmployeeId = Column(Integer, primary_key=True)
    LastName = Column(String(255), nullable=False)
    FirstName = Column(String(255), nullable=False)
    Title = Column(String(255))
    ReportsTo = Column(Integer, ForeignKey("Employee.EmployeeId"))
    BirthDate = Column(DateTime)
    HireDate = Column(DateTime)
    Address = Column(String(255))
    City = Column(String(255), nullable=False)
    State = Column(String(255))
    Country = Column(String(255), nullable=False)
    PostalCode = Column(String(255))
    Phone = Column(String(60))
    Fax = Column(String(25))
    Email = Column(String(255), nullable=False)

class Customer(Base):
    __tablename__ = "Customer"
    CustomerId = Column(Integer, primary_key=True)
    FirstName = Column(String(255), nullable=False)
    LastName = Column(String(255), nullable=False)
    Company = Column(String(255))
    Address = Column(String(255))
    City = Column(String(255), nullable=False)
    State = Column(String(255))
    Country = Column(String(255), nullable=False)
    PostalCode = Column(String(255))
    Phone = Column(String(60))
    Email = Column(String(255), nullable=False)
    SupportRepId = Column(Integer, ForeignKey("Employee.EmployeeId"))

class Invoice(Base):
    __tablename__ = "Invoice"
    InvoiceId = Column(Integer, primary_key=True)
    CustomerId = Column(Integer, ForeignKey("Customer.CustomerId"))
    InvoiceDate = Column(DateTime)
    BillingAddress = Column(String(255), nullable=False)
    BillingCity = Column(String(255), nullable=False)
    BillingState = Column(String(255))
    BillingCountry = Column(String(255), nullable=False)
    BillingPostalCode = Column(String(255))
    Total = Column(Float)

class Track(Base):
    __tablename__ = "Track"
    TrackId = Column(Integer, primary_key=True)
    Name = Column(String(255), nullable=False)
    AlbumId = Column(Integer, ForeignKey("Album.AlbumId"))
    MediaTypeId = Column(Integer, ForeignKey("MediaType.MediaTypeId"))
    GenreId = Column(Integer, ForeignKey("Genre.GenreId"))
    Composer = Column(String(255))
    Milliseconds = Column(Integer, nullable=False)
    Bytes = Column(Integer, nullable=False)
    UnitPrice = Column(Float, nullable=False)

class InvoiceLine(Base):
    __tablename__ = "InvoiceLine"
    InvoiceLineId = Column(Integer, primary_key=True)
    InvoiceId = Column(Integer, ForeignKey("Invoice.InvoiceId"))
    TrackId = Column(Integer, ForeignKey("Track.TrackId"))
    UnitPrice = Column(Float, nullable=False)
    Quantity = Column(Integer, nullable=False)

class Playlist(Base):
    __tablename__ = "Playlist"
    PlaylistId = Column(Integer, primary_key=True)
    Name = Column(String(255), nullable=False)

class PlaylistTrack(Base):
    __tablename__ = "PlaylistTrack"
    PlaylistId = Column(Integer, ForeignKey("Playlist.PlaylistId"), primary_key=True)
    TrackId = Column(Integer, ForeignKey("Track.TrackId"), primary_key=True)

# -----------------------------
# Engines
# -----------------------------

sqlite_engine = create_engine("sqlite:///Chinook_Sqlite.sqlite")
mysql_engine = create_engine("mysql+pymysql://root:S!yHunt3r24@localhost:3306/chinnook")

SQLiteSession = sessionmaker(bind=sqlite_engine)
sqlite_session = SQLiteSession()

MySQLSession = sessionmaker(bind=mysql_engine)
mysql_session = MySQLSession()

Base.metadata.create_all(mysql_engine)

# -----------------------------
# Migration order
# -----------------------------

migration_order = [
    Artist,
    Album,
    Genre,
    MediaType,
    Employee,
    Customer,
    Invoice,
    Track,
    InvoiceLine,
    Playlist,
    PlaylistTrack
]

# -----------------------------
# Row-by-row migration (no locks)
# -----------------------------

for table in migration_order:
    rows = sqlite_session.query(table).all()

    for row in rows:
        data = {col.name: getattr(row, col.name) for col in table.__table__.columns}
        new_obj = table(**data)

        with mysql_session.no_autoflush:
            mysql_session.add(new_obj)

        mysql_session.commit()  # commit per row → no locks

sqlite_session.close()
mysql_session.close()
