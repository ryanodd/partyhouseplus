if (!verify(o49_Game))
    exit;

timer++;

if (timer > 30)
    instance_destroy();

var xPos = true_round((x - 12) / 24);
var yPos = true_round((y - 12) / 24);

if (xPos < 0)
    xPos = 0;

if (yPos < 0)
    yPos = 0;

if (xPos > (o49_Game.BOARD_WIDTH - 1))
    xPos = o49_Game.BOARD_WIDTH - 1;

if (yPos > (o49_Game.BOARD_HEIGHT - 1))
    yPos = o49_Game.BOARD_HEIGHT - 1;

if (o49_Game.board[xPos][yPos] >= 0 && o49_Game.board[xPos][yPos] != o49_Game.BUMPER)
    o49_Game.board[xPos][yPos] = image_index;
