% ÀƒŒ¨≥¨ªÏ„ÁChenœµÕ≥
function y = Chen(t,x)
global a b c d e
a = 35; b = 3; c = 12; d = 7; e = 0.58;
y = [a * (x(2,:) - x(1,:)) + x(4,:)
d * x(1,:) - x(1,:) * x(3,:) + c * x(2,:)
x(1,:) * x(2,:) - b * x(3,:)
x(2,:) * x(3,:) + e * x(4,:)
];