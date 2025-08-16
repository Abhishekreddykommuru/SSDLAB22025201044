
USE StreamingDB;


DELIMITER $$

CREATE PROCEDURE AddSubscriberIfNotExists(IN subName VARCHAR(100))
BEGIN
    DECLARE sub_count INT;
    DECLARE new_id INT;

    -- Check if subscriber already exists
    SELECT COUNT(*) INTO sub_count 
    FROM Subscribers 
    WHERE SubscriberName = subName;

    IF sub_count = 0 THEN
        -- Get next available ID
        SELECT IFNULL(MAX(SubscriberID), 0) + 1 INTO new_id 
        FROM Subscribers;

        -- Insert new subscriber
        INSERT INTO Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
        VALUES (new_id, subName, CURDATE());

        SELECT CONCAT(subName, ' added successfully with ID ', new_id) AS Message;
    ELSE
        SELECT CONCAT(subName, ' already exists!') AS Message;
    END IF;
END$$

DELIMITER ;

CALL AddSubscriberIfNotExists('John Doe');
CALL AddSubscriberIfNotExists('John Doe');