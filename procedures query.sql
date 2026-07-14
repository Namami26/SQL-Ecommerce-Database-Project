
delimiter $$

create procedure getallproducts()
begin
     select* from products;
end $$ 
call getallproducts();  
       
	
DELIMITER $$

CREATE TRIGGER ReduceStock
AFTER INSERT ON OrderDetails
FOR EACH ROW
BEGIN
    UPDATE Products
    SET stock = stock - NEW.quantity
    WHERE product_id = NEW.product_id;
END $$

DELIMITER ;






