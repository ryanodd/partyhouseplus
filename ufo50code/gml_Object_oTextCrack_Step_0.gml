if (!instance_exists(oLibrary))
{
    instance_destroy();
    exit;
}

if (waveCount > 0)
{
    waveCount--;
}
else
{
    wave++;
    waveCount = waveCountMax;
}

if (scrollCount > 0)
{
    scrollCount--;
}
else
{
    y -= scrollSpeed;
    scrollCount = scrollCountMax;
}

if (y < -32)
    y += (216 + oLibrary.cracktroHeight);
