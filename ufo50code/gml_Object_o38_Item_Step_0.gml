if (!active)
    exit;

var p = instance_place(x, y, oPlayer);

if (verify(p))
{
    if (p.damaged == 0)
    {
        scr38_ItemGet(num);
        
        with (o38_Item)
        {
            if (active)
                instance_destroy();
        }
    }
}
