--New table was created in this connection url - jdbc:oracle:thin:@localhost:1521:XE for demontrating JavaFX application project (BooksFromLibrary)
CREATE TABLE Books(book_id int PRIMARY KEY,title VARCHAR(255), author VARCHAR(255), available NUMBER(1));
INSERT INTO Books(book_id, title, author, available) VALUES(5,'History Revised','Akash','N');
select * from Books;
commit;
--UPDATE Books SET available='1' WHERE book_id=2;
ALTER TABLE Books ADD (available_new boolean);
DESC Books;
CREATE SEQUENCE book_seq
START WITH 6
INCREMENT BY 1;
CREATE OR REPLACE TRIGGER books_auto_inc
BEFORE INSERT ON Books
FOR EACH ROW
BEGIN
    IF :new.book_id IS NULL THEN
        SELECT book_seq.NEXTVAL INTO :new.book_id FROM dual;
    END IF;
END;
