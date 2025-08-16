drop procedure if exists SendWatchTimeReport;

delimiter //
	create procedure SendWatchTimeReport()
	begin
		declare done int default false;
		declare sub_id int;
		declare cur cursor for
			select sub.SubscriberID from Subscribers sub where exists (select * from WatchHistory wh where wh.SubscriberID = sub.SubscriberID);
		declare continue handler for not found set done = 1;

		open cur;
			read_loop: loop
				fetch cur into sub_id;
				if done then leave read_loop;
				end if;
				call GetWatchHistoryBySubscriber(sub_id);
			end loop;
		close cur;
	END //
delimiter ;