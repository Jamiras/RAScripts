// Lutter
// #ID = 38995

// $0022: [8-bit] Boss HP
function boss_hp() => byte(0x0022)

// $0080: [8-bit] Castle ID
function castle() => byte(0x0080)
castles = {
    0: "1",
    1: "1",
    2: "2",
    3: "3",
    4: "4",
    5: "4",
}

// $0082: [8-bit] Room ID
function room() => byte(0x0082)

// $0084: [8-bit] Weapon
//        0=None
//        1=Dirk
//        2=Shortsword
//        3=Bronze sword
//        4=Silver sword
//        5=Gold Sword
function char_weapon() => byte(0x0084)
weapon_none = 0
weapon_dirk = 1
weapon_shortsword = 2
weapon_bronze_sword = 3
weapon_silver_sword = 4
weapon_gold_sword = 5

weapons = {
    weapon_none: "No weapon",
    weapon_dirk: "Dirk",
    weapon_shortsword: "Shortsword",
    weapon_bronze_sword: "Bronze sword",
    weapon_silver_sword: "Silver sword",
    weapon_gold_sword: "Gold sword"
}

// $0085: [8-bit] Armor
//        0=None
//        1=Vest
//        2=Jerkin
//        3=Cuirass
//        4=Mail
//        5=Gold Mail
function char_armor() => byte(0x0085)
armor_none = 0
armor_vest = 1
armor_jerkin = 2
armor_cuirass = 3
armor_mail = 4
armor_gold_mail = 5

armors = {
    armor_none: "no armor",
    armor_vest: "vest",
    armor_jerkin: "jerkin",
    armor_cuirass: "cuirass",
    armor_mail: "mail",
    armor_gold_mail: "gold mail",
}

function char_shield() => byte(0x0086)
shield_none = 0
shield_wood = 1
shield_bronze = 2
shield_rock = 3
shield_silver = 4
shield_crystal = 5
shields = {
    shield_none: "no shield",
    shield_wood: "wood shield",
    shield_bronze: "bronze shield",
    shield_rock: "rock shield",
    shield_silver: "silver shield",
    shield_crystal: "crystal shield",
}

// $0088: [8-bit] Level
function char_level() => byte(0x0088)

// $0089: [8-bit] HP
function char_hp() => byte(0x0089)

// $008A: [8-bit] Max HP
function char_max_hp() => byte(0x008A)

// $0094: [16-bit] Money
function char_money() => word(0x0094)

// $0096: [16-bit] Exp
function char_exp() => word(0x0096)

rich_presence_conditional_display(castle() >= 8 || char_max_hp() == 0, "Titles")

rich_presence_conditional_display(castle() == 6, "Lv{0} victorious | ${1} | {2}, {3}, {4}",
    rich_presence_value("Level", char_level()),
    rich_presence_value("Money", char_money()),
    rich_presence_lookup("Weapon", char_weapon(), weapons),
    rich_presence_lookup("Armor", char_armor(), armors),
    rich_presence_lookup("Shield", char_shield(), shields)
)

rich_presence_display("Lv{0} in Castle {2} | ${1} | {3}, {4}, {5}",
    rich_presence_value("Level", char_level()),
    rich_presence_value("Money", char_money()),
    rich_presence_lookup("Castle", castle(), castles),
    rich_presence_lookup("Weapon", char_weapon(), weapons),
    rich_presence_lookup("Armor", char_armor(), armors),
    rich_presence_lookup("Shield", char_shield(), shields)
)

// ===== Room 0 =====
// * Drop to the second floor, then drop to the third when you'll land on a block between the bags of money.
// * Collect the left bag, then the right, then drop to the right.
// * Climb the ladder and collect the key.
// * Drop to the bottom floor and kill enough enemies to reach level 1 (8 EXP)
//   - You heal if you stand still. If you get low on health, run away and find somewhere to rest.
// * Climb up to the top and leave to the right.

// ===== Room 1 =====
// * Collect the two keys, then open the door on the left.
// * Press the button to make the ladder appear.
// * Climb the ladder to the second floor and get the Triangle power-up.
// * Drop to the middle floor and get the Vest from the chest.

achievement("A Piece of Animal Hide", "Acquire the Vest", 1,
    trigger = room() == 1 &&
              char_armor() == armor_vest &&
              prev(char_armor()) != armor_vest
)

// * Climb the ladder and leave to the right.

// ===== Room 2 =====
// * You can't fight while hanging from the chain, so wait for the enemies to come to you and kill them.
// * Shimmy across the roof and drop to the uppermost door. Go through and collect the Bread (heal).
// * Rest back to full health, then return.
// * Drop onto the platform and then enter the second door. Climb down the ladder and enter the third door.
// * Collect the Dirk.

achievement("Something Pointy", "Acquire the Dirk", 2,
    trigger = room() == 2 &&
              char_weapon() == weapon_dirk &&
              prev(char_weapon()) != weapon_dirk
)

// * Climb halfway up the left ladder and over to the bag of money.
// * Continue up the ladder and shimmy across above the bag of money.
// * Drop onto it, then drop onto the key.
// * Drop to the bottom floor and leave to the right.

// ===== Room 3 =====
// * Climb the ladder and head all the way to the right to push the button for the ladder.
// * Climb down the ladder and up the next ladder. Collect the Dirt.
// * Drop to the right, making sure to time it to land on solid ground.
// * Work your way laft and up to get the key.
// * Hang around and kill stuff until you reach level 2 (48 EXP).
//   - Remember that if you hold still, your health will regenerate.
// * Work your way back to the previous room.

// ===== Room 2 =====
// * Proceed left to the previous room.

// ===== Room 1 =====
// * Walk left to the door. While standing on the door, use the Dirt to fill the gap just to the lower left.
// * Unlock the door, then enter the door behind it.

// ===== Room 5 =====
// * Drop right, collecting the money. Go through the door, then back into the other door to return.
// * Cross the gap when it's safe to get the white key.
// * Drop all the way to the bottom and climb the ladder on the right.
// * Collect the first bag of money, then drop to the second floor, collecting a second bag of money.
// * Use the platform to get the Bread on the left.
// * Take the platform back, then drop to get the third bag of money and drop to a Honey (Health Boost).
// * Exit the room to the left.

// ===== Room 4 =====
// * Drop and unlock the door. Press the button to activate the ladder.
// * Climb the ladder and take the platform to the left. Drop onto the Shield.

achievement("Minor Protection", "Acquire the Wood Shield", 3,
    trigger = room() == 4 &&
              char_shield() == shield_wood &&
              prev(char_shield()) != shield_wood    
)

// * Drop and grab the Bread.
// * Climb the ladder and collect the two bags of money, then enter the door.

// ===== Room 0 =====
// * Drop down and enter the door on the bottom level.

// ===== Room 4 =====
// * Talk to the dwarf, then enter the door behind him.

// ===== Boss Battle =====
// * Walk up to lure the boss away from the bottom of the screen.
// * Run below the boss and hit the thing sticking out if its chest.
// * As it drops down, also drop down.
// * Before it pins you against the bottom, run to the bottom left corner.
// * Rest back to full health, then repeat.

achievement("Turtle Tank", "Defeat the Turtle Tank", 5, type="progression",
    trigger = room() == 4 &&
              boss_hp() == 0 &&
              prev(boss_hp()) != 0 &&
              char_hp() != 0
)

// * Re-enter the boss door.

// ===== Room 0 =====
// * Walk left

// ===== Room 3 =====
// * Climb the ladder and enter the door.

// ===== Room 7 =====
// * Run all the way left and grab the key.
// * Run to the bottom right, then up. Cross the dirt blocks to get the Shortsword from the chest.

achievement("From Thrust to Slash", "Acquire the Shortsword", 1,
    trigger = room() == 7 &&
              char_weapon() == weapon_shortsword &&
              prev(char_weapon()) != weapon_shortsword
)

// * Go left to the next room.

// ===== Room 6 =====
// * Grab the Honey (looks like a battery) for a speed boost.
// * Drop and hit the button.
// * Grab the bomb, then cross the top and go back to the previous room.

// ===== Room 7 =====
// * Use the bomb on the dirt square left of the knight (above and right of the two vines next to
//   each other in the center).
// * Push the button, then climb up into the next room.

// ===== Room 15 =====
// * Zig zag to the top. Climb left and get the first key, then down to the other key.
// * Zig zag back to the top, then leave to the right.

// ===== Room 12 =====
// * Go down the right side and press the button.
// * Drop left, and climb up to the sideways vine. Grab it.
// * Go back down and enter the door.

// ===== Room 8 =====
// * Climb up a bit and push the button.
// * Climb up the rest of the way to the top left.
// * Use the platform to get the key next to the princess.
// * Drop onto the next platform and go right through the door for the chest containing Jerkin

achievement("Now With Sleeves", "Acquire the Jerkin", 3,
    trigger = room() == 8 &&
              char_armor() == armor_jerkin &&
              prev(char_armor()) != armor_jerkin    
)

// * Use the vine in the empty space above the rightmost ladder and grab the green key.
// * Go down and enter the right door.

// ===== Room 12 =====
// * Work your way up to the top, then use the platform to leave to the right.

// ===== Room 13 =====
// * Run and drop right until you're on the bottom, then zig zag over to the button in the lower
//   right corner.
// * Climb up the new ladder and get the uppermost block powerup.
// * Time your fall to get the middle block powerup.
// * Then drop for the bottom block powerup.
// * Climb a little ways up the middle ladder, then drop left. Continue left for the vine powerup.
// * Go down and grab the key.
// * Go back to the top of the middle ladder and step right a couple spaces.
// * Use a block powerup in the gap, then exit to the right.

// ===== Room 14 =====
// * Climb down the rightmost vine and grab the right key.
// * Drop into the vanishing walls and grab the 5 Honeys (Speed, Power, HP, Intel, and Luck up).
// * Push the button.
// * Go left and grab the vine.
// * Drop and grab the next vine.
//   - You can farm the snails here if you want some extra exp. I recommend sticking around until
//     Lv 5 (600 EXP).
// * Climb up and grab the other key, then go into the green door.

// ===== Room 10 =====
// * Run left and press the button.
// * Fall down and grab the key.
// * Go down and shimmy across the chain for the other key.
// * Proceed left into the next room.

// ===== Room 9 =====
// * Go up and grab the key.
// * Go left THROUGH THE MIDDLE OF THE WALL (next to the vine).
// * Get on the platform. Push into the button to make sure it activates.
// * Climb up to the top left and across (Remember: you can't attack when hanging from chains).
// * Get the key.
// * Go back to the lower left and enter the door.

// ===== Room 13 =====
// * Work your way to the upper right and leave to the east.

// ===== Room 14 =====
// * Enter the top-right door.

// ===== Room 10 =====
// * Drop down a level and go right through the door.

// ===== Room 11 =====
// * Use the platform to cross the bottom, then work your way up to the top.
// * Push the button, then get the Bronze shield from the chest.

achievement("It Clangs", "Acquire the Bronze Shield", 4,
    trigger = room() == 11 &&
              char_shield() == shield_bronze &&
              prev(char_shield()) != shield_bronze    
)

// * Grind to Lv 7 (1568 EXP)
// * Enter the door.

// ===== Room 15 =====
// * Zig zag down to the door and enter it.

// ===== Room 11 =====
// * Grab the key, then talk to the man.
// * Proceed through the next door to fight the boss.

// ===== Boss Fight =====
// * Just run right up to the Red dot in the middle and walk back and forth across it.

achievement("Charge the Core", "Defeat Silver Gate", 5, type="progression",
    trigger = room() == 11 &&
              boss_hp() == 0 &&
              prev(boss_hp()) != 0 &&
              char_hp() != 0
)

// ====================
// ===== Castle 2 =====
// ====================

// ===== Room 0 =====
// * Cross over the trap doors and collect the key.
// * Kill the cockroaches, then climb the right ladder.
// * Shimmy across to the Dirt power-up.
// * Drop down for a Ladder power-up.
// * Drop down again for another Dirt power-up.
// * Climb up the left ladder and open the door.
// * Use the two Dirt power-ups to reach the vine and cross over.
// * Climb the ladder into the next room.

// ===== Room 8 =====
// * Climb the left ladder, shimmy over, and drop onto the key.
// * Climb back up and shimmy all the way across. Drop down the right side for the two bombs.
// * Drop and grab the Honey (speed boost).
// * Go back around and through the door into the room on the right.

// ===== Room 9 =====
// * Drop to the ground, and climb up the ladder.
// * Grab the Honey (speed boost) and the climb the second ladder.
// * Go left into the previous room.

// ===== Room 8 =====
// * Grab the key, rest up, then go back.

// ===== Room 9 =====
// * Fall to activate the button.
// * Climb up the first two ladders again, then drop to the right.
// * Grab the bomb, then climb up the next two ladders.
// * Unlock the door, and ride the platform to the next room.

// ===== Room 10 =====
// * Grab the key, then fall through the disappearing block to grab another Honey (hp boost).
// * Go back up and fall through the disappearing block to land on the platform.
// * Drop off to the right, then go push the button.
// * Climb up the new ladder, then zig-zag down to the key.
// * Go all the way left, stepping over the snails in the pits.
// * Go down the ladder.

// ===== Room 2 =====
// * Grab the bomb.
// * Go down and unlock the door. Collect the Cuirass behind it.

achievement("No Sleeves, but Metal", "Acquire the Cuirass", 3,
    trigger = room() == 2 &&
              char_armor() == armor_cuirass &&
              prev(char_armor()) != armor_cuirass    
)

// * Climb back up to the top and shimmy over to fall onto the ladders.
// * Zig-zag up the ladders, then shimmy through the door and into the next room.

// ===== Room 3 =====
// * Zig-zag fall through the holes to get to the button. Then rest up.
// * Climb the short ladder, step into the disappearing tile square, and place a bomb in the space just to the right.
// * Climb the ladder into the next room.

// ===== Room 11 =====
// * Climb up to the top and grab the Magnet power-up.
// * Shimmy over to the door. Press up to go in before you fall.

// ===== Room 15 =====
// * Drop off the left side and grab the Honey (hp boost).
// * Climb partially down the ladder, then step left to land on the disappearing block to get the Bread.
//   - Stepping off the bottom of the ladder will pass through the floor.
// * Step left into the next room.

// ===== Room 14 =====
// * Collect the key and money, then go push the button.
// * Climb the leftmost ladder and get the upperleft key.
// * Proceed left into the next room.

// ===== Room 13 =====
// * Drop down, open the door, and push the button.
// * Go up and collect the Honey (luck boost).
// * Climb the middle ladder and get the green key.
// * Climb the right ladder and return to the previous room.

// ===== Room 14 =====
// * Collect the key (automatic), then climb up the ladder and return to previous room.

// ===== Room 13 =====
// * Drop onto the platform, and ride it across.
// * Climb the left ladder and exit to the left.

// ===== Room 12 =====
// * Climb down the ladders to get the key and push the button.
// * Go back up and through the door in the upper left.
// * Enter the portal door.

// ===== Room 8 =====
// * Go up the ladders to the right and fall through the fake brick onto the button.
// * Repeat on the right side to get the green key.
// * Proceed through the right portal door.

// ===== Room 12 =====
// * Ride the platform to the ladders.
// * Zig-zag up the ladders and shimmy across the ceiling.
// * Climb down the ladder, unlock the door, and proceed to the next room.

// ===== Room 4 =====
// * Shimmy all the way right across the ropes and drop to the middle ropes.
// * Use them to drop into the right alcove and push the button.
// * Walk left through the fake wall. Climb the left ladder to the Honey (intelligence boost).
// * Go back around and shimmy across the top ropes. Drop to the middle ropes.
// * Climb the right ladder, grab the key, and exit right.

// ===== Room 5 =====
// * Climb down the ladder, then up the other ladder.
// * Place a bomb just above the button, then fall onto the button.
// * Collect the three bombs.
// * Use a bomb in the weak spot at the bottom of the two right ladders.
// * Climb up the rightmost ladder and exit right.

// ===== Room 6 =====
// * Go down and collect the key.
// * Go back up and to the right. Fall onto the weak blocks and go left until you fall through the rope.
// * Get the money, then zig-zag up and the back down to the other money.
// * Zig-zag to the right again and push the button.
// * Leave to the right.

// ===== Room 7 =====
// * Collect the two ladder pieces and place them in the lower left gap.
// * Climb up and push the button.
// * Go right for another ladder piece, then up and left to the yellow key.
// * Place two ladder pieces there to climb up to the Bread, ladder piece, and green key.
// * Use a bomb to get out, then go back to the previous room.

// ===== Room 6 =====
// * Work your way back to the left side of the room.
// * Use a bomb to destroy one of the weak walls in the upper left, then get the Bronze Sword from behind the green door.

achievement("Like Shiny Rust", "Acquire the Bronze Sword", 4,
    trigger = room() == 6 &&
              char_weapon() == weapon_bronze_sword &&
              prev(char_weapon()) != weapon_bronze_sword    
)

// * Go back to the right.

// ===== Room 7 =====
// * Climb up three ladders going right.
// * Go left and collect the ladder piece.
// * Go up to the rope and shimmy over to the ladder, then up into the next room.

// ===== Room 15 =====
// * Zig-zag up and down the ladders to get to the button.
// * Push it, then go up and through the portal door.

// ===== Room 11 =====
// * Use the platform to get the key and talk to the guy.
// * Swim down and get the two keys.
//   - Note that you take damage while swimming.
// * Proceed down into the next room.

// ===== Room 3 =====
// * Shimmy left and get the Honey (speed boost) behind the door.
// * Fall onto the next Honey (power boost).
// * Fall down, then climb the ladder (don't bother talking to the lady - she just says "the color is different")
// * Exit to the left.

// ===== Room 2 =====
// * Go left and push the button.
// * Climb up the ladder and get the magnet and bombs (just keep pushing left to fall through fake blocks).
// * Bomb the space two left of the chest, then walk through the fake wall next to the chest for the Rock Shield.

achievement("It Must Be Really Hard", "Acquire the Rock Shield", 3,
    trigger = room() == 2 &&
              char_shield() == shield_rock &&
              prev(char_shield()) != shield_rock    
)

// * Bomb the space below where the chest was to get out.
// * Shimmy left and proceed to the next room.

// ===== Room 1 =====
// * Grab the potion.
// * Go all the way to the upper left corner, then take the platform across to the bombs and green key.
// * Fall onto the next platform and then drop right to get two ladder pieces.
// * Use three ladders to reach the button.
// * Fall through the double disappearing tiles to get the ladder piece on the lower floor.
// * Climb back up the right ladder, go across and through the lower left door and up to the key.
// * Use four bombs on the weak walls, then proceed left.

// ===== Room 0 =====
// * Go through the door and push the button.
// * Go up and get the white key.
// * Zig-zag through the middle section, grabbing a bomb and Bread.
// * Go up to the next room.

// ===== Room 8 =====
// * Go through the right portal door.

// ===== Room 12 =====
// * Ride the platform to the ladders, take them to the ropes, and then down the ladders to the next room.

// ===== Room 4 =====
// * Shimmy across the ropes and go right into the next room.

// ===== Room 5 =====
// * Climb the right ladder.
//   - This is a good place to grind a couple levels. You have an advantage attacking down, so kill the tanks
//     as they climb the ladder. Aim for level 12 (7488 EXP)
// * Go right into the next room.

// ===== Room 6 =====
// * Drop right, then zig-zag through to the next room.

// ===== Room 7 =====
// * Exit to the upper right, remembering to use the ropes to cross the gap.

// ===== Room 15 =====
// * Zig-zag through the ladders into the portal door.

// ===== Room 11 =====
// * Swim down to the next room

// ===== Room 3 =====
// * Go to the bottom of the middle ladder.
// * Bomb the space next to the ladder, then the space next to it.
// * The next four weak walls are fake. Just walk through them, then enter the door to fight the boss.

// ===== Boss Fight =====
// * Stay barely above it as it comes towards you, then dive down and ram into it's backside.
//   When you get close to the edge of the screen, move up again to dodge it as it comes in.
//   Repeat until only the head remains, then attack it from the front.
//   If you get low on health, consume a bread.

achievement("From Behind", "Defeat Insector", 5, type="progression",
    trigger = room() == 3 && castle() == 2 &&
              boss_hp() == 0 &&
              prev(boss_hp()) != 0 &&
              char_hp() != 0
)

// ====================
// ===== Castle 3 =====
// ====================

// ===== Room 8 =====
// * For 124G, the man will show you which block is fake.
// * Swim down to the right and go down through the second from the right block.
// * Go left and push the button.
// * Go through the lower-right hole and grab the key.
// * Return and go through the upper-right hole.

// ===== Room 9 =====
// * Go into the portal door.

// ===== Room 13 =====
// * Go down and left a bit for a ladder piece.
// * Push the button in the middle right.
// * Climb the right ladder and enter the portal door.

// ===== Room 9 =====
// * Climb down the ladder, but not off the bottom. Instead, step left and hit the button.
// * Climb back up the ladder and grab the potion. Step left from the potion into a fake block to get two bags of coins.
// * Climb back up the ladder and walk left to the middle ladders. Climb them to the top-middle of the room.
// * Grab the Honey (speed up) and proceed to the top of the ladder.
// * Take one step right of the ladder and use a potion on the fake block two above the key. That turns it into a real
//   block and you can step over it to fall onto the chest for the Silver Shield.

achievement("Is It Polished Like a Mirror?", "Acquire the Silver Shield", 3,
    trigger = room() == 9 &&
              char_shield() == shield_silver &&
              prev(char_shield()) != shield_silver    
)

// * Step left to fall onto the key.
// * Step right twice to get the other two bags of money.
// * Climb the right ladder again and go right into the next room.

// ===== Room 10 =====
// * Push up or down to "activate" the room.
// * When the disappearing block appears, run over and grab the bag of money.
// * Drop through the disappearing block.
// * Step right and wait for the block below you to disappear. Then step left again to fall onto the Honey (int boost).
// * Use the platform to get to the other side, then go down into the next room.

// ===== Room 2 =====
// * Climb down the left ladder, collecting the bag of money, honey (HP boost), and Bread.
// * Climb back to the top and enter the topmost portal door.

// ===== Room 6 =====
// * Collect all eight bags of money. There are lots of fake bricks, but its not difficult.
// * Go left into the next room.

// ===== Room 5 =====
// * Climb the ladders to the top. Shimmy over and go through the door for the Pyramid power-up.
// * Go left for the key.
// * Step right a bit and fall through the disappearing block onto the ladder piece.
// * Step into the teleport (bullseye thing).
//   If you get trapped in the dead-end (?), surrender.
//   If you leave the room to the left, you have to go all the way up through five platforms to get back into this room.
// * Climb up the ladders again and fall into the third section (so you can get to the second teleport).
// * Repeat for the other two ladder pieces. 
//   It's generally quicker to surrender after getting the piece than to run through the gauntlet in the next room.
// * Go left (preferably from the top exit).

// ===== Room 4 =====
// * Just do whatever you need to to exit from the upper left.

// ===== Room 7 =====
// * Shimmy across the top, step over the disappearing block, and shimmy to the upper left corner.
// * Fall all the way down to the button. Surrender before leaving the room (or you have to loop all the way back around).
// * Shimmy across again. Wait for the disappearing block by the keys to appear, then drop to land near the bombs.
//   Quickly grab the two bombs, then time it to drop onto the block by the keys and grab them.
// * The guy gives a hint for the boss (destroy the airships).
// * There's a fake block on both sides of the door and below it.
// * Use a bomb just to the right of the door, then put a ladder piece where it was.
// * Climb across the ladder and enter the door before you fall.

// ===== Room 3 =====
// * Climb the lower right ladder and push the button.
// * Climb up the ladder into the next room.

// ===== Room 11 =====
// * Without falling into the water, go to the left side and collect the four Honeys: luck, speed, power, and hp.
// * Climb up the upperright ladder and grab the potion.
// * Go across the disappearing tiles and leave to the left.

// ===== Room 10 =====
// * Go through the door and drop to the next level.
// * Use a potion on the square one right and one down from where you landed (two left and one down from the chest).
// * Cross over and collect the Silver Sword from the chest.

achievement("A Pointy Thing of Semi-Precious Metal", "Acquire the Silver Sword", 4,
    trigger = room() == 10 &&
              char_weapon() == weapon_silver_sword &&
              prev(char_weapon()) != weapon_silver_sword    
)

// * Fall through the disappearing hole and grab the bomb.
// * Climb up and push the button.
// * Drop through the rope on the left side and work your way around to leave through the bottom.

// ===== Room 2 =====
// * Enter the topmost door.

// ===== Room 6 =====
// * Use the leftmost ladder to go up into the next room.

// ===== Room 14 =====
// * Push the button.
// * Climb the nearby ladder and shimmy across the roof.
// * Drop in the rightmost column to fall through a Bread and land on a Potion.
// * Climb back up and go right into the next room.

// ===== Room 15 =====
// * Use the platform to reach the door.
// * Go through and spend some time killing these mole-things. They're worth 47XP each.
//   - Just stand next to the water on the top level and let them spawn to your left. Kill all four, then move next
//     to the water again. After they respawn, kill them and move back. Repeat until you're level 15 (14400XP).
// * To cross the water, just fall in and jump up to the ropes on either side.
// * When you're done, leave the room to the right.

// ===== Room 12 =====
// * Climb up the right ladder. Fall onto the top and climb down for the Potion.
// * Climb up the right ladder again. Cross over to the left side and grab the other Potion.
// * Step off the left side and fall onto the button.
// * Climb up the right ladder again. Cross over to the left side and climb the new ladder to the Bread.
// * Climb down the left area and fall off onto the moving platform as it goes right.
// * Climb up the middle ladder and use one ladder to reach the Copter.
// * Leave the room to the right.

// ===== Room 13 =====
// * Work your way to the upper right and enter the portal door.

// ===== Room 9 =====
// * Go down into the next room.

// ===== Room 1 =====
// * Go left and get the key.
// * Fall down and get the bomb.
// * Go to the right side of the room and into the middle.
// * Zig-zag up the ladders to get the ladder piece.
// * Go to the lower left corner.
// * Use the ladder one space above you (one down and right from the exit).
// * Climb the ladders and leave to the left.

// ===== Room 0 =====
// * Fall down and grab the bomb.
// * Climb the left ladder and shimmy over to the next ladder.
// * Go down and right to the next ladder.
// * Shimmy left at the top and then across the middle rope.
// * Climb the last ladder and then go left through the door for the white key.
// * Cross over to the Flight powerup, then suicide back to the entrance and leave to the right.

// ===== Room 1 =====
// * Climb up and out through the top.

// ===== Room 9 =====
// * Go through the upper-right portal door.

// ===== Room 13 =====
// * Go right into the next room.

// ===== Room 14 =====
// * Go down into the next room.

// ===== Room 6 =====
// * Go left into the next room.

// ===== Room 5 =====
// * Climb up the ladders and go left from the top exit.

// ===== Room 4 =====
// * Shimmy across the top and leave to the left.

// ===== Room 7 =====
// * Go into the portal door.

// ===== Room 3 =====
// * Climb down the ladder and up the left ladder.
// * Step left, then use the Flight power-up (helicopter).
// * Fly all the way to the left wall.
// * Use a ladder in your current space and the one above you.
// * Grab the Bread.
// * Use two more ladders to reach the existing ladder in the upper left.
// * Go through the door for the Mail.

achievement("A Thousand Tiny Links", "Acquire the Mail", 4,
    trigger = room() == 3 &&
              char_armor() == armor_mail &&
              prev(char_armor()) != armor_mail    
)

// * Go right through the two doors and into the white door.
//   - The copter should still be active.
// * Kill the things along the ceiling first.
// * Rest up, then hack at the body of the dinosaur. 
//   - If you get low on health, go back up and rest.

achievement("The Stationary Behemoth", "Defeat the Silver Dragon", 5, type="progression",
    trigger = room() == 3 && castle() == 3 &&
              boss_hp() == 0 &&
              prev(boss_hp()) != 0 &&
              char_hp() != 0
)

// ====================
// ===== Castle 4 =====
// ====================

// ===== Room 15 =====
// * Cross over and get the yellow key.
// * Go back to the right side and kill the spaceship as it exits the door. It's worth 55XP per kill.
//   - Grind to Lv16 (17408XP)
// * Make a run through the lower left exit.

// ===== Room 14 =====
// * Go through the door and collect the Gold Mail.

achievement("A Mesh of Precious Metal", "Acquire the Gold Mail", 2,
    trigger = room() == 14 &&
              char_armor() == armor_gold_mail &&
              prev(char_armor()) != armor_gold_mail    
)

// * Rest until your energy is full, then head back to the previous room.

// ===== Room 15 =====
// * Go back to the top and enter the portal door.

// ===== Room 11 =====
// * Get the nearby key. You'll probably want to rest up again.
// * Run all the way left through the door and push the button.
// * Climb down the right ladder and shimmy along the chain so you can drop onto the bombs.
//   - After collecting the three bottom ones and the one you fell through, suicide out. It's
//     more efficient to spend money than to waste ladder pieces or bombs.
// * Drop onto the other two bombs and suicide again.
//   - You should have suicided three times and collected all six bombs.
//   - If you time it right, you can get an alien into the pit and walk around on top of it to
//     collect the other bomb, saving one suicide.
// * Shimmy left across the other chain and drop onto the yellow key.
// * Fall through the disappearing blocks to land next to the Magnet.
// * Grab it, then step left (back where you landed).
// * Use a bomb left one space, then bomb the two spaces below that to reach the lower left ladder.
// * Climb down into the next room.

// ===== Room 3 =====
// * Continue left into the next room.

// ===== Room 2 =====
// * Fall into the first disappearing block, then go right until you fall, then step left to fall all the way.
//   - You can talk to the man to see the actual paths.
// * Exit right.

// ===== Room 3 =====
// * Get the lower right key, then climb up and get the upper right key.
// * Shimmy across the chain and drop when you're above the two honey pots (both Power).
// * Walk left and fall, then left to the bag of money.
// * Climb back to the top and fall right to get the other bag of money.
// * Exit left.

// ===== Room 2 =====
// * Exit left.

// ===== Room 1 =====
// * Climb up to the first floor.
// * Run left and fall onto the two bags of money. Fall right onto the key.
// * Climb back to the first floor, then use the middle ladder to climb to the third.
// * Continue climbing right to get to the Bread.
// * Walk left falling through two floors, up the next ladder, then up the ladder just to the right.
// * Proceed left into the next room.

// ===== Room 0 =====
// * Talk to the man and buy the Lantern (for half your money!).
// * Grab the key. Then go all the way left and climb the ladder.
// * Go all the way right, climb the ladder, and kill the green blobs.
// * Run right. Two blobs should get stuck in the 2x2 pit. If not, kill more until they do.
// * Climb up the right ladder and use the platform to cross to the left.
// * At the top of the ladder, use a helicopter to fly over and grab the key.
// * Fly back and over the captured blobs to cross over the pit and fall onto the button.
// * Loop back around and climb up into the next room.

// ===== Room 8 =====
// * You can use your Light here, but if you follow these instructions, you won't need to. It's more useful in the next room.
// * Step up once, then go as far right as you can, then as far up as you can.
// * Go left as far as you can (falling once), then all the way down, left, and up to a Honey (Luck).
// * Go all the way down, right, down, right to be at the first wall you encountered.
// * Climb up the ladder, step left once, then up the next ladder.
// * Step right for a yellow key.
// * Go all the way left, up, right, down, and right to another Honey (HP).
// * Go all the way left, then all the way up. Go down twice, then right.
// * Go all the way right, down, right, and up. Step down once and go all the way right, down, and left to a button.
// * Go all the way right, up, left, up, and right into the next room.

// ===== Room 9 =====
// * Another dark room. You can use a Light here, or try to follow these instructions:
// * Right once. Down twice. Three right. Up once. Left once. Up once (Bread).
// * There's another bread in the lower right corner, but don't worry about it unless you've used a Light.
// * From the first Bread: Right once (fall). Right three times. Up. Right twice (fall). Right to the wall. 
//   Up. Right into the next room.

// ===== Room 10 =====
// * Fall down. Run all the way to the right to push the button.
// * Climb up the right ladder, grabbing the Dirt powerup and the Lantern.
// * Walk left until you fall, then step right to get the yellow key.
// * Climb back up, walk left until you fall, then step left and right for the rightmost potion.
// * Climb back up, walk left until you fall, then step left and left for two of the middle potions.
// * Now repeat the process on the left side:
//   - Drop left for the yellow key
//   - Drop right, then left for the left potion
//   - Drop right, then right for the last potion
// * Climb back up, fall like usual, and ride the platform to the green door. Enter it.

// ===== Room 14 =====
// * Climb and shimmy your way up the left side and leave to the left (we'll grab the powerups later).

// ===== Room 13 =====
// * Open the door and push the button.
// * Collect the keys and the bomb.
// * Climb to the top and use a Dirt powerup to reach the chest containing the Gold Sword.

achievement("The Precious Metal Slasher", "Acquire the Gold Sword", 4,
    trigger = room() == 13 &&
              char_weapon() == weapon_gold_sword &&
              prev(char_weapon()) != weapon_gold_sword    
)

// * Exit the room to the left.

// ===== Room 12 =====
// * Climb the ladder and go right through the door. Grab the green key from the previous room and return.
// * Go down and right, back into the previous room.

// ===== Room 13 =====
// * Go through the upper right exit.

// ===== Room 14 =====
// * Drop onto the Dirt powerup.
// * Cross over to the right side and shimmy into the right exit.

// ===== Room 15 =====
// * Open the green door and grab the white key.
// * Go back to the previous room.

// ===== Room 14 =====
// * Drop onto the Bread.
// * Kill the tank-things until you reach level 18 (24624XP).
//   - You can hang from the ladders in the middle of the room to rest. They can't get you there.
// * Proceed left into the next room.

// ===== Room 13 =====
// * Go left again.

// ===== Room 12 =====
// * Climb up the ladder to the first floor. Stand on the left side and wait for a beetle to fall past.
//   - Step on the beetle and cross over to the left side of the room.
// * Use a bomb to reach the left ladder. Climb up and grab the Dirt powerup.
// * Climb back down and leave through the bottom.
//   - The button just adds a ladder to get to the lower left side of the room. I think you're supposed
//     to somehow cross over the top instead of using the beetle as a stepping stone.

// ===== Room 4 =====
// * Climb down and get the Bread.
// * Zig-zag across the bottom to get to the right side of the room.
// * Climb up and collect the two Honeys (both are Speed).
// * Climb back down and go right into the next room.

// ===== Room 5 =====
// * Climb up the right ladder and fall down each of the others to collect the six keys.
// * Grind to Lv 20 (33600XP)
//   - When you get low on health, go into the right room and rest up there. 
// * Go right into the next room.

// ===== Room 6 =====
// * Fall down into the first pool. Go down through the fake block up and right from the Bread.
// * Collect the Bread, then push the button.
// * Climb up the ladder, and push right through the fake walls until you reach the rightmost ladder.
// * Proceed through the doors to get the green key. Be wary of the disappearing blocks.
// * Go right into the next room.

// ===== Room 7 =====
// * Work your way through the green door, then rest until full.
// * Swim through the middle and grab the Crystal Shield from the chest.

achievement("A Protective Prism", "Acquire the Crystal Shield", 4,
    trigger = room() == 7 &&
              char_shield() == shield_crystal &&
              prev(char_shield()) != shield_crystal    
)

// * Rest to full, then swim through the rest of the room, leaving to the upper right.

// ===== Room 15 =====
// * Quickly move to the door, but don't enter.
// * Rest to full.
// * Enter the door.
//   - Run around behind him. When he squats, attack his heels.
//   - Use a Bread when you get low on health.
//   - Hit the dragon in the neck as it bends over, then dodge the fireballs.

achievement("The Fiery Foe", "Defeat Beeton", 10, type="win_condition",
    trigger = room() == 15 && castle() == 5 &&
              boss_hp() == 0 &&
              prev(boss_hp()) != 0 &&
              char_hp() != 0
)











