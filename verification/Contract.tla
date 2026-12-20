---- MODULE Contract ----
\* sync: 40ca31a52115f51d285d59353fb2e1ea3934e4d7
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@40ca31a
\* anchor accepted: verification/model.k:5@40ca31a
\* anchor post: verification/model.k:5@40ca31a
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {11,12,13,14,15,16}
Observed == {11,12,13,14,15,16}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@40ca31a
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
