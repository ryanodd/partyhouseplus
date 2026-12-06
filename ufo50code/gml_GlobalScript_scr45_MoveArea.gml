function scr45_MoveArea(arg0)
{
    var _up = y <= o45__Game.areaY;
    var _down = y >= (o45__Game.areaY + o45__Game.areaHeight);
    var _left = x <= o45__Game.areaX;
    var _right = x >= (o45__Game.areaX + o45__Game.areaWidth);
    trace("MOVE AREA 1", _up, _left, _right, _down, o45__Game.currArea, o45__Game.areaX, o45__Game.areaY);
    
    switch (arg0)
    {
        case 0:
            switch (o45__Game.currArea)
            {
                case 0:
                    if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 1);
                    }
                    
                    break;
                
                case 1:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 2);
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 7);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 0);
                    }
                    
                    break;
                
                case 2:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 3);
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 1);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 12);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 5);
                    }
                    
                    break;
                
                case 3:
                    if (_right)
                    {
                        if (y < 1792)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 2);
                        }
                        else if (y < 2016)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 5);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 4);
                        }
                    }
                    
                    break;
                
                case 4:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 3);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 6);
                    }
                    
                    break;
                
                case 5:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 3);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 2);
                    }
                    
                    break;
                
                case 6:
                    if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 4);
                    }
                    
                    break;
                
                case 7:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 1);
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 8);
                    }
                    
                    break;
                
                case 8:
                    if (_left)
                    {
                        if (y < 1568)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 11);
                        }
                        else if (y < 1792)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 7);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 10);
                        }
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 13);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 9);
                    }
                    
                    break;
                
                case 9:
                    if (_up)
                    {
                        if (x < 2304)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(90, 10);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(90, 8);
                        }
                    }
                    
                    break;
                
                case 10:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 8);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 9);
                    }
                    
                    break;
                
                case 11:
                    if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 16);
                    }
                    else if (_left)
                    {
                        if (y < 1120)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 15);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 12);
                        }
                    }
                    else if (_right)
                    {
                        if (y < 1344)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 13);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 8);
                        }
                    }
                    
                    break;
                
                case 12:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 11);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 2);
                    }
                    
                    break;
                
                case 13:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 11);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 14);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 8);
                    }
                    
                    break;
                
                case 14:
                    if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 13);
                    }
                    
                    break;
                
                case 15:
                    if (_right)
                    {
                        if (y < 896)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 16);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 11);
                        }
                    }
                    
                    break;
                
                case 16:
                    if (_left)
                    {
                        if (y < 672)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 17);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 15);
                        }
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 18);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 11);
                    }
                    
                    break;
                
                case 17:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 16);
                    }
                    
                    break;
                
                case 18:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 16);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 19);
                    }
                    
                    break;
            }
            
            break;
        
        case 1:
            switch (o45__Game.currArea)
            {
                case 0:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 1);
                    }
                    
                    break;
                
                case 1:
                    if (_left)
                    {
                        if (y < 672)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 4);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 3);
                        }
                    }
                    else if (_right)
                    {
                        if (y < 672)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 2);
                        }
                        else
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 0);
                        }
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 7);
                    }
                    
                    break;
                
                case 2:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 1);
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 22);
                    }
                    
                    break;
                
                case 3:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 5);
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 1);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 4);
                    }
                    
                    break;
                
                case 4:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 1);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 19);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 3);
                    }
                    
                    break;
                
                case 5:
                    if (_left)
                    {
                        if (y < 1104)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 13);
                        }
                        else if (y >= 1104 && y <= 1504)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 11);
                        }
                        else if (y >= 1504)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 9);
                        }
                    }
                    else if (_right)
                    {
                        if (y <= 1104)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 3);
                        }
                        else if (y >= 1104 && y <= 1344)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 8);
                        }
                        else if (y >= 1344)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 6);
                        }
                    }
                    
                    break;
                
                case 6:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 5);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 7);
                    }
                    
                    break;
                
                case 7:
                    if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 1);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 6);
                    }
                    
                    break;
                
                case 8:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 5);
                    }
                    
                    break;
                
                case 9:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 5);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 10);
                    }
                    
                    break;
                
                case 10:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 11);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 9);
                    }
                    
                    break;
                
                case 11:
                    if (_left)
                    {
                        if (y <= 1344)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 12);
                        }
                        else if (y >= 1344)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 10);
                        }
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 5);
                    }
                    
                    break;
                
                case 12:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 11);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 13);
                    }
                    
                    break;
                
                case 13:
                    if (_right)
                    {
                        if (y <= 672)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 15);
                        }
                        else if (y >= 672 && y <= 848)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 14);
                        }
                        else if (y >= 848)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 5);
                        }
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 16);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 12);
                    }
                    
                    break;
                
                case 14:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 13);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 15);
                    }
                    
                    break;
                
                case 15:
                    if (_left)
                    {
                        if (y <= 432)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 16);
                        }
                        else if (y >= 432)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(180, 13);
                        }
                    }
                    else if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 19);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 17);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 14);
                    }
                    
                    break;
                
                case 16:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 15);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 18);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 13);
                    }
                    
                    break;
                
                case 17:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 18);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 15);
                    }
                    
                    break;
                
                case 18:
                    if (_right)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(0, 17);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 16);
                    }
                    
                    break;
                
                case 19:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 15);
                    }
                    else if (_right)
                    {
                        if (y <= 208)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 20);
                        }
                        else if (y >= 208)
                        {
                            with (o45__Game)
                                scr45_SetUpAreaTransition(0, 21);
                        }
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 4);
                    }
                    
                    break;
                
                case 20:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 19);
                    }
                    
                    break;
                
                case 21:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 19);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 23);
                    }
                    else if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 22);
                    }
                    
                    break;
                
                case 22:
                    if (_left)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(180, 2);
                    }
                    else if (_up)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(90, 21);
                    }
                    
                    break;
                
                case 23:
                    if (_down)
                    {
                        with (o45__Game)
                            scr45_SetUpAreaTransition(270, 21);
                    }
                    
                    break;
            }
            
            break;
    }
    
    trace("MOVE AREA 2", _up, _left, _right, _down, o45__Game.currArea, o45__Game.areaX, o45__Game.areaY);
    
    if (_up || _left || _right || _down)
        return true;
    else
        return false;
}
