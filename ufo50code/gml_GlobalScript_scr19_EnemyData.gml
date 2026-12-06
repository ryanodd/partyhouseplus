function scr19_EnemyData(arg0)
{
    eCount++;
    var n = eCount - 1;
    eType[n] = arg0;
    eAlive[n] = true;
    eDraw[n] = true;
    eRevived[n] = false;
    eFlick[n] = 0;
    eDmgCol[n] = -1;
    eImg[n] = 0;
    eActionPrev[n] = -1;
    eTarget[n] = -1;
    eYOff[n] = 64;
    eYSine[n] = 0;
    eImgDeath[n] = 2;
    eFloat[n] = true;
    eSpiked[n] = false;
    eLeech[n] = false;
    eGuard[n] = false;
    
    switch (arg0)
    {
        case 10:
            eName[n] = scrString("elec_eel");
            eSprite[n] = s19_eElectricEel;
            eLifeMax[n] = 300;
            eElm[n] = 2;
            eAtt[n] = 40;
            eDef[n] = 0;
            eXpWorth[n] = 10;
            eCashWorth[n] = 20;
            eDeathSound[n] = sfx_die11n;
            break;
        
        case 11:
            eName[n] = scrString("urchin");
            eSprite[n] = s19_eUrchin;
            eLifeMax[n] = 200;
            eElm[n] = 1;
            eAtt[n] = 50;
            eDef[n] = 40;
            eXpWorth[n] = 25;
            eCashWorth[n] = 40;
            eDeathSound[n] = sfx_die11c;
            eGuard[n] = true;
            eSpiked[n] = true;
            break;
        
        case 12:
            eName[n] = scrString("anemone");
            eSprite[n] = s19_eAnemone;
            eLifeMax[n] = 600;
            eElm[n] = 2;
            eAtt[n] = 50;
            eDef[n] = 15;
            eXpWorth[n] = 20;
            eCashWorth[n] = 15;
            eDeathSound[n] = sfx_die11h;
            eImgDeath[n] = 3;
            eFloat[n] = false;
            break;
        
        case 13:
            eName[n] = scrString("piranha");
            eSprite[n] = s19_ePiranha;
            eLifeMax[n] = 600;
            eElm[n] = 0;
            eAtt[n] = 60;
            eDef[n] = 20;
            eXpWorth[n] = 75;
            eCashWorth[n] = 10;
            eDeathSound[n] = sfx_die11o;
            eLeech[n] = true;
            break;
        
        case 20:
            eName[n] = scrString("mech");
            eSprite[n] = s19_eMech;
            eLifeMax[n] = 700;
            eElm[n] = 1;
            eAtt[n] = 70;
            eDef[n] = 40;
            eXpWorth[n] = 100;
            eCashWorth[n] = 30;
            eDeathSound[n] = sfx_die11d;
            eFloat[n] = false;
            break;
        
        case 21:
            eName[n] = scrString("snail");
            eSprite[n] = s19_eSnail;
            eLifeMax[n] = 1000;
            eElm[n] = 1;
            eAtt[n] = 120;
            eDef[n] = 60;
            eXpWorth[n] = 100;
            eCashWorth[n] = 30;
            eDeathSound[n] = sfx_die11a;
            eImgDeath[n] = 3;
            eFloat[n] = false;
            break;
        
        case 30:
            eName[n] = scrString("vampire");
            eSprite[n] = s19_eSquid;
            eLifeMax[n] = 1800;
            eElm[n] = 1;
            eAtt[n] = 200;
            eDef[n] = 60;
            eXpWorth[n] = 1200;
            eCashWorth[n] = 600;
            eDeathSound[n] = sfx_die11m;
            break;
        
        case 31:
            eName[n] = scrString("fangfish");
            eSprite[n] = s19_eFangfish;
            eLifeMax[n] = 1200;
            eElm[n] = 1;
            eAtt[n] = 140;
            eDef[n] = 60;
            eXpWorth[n] = 800;
            eCashWorth[n] = 1000;
            eDeathSound[n] = sfx_die11j;
            eGuard[n] = true;
            break;
        
        case 32:
            eName[n] = scrString("worm");
            eSprite[n] = s19_eWorm;
            eLifeMax[n] = 2000;
            eElm[n] = 0;
            eAtt[n] = 200;
            eDef[n] = 50;
            eXpWorth[n] = 1500;
            eCashWorth[n] = 1000;
            eDeathSound[n] = sfx_die11p;
            eLeech[n] = true;
            break;
        
        case 40:
            eName[n] = scrString("slime");
            eSprite[n] = s19_eSlime;
            var randVar = 1 + scrRandomRange(-0.2, 0.2);
            eLifeMax[n] = floor(400 * randVar);
            eElm[n] = 0;
            eAtt[n] = floor(55 * randVar);
            eDef[n] = floor(20 * randVar);
            eXpWorth[n] = floor(25 * randVar);
            eCashWorth[n] = floor(40 * randVar);
            eDeathSound[n] = sfx_die11g;
            break;
        
        case 41:
            eName[n] = scrString("slime_eel");
            eSprite[n] = s19_eSlimeEel;
            eLifeMax[n] = 350;
            eElm[n] = 0;
            eAtt[n] = 40;
            eDef[n] = 10;
            eXpWorth[n] = 20;
            eCashWorth[n] = 25;
            eDeathSound[n] = sfx_die11n;
            break;
        
        case 42:
            eName[n] = scrString("crab");
            eSprite[n] = s19_eCrab;
            eLifeMax[n] = 800;
            eElm[n] = 1;
            eAtt[n] = 80;
            eDef[n] = 40;
            eXpWorth[n] = 50;
            eCashWorth[n] = 40;
            eDeathSound[n] = sfx_die11m;
            eImgDeath[n] = 3;
            eGuard[n] = true;
            eFloat[n] = false;
            break;
        
        case 60:
            eName[n] = scrString("spirit");
            eSprite[n] = s19_eSpirit;
            eLifeMax[n] = 1200;
            eElm[n] = 2;
            eAtt[n] = 60;
            eDef[n] = 50;
            eXpWorth[n] = 500;
            eCashWorth[n] = 50;
            eDeathSound[n] = sfx_die11k;
            eImgDeath[n] = 3;
            break;
        
        case 61:
            eName[n] = scrString("isopod");
            eSprite[n] = s19_eIsopod;
            eLifeMax[n] = 700;
            eElm[n] = 1;
            eAtt[n] = 150;
            eDef[n] = 60;
            eXpWorth[n] = 300;
            eCashWorth[n] = 300;
            eDeathSound[n] = sfx_die11e;
            eImgDeath[n] = 3;
            break;
        
        case 62:
            eName[n] = scrString("seaspider");
            eSprite[n] = s19_eSeaspider;
            eLifeMax[n] = 500;
            eElm[n] = 1;
            eAtt[n] = 120;
            eDef[n] = 40;
            eXpWorth[n] = 150;
            eCashWorth[n] = 100;
            eDeathSound[n] = sfx_die11f;
            break;
        
        case 70:
            eName[n] = scrString("fishman");
            eSprite[n] = s19_eFishman;
            eLifeMax[n] = 1000;
            eElm[n] = 0;
            eAtt[n] = 140;
            eDef[n] = 50;
            eXpWorth[n] = 300;
            eCashWorth[n] = 50;
            eDeathSound[n] = sfx_die11l;
            eFloat[n] = false;
            break;
        
        case 71:
            eName[n] = scrString("jelly");
            eSprite[n] = s19_eJellySlime;
            eLifeMax[n] = 500;
            eElm[n] = 0;
            eAtt[n] = 100;
            eDef[n] = 40;
            eXpWorth[n] = 150;
            eCashWorth[n] = 100;
            eDeathSound[n] = sfx_die11f;
            break;
        
        case 72:
            eName[n] = scrString("walnut");
            eSprite[n] = s19_eWalnut;
            eLifeMax[n] = 600;
            eElm[n] = 1;
            eAtt[n] = 60;
            eDef[n] = 70;
            eXpWorth[n] = 100;
            eCashWorth[n] = 200;
            eDeathSound[n] = sfx_die11c;
            eGuard[n] = true;
            eSpiked[n] = true;
            break;
        
        case 90:
            eName[n] = scrString("guelap");
            eSprite[n] = s19_eBoss01;
            eLifeMax[n] = 5000;
            eElm[n] = 1;
            eAtt[n] = 120;
            eDef[n] = 30;
            eXpWorth[n] = 1000;
            eCashWorth[n] = 1000;
            eDeathSound[n] = sfx_die12b;
            eImgDeath[n] = 3;
            eFloat[n] = false;
            break;
        
        case 91:
            eName[n] = scrString("skeor_eye");
            eSprite[n] = s19_eBoss02Eye;
            eLifeMax[n] = 4000;
            eElm[n] = 0;
            eAtt[n] = 100;
            eDef[n] = 40;
            eXpWorth[n] = 0;
            eCashWorth[n] = 0;
            eDeathSound[n] = sfx_die12a;
            eImgDeath[n] = 3;
            eFloat[n] = false;
            break;
        
        case 92:
            eName[n] = scrString("skeor_arm");
            eSprite[n] = s19_eBoss02Arm;
            eLifeMax[n] = 5000;
            eElm[n] = 2;
            eAtt[n] = 200;
            eDef[n] = 50;
            eXpWorth[n] = 0;
            eCashWorth[n] = 0;
            eDeathSound[n] = sfx_die11b;
            eImgDeath[n] = 3;
            eGuard[n] = true;
            break;
    }
    
    var typeNum = 1;
    
    for (var i = 0; i < n; i++)
    {
        if (eType[i] == eType[n])
            typeNum++;
    }
    
    eName[n] = eName[n] + " " + string(typeNum);
    
    if (eFloat[n])
    {
        eYOff[n] += scrChoose(-8, 0, 8);
        eSine[n] = scrChoose(90, 270);
    }
    
    eLife[n] = eLifeMax[n];
    
    if (eLeech[n])
        eLife[n] = floor(eLife[n] * 0.75);
}
