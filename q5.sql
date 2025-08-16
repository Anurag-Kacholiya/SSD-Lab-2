drop procedure if exists AllSubscribersWatchHistory;

delimiter //

	create procedure AllSubscribersWatchHistory()
    begin 
        declare done int default false;
		declare sub_id int;
        declare sub_name varchar(100);
        declare no_watch int;
		declare cur cursor for
			select SubscriberID, SubscriberName	from Subscribers;
		declare continue handler for not found set done = 1;

		open cur;
			read_loop: loop
				fetch cur into sub_id, sub_name;
				if done then leave read_loop;
				end if;
                select COUNT(*) into no_watch from WatchHistory where SubscriberID = sub_id;
				if no_watch > 0 then
					call GetWatchHistoryBySubscriber(sub_id);
				else
					select concat("No Watch History of Subscriber : ", sub_name);
				end if;
			end loop;
		close cur;
	end //

delimiter ;