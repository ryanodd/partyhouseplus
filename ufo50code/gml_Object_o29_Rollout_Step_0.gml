var _onscreen = scrOnScreenEx(8);
visible = _onscreen;

if (_onscreen && !instance_exists(child) && !instance_place(x, y + 8, oJPlat___Wall) && bonusCount > 0)
    timer++;

if (timer >= TIME_TO_SPAWN && !instance_place(x, y + 8, oJPlat___Wall))
{
    timer = 0;
    child = instance_create(x + 8, y + 24, o29_EnemyRoller);
    
    if (child != -4)
    {
        if (dir == RIGHT)
            child.faceDirection = 1;
        else
            child.faceDirection = -1;
        
        child.origin = id;
        child.killCredit = killCredit;
    }
}
