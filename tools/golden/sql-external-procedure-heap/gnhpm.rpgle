**FREE
// A service program's module: SETP allocates heap storage and keeps the
// pointer in a global; GETP reads through it. Called as SQL external
// procedures, twice in one job.
ctl-opt nomain;
dcl-s p pointer;
dcl-s buf char(5) based(p);
dcl-proc setp export;
  dcl-pi *n;
    v char(5);
  end-pi;
  p = %alloc(5);
  buf = v;
end-proc;
dcl-proc getp export;
  dcl-pi *n;
    v char(5);
  end-pi;
  if p = *null;
    v = 'NULL';
  else;
    v = buf;
  endif;
end-proc;
