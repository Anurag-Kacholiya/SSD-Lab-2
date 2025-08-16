drop procedure if exists AddSubscriberIfNotExists;

delimiter //

	create procedure AddSubscriberIfNotExists(IN subName VARCHAR(100))
    begin
        declare already int;
        select count(*) into already from Subscribers where SubscriberName = subName;
        
        if already = 0 then
			insert into Subscribers (SubscriberID, SubscriberName, SubscriptionDate)
			select max(SubscriberID)+1, subName, current_date() from Subscribers;
            SELECT CONCAT('Subscriber Inserted: ', subName) AS message;
		else 
			SELECT CONCAT('Subscriber already exists: ', subName) AS message;
		end if;
    end //

delimiter ;