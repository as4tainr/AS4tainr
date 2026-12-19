**FREE
// CREATE PROCEDURE with a compound body that declares variables and
// holds WHILE, a CASE statement, a labeled LOOP with LEAVE, REPEAT, a
// nested BEGIN ... END with its own DECLARE, IF and a CASE expression;
// then the procedure called. Unqualified names go to the library given
// by DFTRDBCOL. The numbers are turned into text with VARCHAR.
// Captured on PUB400 (tools/golden/sql-compound-body.txt ncv_run).
ctl-opt dftactgrp(*no);
dcl-s a int(10);
dcl-s b varchar(40);
exec sql set option commit = *none;
exec sql create or replace procedure GNCMPV (in a int, out b varchar(40))
  language sql
  begin
    declare i int default 0;
    declare s varchar(40) default '';
    while i < a do
      set i = i + 1;
      case mod(i, 2)
        when 0 then set s = s concat 'e';
        else set s = s concat 'o';
      end case;
    end while;
    l1: loop
      set i = i - 1;
      if i <= 1 then leave l1; end if;
    end loop;
    repeat
      set i = i + 10;
      until i > 20
    end repeat;
    begin
      declare t int default 0;
      if a > 2 then set t = 1; end if;
      set s = s concat varchar(t) concat '-' concat varchar(i);
    end;
    set b = case when a > 0 then s else 'none' end;
  end;
say('CREATE ' + %char(sqlcode));
a = 3;
exec sql call GNCMPV(:a, :b);
say('CALL ' + %char(sqlcode) + ' ' + b);
a = 0;
exec sql call GNCMPV(:a, :b);
say('CALL ' + %char(sqlcode) + ' ' + b);
exec sql drop procedure GNCMPV;
*inlr = *on;


dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;
