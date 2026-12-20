---- MODULE Contract ----
\* sync: e2c5b58f687734ba80bb8606855f7f2735315e2b
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@e2c5b58
\* anchor accepted: verification/model.k:5@e2c5b58
\* anchor post: verification/model.k:5@e2c5b58
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {2,4}
Observed == {2,4}
PostOK == {1,2,3,4}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@e2c5b58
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
