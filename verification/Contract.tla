---- MODULE Contract ----
\* sync: f3caaad584e225bf5e64565776f78f73d844f09c
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@f3caaad
\* anchor accepted: verification/model.k:5@f3caaad
\* anchor post: verification/model.k:5@f3caaad
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4,6,8,10}
Observed == {2,4,6,8,10}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@f3caaad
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
