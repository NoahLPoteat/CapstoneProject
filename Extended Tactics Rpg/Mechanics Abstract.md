### Overall Abstract
an isometric / 2d world to explore with permadeath tactics combat. Broad and abstract build mechanics to promote large diversity between characters and units.

Explorable world with secrets to uncover and rare items to unlock.

### Character Slots
During the character select screen the user is prompted with 5 character slots.
Each of these may have a unique character tied to them.
Each slot shares meta progression bonuses, and unlocks.



### Death
At base the game is meant to perma-death, Meaning you can save at any of the rest points or even arbitrarily through the menu at any point. Upon party wipe though your character along with your progress will be taken.
As potential balances if your main unit goes down in a fight in case instant permadeath feel bad heres Two ideas
you may have your companions 'save' you by winning the battle. 

another is you (all other units share this system) will lie on the ground for 2 turn cycles, where either you must be resurrected 



I understand from a design perspective a LOT of people do not like permadeath, and while I want to make a piece of art I will love and hope others come to it I also want to allow people who may not to be able to enjoy the game as well.
To counteract this the game is permadeath by default, but upon character creation you may choose to opt out of the permadeath aspect of the game (see [[#Meta Progression]])

### Meta Progression
Death should feel meaningful, you will lose the progress on your character but you shouldn't feel like you had wasted your time in doing so. The meta progression will follow more of a system of easing (or hardening) your time in the game while not making the user too powerful. This would include more starting weapons, allowing the user to skip the quests for classes they've already obtained, new starting locations.
Along with this users can opt in to make their runs harder to gain a modifier for extra meta progression points.

All character slot types have access to feature based meta progression

#### Modifiers
I want the game to be accessible to those who may not wish to have permadeath, so in the modifiers there would be an option to permanently disable 

#### Earning
Meta progression points are earned when a character dies, the amount is determined through their exploits in their life. Exact numbers are undecided, but points can be earned through maxing out a classes level, reaching milestone levels such as 5 10 15 and finally 20. Being weighted towards the higher levels, each unique boss killed will also provide some.
finally some various world based achievements will provide points such as:
discovering each region (filling out the map)
killing EVERY boss
eating every food
things of this nature etc.



### Stats

There are 9 total stats
with 6 pertaining to character growth and 3 pertaining to weapons

The character are split into two categories, Body and Mind
Body : Strength     | Stamina   | Dexterity
Mind : Intelligence | Composure | Charisma

Str and Int are the Power Stats
Stam and Comp are the resistance / resilience stats
Dex and Cha are finesse stats

Weapon stats are split into Light Medium and Heavy

Classes and their abilities will typically scale off the character stats (occasionally an ability can scale off weapon stats)

While weapons and their respective abilities will scale with your weapon stats

Each stat has a max value of 60
The stats will be used as pre-requisites for things such as classes or weapons (weapons mainly scale off of their respective weapon stats but have room to scale off character stats)
The stats will also be used by the various active (and some rare passive abilities) to scale damage, range or any other scalable statistic.

Stat points are granted upon character level up. Current plan is for max character level to be 20 with 10 points per level leading to about 200 total SP to be split between the 9 stats
this would allow for 3 maxed stats and some change, or 2 with lots of change.
These numbers are prone to change while looking at balancing and playtesting however.

### Classes
Class structure follows a similar beat to FFT with a twist similar to Crystal Project
You gain access to classes through doing specific quests or actions around the world when you meet their requirements.
Classes start out at level 0, usually coming with some built in passives or actives.
As you level the classes you gain points that can be used to fill out a small skill tree specific to the class. Max level for each class is currently undecided but I imagine a number around 10 would be good.
These are designed with the user not being able to unlock all the nodes in mind, creating potential for multiple playstyles in one class.

Each class has a tier, 1 2 or 3
Tier 1 - Easiest to obtain, usually requiring a short simple quest with each major city having the start point for 2 or 3 of the tier 1 classes.

Tier 2 - A bit more elaborate, requiring a quest chain or active exploration to obtain. In return these provide a more complex playstyle.

Tier 3 - The most elaborate to obtain, requiring either long quest chains or esoteric multi-step puzzle/riddles to figure out. In return these classes have more complex skills and combinations. 

The tiers mainly denote rarity and difficulty of obtainment, a well made build using a tier one classes would be stronger than a poorly made one with tier threes. Though its 


Classes will have specified armor and weapon types

Each class will start at level 0, only granting you its innate skills. Classes that are much lower level than your current character level will also be granted bonus catch up xp (to help prevent grinding)

Each character has two class slots. 
An active class - Determines which weapon, and armor types they may have and the character gains all the innate skills, and their chosen skills from this class 

and a sub-class - The character may gain the innate skills and chosen skills from this class

At most these may only add up to being 4 tier points of classes (so you couldnt have a tier 3 and tier 2 class together as that would be 5)

The subclass tier also may not exceed your main classes tier

To promote build diversity and to make the early classes still useful later on, characters are able to multiclass (to a degree). Along with this units can change their chosen classes to any they have unlocked from save points.

The goal with this is to ultimately allow players to mix and match the various classes to create unique builds that cover different niches.

#### Class Ideas

Here is a list of ideas for a Tier 1 class for each stat

Str - Generic fighter / warrior archetype
Stam - Pugilist / Monk archetype
Dex - Street rat / rogue archetype
Int - Scholar
Comp - Herbalist
Cha - Jester 

### Free Roam -> Battle Grid Solver
Define a combat radius at progenation point
Rune a downward facing raycast loop in a sphere of that radius
Clamp all those rays to fit a grid, where each tile has a height and an A* 3d generated for it (tiles need to be on the ground)
Also check if the tile has anything its colliding with (such as a tree or something of the sort) and although not important at first if there is something in the way, ensure that thing blocking cant be a tile itself

^^ UPDATE

Instead of a sphere, we use a circle or another shape planar to the x y axis and send it upward

When the ray goes down, we document all terrain, form the grid with clamp and run it all into an A* 3D
We then go from progenation point and clean up the A* 3D and get rid of all the points that cant be reached in the battle

This should allow us to use a non tile based terrain with a tile based combat system.
Now I just have to see if it looks good