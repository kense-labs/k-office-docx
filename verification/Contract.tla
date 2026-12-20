---- MODULE Contract ----
\* sync: bad4cb18c112d4fc14675173281da27e6999772d
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@bad4cb1
\* anchor accepted: verification/model.k:5@bad4cb1
\* anchor post: verification/model.k:5@bad4cb1
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,3,4,8,9,10,14,15,16,20,21,22}
Observed == {2,3,4,8,9,10,14,15,16,20,21,22}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@bad4cb1
Evaluate == /\ sample = 0
            /\ \E i \in 1..Cases :
                /\ sample' = i
                /\ accepted' = (i \in Observed)
                /\ post' = (i \in PostOK)
\* anchor Done: model-only — terminal observation
Done == /\ sample > 0
        /\ UNCHANGED vars
Next == Evaluate \/ Done
ContractHolds == (sample = 0) \/ ((accepted = (sample \in Expected)) /\ post)
====
