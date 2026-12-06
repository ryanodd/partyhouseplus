if (shotKilled && scrOnScreenEx(16))
{
    repeat (scrChoose(2, 3))
    {
        var b = instance_create(x, y, o24_eBug);
        b.ysp = scrRandomRange(-1, 1);
        
        if (face == 1)
            b.xsp = scrRandomRange(0.5, 1);
        else
            b.xsp = scrRandomRange(-0.5, -1);
        
        b.visible = true;
    }
}
