--membuat DataBase baru--

CREATE DATABASE TokoRetailDB;
GO 
 
 --Gunakan DB tokoretail--
USE TokoRetailDB;
GO
 
--1. Membuat tabel kategori--
CREATE TABLE KategoriProduk(
KategoriID INT IDENTITY(1,1) PRIMARY KEY,
NamaKategori VARCHAR(100) NOT NULL UNIQUE
);
GO
DROP TABLE Produk;
--2. MEMBUAT TABLE PRODUK--
CREATE TABLE Produk(
ProdukID INT IDENTITY(1001,1) PRIMARY KEY,
SKU VARCHAR(20) NOT NULL UNIQUE,
NamaProduk VARCHAR(150) NOT NULL,
Harga DECIMAL(10,2) NOT NULL,
Stok INT NOT NULL,
KategoriID INT NULL, 

--cara menulis constraint
--constraint nama_consctraint jenis_constraint (nama kolom yang akan ditambhkan constraint )
CONSTRAINT CHK_HargaPositif CHECK (Harga >= 0),
CONSTRAINT CHK_StokPositif CHECK (Stok >= 0),
CONSTRAINT FK_Produk_Kategori 
    FOREIGN KEY (KategoriID)
    REFERENCES KategoriProduk (KategoriID)
);
GO
 
 --3. membuat table pelanggan--
 CREATE TABLE Pelanggan (
 PelangganID INT IDENTITY(1,1) PRIMARY KEY,
 NamaDepan VARCHAR (50) NOT NULL,
 NamaBelakang VARCHAR(50) NULL,
 Email VARCHAR(100) NOT NULL UNIQUE,
 NoTelepon VARCHAR(20) NULL,
 TanggalDaftar DATE DEFAULT GETDATE()
 );
 GO

 --MEMBUAT TABLE PESANAN HEADER--
 CREATE TABLE PesananHeader ( 
    PesananID INT IDENTITY(50001, 1) PRIMARY KEY, 
    PelangganID INT NOT NULL, 
    TanggalPesanan DATETIME2 DEFAULT GETDATE(), 
    StatusPesanan VARCHAR(20) NOT NULL, 
     
    CONSTRAINT CHK_StatusPesanan CHECK (StatusPesanan IN ('Baru', 'Proses', 
'Selesai', 'Batal')), 
    CONSTRAINT FK_Pesanan_Pelanggan  
        FOREIGN KEY (PelangganID)  
        REFERENCES Pelanggan(PelangganID) 
        -- ON DELETE NO ACTION (Default) 
); 
GO

--5. BUAT TABLE PESANAN DETAIL--
CREATE TABLE PesananDetail ( 
    PesananDetailID INT IDENTITY(1,1) PRIMARY KEY, 
    PesananID INT NOT NULL, 
    ProdukID INT NOT NULL, 
    Jumlah INT NOT NULL, 
    HargaSatuan DECIMAL(10,2) NOT NULL,

    CONSTRAINT CHK_JumlahPositif CHECK (Jumlah > 0),
    CONSTRAINT FK_Detail_Header
      FOREIGN KEY (PesananID)
      REFERENCES PesananHeader(PesananID)
      ON DELETE CASCADE,

    CONSTRAINT FK_Detail_Produk
      FOREIGN KEY (ProdukID)
      REFERENCES Produk (ProdukID)
    );
    GO

    --MENAMBAH DATA KE TABLE PELANGGAN--
    INSERT INTO Pelanggan  (NamaDepan, NamaBelakang, Email, NoTelepon)
    VALUES 
    ('Budi', 'Santoso','budi.santoso@gmail.com','0812345678'),
    ('Try','Noer Arreva', 'reva121427@gmail.com', NULL);

    --verifikasi data--
   PRINT 'Data Pelanggan:'; 
    SELECT * 
    FROM Pelanggan; 

    INSERT INTO KategoriProduk (NamaKategori)
    VALUES
    ('Elektronik'), 
    ('Pakaian'), 
    ('Buku'); 

     PRINT 'Data Kategori:'; 
    SELECT * 
    FROM KategoriProduk;

    --menambahkan data ke table produk--
    INSERT INTO Produk(SKU,NamaProduk, Harga, Stok, KategoriID)
    VALUES 
    ('ELEC-001', 'Laptop Pro 14 inch', 15000000.00, 50, 1),
    ('PAK-001', 'Kaos Polos Putih', 75000.00, 200, 2);

    PRINT 'Data Produk:'; 
SELECT *
FROM Produk ;
            
INSERT INTO Pelanggan (NamaDepan,Email)
VALUES ('Budiii', 'budi.santoso@gmail.com');