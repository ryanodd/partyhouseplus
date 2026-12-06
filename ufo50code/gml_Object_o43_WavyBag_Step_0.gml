if (!verify(myParent))
{
    instance_destroy();
    exit;
}

if (!myParent.wavy)
{
    instance_destroy();
    exit;
}

var waveX = -myParent.deltaY;
var waveY = myParent.deltaX;
var waveMag = abs(point_distance(waveX, waveY, 0, 0));
var waveNormalX, waveNormalY;

if (waveMag != 0)
{
    waveNormalX = waveX / waveMag;
    waveNormalY = waveY / waveMag;
}
else
{
    waveNormalX = 0;
    waveNormalY = 0;
}

var waveShiftX = (myParent.mag + 8) * waveNormalX * dsin(waveCycle);
var waveShiftY = (myParent.mag + 8) * waveNormalY * dsin(waveCycle);
x = myParent.x + waveShiftX;
y = myParent.y + waveShiftY;
waveCycle += 60;
