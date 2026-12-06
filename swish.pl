% Fact
mp(1).

% Rules from the Decision Tree
% Rule 1
minutes(range1) :- mp(M), M =< 2.5.

% Rule 2
minutes(range2) :- mp(M), M > 2.5, M =< 8.5.

% Rule 3
minutes(range3) :- mp(M), M > 8.5.

% Decision
decision(X) :- minutes(X).