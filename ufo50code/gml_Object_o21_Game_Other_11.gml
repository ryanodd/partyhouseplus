if (subState == 0)
{
    scrBGM(bgm21_gameplay);
    subState = 1;
    scrTransition(7, 32, 0, -1, true);
}

if (!verify(o21_Camera) || !verify(waldorf))
    exit;

if (o21_Camera.x >= (waldorf.x + 32))
{
    waldorf.disableWaldorf = false;
    futureState = STATE_PLAY;
}
else
{
    o21_Camera.x += 2;
}
