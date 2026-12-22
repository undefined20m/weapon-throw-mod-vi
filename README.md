# Weapon Throw for GTA VI

Throw the gun, bat or tool in your hands at people, windows and cars. A story mode mod, written as a Luau script for [VISE](https://github.com/letilav0/VISE). Version 0.41.5.

It uses only the game's own animations and sounds, and changes no game files.

## What you need

- Game build 1.0.2.1
- [VISE](https://github.com/letilav0/VISE) 0.9.0 or newer. 0.9.7 is recommended, and needed for some controllers. Throwing was tested with 0.9.0. The mod also loads on 0.9.7.
- A runner that VISE supports. It was tested with VODKA 0.8.1 only.

For single player only.

## Install

1. Close the game.
2. Download the ZIP from [Releases](https://github.com/undefined20m/weapon-throw-mod-vi/releases) and open it.
3. Copy the `scripts` folder from it into your runner folder, the one that holds the runner's `.exe` and VISE's own `scripts` folder. For VODKA that is the folder with `vodka.exe`. Let Windows merge the two `scripts` folders.

The files end up like this:

```text
<runner folder>/
  scripts/
    weapon_throw.luau
    weapon_throw/    pictures, readme, licence
```

Mod managers: use one that can put files into the runner folder. If yours puts everything into a `mods` folder, install by hand, because VISE doesn't look for scripts there.

To update, copy the new files over the old ones. Your settings are kept.

## Controls

| Action | Keyboard and mouse | Controller |
|---|---|---|
| Throw | Hold right click, press **T** | Hold LT and press a button you choose in the menu (off at first) |
| Pick up a thrown weapon | **Tab**, next to it | LB, next to it |

Open **F4 or Insert → Extensions & Custom Menus → Weapon Throw** and choose a button. Hold **LT / L2** and press it to throw. **Off** keeps keyboard throwing enabled. Pick up with **LB / L1**. Existing bindings carry over.

The floating **Weapon Throw** window has the same binding and all other settings.

To change a key, click it under **Keys** in the menu and press the new one. Esc leaves it as it was. Controller buttons work the same way. The keys for walking, the mouse buttons for aiming and shooting, and the keys that open the menu can't be chosen.

## What it does

- It arcs toward the crosshair, breaks windows, dents cars and bounces off walls. Throws at people in vehicles travel straight.
- To throw during a slide, hold aim and press **T** or your configured throw button. Slide 0.36.3 or newer coordinates the hand swing and release, including in Focus. With Slide 0.36.0 the usual standing throw still plays.
- A hit to the head knocks people down, and some stay down. A pistol to the body makes them stumble. Anything bigger knocks them over.
- People in cars and on motorcycles can be hit too. A closed side window or windscreen breaks, and the weapon goes on to whoever sits behind it. A knocked-out driver's car rolls to a stop.
- Knives, grenades and balls keep the game's own throw.

**Your weapons come back.** The weapons you carried when the game loaded count as yours. Throw one and it returns to your wheel after 15 seconds, with everything fitted to it, or sooner if you pick it up. Any other weapon stays on the floor. To change which is which, throw or hold a weapon and tick **is mine: comes back** in the menu.

## Settings

**Main**

| Setting | Default | Range | What it does |
|---|---|---|---|
| On | on | on / off | Turns the whole mod on or off. |

**Keys**

| Setting | Default | Range | What it does |
|---|---|---|---|
| Throw key | T | any key | Press it while you aim to throw what you hold. |
| Throw button, controller | off | off or a button | The same for a controller, while you hold LT. Off until you choose a button. |
| The game's pick-up key | Tab | any key | Set this to the key that picks things up in your game, if it isn't Tab. On a controller it is LB. |

**Your weapons**

| Setting | Default | Range | What it does |
|---|---|---|---|
| Your weapon comes back (s) | 15 | 1 to 300 | Seconds until a weapon of yours returns to your weapon wheel. |
| Back sooner if you walk up to it | off | on / off | It also returns as soon as you walk up to it, without a key. |
| Picked up: into your hand | on | on / off | A weapon you pick up goes into your hand. |
| Pick-up animation | on | on / off | You bend down for it. |
| Show gun names on the floor | on | on / off | Close to a thrown weapon of yours you see its name and the pick-up key. |
| From afar too, with an arrow | off | on / off | The name with an arrow, also from far away. |
| Icon when a gun isn't back yet | on | on / off | A crossed-out gun shows when you choose a weapon that isn't back yet. |

**People**

| Setting | Default | Range | What it does |
|---|---|---|---|
| Damage, body | 40 | 0 to 300 | Health points a pistol takes with a hit to the body. People have about 100 to 150. |
| Damage, head | 100 | 0 to 300 | The same for the head. |
| Rifle: damage x pistol | 1.5 | 1 to 4 | How much more damage a rifle or shotgun does. Submachine guns and tools get part of it, machine guns more. |
| Rifle: force x pistol | 1.8 | 1 to 4 | The same for how hard it pushes. |
| Small weapon, body | they stumble | they stumble / they flinch / they fall over / only hurts | What a pistol, revolver, flare gun or stun gun does to someone it hits in the body. |
| Pistol, head: out for a while (%) | 35 | 0 to 100 | Chance that a pistol to the head knocks someone out for a while. |
| Pistol, head: out for good (%) | 35 | 0 to 100 | Chance that they don't get up again. |
| Pistol, head: dies (%) | 3 | 0 to 100 | Chance that it kills. |
| Bigger, head: out for good (%) | 100 | 0 to 100 | Chance that a bigger weapon to the head knocks someone out for good. Otherwise they are out for a while. |
| Bigger, head: dies (%) | 25 | 0 to 100 | Chance that a bigger weapon to the head kills. |
| Bigger, body: fatal blow (%) | 2 | 0 to 100 | Chance that a hit to the body kills. Pistols have a quarter of it. |
| Stay on the ground (s), 0 = never | 3 | 0 to 10 | How long people you knock over stay down. |
| Run off or fight back | on | on / off | People you hit run away or attack you, instead of standing there. |
| Fight back (%) | 25 | 0 to 100 | How many of them attack. |
| No slow motion from other mods | on | on / off | Some fight mods slow time on a head hit. This undoes it for your throws. |

**Sound**

| Setting | Default | Range | What it does |
|---|---|---|---|
| Impact sound | Gun being charged | Gun being charged / Charged, first click / Charged, second click / Trigger click / Magazine, first click / Magazine, second click / None | The sound of the weapon itself. You hear it when you choose it. |
| Head hit close by: louder | 2 | 0 to 3 | 0 is normal, 3 is loudest. |
| Car hit by it | Kick and knock | Kick and knock / Kick / Knock / Thump / None | The sound of a car body that is hit. |
| Walls, floor, glass hit by it | on | on / off | The game's own sound of whatever it hits. |

**Flight**

| Setting | Default | Range | What it does |
|---|---|---|---|
| Breaks glass, pushes loose things | on | on / off | It breaks windows and moves loose objects. |
| Dents in cars | 1 | 0 to 4 | Size of the dents in cars. 0 is none. |

<details>
<summary>More settings</summary>

| Setting | Default | Range | What it does |
|---|---|---|---|
| Out for a while: about (s) | 12 | 3 to 60 | How long "out for a while" is, roughly. |
| Throw speed (m/s) | 32 | 15 to 60 | Base speed for a pistol. Heavier weapons launch more slowly. |
| Flies straight for (m) | 12 | 0 to 60 | Base distance where the arc returns to the aim line. A nearby target can extend it. |
| Drop after that, 1 = real | 1.5 | 0.5 to 4 | How fast it falls after that. |
| Bigger ones slow down sooner, 0 = not | 1 | 0 to 3 | Heavy weapons lose speed and drop earlier. 0 treats all the same. |
| Bounce | 0.3 | 0 to 1 | How much it springs back from walls. |
| Spin | 9 | 0 to 40 | How fast it turns in the air. |
| Aim help, 1 = normal | 1 | 0.5 to 2 | How close it has to pass to count as a hit. |
| Push, head hit (m/s) | 2 | 0 to 6 | How fast a head hit pushes someone back. |
| Push, body hit (m/s) | 1 | 0 to 10 | The same for a body hit. |
| Push, someone on the ground (m/s) | 1.2 | 0 to 6 | The same for someone who already lies there. |
| Push, stumble (m/s) | 1.6 | 0 to 3 | The same for someone who only stumbles. |
| Throw animation | on | on / off | Off: the weapon leaves your hand without an arm movement. |
| Style | Football pass | Football pass / Hard football pass / Frisbee / Basketball throw | Which throwing movement is used. |
| Pick-up speed | 1.5 | 0.5 to 3 | Speed of the pick-up movement. |
| Animation speed | 1.8 | 0.5 to 2.5 | Speed of the throwing movement. |
| Let go after (s), 0 = auto | 0 | 0 to 1.8 | When the weapon leaves the hand. 0 follows the arm. |
| Name visible from (m) | 45 | 5 to 100 | How far away the name with the arrow can be seen. |
| Messages on screen | on | on / off | Short notes, such as a full inventory. |

</details>

## Uninstall

1. In the game, pick up the weapons you threw, or press **Bring back** for each in the menu. Then save.
2. Close the game.
3. Delete `weapon_throw.luau` and the `weapon_throw` folder from `scripts`.
4. To remove the settings too, delete `weapon_throw.json` from `scripts/.data`.

## Throwing during a slide

For the slide throw animation, leave **Aim and shoot during it** and **The gun points at the crosshair** on in Slide. Leave **Throw animation** on in Weapon Throw. All three are on by default.

## Known limits

- Some picked-up guns, including the Klose K17, can leave the hand without a visible arm swing during a slide. With detailed Slide logging enabled, look for “throw arm not guided” in `vise.log`.
- Some PlayStation controllers are not detected on older VISE versions. Update VISE to 0.9.7.
- Another game build can break the mod, because it calls the game's functions directly.

## Something doesn't work?

1. Look in `vise.log` in the runner folder for lines that begin with `weapon_throw`. The mod writes one line when it loads.
2. For more detail, open `weapon_throw.luau`, change `LOG_DETAILS = false` to `true` and save. The game loads the file again by itself.
3. Open an issue with those lines, your runner and its version, and your VISE version.

## Credits

- [VISE](https://github.com/letilav0/VISE) by letilav0, which runs the script.
- [Kerosene](https://github.com/ACDevkit/Kerosene) by ACDevkit and contributors: the table of weapon names. See [THIRD-PARTY-NOTICES.md](THIRD-PARTY-NOTICES.md).

My other mod, [Slide and Shootdodge](https://github.com/undefined20m/slide-mod-vi), works alongside this one. Neither needs the other.

## Licence

[MIT](LICENSE). This is a fan project and has nothing to do with Rockstar Games or Take-Two Interactive.
