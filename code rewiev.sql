CREATE TABLE bookss(
    book_id INT PRIMARY KEY IDENTITY,
    title NVARCHAR(100) NOT NULL,
    author NVARCHAR(250) NOT NULL,
    genre NVARCHAR(50),
    price DECIMAL(10,2) CHECK(price > 0),
    stock INT CHECK(stock >= 0),
    published_year INT CHECK (published_year BETWEEN 1800 AND 2100),
    added_at DATE
);
INSERT INTO bookss(title, author, genre, price, stock, published_year, added_at)
VALUES
('Abasýyanýk','Sait Faik','roman',255,125,2000,GETDATE()),
('Kayýp Zamanýn Ýzinde','M. Proust','roman',129.90,25,1913,'2025-08-20'),
('Sapiens','Y. N. Harari','tarih',159.00,18,2011,'2025-08-25'),
('Ýnce Memed','Y. Kemal','roman',99.90,12,1955,'2025-08-22'),
('Körlük','J. Saramago','roman',119.00,7,1995,'2025-08-28'),
('Dune','F. Herbert','bilim',149.00,30,1965,'2025-09-01'),
('Hayvan Çiftliði','G. Orwell','roman',79.90,55,1945,'2025-08-23'),
('1984','G. Orwell','roman',99.00,35,1949,'2025-08-24'),
('Nutuk','M. K. Atatürk','tarih',139.00,20,1927,'2025-08-27'),
('Küçük Prens','A. de Saint-Exupéry','çocuk',69.90,80,1943,'2025-08-26'),
('Baþlangýç','D. Brown','roman',109.00,22,2017,'2025-09-02'),
('Atomik Alýþkanlýklar','J. Clear','kiþisel geliþim',129.00,28,2018,'2025-09-03'),
('Zamanýn Kýsa Tarihi','S. Hawking','bilim',119.50,16,1988,'2025-08-29'),
('Þeker Portakalý','J. M. de Vasconcelos','roman',120,45,1968,'2025-08-30'),
('Bir Ýdam Mahkûmunun Son Günü','V. Hugo','roman',74.90,26,1829,'2025-08-31');

--sorgu 1:
 SELECT title,author,price FROM bookss  ORDER BY price  ASC; 
 --sorgu 2:
 SELECT title FROM bookss where	genre='roman' ORDER BY title asc;
 --sorgu 3:
 SELECT * FROM bookss where price BETWEEN 80 and 120;
 --sorgu 4:
 SELECT title,stock FROM bookss where stock< 20;
 --sorgu 5:
 SELECT * FROM bookss where title LIKE '%zaman%';
 --sorgu 6:
 SELECT * FROM bookss where genre IN('ROMAN','BÝLÝM');
 --sorgu 7:
 SELECT * FROM bookss where published_year >=2000 ORDER BY published_year;
 --sorgu 8:
 SELECT *FROM bookss where added_at >=DATEADD(DAY,-10,GETDATE());
 --sorgu 9:
 SELECT  top 5 *FROM bookss  ORDER BY price DESC;
 --sorgu 10:
 SELECT *FROM bookss where stock<30 and stock<60 ORDER BY price asc;