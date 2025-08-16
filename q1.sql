use lab2;
drop procedure if exists ListAllSubscribers;
delimiter //
	create procedure ListAllSubscribers()
	begin
	  declare done int default false;
	  declare sub_name varchar(100);
	  declare cur cursor for
		select SubscriberName from Subscribers;
	  declare continue handler for not found set done = 1;

	  create temporary table if not exists temp(
		S_Name varchar(100)
	  );
	  truncate table temp;

	  open cur;
		  read_loop: loop
			fetch cur into sub_name;
			if done then leave read_loop; 
            end if;
			insert into temp (S_Name) values (sub_name);
		  end loop;
	  close cur;

	  select S_Name from temp;

	  drop temporary table if exists temp;
	end //
delimiter ;

