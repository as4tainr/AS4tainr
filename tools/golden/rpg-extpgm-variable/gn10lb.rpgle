**FREE
// Calls through a prototype whose EXTPGM names a variable holding a
// special library value or a quoted name: *LIBL in upper and lower case,
// a quoted name in upper and lower case, with and without a library (the
// library comes as the parameter and is added to the library list first)
ctl-opt dftactgrp(*no);
dcl-pi *n;
  lib char(10);
end-pi;
dcl-s pname char(21);
dcl-s cmd varchar(80);
dcl-pr other extpgm(pname);
  plib char(10) const;
end-pr;

cmd = 'ADDLIBLE LIB(' + %trim(lib) + ')';
exec sql call qsys2.qcmdexc(:cmd);
say('ADDLIBLE ' + %char(sqlcode));
pname = 'GN9LC';
callp(e) other(lib);
say('PLAIN ' + %char(%status));
pname = '*LIBL/GN9LC';
callp(e) other(lib);
say('LIBLUP ' + %char(%status));
pname = '*libl/GN9LC';
callp(e) other(lib);
say('LIBLLOW ' + %char(%status));
pname = '*Libl/GN9LC';
callp(e) other(lib);
say('LIBLMIX ' + %char(%status));
pname = '*LIBL/gn9lc';
callp(e) other(lib);
say('LIBLPGMLOW ' + %char(%status));
pname = '"GN9LC"';
callp(e) other(lib);
say('QUOTEDUP ' + %char(%status));
pname = '"gn9lc"';
callp(e) other(lib);
say('QUOTEDLOW ' + %char(%status));
pname = %trim(lib) + '/"GN9LC"';
callp(e) other(lib);
say('LIBQUOTEDUP ' + %char(%status));
pname = '*curlib/GN9LC';
callp(e) other(lib);
say('CURLIBLOW ' + %char(%status));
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
