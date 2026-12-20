**FREE
// TEST(D) with neither the E extender nor an error indicator. Expected
// not to compile (RNF5056). Captured on PUB400
// (tools/golden/rpg-test-needs-e.txt n216_crt).
ctl-opt dftactgrp(*no);
dcl-s c char(10) inz('2026-02-30');

test(d) *iso c;
*inlr = *on;
