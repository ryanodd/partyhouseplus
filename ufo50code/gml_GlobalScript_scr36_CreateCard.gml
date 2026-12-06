function scr36_CreateCard(arg0)
{
    card = instance_create(0, 0, o36_Card);
    card.type = arg0;
    card.visible = false;
    card.image_index = scrIRandomRange(1, 3);
    
    switch (card.type)
    {
        case CHAR_ROLODEX_EXIT:
            card.sprite_index = s36_RolodexExit;
            card.name = scrString("exit");
            break;
        
        case CHAR_DIVIDER:
            card.sprite_index = s36_Divider;
            card.name = scrString("divider");
            break;
        
        case CHAR_DIVIDER_BANNED:
            card.sprite_index = s36_DividerBanned;
            card.name = scrString("divider");
            break;
        
        case CHAR_EXPAND:
            card.moneyCost = 2;
            card.sprite_index = s36_Expand;
            card.name = scrString("expand");
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_COOL_BUDDY_M:
            card.cost = 2;
            card.popularity = 1;
            card.sprite_index = s36_GoodBuddyM;
            card.name = scrString("char_old_friend");
            card.oldfriend = true;
            break;
        
        case CHAR_COOL_BUDDY_M_2:
            card.cost = 2;
            card.popularity = 1;
            card.sprite_index = s36_GoodBuddy2M;
            card.name = scrStringExt("char_old_friend", 0, 10, 0);
            card.oldfriend = true;
            break;
        
        case CHAR_COOL_BUDDY_F:
            card.cost = 2;
            card.popularity = 1;
            card.sprite_index = s36_GoodBuddyF;
            card.name = scrStringExt("char_old_friend", 0, 10, 0);
            card.oldfriend = true;
            break;
        
        case CHAR_COOL_BUDDY_F_2:
            card.cost = 2;
            card.popularity = 1;
            card.sprite_index = s36_GoodBuddy2F;
            card.name = scrStringExt("char_old_friend", 0, 10, 0);
            card.oldfriend = true;
            break;
        
        case CHAR_WILD_FRIEND_M:
            card.cost = 1;
            card.popularity = 2;
            card.troublemaker = 1;
            card.sprite_index = s36_WildFriendM;
            card.name = scrStringExt("char_wild_buddy", 0, 10, 0);
            break;
        
        case CHAR_WILD_FRIEND_F:
            card.cost = 1;
            card.popularity = 2;
            card.troublemaker = 1;
            card.sprite_index = s36_WildFriendF;
            card.name = scrStringExt("char_wild_buddy", 0, 10, 0);
            break;
        
        case CHAR_WILD_FRIEND_M_2:
            card.cost = 1;
            card.popularity = 2;
            card.troublemaker = 1;
            card.sprite_index = s36_WildFriendM2;
            card.name = scrStringExt("char_wild_buddy", 0, 10, 0);
            break;
        
        case CHAR_WILD_FRIEND_F_2:
            card.cost = 1;
            card.popularity = 2;
            card.troublemaker = 1;
            card.sprite_index = s36_WildFriendF2;
            card.name = scrStringExt("char_wild_buddy", 0, 10, 0);
            break;
        
        case CHAR_RICH_FRIEND_M:
            card.cost = 3;
            card.money = 1;
            card.sprite_index = s36_RichFriendM;
            card.name = scrStringExt("char_rich_pal", 0, 10, 0);
            break;
        
        case CHAR_RICH_FRIEND_F:
            card.cost = 3;
            card.money = 1;
            card.sprite_index = s36_RichFriendF;
            card.name = scrStringExt("char_rich_pal", 0, 10, 0);
            break;
        
        case CHAR_MONKEY:
            card.cost = 3;
            card.popularity = 4;
            card.troublemaker = true;
            card.sprite_index = s36_Monkey;
            card.name = scrStringExt("char_monkey", 0, 10, 0);
            break;
        
        case CHAR_ROCK_STAR:
            card.cost = 5;
            card.popularity = 3;
            card.money = 2;
            card.troublemaker = true;
            card.sprite_index = s36_Rockstar;
            card.name = scrStringExt("char_rock_star", 0, 10, 0);
            break;
        
        case CHAR_MR_POPULAR:
            card.cost = 5;
            card.popularity = 3;
            card.bring = 1;
            card.troublemaker = false;
            card.sprite_index = s36_MrPopular;
            card.name = scrStringExt("char_mr_popular", 0, 10, 0);
            break;
        
        case CHAR_TICKET_TAKER:
            card.cost = 4;
            card.popularity = -1;
            card.money = 2;
            card.troublemaker = false;
            card.sprite_index = s36_TicketTaker;
            card.name = scrStringExt("char_ticket_taker", 0, 10, 0);
            break;
        
        case CHAR_CATERER:
            card.cost = 5;
            card.popularity = 4;
            card.money = -1;
            card.troublemaker = false;
            card.sprite_index = s36_Caterer;
            card.name = scrStringExt("char_caterer", 0, 10, 0);
            break;
        
        case CHAR_HIPPY:
            card.cost = 4;
            card.popularity = 1;
            card.peacekeeper = true;
            card.sprite_index = s36_Hippy;
            card.name = scrStringExt("char_hippy", 0, 10, 0);
            break;
        
        case CHAR_SECURITY:
            card.cost = 4;
            card.money = 0;
            card.bounce = 1;
            card.bring = 0;
            card.troublemaker = false;
            card.peacekeeper = false;
            card.sprite_index = s36_Security;
            card.name = scrStringExt("char_security", 0, 10, 0);
            break;
        
        case CHAR_DOG:
            card.cost = 4;
            card.popularity = 2;
            card.troublemaker = false;
            card.peacekeeper = false;
            card.peek = 1;
            card.sprite_index = s36_Dog;
            card.name = scrStringExt("char_watch_dog", 0, 10, 0);
            break;
        
        case CHAR_COMEDIAN:
            card.cost = 5;
            card.money = -1;
            card.full = 5;
            card.sprite_index = s36_Comedian;
            card.name = scrStringExt("char_comedian", 0, 10, 0);
            break;
        
        case CHAR_DANCER:
            card.cost = 7;
            card.dancer = 1;
            card.sprite_index = s36_Dancer;
            card.name = scrStringExt("char_dancer", 0, 10, 0);
            break;
        
        case CHAR_DRIVER:
            card.cost = 3;
            card.phone = true;
            card.sprite_index = s36_Driver;
            card.name = scrStringExt("char_driver", 0, 10, 0);
            break;
        
        case CHAR_AUCTIONEER:
            card.cost = 9;
            card.money = 3;
            card.sprite_index = s36_Auctioneer;
            card.name = scrStringExt("char_auctioneer", 0, 10, 0);
            break;
        
        case CHAR_WRESTLER:
            card.popularity = 2;
            card.cost = 9;
            card.bounce = 1;
            card.sprite_index = s36_Wrestler;
            card.name = scrStringExt("char_wrestler", 0, 10, 0);
            break;
        
        case CHAR_GRILLMASTER:
            card.popularity = 2;
            card.cost = 5;
            card.reshuffle = 1;
            card.sprite_index = s36_Grillmaster;
            card.name = scrStringExt("char_grillmaster", 0, 10, 0);
            break;
        
        case CHAR_PHOTOGRAPHER:
            card.popularity = 1;
            card.cost = 5;
            card.money = -1;
            card.photo = 1;
            card.sprite_index = s36_Photographer;
            card.name = scrStringExt("char_photographer", 0, 10, 0);
            break;
        
        case CHAR_CUPID:
            card.popularity = 1;
            card.cost = 8;
            card.matchmaker = 1;
            card.sprite_index = s36_Cupid;
            card.name = scrStringExt("char_cupid", 0, 10, 0);
            break;
        
        case CHAR_CELEBRITY:
            card.popularity = 2;
            card.money = 3;
            card.cost = 11;
            card.bring = 2;
            card.sprite_index = s36_Celebrity;
            card.name = scrStringExt("char_celebrity", 0, 10, 0);
            break;
        
        case CHAR_PRIVATE_I:
            card.popularity = 2;
            card.money = -1;
            card.cost = 4;
            card.phone = 1;
            card.sprite_index = s36_PrivateI;
            card.name = scrStringExt("char_private_i", 0, 10, 0);
            break;
        
        case CHAR_GANGSTER:
            card.popularity = 0;
            card.troublemaker = true;
            card.money = 4;
            card.cost = 6;
            card.sprite_index = s36_Gangster;
            card.name = scrStringExt("char_gangster", 0, 10, 0);
            break;
        
        case CHAR_MASCOT:
            card.popularity = 1;
            card.cost = 5;
            card.schoolpride = true;
            card.sprite_index = s36_Mascot;
            card.name = scrStringExt("char_mascot", 0, 10, 0);
            break;
        
        case CHAR_INTROVERT:
            card.popularity = 1;
            card.cost = 4;
            card.introvert = true;
            card.sprite_index = s36_Introvert;
            card.name = scrStringExt("char_introvert", 0, 10, 0);
            break;
        
        case CHAR_COUNSELOR:
            card.cost = 7;
            card.reform = true;
            card.sprite_index = s36_Counselor;
            card.name = scrStringExt("char_counselor", 0, 10, 0);
            break;
        
        case CHAR_STYLIST:
            card.cost = 7;
            card.money = -1;
            card.upgrade = true;
            card.sprite_index = s36_Stylist;
            card.name = scrStringExt("char_stylist", 0, 10, 0);
            break;
        
        case CHAR_GAMBLER:
            card.troublemaker = true;
            card.popularity = 2;
            card.money = 3;
            card.cost = 7;
            card.sprite_index = s36_Gambler2;
            card.name = scrStringExt("char_gambler", 0, 10, 0);
            break;
        
        case CHAR_BARTENDER:
            card.popularity = 1;
            card.troubleMoneyBonus = 2;
            card.cost = 11;
            card.sprite_index = s36_Bartender;
            card.name = scrStringExt("char_bartender", 0, 10, 0);
            break;
        
        case CHAR_WRITER:
            card.popularity = 1;
            card.troublePopBonus = 2;
            card.cost = 8;
            card.sprite_index = s36_Writer;
            card.name = scrStringExt("char_writer", 0, 10, 0);
            break;
        
        case CHAR_CLIMBER:
            card.popularity = 0;
            card.entranceBonus = 1;
            card.cost = 12;
            card.sprite_index = s36_Climber;
            card.name = scrStringExt("char_social_climber", 0, 10, 0);
            break;
        
        case CHAR_SPY:
            card.cost = 8;
            card.money = 2;
            card.peek = true;
            card.sprite_index = s36_Spy;
            card.name = scrStringExt("char_spy", 0, 10, 0);
            break;
        
        case CHAR_CUTE_DOG:
            card.cost = 7;
            card.popularity = 2;
            card.peacekeeper = true;
            card.sprite_index = s36_CuteDog;
            card.name = scrStringExt("char_cute_dog", 0, 10, 0);
            break;
        
        case CHAR_MAGICIAN:
            card.cost = 5;
            card.popularity = 1;
            card.magicSwap = true;
            card.sprite_index = s36_Magician;
            card.name = scrStringExt("char_magician", 0, 10, 0);
            break;
        
        case CHAR_ATHLETE:
            card.cost = 6;
            card.popularity = 1;
            card.money = 1;
            card.reshuffle = true;
            card.sprite_index = s36_Athlete;
            card.name = scrStringExt("char_athlete", 0, 10, 0);
            break;
        
        case CHAR_HOST:
            card.cost = 5;
            card.popularity = 1;
            card.greet = true;
            card.sprite_index = s36_Host;
            card.name = scrStringExt("char_greeter", 0, 10, 0);
            break;
        
        case CHAR_WEREWOLF:
            card.cost = 5;
            card.popularity = 4;
            card.werewolf = true;
            card.sprite_index = s36_Werewolf1;
            card.name = scrStringExt("char_werewolf", 0, 10, 0);
            break;
        
        case CHAR_CHEERLEADER:
            card.cost = 5;
            card.popularity = 1;
            card.refresh = true;
            card.sprite_index = s36_Cheerleader;
            card.name = scrStringExt("char_cheerleader", 0, 10, 0);
            break;
        
        case CHAR_ALIEN:
            card.cost = 40;
            card.prestige = 1;
            card.sprite_index = s36_Alien;
            card.name = scrStringExt("char_alien", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_DINOSAUR:
            card.cost = 25;
            card.prestige = 1;
            card.prestigeLow = true;
            card.troublemaker = true;
            card.sprite_index = s36_Dinosaur;
            card.name = scrStringExt("char_dinosaur", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_LEPRECHAUN:
            card.cost = 50;
            card.prestige = 1;
            card.money = 3;
            card.sprite_index = s36_Leprechaun;
            card.name = scrStringExt("char_leprechaun", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_GENIE:
            card.cost = 55;
            card.prestige = 1;
            card.prestigeLow = true;
            card.phone = true;
            card.sprite_index = s36_Genie;
            card.name = scrStringExt("char_genie", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_MERMAID:
            card.cost = 35;
            card.prestige = 1;
            card.bring = 1;
            card.prestigeLow = true;
            card.sprite_index = s36_Mermaid;
            card.name = scrStringExt("char_mermaid", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_DRAGON:
            card.cost = 30;
            card.money = -3;
            card.prestige = 1;
            card.sprite_index = s36_Dragon;
            card.name = scrStringExt("char_dragon", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_GHOST:
            card.cost = 45;
            card.prestige = 1;
            card.prestigeLow = true;
            card.bounce = true;
            card.sprite_index = s36_Ghost;
            card.name = scrStringExt("char_ghost", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_UNICORN:
            card.cost = 45;
            card.prestige = 1;
            card.prestigeLow = true;
            card.peacekeeper = true;
            card.sprite_index = s36_Unicorn;
            card.name = scrStringExt("char_unicorn", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_SUPERHERO:
            card.cost = 50;
            card.prestige = 1;
            card.popularity = 3;
            card.sprite_index = s36_Superhero;
            card.name = scrStringExt("char_superhero", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
        
        case CHAR_THE_HOST:
            card.cost = 60;
            card.prestige = 4;
            card.popularity = 30;
            card.sprite_index = s36_Amy;
            card.name = scrStringExt("char_the_host", 0, 10, 0);
            card.supply = STORE_SUPPLY + 1;
            break;
    }
    
    return card;
}
