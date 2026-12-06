for (var i = 10; i > 0; i--)
{
    xt[i] = xt[i - 1];
    yt[i] = yt[i - 1];
}

xt[0] = x;
yt[0] = y;

if (t-- <= 0)
{
    instance_destroy();
    exit;
}

if (!scrOnScreenEx(0))
{
    instance_destroy();
    exit;
}
