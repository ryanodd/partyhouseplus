switch (max(0, o35_Game.currentFloor - 1))
{
    case 0:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = scrChoose(o35_eSlime, o35_eRat);
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eRat;
                        mobCreatures[0][2] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSlime;
                        mobCreatures[1][1] = scrChoose(o35_eSlime, o35_eRat);
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eSlime;
                        mobCreatures[0][2] = o35_eSlime;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eSlime;
                        mobCreatures[0][2] = o35_eRat;
                        mobCreatures[0][3] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eOrc;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[1][1] = scrChoose(o35_eSlime, o35_eRat);
                        mobCreatures[1][2] = o35_eRat;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[0][2] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = scrChoose(o35_eSlime, o35_eRat);
                        mobCreatures[0][2] = o35_eSlime;
                        mobCreatures[1][1] = scrChoose(o35_eOrc, o35_eRat);
                        mobCreatures[1][2] = o35_eRat;
                        break;
                }
                
                break;
        }
        
        break;
    
    case 1:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[0][2] = o35_eSlime;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eRat;
                        mobCreatures[0][2] = o35_eRat;
                        mobCreatures[0][3] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[1][1] = scrChoose(o35_eOrc, o35_eRat);
                        mobCreatures[1][2] = o35_eRat;
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[0][2] = o35_eSlime;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[0][2] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eOrc;
                        mobCreatures[0][2] = o35_eSlime;
                        mobCreatures[1][1] = scrChoose(o35_eOrc, o35_eRat);
                        mobCreatures[1][2] = o35_eRat;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(2))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eSlime;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eRat;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eOrc;
                        mobCreatures[1][1] = scrChoose(o35_eSkeleton, o35_eOrc);
                        mobCreatures[1][2] = scrChoose(o35_eSlime, o35_eRat);
                        break;
                }
                
                break;
        }
        
        break;
    
    case 2:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLarva;
                        mobCreatures[0][2] = o35_eLarva;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eLarva;
                        mobCreatures[0][2] = o35_eEgg;
                        mobCreatures[1][1] = o35_eEgg;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eEgg;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[1][1] = o35_eFormid;
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[1][1] = o35_eEgg;
                        mobCreatures[1][2] = scrChoose(o35_eEgg, o35_eFormid);
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eFormid;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eLizard, o35_eFormid);
                        mobCreatures[1][1] = o35_eFormid;
                        mobCreatures[1][2] = o35_eFormid;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[0][2] = o35_eLizard;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = scrChoose(o35_eLizard, o35_eFormid);
                        mobCreatures[1][1] = o35_eFormid;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eFormid;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eLizard, o35_eFormid);
                        mobCreatures[1][1] = scrChoose(o35_eLizard, o35_eFormid);
                        mobCreatures[1][2] = scrChoose(o35_eShroom, o35_eFormid);
                        break;
                }
                
                break;
        }
        
        break;
    
    case 3:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLarva;
                        mobCreatures[0][2] = o35_eLarva;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eLarva;
                        mobCreatures[0][2] = o35_eEgg;
                        mobCreatures[1][1] = o35_eEgg;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eEgg;
                        mobCreatures[1][1] = o35_eEgg;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[1][1] = o35_eFormid;
                        mobCreatures[1][2] = o35_eFormid;
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[0][2] = o35_eLarva;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eLizard;
                        mobCreatures[0][2] = o35_eLizard;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eFormid;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eLizard, o35_eFormid);
                        mobCreatures[1][1] = o35_eFormid;
                        mobCreatures[1][2] = o35_eFormid;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[1][1] = o35_eShroom;
                        mobCreatures[1][2] = o35_eFormid;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eShroom;
                        mobCreatures[0][2] = o35_eFormid;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eFormid;
                        mobCreatures[0][2] = o35_eFormid;
                        mobCreatures[1][1] = o35_eEgg;
                        mobCreatures[1][2] = o35_eEgg;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[1][1] = o35_eFormid;
                        mobCreatures[1][2] = scrChoose(o35_eShroom, o35_eFormid);
                        break;
                }
                
                break;
        }
        
        break;
    
    case 4:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eDoll;
                        mobCreatures[0][2] = o35_eDoll;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eNaga;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eDoll;
                        mobCreatures[0][2] = o35_eNaga;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = o35_eNaga;
                        mobCreatures[1][1] = o35_eNaga;
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eSkeleton;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = scrChoose(o35_eNaga, o35_eJester);
                        mobCreatures[0][2] = o35_eSkeleton;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eSkeleton;
                        mobCreatures[1][1] = o35_eNaga;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eSkeleton, o35_eJester);
                        mobCreatures[1][1] = o35_eRat;
                        mobCreatures[1][2] = o35_eRat;
                        mobCreatures[1][3] = o35_eRat;
                        mobCreatures[1][4] = o35_eRat;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[1][2] = o35_eNaga;
                        mobCreatures[1][1] = o35_eDoll;
                        mobCreatures[1][2] = o35_eDoll;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eNaga;
                        mobCreatures[0][2] = scrChoose(o35_eNaga, o35_eJester);
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eNaga;
                        mobCreatures[1][1] = o35_eSkeleton;
                        mobCreatures[1][2] = o35_eNaga;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eSkeleton, o35_eJester);
                        mobCreatures[0][2] = scrChoose(o35_eSkeleton, o35_eDoll);
                        mobCreatures[1][1] = o35_eDoll;
                        mobCreatures[1][2] = o35_eJester;
                        break;
                }
                
                break;
        }
        
        break;
    
    case 5:
        switch (mobDifficulty)
        {
            case 0:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eRat;
                        mobCreatures[0][2] = o35_eDoll;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = scrChoose(o35_eNaga, o35_eBehandler);
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eDoll;
                        mobCreatures[0][2] = o35_eNaga;
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = o35_eNaga;
                        break;
                }
                
                break;
            
            case 1:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eSkeleton;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = scrChoose(o35_eNaga, o35_eJester);
                        mobCreatures[0][2] = o35_eSkeleton;
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = o35_eSkeleton;
                        mobCreatures[1][1] = scrChoose(o35_eNaga, o35_eBehandler);
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eSkeleton, o35_eJester);
                        mobCreatures[1][1] = o35_eRat;
                        mobCreatures[1][2] = o35_eRat;
                        mobCreatures[1][3] = o35_eRat;
                        mobCreatures[1][4] = o35_eRat;
                        break;
                }
                
                break;
            
            case 2:
                switch (scrIRandom(3))
                {
                    case 0:
                        mobCreatures[0][1] = o35_eLizard;
                        mobCreatures[0][2] = o35_eNaga;
                        break;
                    
                    case 1:
                        mobCreatures[0][1] = o35_eNaga;
                        mobCreatures[0][2] = scrChoose(o35_eNaga, o35_eJester);
                        break;
                    
                    case 2:
                        mobCreatures[0][1] = o35_eSkeleton;
                        mobCreatures[0][2] = scrChoose(o35_eNaga, o35_eBehandler);
                        mobCreatures[1][1] = o35_eSkeleton;
                        mobCreatures[1][2] = scrChoose(o35_eNaga, o35_eBehandler);
                        break;
                    
                    case 3:
                        mobCreatures[0][1] = scrChoose(o35_eSkeleton, o35_eJester);
                        mobCreatures[0][2] = scrChoose(o35_eSkeleton, o35_eNaga);
                        mobCreatures[1][1] = scrChoose(o35_eBehandler, o35_eNaga);
                        scrChoose(o35_eBehandler, o35_eNaga);
                        break;
                }
                
                break;
        }
        
        break;
}

mobCreatures[0][0] = array_length(mobCreatures[0]) - 1;
mobCreatures[1][0] = array_length(mobCreatures[1]) - 1;
event_user(1);
