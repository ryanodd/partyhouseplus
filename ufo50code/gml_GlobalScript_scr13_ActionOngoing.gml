function scr13_ActionOngoing()
{
    with (o13_Game)
    {
        var actionHappening = false;
        
        if (freezeFrame)
            actionHappening = true;
        
        with (o13__Character)
        {
            if (hp <= 0)
                actionHappening = true;
            
            if (fireTimer || punching)
                actionHappening = true;
            
            if (objFireTimer)
                actionHappening = true;
            
            if (deltaX != 0 || deltaY != 0)
                actionHappening = true;
            
            if (pushTimer >= PUSH_TIME)
                actionHappening = true;
        }
        
        with (o13__Pickup)
        {
            if (objFireTimer)
                actionHappening = true;
        }
        
        with (o13_Cow)
        {
            if (spooked)
                actionHappening = true;
        }
        
        with (o13__Thrown)
        {
            if ((deltaX != 0 || deltaY != 0) && isFlickering)
                actionHappening = true;
            
            if (objFireTimer)
                actionHappening = true;
        }
        
        with (o13__Collectable)
        {
            if (deltaX != 0 || deltaY != 0)
                actionHappening = true;
        }
        
        with (o13_Bullet)
            actionHappening = true;
        
        with (o13_Explosion)
            actionHappening = true;
        
        with (o13_Horse)
        {
            if (moveDirection != false)
                actionHappening = true;
        }
        
        return actionHappening;
    }
}
