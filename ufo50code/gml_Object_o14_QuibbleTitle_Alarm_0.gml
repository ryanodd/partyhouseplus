if (speed > 0 && !tripCount)
{
    tripCount = 100;
    z = -1;
    zVel = -2;
    speed += 0.05;
    
    if (scrIRandomRange(1, 10) == 1)
        stunCount = 300;
}

var n = clumsy * 50;
var m = 2 * n;

if (m > 1000)
    m = 1000;

alarm[0] = 1001 - rand(n, m);
