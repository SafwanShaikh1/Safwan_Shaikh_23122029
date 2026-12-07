%Sahibzada Farhan - runs prediction, five rules (no numbers, only words)
%
% predict_runs(Strike, Form, Career, Runs)
%   Strike : low | medium | high | very_high   (strike rate in recent matches)
%   Form   : low | medium | high               (average runs in recent matches)
%   Career : low | high                        (career average so far)
%   Runs   : low | medium | high | very_high   (predicted runs)
%
% Example:  ?- predict_runs(medium, high, low, Runs).

predict_runs(Strike, _,      _,    very_high) :- member(Strike, [high, very_high]).
predict_runs(Strike, high,   high, low)       :- member(Strike, [low, medium]).
predict_runs(Strike, high,   low,  medium)    :- member(Strike, [low, medium]).
predict_runs(Strike, medium, _,    low)       :- member(Strike, [low, medium]).
predict_runs(Strike, low,    _,    high)      :- member(Strike, [low, medium]).
