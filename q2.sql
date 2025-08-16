drop procedure if exists GetWatchHistoryBySubscriber;

delimiter //
	create procedure GetWatchHistoryBySubscriber(IN sub_id INT)
    begin
        select 
			sub.SubscriberName as subscriber_name,
            sh.Title as show_name,
            wh.WatchTime as watch_time
            from Subscribers sub, WatchHistory wh join Shows sh on sh.ShowID = wh.ShowID
            where wh.SubscriberID = sub_id and sub.SubscriberId = sub_id;
        
	end //
delimiter ;