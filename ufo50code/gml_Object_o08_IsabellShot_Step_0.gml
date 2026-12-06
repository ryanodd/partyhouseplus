z++;
scr08_perspective();

if (z >= 80)
{
    var e = instance_place(x, y, o08_boss05);
    
    if (verify(e))
    {
        scrFX(s08_FxHit, 0.5, xP, yP);
        
        with (e)
        {
            if (life > 101)
                life -= 0.5;
            
            dFlash = 1;
        }
    }
    
    instance_destroy();
}
