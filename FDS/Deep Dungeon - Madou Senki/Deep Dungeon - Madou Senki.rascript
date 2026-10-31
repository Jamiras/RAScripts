// Deep Dungeon: Madou Senki
// #ID = 32980
//
// MD5: 88d9ab9ed750e198c6d0696a5ddb1f1d (JP 1.1)
// MD5: d3869ba43603aed4ef4951fad84e7235 (EN 1.0)

// MAPS: https://strategywiki.org/wiki/Deep_Dungeon:_Madou_Senki/

// When loading (mesen) press R1 to switch sides. Do not press L1, it causes "disk error"

// To save: While in the dungeon, press Select to bring up the save menu, then select Save Game

// https://strategywiki.org/wiki/Deep_Dungeon:_Madou_Senki/Gameplay
// LV	EXP	HP	AP	AC	Suggested Floor
// 01	0000	020	01	00	Floor 1
// 02	0020	030	02	00	
// 03	0060	040	02	00	Floor 2
// 04	0130	050	03	00	Floor 3
// 05	0230	060	03	00	
// 06	0370	080	03	01	
// 07	0550	100	04	01	Floor 4
// 08	0780	120	04	01	
// 09	1060	140	04	01	
// 10	1400	160	05	01	
// 11	1800	190	05	02	Floor 5
// 12	2270	220	06	02	
// 13	2810	250	06	02	
// 14	3430	290	07	02	Floor 6
// 15	4130	330	07	02	
// 16	4920	370	08	03	Floor 7
// 17	5800	420	08	03	
// 18	6770	470	09	03	Floor 8
// 19	7830	520	09	03	
// 20	8910	620	10	03	
// 21	9990	720	10	03	
// --- XP goes above 10000, but only shows the last four digits. There are no further levels.


// Rations (200g) put an enemy to sleep [perfume]
// Sacred Ash (400g) prevents an enemy from casting spells [voice threat]
// Thunder (300g) paralyzes an enemy
// Pebble (100g) does damage porportional to player's level
// Wood (800g) does big damage, but often misses [tome]
// Cloth (800g) warps back to town or the 3F merchants [warp clothes]

function loc_x() => byte(0x0065)
function loc_y() => byte(0x0066)
function loc_floor() => byte(0x0067)
floors = {
    0: "In town",
    1: "Floor 1",
    2: "Floor 2",
    3: "Floor 3",
    4: "Floor 4",
    5: "Floor 5",
    6: "Floor 6",
    7: "Floor 7",
    8: "Floor 8",
}

function level() => byte(0x0070)
function in_game() => level() != 0

function gold() => word(0x0078)

function armor() => byte(0x007C)
armors = {
    0: "no armor",
    1: "leather clothes", // 40g, town
    2: "chain armor",     // 80g, town
    3: "scale armor",     // 200g, town/3F
    4: "iron armor",      // 700g, town/3F
    5: "magic armor",     // ???
    6: "Ruu's armor",     // defeat, 5F
}

function weapon() => byte(0x007D)
weapons = {
    0: "no weapon",
    1: "delicate blade", // 80g, town
    2: "copper blade",   // 120g, town
    3: "battle spear",   // 200g, town
    4: "hand axe",       // 400g, town
    5: "iron sword",     // 800g, 3F
    6: "battle axe",     // 1000g, 3F
    7: "banish blade",   // 3000g, 3F
    8: "Ruu's sword",    // defeat, 6F
}

function shield() => byte(0x007E)
shields = {
    0: "no shield",
    1: "wood shield",    // 20g, town
    2: "leather shield", // 40g, town
    3: "scale shield",   // 100g, town
    4: "iron shield",    // 500g, 3F
    5: "large shield",   // 800g, 3F
    6: "Ruu's shield",   // defeat, 4F
}

function enemy_hp() => word(0x00A2)

function pregame_state() => word(0x0052)
pregame_char_select = 0x6d4e
pregame_char_name = 0x6d0b
pregame_prologue = 0x2b61

pregame_states = {
    pregame_char_select: "Selecting a character",
    pregame_char_name: "Creating a character",
    pregame_prologue: "Reading the prologue",
}

rich_presence_conditional_display(!in_game(), "{0}",
    rich_presence_lookup("Pregame", pregame_state(), pregame_states, fallback="Titles")
)

rich_presence_display("Level {0} | {1} | {2}g, {3}, {4}, and {5}",
    rich_presence_value("Level", level()),
    rich_presence_lookup("Floor", loc_floor(), floors),
    rich_presence_value("Gold", gold()),
    rich_presence_lookup("Weapon", weapon(), weapons),
    rich_presence_lookup("Armor", armor(), armors),
    rich_presence_lookup("Shield", shield(), shields)
)

function at_location(floor, x, y) => in_game() && loc_floor() == floor &&
                                     loc_x() == x && loc_y() == y

function item_acquired(id) => any_of(range(0x0080, 0x0085), a => byte(a) == id) && 
                              all_of(range(0x0080, 0x0085), a => prev(byte(a)) != id)
item_compass = 0x01
item_crystal = 0x02
item_key = 0x09
item_map = 0x0A
item_ship = 0x0B
item_mark = 0x0C
item_crown = 0x0D
item_dagger = 0x0E

// NEW GAME
// * Buy Battle Spear (200g)
// * Descend
// - Turn right (face east)
// - Go to the second door on the left and go through it and the door behind it.
// - Examine the trash to find money and easy monsters.
// - If you encounter a bear, run away.
// - Head back to the entrance.
// - When you leave and return, the trash respawns.
// - Repeat this until you have 100g, then buy a Scale shield
// - If you ever drop below 5HP, spend 7g at the inn to refill your HP.
// - You can also buy bread to restore a random amount of HP in the dungeon.
//   Holy water cures poison. You won't need it for a few floors.
// - Repeat this until you have 200g, then buy a Scale armor
// - Repeat this until you have 400g, then buy a Hand axe
//   You do get some money back for trading in your old equipment.
// - You should invest 60g in a Holy Water. It's the only way to cure poison in the dungeon.
//   You can also cure poison by staying at the inn.

achievement("First Steps", "Gain your first level", 2,
    trigger = in_game() && level() == 2 && prev(level()) == 1
)

// - Once you have the above equipment and at least 5 breads:
// * Venture to the second floor
// - From entrance (facing north):
//   Forward twice. Right. Forward (through door) to wall. Left.
//   Forward past door on right. Right at first hallway past door.
//   Forward to door on right. Right. Enter. 
//   Forward. Right. Forward. Enter. Forward. Right. Forward. Down.
// * The only thing on the second floor worth your time is the map merchant, and we have better
//   things to spend our money on for now.
// * The ladder to floor 3 is right next to the ladder from floor 1.
// - Just hang out near the stairs fighting stuff and running back to town until you reach
//   level 5 (230xp).

achievement("Fledgling Adventurer", "Reach level 3", 3,
    trigger = in_game() && level() == 3 && prev(level()) == 2
)

achievement("Novice Adventurer", "Reach level 5", 5,
    trigger = in_game() && level() == 5 && prev(level()) == 4
)

// * On floor 3, face west, and go forward through the door to a wall.
// - Turn right, and proceed north through three doors, then east through a fourth.
// - Follow the tunnel to a dead end. Examine the ground to find the key.

achievement("A Simple Key", "Acquire the key", 5,
    trigger = at_location(3, 5, 3) && item_acquired(item_key)
)

// - This key lets you open the door immediately north of the entrance on the first floor
//   which provides a direct route all the way to the merchants on floor 3. It's not really
//   any shorter than winding through floors 1 and 2, but you can't get lost on the way.
// * Now it's time for more grinding. Return to the floor 3 stairs.
// * Go all the way east (to the door, but not through it). Turn left.
// - Go north through the door and enter the second door on the left for more trash. 
// - Then enter the door on the right as you go back out for another trash pile.
// - Finally, go down the western tunnel and into the first door on the right. There's
//   two piles of trash here, then go through two doors, turn left and return to the ladder.
// - The trash respawns on returning to the floor, so do that unless you need to go back to
//   town to rest.
// * Continue to farm this loop until you reach level 6 (370XP).
// * Once you hit level 6, start east from the ladder and this time go through the door.
// - Walk to the wall, then turn north. Go one space away from the next door and save.
// - Step north and fight the thief (or whatever it happens to be). If it's a thief, you'll
//   get 80g for defeating it. If it's an undead soldier, you'll get 100g.
// - If you still have most of your HP, go through the door, down the ladder and come back to
//   kill it again. If you're low on HP and don't have, or don't want to use bread, head out
//   and rest at the inn.
// * Once you have 1000g, go the entrance and take the locked door around to the 3F merchants.
// - Buy a battle axe from the weapon shop (northwest shop of the merchant area).
// * Go back and continue to farm the thief until you have 800g, then buy the Tome (Wood) from
//   town [note: the menu scrolls]. Used as an item, it casts the Blast spell, which will usually
//   kill an enemy, but takes one HP to cast. But a dead enemy can't hit you, so a guaranteed
//   loss of 1 HP is better than a random loss of 2-20HP.
// * Continue to grind to 3000g, then buy the banish blade from the 3F merchants.
// * If you haven't made level 9 yet, that should be your next goal (1060XP).

// * Then, head down into floor 4.
// - Note that Death Flies can poison you. You must use a Holy Water to cure it, so it's usually
//   best to just run away from them.
// - Follow the east passage south until you come across a door.
// - Go south through the door, then west into the graveyard.

achievement("Pay Your Respects", "Visit all 10 gravestones in the graveyard (in one session)", 5,
    trigger = unless(!in_game()) &&
              unless(loc_floor() != 4) &&
              measured(tally(10, once(loc_x() == 0x03 && loc_y() == 0x10),
                                 once(loc_x() == 0x04 && loc_y() == 0x13),
                                 once(loc_x() == 0x07 && loc_y() == 0x13),
                                 once(loc_x() == 0x0E && loc_y() == 0x13),
                                 once(loc_x() == 0x02 && loc_y() == 0x16),
                                 once(loc_x() == 0x0B && loc_y() == 0x16),
                                 once(loc_x() == 0x0C && loc_y() == 0x19),
                                 once(loc_x() == 0x0F && loc_y() == 0x19),
                                 once(loc_x() == 0x07 && loc_y() == 0x1C),
                                 once(loc_x() == 0x10 && loc_y() == 0x1C))
    )
)

// - Go forward all the way to the west wall, then follow that north, then east a bit to an
//   opening on the left. Turn and go through it.
// - Proceed to the northwest corner of the level where you get to fight a piece of equipment!
 
achievement("Shield of Ruu", "Acquire the Shield of Ruu", 10, type="progression",
    trigger = at_location(4, 2, 1) && shield() == 6 && prev(shield()) < 6
)
 
achievement("Junior Adventurer", "Reach level 10", 5,
    trigger = in_game() && level() == 10 && prev(level()) == 9
)

// - At some point, you'll go back to town to resupply. If you haven't already, buy the Tome.
// - You should also buy a Cloth. It's a spell that warps you back to the last inn you stayed
//   at, but has a chance to randomly trap you in a wall (bug?). Make sure to save before you
//   use it.

// * At around level 11 (1800XP), and with the Tome, it's time to move on to floor 5.
// - From where you fought the shield, head south a couple paces, east eight paces, then north.
// * Take the stairs down to floor 5.
// - Turn west and go down the hallway. There are five traps to step over.

achievement("It's Only a Model", "Acquire the ship", 10, type="progression",
    trigger = at_location(5, 1, 1) && item_acquired(item_ship)
)

// - After getting the boat, walk across the traps again and return to floor 4.
// - Go to the southwest corner of floor 4 and down the stairs.
// - Go east a bit and north to a riverbank. Use the boat, the follow the path to the next room.

achievement("Was That Supposed to Be a Hoard?", "Collect the 12 piles of gold on floor 5", 5,
    trigger = in_game() && never(loc_floor() != 5) &&
              never(byte(0x0006) != 0) && // prevent counting while the floor is loading
              measured(tally(12,
                  once(byte(0xc2a6) == 0), once(byte(0xc2a7) == 0), once(byte(0xc2a8) == 0),
                  once(byte(0xc2c6) == 0), once(byte(0xc2c7) == 0), once(byte(0xc2c8) == 0),
                  once(byte(0xc2e6) == 0), once(byte(0xc2e7) == 0), once(byte(0xc2e8) == 0),
                  once(byte(0xc306) == 0), once(byte(0xc307) == 0), once(byte(0xc308) == 0)))
)

// - Go back to floor 4.
// - Head northeast in the cemetary to find another set of stairs going down to floor 5.
// * Just hang out around the ladder and grind to level 13 (2810XP).
// * Go north twice, then west until you come to a gap in the north wall. Step into
//   it and use the boat.
// - Proceed all the way north, all the way east, then north and east again to land.
// - Move forward through the door, then south through the next. Continue straight to the boss.
// - The armor seem to be immune to magic (I missed 6 times in a row).

achievement("Armor of Ruu", "Acquire the Armor of Ruu", 10, type="progression",
    trigger = at_location(5, 18, 9) && armor() == 6 && prev(armor()) < 6
)

// - Go back to the water (north, then west, use boat) and continue west, south and east.
//   The ladder to floor 6 is behind the door.
// * On floor 6, you may encounter a druid asking for bread. Don't give him any,
//   as he doesn't give you anything in return.
// - Note that fire spirits can paralyze you. If you're less than half HP, try to run from them.
// - Grind to level 15 (4130xp). If things are too tough, go ahead and grind on floor 5.

achievement("Senior Adventurer", "Reach level 15", 5,
    trigger = in_game() && level() == 15 && prev(level()) == 14
)

// - Head south and west, looking for a door to the south.
// - Go through it, then east and north around the outer hallway.
// - As you go west, there will be a door to the north. Go through it.
// - Face west and proceed through a door. Continue until you run into the next boss.

achievement("Sword of Ruu", "Acquire the Sword of Ruu", 10, type="progression",
    trigger = at_location(6, 6, 3) && weapon() == 8 && prev(weapon()) < 8
)

// - Even with the Ruu's sword, it's still often more efficient to just use Blast.
// - Grind to level 17 (5800xp)

// * There are entrances to floor 7 in the southwest and southeast corners.
// - The southwest one is easier to get to. From the floor 5 ladder:
//   South, west to door. South through door. West to door (but not in). North to
//   next door and west through it. West a few paces to southernly hallway.
//   South until side hallways stop. Go in the last westerly hallway.
//   All the way west. All the way south.
// * On floor 7:
//   - Fire spirits are immune to blast and run away when hit (you'd think they'd be worth
//     a lot of XP if you actually kill them, but no...)
//   - Demon eye can cast paralyze.
// - Head east until the left wall disappears. Follow it north until you get a message
//   about the demon's lair.
// - Go a couple steps west, then straight north through a door.
// - Go all the way west down the hallway, and through a couple doors so you're moving east.
// - Go north into the fourth door.

achievement("The Missing Crown", "Find the crown", 5,
    trigger = at_location(7, 14, 8) && item_acquired(item_crown)
)

// - Two more rooms to the east is "Princess Etna", but there's something odd about her.
//   When you try to talk to her, she changes into a Fire Demon.
// - The next door (three past the crown, or seven from the start of the hallway) leads
//   into the northern section of the floor. Use the crystal if you're unsure which door
//   to enter. You'll see a second door when you enter the right one.
// - Keep going and you'll encounter a Shadow Knight. It's worth 255XP, and is the best
//   way to level up for endgame. Unforunately, there's only the one, and there's quite
//   a bit of dungeon to backtrack through to reset it.
// - Continue down the hallway and enter the seventh door (three from the end).
// - Inside you'll find the real Princess Etna. Speak to her or give her the crown to proceed.
//   WARNING: Do not accidentally attack her!
//   NOTE: if you don't have the crown, she just ignores you. Trying to speak or examine
//   her just sits in the menu in an infinite loop. You can press B to leave the menu
//   and walk away.

achievement("I'll Be Waiting at the Castle", "Rescue the Princess", 10,
    trigger = at_location(7, 8, 1) && byte(0x0087) == 0xFF && prev(byte(0x0087)) != 0xFF
)

// - Teleport back to town.
// * Go back to floor 7 and after encounting the "demon's lair" warning, go straight north.
// - Agree to examine the stone figure, then defeat it.
// - In the "empty" room behind it, examine the ground to find the Mark Ring.

achievement("Magic Symbol", "Acquire the Mark", 10, type="progression",
    trigger = at_location(7, 16, 13) && item_acquired(item_mark)
)

// - Now go kill the Shadow Knight and leave the floor. Make the loop a few times until you
//   reach level 20 (8910XP).

achievement("Master Adventurer", "Reach level 20", 5,
    trigger = in_game() && level() == 20 && prev(level()) == 19
)

// * Go to the town on floor 3 and stand in the center of town.
// - Use the Mark to teleport to floor 8.

// A druid on floor 6 says to use the Mark on the third floor to reach somewhere secret.
// "Take the Mark and look inside the four columns in the third floor town"
achievement("The Four Columns", "Find the eighth floor", 5, type="progression",
    trigger = in_game() && loc_floor() == 8 && prev(loc_floor()) == 3
)

// - Go all the way south, then all the way west to a door. Go in.
// - Follow the hallway all the way north, then enter the door to the south as you move west.
// - Keep going through the rooms until you find a lever. Throw it.
// - Go back through all the rooms to the hallway. Continue west and south.
// - After entering the first door, go all the way east and enter the next door.
// - Go east around the wall, but don't enter the next door. Instead, go south and enter that door.
// - Get the dagger. It remembers how much damage your last Blast spell did, and does that much
//   damage without consuming HP and does not miss.
//   Use Blast until you get a value around 200, then only use the dagger from there out,
//   including against the final boss!
//   NOTE: if Blast misses, the dagger will remember 0 damage. It will still block spells, but the
//   damage component will be gone until the next time Blast lands.

achievement("Echoing Blade", "Acquire the dagger", 5,
    trigger = at_location(8, 9, 27) && item_acquired(item_dagger)
)

// - Back in the short hallway with three doors, go south through the westernmost one.
// - Follow the hallway until you get teleported.
// - Eat bread until you're almost fully healed. At ~600 HP, you should be able to defeat him
//   before you need to eat in battle.
// - Step to the opposite corner of the room to fight the final boss.
//   - If you give him back his stuff (yes option), the game instantly ends.
//   - He has 999 health. 
//   - Use the dagger once to prevent him from casting spells (and do N damage).
//     His only spell is Dormir (puts you to sleep), but it rarely lands.
//   - Just keep using the dagger until he dies (5-20 turns, depending on N).
//   - If you try to use magic against him (i.e. Book->Blast), the dagger stops working.
//     Besides, he's immune, so it will never land anyway. If you do end up in this state,
//     or you don't have the dagger, just attack him until he dies.
//   - If you drop below 200 health, eat bread.

achievement("What Was Yours is Now Mine", "Defeat the ruler of the underworld", 25,
    type="win_condition",
    trigger = at_location(8, 22, 4) &&
              once(enemy_hp() == 999) &&
              never(loc_x() != 22) &&
              never(loc_y() != 4) &&
              (enemy_hp() == 0 || enemy_hp() >= 0x8000)
)


// Compass (500g) floor 3 [also in town and 3F mall] - shows coordinates
achievement("Medieval GPS", "Purchase the compass", 5,
    trigger = in_game() && item_acquired(item_compass)
)

// Crystal (500g) floor 2 [also in town and 3F mall] - shows map
achievement("Better than Graph Paper", "Purchase a crystal", 5,
    trigger = in_game() && item_acquired(item_crystal)
)

