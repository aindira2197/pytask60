CREATE TABLE Files (
    FileID INT PRIMARY KEY,
    FileName VARCHAR(255),
    FileType VARCHAR(50),
    FileSize INT,
    UploadDate DATE,
    UserID INT,
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE Users (
    UserID INT PRIMARY KEY,
    Username VARCHAR(50),
    Password VARCHAR(255),
    Email VARCHAR(100)
);

CREATE TABLE FileDownloads (
    DownloadID INT PRIMARY KEY,
    FileID INT,
    UserID INT,
    DownloadDate DATE,
    FOREIGN KEY (FileID) REFERENCES Files(FileID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

CREATE TABLE FileUploads (
    UploadID INT PRIMARY KEY,
    FileID INT,
    UserID INT,
    UploadDate DATE,
    FOREIGN KEY (FileID) REFERENCES Files(FileID),
    FOREIGN KEY (UserID) REFERENCES Users(UserID)
);

INSERT INTO Users (UserID, Username, Password, Email) 
VALUES (1, 'admin', 'password', 'admin@example.com');

INSERT INTO Files (FileID, FileName, FileType, FileSize, UploadDate, UserID) 
VALUES (1, 'example.txt', 'text/plain', 1024, '2022-01-01', 1);

INSERT INTO FileUploads (UploadID, FileID, UserID, UploadDate) 
VALUES (1, 1, 1, '2022-01-01');

INSERT INTO FileDownloads (DownloadID, FileID, UserID, DownloadDate) 
VALUES (1, 1, 1, '2022-01-02');

SELECT * FROM Files WHERE FileType = 'text/plain';

SELECT * FROM FileDownloads WHERE UserID = 1;

SELECT * FROM FileUploads WHERE FileID = 1;

SELECT f.FileName, f.FileType, f.FileSize, u.Username 
FROM Files f 
JOIN Users u ON f.UserID = u.UserID;

SELECT f.FileName, f.FileType, f.FileSize, u.Username, fd.DownloadDate 
FROM Files f 
JOIN FileDownloads fd ON f.FileID = fd.FileID 
JOIN Users u ON fd.UserID = u.UserID;

SELECT f.FileName, f.FileType, f.FileSize, u.Username, fu.UploadDate 
FROM Files f 
JOIN FileUploads fu ON f.FileID = fu.FileID 
JOIN Users u ON fu.UserID = u.UserID;

SELECT COUNT(*) 
FROM Files 
WHERE FileType = 'text/plain';

SELECT AVG(FileSize) 
FROM Files 
WHERE FileType = 'text/plain';

SELECT MAX(DownloadDate) 
FROM FileDownloads 
WHERE UserID = 1;

SELECT MIN(UploadDate) 
FROM FileUploads 
WHERE FileID = 1;

TRUNCATE TABLE FileDownloads;

TRUNCATE TABLE FileUploads;