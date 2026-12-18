**FREE
// Nulls fetched with indicators into TIME, TIMESTAMP, UCS-2 and float
// host variables that held values: the indicators and what each holds
// after. GNNTT has the row k = 1 with every other column null.
// Captured on PUB400 (tools/golden/sql-null-indicator-types.txt nnt_run).
ctl-opt dftactgrp(*no);
dcl-s t time inz(t'10.11.12');
dcl-s ts timestamp inz(z'2026-01-31-10.11.12.000000');
dcl-s g ucs2(3) inz(%ucs2('abc'));
dcl-s f float(8) inz(1.5);
dcl-s ti int(5);
dcl-s tsi int(5);
dcl-s gi int(5);
dcl-s fi int(5);
exec sql set option commit = *none;
exec sql select t, ts, g, f into :t :ti, :ts :tsi, :g :gi, :f :fi
  from GNNTT where k = 1;
say(%char(sqlcode) + ' ' + %char(ti) + %char(tsi) + %char(gi) + %char(fi));
say('[' + %char(t) + '][' + %char(ts) + '][' + %char(g) + '][' + %char(f) + ']');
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
