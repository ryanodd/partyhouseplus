var n = 0;
n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...............";
    levelMap += ".0.0.D0..0.0.R.";
    levelMap += ".........0.0...";
    levelMap += ".L.0.0...0...0.";
    levelMap += ".........000V0.";
    levelMap += ".0.0.00.......^";
    levelMap += "^..>....0p.0...";
    levelMap += ".0.R.00.00.0.U.";
    levelMap += "...............";
    enemyBag[0] = BRUSH;
    enemyBag[1] = BRUSH;
    enemyBag[2] = BRUSH;
    enemyBag[3] = BRUSH;
    spawnOrder[0] = 0;
    spawnOrder[1] = 4;
    spawnOrder[2] = 2;
    spawnOrder[3] = 1;
    spawnOrder[4] = 3;
    spawnSimultaneous = 2.5;
    spawnFreq = 180;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "........<..00..";
    levelMap += ".D03.00.0..0R..";
    levelMap += "...........00..";
    levelMap += ".0.0.00000.....";
    levelMap += ".0.0...........";
    levelMap += "...0U..0.000.0.";
    levelMap += ".0^00..........";
    levelMap += "...L0..0.0.0.L.";
    levelMap += "..........p....";
    enemyBag[0] = BRUSH;
    enemyBag[1] = PLANE;
    enemyBag[2] = PLANE;
    enemyBag[3] = BRUSH;
    spawnOrder[0] = 0;
    spawnOrder[1] = 1;
    spawnOrder[2] = 3;
    spawnOrder[3] = 2;
    spawnOrder[4] = 4;
    spawnSimultaneous = 3;
    spawnFreq = 150;
    matchTimer = 2150;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "....D.....0AAAA";
    levelMap += ".......>..AAAAA";
    levelMap += "00a0000@0000A00";
    levelMap += "....0@@@@@R....";
    levelMap += "....@@@@@@@..<.";
    levelMap += "....L0@@@@@0...";
    levelMap += "00A0000@00000a0";
    levelMap += "AAAAA..........";
    levelMap += "AAAA0..p..U....";
    enemyBag[0] = BRUSH;
    enemyBag[1] = PLANE;
    enemyBag[2] = PLANE;
    enemyBag[3] = BRUSH;
    spawnOrder[0] = 1;
    spawnOrder[1] = 2;
    spawnOrder[2] = 0;
    spawnOrder[3] = 3;
    spawnSimultaneous = 2;
    spawnFreq = 300;
    paintGoal = 60;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "AAAA..a..000...";
    levelMap += "AD00......>..0.";
    levelMap += ".......@00U0...";
    levelMap += "V0000..@..00..0";
    levelMap += "......p@......0";
    levelMap += "0.00.000R.30^.0";
    levelMap += ".......@...0..L";
    levelMap += ".L000..@..000AA";
    levelMap += "...<......AAAAA";
    spawnOrder[0] = 0;
    spawnOrder[1] = 2;
    spawnOrder[2] = 4;
    spawnOrder[3] = 1;
    spawnOrder[4] = 3;
    enemyBag[0] = TRUCK;
    spawnSimultaneous = 2;
    spawnFreq = 160;
    paintGoal = 55;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...............";
    levelMap += "...00...00..0.V";
    levelMap += "...L0V0....00D.";
    levelMap += "..000.......0..";
    levelMap += ".5......0U.....";
    levelMap += ".0.0.0..00^....";
    levelMap += ".....>......0..";
    levelMap += "..L0000R....0..";
    levelMap += "p..............";
    spawnOrder[0] = 1;
    spawnOrder[1] = 0;
    spawnOrder[2] = 4;
    spawnOrder[3] = 2;
    spawnOrder[4] = 3;
    enemyBag[0] = TRUCK;
    enemyBag[1] = TRUCK;
    enemyBag[2] = PLANE;
    spawnSimultaneous = 2;
    spawnFreq = 150;
    paintGoal = 70;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "........<......";
    levelMap += ".V00...U00..2..";
    levelMap += "..L.........00.";
    levelMap += "......00U0.....";
    levelMap += "..00..L00R..00.";
    levelMap += "......0D00.....";
    levelMap += "..0D.........R.";
    levelMap += "......000...00.";
    levelMap += "p.......>......";
    spawnOrder[0] = 2;
    spawnOrder[1] = 7;
    spawnOrder[2] = 1;
    spawnOrder[3] = 5;
    spawnOrder[4] = 0;
    spawnOrder[5] = 3;
    spawnOrder[6] = 6;
    spawnOrder[7] = 4;
    enemyBag[0] = BRUSH;
    enemyBag[1] = BRUSH;
    enemyBag[2] = SLUG;
    spawnSimultaneous = 2.5;
    spawnFreq = 130;
    paintGoal = 45;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += ".....0....0D0..";
    levelMap += ".0U0.0.0.......";
    levelMap += ".......0.000.0.";
    levelMap += ".0.000.0.....L.";
    levelMap += ".L.....4..0..0.";
    levelMap += ".0.000..0.R....";
    levelMap += "........0.0.000";
    levelMap += ".0D0....0......";
    levelMap += ".....p....0U0..";
    spawnOrder[0] = 1;
    spawnOrder[1] = 4;
    spawnOrder[2] = 0;
    spawnOrder[3] = 5;
    spawnOrder[4] = 2;
    spawnOrder[5] = 3;
    spawnOrder[6] = 6;
    enemyBag[0] = BRUSH;
    enemyBag[1] = SLUG;
    enemyBag[2] = SLUG;
    enemyBag[3] = BRUSH;
    spawnSimultaneous = 2.5;
    spawnFreq = 180;
    paintGoal = 65;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "0R............L";
    levelMap += "...00.0.0d00..0";
    levelMap += ".llll...0d....0";
    levelMap += ".000.......00u.";
    levelMap += "...d...0...L0u.";
    levelMap += ".U.d0.......0u.";
    levelMap += ".0.d..00....0u.";
    levelMap += ".D0d.00..0.....";
    levelMap += "p....rrrrr..U..";
    enemyBag[0] = SLUG;
    spawnOrder[0] = 0;
    spawnOrder[1] = 5;
    spawnOrder[2] = 3;
    spawnOrder[3] = 1;
    spawnOrder[4] = 4;
    spawnOrder[5] = 2;
    spawnFreq = 220;
    spawnSimultaneous = 2;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...L0000..0.<.4";
    levelMap += ".0........R....";
    levelMap += ".0..0.0.0...00.";
    levelMap += "......<........";
    levelMap += "U.0.000.0..0..0";
    levelMap += "0.0.....0..0..L";
    levelMap += ".^0.000.00.....";
    levelMap += ".........>.....";
    levelMap += "p....L00...0..5";
    enemyBag[0] = SLUG;
    spawnOrder[0] = 1;
    spawnOrder[1] = 4;
    spawnOrder[2] = 0;
    spawnOrder[3] = 3;
    spawnOrder[4] = 2;
    spawnFreq = 180;
    spawnSimultaneous = 2.5;
    paintGoal = 60;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += ".........A....D";
    levelMap += ".p.0.....A.....";
    levelMap += ".Ud00@@00000...";
    levelMap += ".0d0.......0.0V";
    levelMap += "a0dR..^4.....0.";
    levelMap += ".0d0.......0.0.";
    levelMap += ".0d000D00@@0.0.";
    levelMap += "....A..0.....0.";
    levelMap += "....A.....0...a";
    enemyBag[0] = PLANE;
    enemyBag[1] = BRUSH;
    enemyBag[2] = BRUSH;
    enemyBag[3] = SLUG;
    spawnOrder[0] = 3;
    spawnOrder[1] = 0;
    spawnOrder[2] = 2;
    spawnOrder[3] = 1;
    spawnOrder[4] = 3;
    spawnOrder[5] = 0;
    spawnOrder[6] = 1;
    spawnFreq = 200;
    paintGoal = 60;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += ">..a.@@@@....3.";
    levelMap += ".000.0000..U.0.";
    levelMap += "......AA0....D.";
    levelMap += "U00..@0AA.@@...";
    levelMap += ".....@000.00.0^";
    levelMap += "...0..000.0..0.";
    levelMap += "0.000.000......";
    levelMap += "0..0..000..L0..";
    levelMap += "R...p.rrr......";
    enemyBag[0] = SLUG;
    enemyBag[1] = PLANE;
    enemyBag[2] = SLUG;
    enemyBag[3] = GRENADE;
    spawnOrder[0] = 0;
    spawnOrder[1] = 4;
    spawnOrder[2] = 1;
    spawnOrder[3] = 3;
    spawnOrder[4] = 2;
    spawnSimultaneous = 3;
    spawnFreq = 140;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "0....0000..0...";
    levelMap += "0.U....<...A.<.";
    levelMap += "..000.00D..0...";
    levelMap += "..rrr......R...";
    levelMap += ".L000..0...0.a.";
    levelMap += ".0....p0.0^0...";
    levelMap += ".....000.0.0...";
    levelMap += ".0...0...0.@.5.";
    levelMap += "...U...0...0...";
    enemyBag[0] = GRENADE;
    enemyBag[1] = SLUG;
    enemyBag[2] = BRUSH;
    spawnOrder[0] = 0;
    spawnOrder[1] = 4;
    spawnOrder[2] = 2;
    spawnOrder[3] = 1;
    spawnOrder[4] = 3;
    spawnOrder[5] = 0;
    spawnOrder[6] = 4;
    spawnOrder[7] = 1;
    spawnOrder[8] = 3;
    paintGoal = 50;
    spawnFreq = 140;
    spawnSimultaneous = 3;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...............";
    levelMap += ".000.00D0.0.00.";
    levelMap += ".L00......0....";
    levelMap += ".000.0000.0.0R.";
    levelMap += "..........0....";
    levelMap += ".000.0000.0.00.";
    levelMap += ".000p.....L....";
    levelMap += ".0D0.0000.0.00.";
    levelMap += "...............";
    enemyBag[0] = SPIKE;
    spawnOrder[0] = 2;
    spawnOrder[1] = 1;
    spawnOrder[2] = 3;
    spawnOrder[3] = 0;
    spawnOrder[4] = 4;
    spawnFreq = 200;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "......0D00.>...";
    levelMap += ".0000V.....0.0.";
    levelMap += "....0.0.0000.0.";
    levelMap += "0.U.0.0...0....";
    levelMap += "..0...0.0....0.";
    levelMap += ".00^000.0.00.0.";
    levelMap += ".p......0......";
    levelMap += ".000R.000.000.0";
    levelMap += "..........<...L";
    enemyBag[0] = SPIKE;
    enemyBag[1] = BRUSH;
    enemyBag[2] = SPIKE;
    spawnOrder[0] = 0;
    spawnOrder[1] = 3;
    spawnOrder[2] = 1;
    spawnOrder[3] = 2;
    spawnFreq = 150;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += ".......0.....0+";
    levelMap += ".0R.00...0D0.0.";
    levelMap += ".L0....0.0.....";
    levelMap += "..0.0000.0.00.0";
    levelMap += "0.......+.....L";
    levelMap += "0.0.0.U0.0.00.0";
    levelMap += "0...0.0D.0..0..";
    levelMap += "0D.00....00.0R.";
    levelMap += "+.....00p......";
    enemyBag[0] = SPIKE;
    enemyBag[1] = GRENADE;
    enemyBag[2] = SPIKE;
    spawnOrder[0] = 6;
    spawnOrder[1] = 0;
    spawnOrder[2] = 3;
    spawnOrder[3] = 2;
    spawnOrder[4] = 7;
    spawnOrder[5] = 4;
    spawnOrder[6] = 1;
    spawnOrder[7] = 5;
    spawnFreq = 150;
    spawnSimultaneous = 2.5;
    paintGoal = 50;
    matchTimer = 2000;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...............";
    levelMap += ".U.0*0*0*0.0.0.";
    levelMap += "V..**...**..+..";
    levelMap += ".0*0.0.0.0.R.0.";
    levelMap += "..*.+....***...";
    levelMap += ".0*0.L.0.0.0*0.";
    levelMap += "***.....+...***";
    levelMap += ".0.0.0.0.0.D.0.";
    levelMap += "......p........";
    enemyBag[0] = PLANE;
    spawnOrder[0] = 0;
    spawnOrder[1] = 3;
    spawnOrder[2] = 1;
    spawnOrder[3] = 2;
    paintGoal = 50;
    spawnSimultaneous = 2;
    spawnFreq = 270;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "....*.......<..";
    levelMap += ".00D0U0.2...00.";
    levelMap += ".<....0.....00.";
    levelMap += ".0000.0.00U..>.";
    levelMap += "....0.0........";
    levelMap += ".00.0V0.000.00.";
    levelMap += "..*......+0.L0*";
    levelMap += "^D0.0.0.000.0R.";
    levelMap += "...p...........";
    enemyBag[0] = SPIKE;
    enemyBag[1] = SLUG;
    enemyBag[2] = BRUSH;
    spawnOrder[0] = 1;
    spawnOrder[1] = 5;
    spawnOrder[2] = 3;
    spawnOrder[3] = 4;
    spawnOrder[4] = 2;
    spawnOrder[5] = 0;
    spawnFreq = 150;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "..............0";
    levelMap += ".D.00.00.00.0.L";
    levelMap += "...............";
    levelMap += "0.000..D.0..00.";
    levelMap += "0...........-..";
    levelMap += "R.0-0.00p.0.00.";
    levelMap += "...............";
    levelMap += ".00.0.00..0.U0.";
    levelMap += "...............";
    enemyBag[0] = FOURSPIKE;
    spawnOrder[0] = 4;
    spawnOrder[1] = 0;
    spawnOrder[2] = 2;
    spawnOrder[3] = 1;
    spawnOrder[4] = 3;
    spawnFreq = 180;
    spawnSimultaneous = 2.5;
    spawnAlt = false;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "..>...........+";
    levelMap += ".000.0000.00D00";
    levelMap += ".L.............";
    levelMap += ".0..0U000000...";
    levelMap += ".......<.......";
    levelMap += "........>....U.";
    levelMap += ".00.00000D00.0^";
    levelMap += "40R..........0.";
    levelMap += "..>.........p..";
    enemyBag[0] = BLOB;
    spawnOrder[0] = 0;
    spawnOrder[1] = 5;
    spawnOrder[2] = 3;
    spawnOrder[3] = 1;
    spawnOrder[4] = 2;
    spawnOrder[5] = 4;
    spawnFreq = 180;
    spawnSimultaneous = 3;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "+.....*....>...";
    levelMap += "00R.000U0..0R..";
    levelMap += ".>......*......";
    levelMap += "........00D0...";
    levelMap += "..0*00.........";
    levelMap += "..0300.....0^..";
    levelMap += "..L*0000D..0..0";
    levelMap += "......<....0..L";
    levelMap += "p.....>....*..0";
    enemyBag[0] = BLOB;
    enemyBag[1] = BLOB;
    enemyBag[2] = PLANE;
    spawnOrder[0] = 2;
    spawnOrder[1] = 0;
    spawnOrder[2] = 6;
    spawnOrder[3] = 1;
    spawnOrder[4] = 4;
    spawnOrder[5] = 5;
    spawnOrder[6] = 3;
    spawnFreq = 180;
    spawnSimultaneous = 2.5;
    paintGoal = 60;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += ".....w....<....";
    levelMap += "..U0.0.0.......";
    levelMap += ".....0.0WDW0WR.";
    levelMap += ".00000.........";
    levelMap += ".L.....000000..";
    levelMap += ".w...0V.....w..";
    levelMap += ".0...0..L.0.00^";
    levelMap += ".0U000..0...0R.";
    levelMap += "...>...p..0.W..";
    enemyBag[0] = BRUSH;
    enemyBag[1] = BRUSH;
    enemyBag[2] = BRUSH;
    spawnOrder[0] = 0;
    spawnOrder[1] = 1;
    spawnOrder[2] = 6;
    spawnOrder[3] = 2;
    spawnOrder[4] = 5;
    spawnOrder[5] = 3;
    spawnOrder[6] = 4;
    spawnFreq = 280;
    spawnSimultaneous = 2.5;
    paintGoal = 60;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "...0..>..W.R...";
    levelMap += ".05...U0.W...0V";
    levelMap += "....0..........";
    levelMap += "W.U000.000.00.W";
    levelMap += "V.wwwwwwwwwww.W";
    levelMap += "..0...0...0.R.W";
    levelMap += "......0...0....";
    levelMap += ".000..D.0.0....";
    levelMap += "........0..p...";
    enemyBag[0] = SPIKE;
    enemyBag[1] = TRUCK;
    enemyBag[2] = PLANE;
    enemyBag[2] = BLOB;
    spawnOrder[0] = 0;
    spawnOrder[1] = 4;
    spawnOrder[2] = 1;
    spawnOrder[3] = 3;
    spawnOrder[4] = 2;
    spawnFreq = 100;
    paintGoal = 55;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "..>..0....0..<.";
    levelMap += ".000.0..0...00.";
    levelMap += "...R....0U0....";
    levelMap += ".0.00.0........";
    levelMap += ".0..0.0..0..0.0";
    levelMap += ".........0..0^D";
    levelMap += "0.0.0.00.00.0..";
    levelMap += "R...0..<..L.00.";
    levelMap += "000p..000......";
    enemyBag[0] = FOURSPIKE;
    enemyBag[1] = BLOB;
    enemyBag[2] = BRUSH;
    enemyBag[3] = SLUG;
    enemyBag[4] = FOURSPIKE;
    spawnOrder[0] = 0;
    spawnOrder[1] = 4;
    spawnOrder[2] = 1;
    spawnOrder[3] = 3;
    spawnOrder[4] = 2;
    spawnFreq = 150;
    spawnSimultaneous = 2.5;
    spawnAlt = false;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "3.............a";
    levelMap += ".00U0V....000D.";
    levelMap += ".0....AAA..0...";
    levelMap += ".0.0..AAA..0.AA";
    levelMap += "...L....>....AA";
    levelMap += "^000p00.00U0.AA";
    levelMap += ".........00....";
    levelMap += ".000.0R..00....";
    levelMap += "a.......<.....4";
    enemyBag[0] = BLOB;
    enemyBag[1] = SPIKE;
    enemyBag[2] = FOURSPIKE;
    enemyBag[3] = SLUG;
    enemyBag[4] = GRENADE;
    enemyBag[5] = TRUCK;
    enemyBag[6] = PLANE;
    spawnOrder[0] = 0;
    spawnOrder[1] = 3;
    spawnOrder[2] = 1;
    spawnOrder[3] = 4;
    spawnOrder[4] = 2;
    spawnFreq = 150;
    paintGoal = 75;
    spawnSimultaneous = 3;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "0DDD+DDD+DDD+D0";
    levelMap += "+.............L";
    levelMap += "R.............L";
    levelMap += "R.............+";
    levelMap += "R......4......L";
    levelMap += "+.............L";
    levelMap += "R.............L";
    levelMap += "R......p......+";
    levelMap += "0U+UUU+UUU+UUU0";
    enemyBag[0] = BLOB;
    enemyBag[1] = SPIKE;
    enemyBag[2] = FOURSPIKE;
    enemyBag[3] = SLUG;
    enemyBag[4] = TRUCK;
    enemyBag[5] = PLANE;
    spawnOrder[0] = 9;
    spawnOrder[1] = 20;
    spawnOrder[2] = 11;
    spawnOrder[3] = 18;
    spawnOrder[4] = 0;
    spawnOrder[5] = 29;
    spawnOrder[6] = 19;
    spawnOrder[7] = 10;
    spawnOrder[8] = 8;
    spawnOrder[9] = 21;
    spawnOrder[10] = 13;
    spawnOrder[11] = 16;
    spawnOrder[12] = 1;
    spawnOrder[13] = 28;
    spawnOrder[14] = 17;
    spawnOrder[15] = 12;
    spawnOrder[16] = 7;
    spawnOrder[17] = 22;
    spawnOrder[18] = 14;
    spawnOrder[19] = 15;
    spawnOrder[20] = 2;
    spawnOrder[21] = 27;
    spawnOrder[22] = 6;
    spawnOrder[23] = 23;
    spawnOrder[24] = 11;
    spawnOrder[25] = 18;
    spawnOrder[26] = 3;
    spawnOrder[27] = 26;
    spawnOrder[28] = 12;
    spawnOrder[29] = 17;
    spawnFreq = 110;
    paintGoal = 50;
    spawnSimultaneous = 2.5;
}

n++;

if (level == n)
{
    TILE_DIM = 24;
    levelMap += "+00000...<....q";
    levelMap += "....00.000002..";
    levelMap += ".0...>....00.0.";
    levelMap += ".0.000.........";
    levelMap += ".0.0...0..0.00.";
    levelMap += "...0........00^";
    levelMap += ".....0.0..0....";
    levelMap += ".000p.....00.3.";
    levelMap += "..4...00..<....";
    paintGoal = 50;
}
