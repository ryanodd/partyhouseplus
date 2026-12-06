x += (face * 3);

if (tt++ == 2)
    tt = 0;

var enemy = instance_place(x, y, oEnemy);
var block = instance_place(x, y, o38_BlockFragile);

if (enemy)
{
    with (enemy)
        scrUFOeDamageB(0.5, 0);
    
    instance_destroy();
    exit;
}
else if (block)
{
    with (block)
        scrUFOeDamageB(0.5, 0);
    
    instance_destroy();
    exit;
}

if (t++ == 8)
    instance_destroy();
