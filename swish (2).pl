% FACTS (matches played in the season)
% Case 1: 26 matches played
mp(gt_2_5).
mp(gt_8_5).

% Case 2: 5 matches played (remove the two lines above and use these)
% mp(gt_2_5).
% mp(le_8_5).

% Case 3: 1 match played
% mp(le_2_5).
% mp(le_8_5).

% RULES (from the Decision Tree)

% Rule 1: MP <= 2.5 gives range1 (low playing time, Min <= 198.5)
prediction(range1) :-
    mp(le_2_5).

% Rule 2: 2.5 < MP <= 8.5 gives range2 (medium playing time)
prediction(range2) :-
    mp(gt_2_5),
    mp(le_8_5).

% Rule 3: MP > 8.5 gives range3 (high playing time, Min > 714.5)
prediction(range3) :-
    mp(gt_8_5).