if (!verify(o37_Unktomi) && !verify(o37_eUnktomi))
{
    instance_destroy();
    exit;
}

with (o37_Unktomi)
{
    other.x = x;
    other.y = y + 6;
}

with (o37_eUnktomi)
{
    other.x = x;
    other.y = y + 6;
}

if (verify(o37_Unktomi))
    depth = o37_Unktomi.depth;

if (verify(o37_eUnktomi))
    depth = o37_eUnktomi.depth;
