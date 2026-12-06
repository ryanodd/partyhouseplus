if (stateTimer++ < 30)
    exit;

if (!checkPointScroll)
{
    if (!instance_exists(o29_MotherShip))
        exit;
    
    var xMotherShipPrev = o29_MotherShip.x;
    
    if (myLives > 0)
    {
        if (collision_rectangle(o29_MotherShip.bbox_left, o29_MotherShip.bbox_top, o29_MotherShip.bbox_right, o29_MotherShip.bbox_bottom, oJPlat___Wall, 0, 0))
        {
            o29_MotherShip.x++;
            set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        else if (collision_rectangle(o29_MotherShip.bbox_left, o29_MotherShip.bbox_top, o29_MotherShip.bbox_right, o29_MotherShip.bbox_bottom, o29_MoveAlongShip, 0, 0))
        {
            o29_MotherShip.x++;
            set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        else if (collision_rectangle(o29_MotherShip.bbox_left - 32, o29_MotherShip.bbox_top, o29_MotherShip.bbox_right + 32, o29_MotherShip.bbox_bottom + 32, o29_SpikesRight, 0, 0))
        {
            o29_MotherShip.x++;
            set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        else if (collision_rectangle(o29_MotherShip.bbox_left - 32, o29_MotherShip.bbox_top, o29_MotherShip.bbox_right + 32, o29_MotherShip.bbox_bottom + 32, o29_SpikesLeft, 0, 0))
        {
            o29_MotherShip.x++;
            set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        else if (collision_rectangle(o29_MotherShip.bbox_left - 32, o29_MotherShip.bbox_top, o29_MotherShip.bbox_right + 32, o29_MotherShip.bbox_bottom + 32, o29_Spikes, 0, 0))
        {
            o29_MotherShip.x++;
            set_xview(camera_get_view_x(view_get_camera(0)) + 1);
            
            if (camera_get_view_x(view_get_camera(0)) >= (room_width - 384))
                set_xview(room_width - 384);
        }
        else
        {
            scrSfx(soundPlayerSpawn, 50, false, false);
            var np = instance_create(o29_MotherShip.x + 16, o29_MotherShip.y + 20, o29_PlayerParachute);
            
            with (np)
                faceDirection = 1;
            
            myLives--;
            hp = 1;
            oxygen = 128;
            futureState = STATE_LEVEL_PLAY;
            
            if (numPlayers == 2)
                currPlayer = !currPlayer;
            
            playerIndicator++;
            playerIndicatorTimer = 240;
            hasSpawned = true;
            exit;
        }
    }
    else if ((instance_number(o29_Torpedo) + instance_number(o29_ExplosionSmall) + instance_number(o29_PlayerTurnToStone)) <= 0)
    {
        myLives = -1;
        futureState = STATE_GAME_OVER;
        exit;
    }
}

if (checkPointScroll)
{
    if (myLives > 0)
    {
        if (instance_number(o29_ExplosionSmall) == 0 && instance_number(o29_Torpedo) == 0 && instance_number(o29_PlayerTurnToStone) == 0 && instance_number(o29_PlayerDie) == 0)
            stateTimer++;
        else
            stateTimer = 0;
        
        if (stateTimer >= 25 && instance_exists(checkPointID))
        {
            if (checkPointID.x < 100 && camera_get_view_x(view_get_camera(0)) > 0)
            {
                set_xview(camera_get_view_x(view_get_camera(0)) - 8);
                
                if (camera_get_view_x(view_get_camera(0)) <= 0)
                    set_xview(0);
            }
            else if (checkPointID.x < (camera_get_view_x(view_get_camera(0)) + 8))
            {
                set_xview(camera_get_view_x(view_get_camera(0)) - 8);
                
                if (camera_get_view_x(view_get_camera(0)) <= 0)
                    set_xview(0);
            }
            else if (camera_get_view_x(view_get_camera(0)) <= checkPointID.x)
            {
                scrSfx(soundPlayerActivate, 50);
                
                with (checkPointID)
                {
                    repeat (3)
                    {
                        var enemyHere = instance_place(x, y, oJPlat_PatrollerNS);
                        
                        if (!ver(enemyHere))
                            enemyHere = instance_place(x, y, o29_EnemyFlyer);
                        
                        if (!ver(enemyHere))
                            enemyHere = instance_place(x, y, oJTopDown__Object);
                        
                        with (enemyHere)
                            scr29_EnemyHit(99, true);
                    }
                    
                    var plantHere = instance_place(x, y, o29_Plant);
                    
                    with (plantHere)
                    {
                        scr29_Explode(s29_PlantPart);
                        instance_destroy();
                    }
                }
                
                var np = instance_create(checkPointID.x + 16, checkPointID.y + 24, o29_Player);
                
                with (np)
                {
                    invincibility = 64;
                    faceDirection = 1;
                }
                
                myLives--;
                hp = 1;
                oxygen = OXYGEN_MAX;
                futureState = STATE_LEVEL_PLAY;
                
                if (numPlayers == 2)
                    currPlayer = !currPlayer;
                
                hasSpawned = true;
                exit;
            }
        }
    }
    else if ((instance_number(o29_Torpedo) + instance_number(o29_ExplosionSmall)) <= 0)
    {
        myLives = -1;
        futureState = STATE_GAME_OVER;
        exit;
    }
}
