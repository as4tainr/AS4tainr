**FREE
// Calls through a prototype whose EXTPGM names a variable: a user program
// qualified in upper case, qualified in lower case, unqualified in lower
// case, and this program itself in upper and lower case (the library
// comes as the parameter)
ctl-opt dftactgrp(*no);
dcl-pi *n;
  lib char(10);
  inner char(1) options(*nopass);
end-pi;
dcl-s pname char(21);
dcl-c UP 'ABCDEFGHIJKLMNOPQRSTUVWXYZ';
dcl-c LO 'abcdefghijklmnopqrstuvwxyz';
dcl-pr other extpgm(pname);
  plib char(10) const;
  pin char(1) const options(*nopass);
end-pr;

if %parms() > 1;
  say('INNER RAN');
  return;
endif;
pname = %trim(lib) + '/GN9LC';
callp(e) other(lib);
say('UPPER ' + %char(%status));
pname = %xlate(UP : LO : %trim(lib)) + '/gn9lc';
callp(e) other(lib);
say('LOWERQ ' + %char(%status));
pname = 'gn9lc';
callp(e) other(lib);
say('LOWER ' + %char(%status));
pname = %trim(lib) + '/GN9LCC';
callp(e) other(lib : 'Y');
say('SELF ' + %char(%status));
pname = %xlate(UP : LO : %trim(lib)) + '/gn9lcc';
callp(e) other(lib : 'Y');
say('SELFLOWER ' + %char(%status));
*inlr = *on;

// Write one line to gn1.out in the job's current directory (DSPLY under
// `system` goes to QSYSOPR, a queue PUB400 users share).
dcl-proc say;
  dcl-pi *n;
    text varchar(200) const;
  end-pi;
  dcl-s wbuf varchar(200);
  wbuf = text;
  exec sql call qsys2.ifs_write_utf8(path_name => 'gn1.out', line => :wbuf,
                                     overwrite => 'APPEND', end_of_line => 'LF');
end-proc;
