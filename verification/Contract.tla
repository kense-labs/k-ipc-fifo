---- MODULE Contract ----
\* sync: 64688309f44f63cda2fd4e62529a0a843de0f7fb
EXTENDS Naturals
CONSTANT Cases
\* anchor sample: verification/model.k:5@6468830
\* anchor accepted: verification/model.k:5@6468830
\* anchor post: verification/model.k:5@6468830
VARIABLES sample, accepted, post
vars == <<sample, accepted, post>>
Expected == {14,15,22,23}
Observed == {14,15,22,23}
PostOK == {1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20,21,22,23,24,25,26,27,28,29,30,31,32}
Init == /\ sample = 0 /\ accepted = FALSE /\ post = TRUE
\* anchor Evaluate: verification/model.k:5@6468830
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
