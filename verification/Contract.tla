---- MODULE Contract ----
\* sync: 438ea0855f15b7b8d1299e5217e2d58005d7e983
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@438ea08
\* anchor accepted: verification/model.k:5@438ea08
\* anchor post: verification/model.k:5@438ea08
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {6,7,8,10,11,12}
Observed == {6,7,8,10,11,12}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@438ea08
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
