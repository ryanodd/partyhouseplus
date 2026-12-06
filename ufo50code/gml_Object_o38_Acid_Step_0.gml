if (t++ == 180)
    t = 0;

if (flip)
    exit;

if (tt-- == 0)
{
    tt = scrChoose(50, 70, 90);
    
    if (scrIRandom(2) == 0)
        instance_create(x + scrChoose(2, 6, 10, 14), y + 6, o38_AcidBubble);
}
