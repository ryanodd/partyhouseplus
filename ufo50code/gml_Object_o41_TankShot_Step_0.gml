event_inherited();

if (!disableMovement)
{
    smokeTimer++;
    
    if ((smokeTimer % 8) == 0)
    {
        var _fx = scrFX(sFX_CloudPuff, 1/3, x, y);
        _fx.depth = depth + 1;
    }
}
