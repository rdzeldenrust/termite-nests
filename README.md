# Termite nests

Processing sketches from my MPhil in Environmental Design at Cambridge (2010–11), in which termite-like agents build and insulate a simulated nest, with a simple rule tuned over generations.

[![Three agents thickening the walls of the FLOW nest](images/flow-demo.gif)](https://rdzeldenrust.github.io/termite-nests/)

[Run it in your browser](https://rdzeldenrust.github.io/termite-nests/)

![GROW and FLOW: agents thicken pre-built letter outlines, six snapshots from top to bottom](images/growflow.png)

*GROW and FLOW (June 2011). The letter outlines are built in advance; the agents only add layers. Thicker lines mean more layers. Snapshots run from top to bottom.*

## What it does

This describes the 2011 GROW/FLOW sketches. Earlier versions differ; see the table below.

- **The nest** is a grid of cells. Walls sit on the edges between cells and can have any number of layers. Some walls are built at the start (the letter outlines), and a block of cells is marked as the inside of the nest.
- **The agents.** Three agents walk at random, one cell at a time, and cannot walk through walls. Each agent has its own step count, drawn at random at the start. After that many steps it looks at the walls around its cell and picks one, with walls that lose more heat more likely to be picked. It adds two layers if that wall loses at least as much heat as the last wall it worked on, and none otherwise. In the first generation the agents ignore heat loss: they pick a wall at random and add two layers. In these versions the agents only thicken existing walls; they don't start new ones.
- **Heat.** The indoor temperature comes from a steady-state heat balance. Each wall conducts heat in proportion to 1 / (number of layers), the outside is 10 °C, and the nest gets a fixed heat input that stands for the agents:
  `T_in = (Σ (U/L)·T_out + P) / Σ (U/L)`. This gives one indoor temperature for the whole nest.
- **CO₂.** The agents also produce CO₂, which leaks out more slowly through thicker walls. Once indoor CO₂ passes a threshold, the rule flips and agents add layers to walls that lose *less* heat. That is the whole of the trade-off between insulation and ventilation. Nothing models airflow, and layers are never removed.
- **Pheromones.** One sketch, `agent2_24jul_sprint` (July 2010), adds stigmergy: each new wall marks the cells around it, and an agent that walks onto a marked cell builds sooner. Later sketches keep this code but it is switched off.
- **A run** ends when the nest reaches 30 °C. Its score is the number of layers used (fewer is better).
- **Generations.** Each generation runs 100 nests, each with a different random seed, and there are 20 generations. Between generations the program changes one building weight by a small step. If the score didn't improve, it reverses the step and halves it. That is an evolutionary hill-climb on a single shared rule, not a genetic algorithm.

In the June 2010 versions, each nest instead had a fixed budget of 30 blocks, agents built new walls rather than thickening existing ones, and the score was the number of sheltered cells (cells with a wall within two cells to the west, standing in for shelter from the wind).

### Bugs I found re-reading the code in 2026

These are left as they were.

- **Only one nest is scored.** The generation's score was meant to be the total over all 100 nests, but the line that adds it up only runs once, for the last nest (seed 99). The per-nest results are still written to the `sheltArray…txt` logs.
- **From July 2010 the tuned weight has no effect.** The east weight is the one that changes, but the code multiplies all four directions by it, so it doesn't change which wall gets picked. Apart from the switch to heat sensing after the first generation, differences between generations come down to chance.
- **The June 2010 hill-climb only went up.** `int(random(0,1))` is always 0, so every step increased a weight, and the west weight was never chosen.
- **Random seeds.** Each nest's seed only fixes its agents' step counts. Everything after that draws from one shared random stream.
- **CO₂ total.** When adding up CO₂ leakage, vertical walls read values from the horizontal-wall array.
- **One sketch doesn't compile.** `Newversion26may11/Cells.pde` starts with a typo (`recclass`), so it won't compile as saved.

## How it developed

Each folder keeps the sketches' original names, so they still open in Processing.

| Dates | Folder | What happened |
|---|---|---|
| May 2010 | `2010-05_first-agents` | A random walker on a grid, then one that builds walls on the sides of its cell and can't walk through them. |
| Jun 2010 | `2010-06_shelter` | Cells count as sheltered when a wall stands upwind. The code moves into a `Nest` class. Also a rain-drop test. |
| Jun 2010 | `2010-06_urban` | One nest drawn over a site plan (the plan image isn't included). |
| Jun–Jul 2010 | `2010-06_generations` | 100 nests at once, then 20 generations of 100 nests, nudging a building weight to get more shelter from 30 blocks. |
| Jul 2010 | `2010-07_shell-and-ventilation` | Pheromone trails; then a heat balance on a pre-built room, scored on layers needed to reach 30 °C; then CO₂. |
| May–Jun 2011 | `2011_grow-flow` | A restart: one, then two, then three agents thickening pre-built wall outlines, which by June spell PAL, GROW and FLOW. |
| Oct 2012 – Mar 2013 | `2012-13_later-variants` | FLOW with a warmer outside and a 40 °C target; one agent insulating a house between two neighbours, with colder air behind it than in front. |

## Snapshots

Saved at the time by the sketches, apart from the two plots, which I made in Mathematica from the run logs.

<table>
<tr>
<td width="50%"><img src="2010-06_shelter/agent2_5jun_shelter3fullshelter/agent2_5jun_shelter_seed0max100alldir.jpg" alt="Random walls on a grid with a few grey sheltered cells"><br><sub><b>June 2010</b>, <code>agent2_5jun_shelter3fullshelter</code>. One agent after 100 blocks. Grey cells count as sheltered; here only 4 are.</sub></td>
<td width="50%"><img src="2010-07_shell-and-ventilation/agent2_24jul_sprint/urban26d0hr24.jpg" alt="Six small nests with pink pheromone circles around the agents"><br><sub><b>July 2010</b>, <code>agent2_24jul_sprint</code>. Pink circles are pheromone marks left around new walls; agents on them build sooner.</sub></td>
</tr>
<tr>
<td><img src="images/2010-06_weights-over-generations.png" alt="Stacked chart of the N, E, S and W building weights and sheltered cells over 30 generations"><br><sub><b>June 2010</b>, plotted from the logs in <code>agent2_22jun_gen1</code>. Shares of the four building weights (N, E, S, W) and sheltered cells (blue line) over 30 generations. The saved code is set to 20 generations, so this run used different settings.</sub></td>
<td><img src="images/2010-07_layers-histogram.png" alt="Histogram of layers needed to reach the target temperature across 100 nests, mean 86"><br><sub><b>July 2010</b>, <code>agent2_26jl_shell</code>. Layers each of 100 nests needed to reach the target temperature (mean 86).</sub></td>
</tr>
<tr>
<td><img src="2010-07_shell-and-ventilation/agent2_26jl_vent/urban28d2hr56.png" alt="Six small square rooms with very thick black walls, CO2 around 2.5 per cent"><br><sub><b>July 2010</b>, <code>agent2_26jl_vent</code>. Rooms with very thick walls. Indoor CO₂ is above 2 %, past the point where the building rule flips.</sub></td>
<td><img src="2011_grow-flow/_7jun11/urban7d23hr52.png" alt="Six nests whose walls spell PAL, thickened unevenly"><br><sub><b>June 2011</b>, <code>_7jun11</code>. Two agents thickening walls that spell PAL.</sub></td>
</tr>
<tr>
<td colspan="2"><img src="2012-13_later-variants/portfolio_asymm_sens/portf6d18hr27.png" alt="Six runs of an L-shaped house between two neighbours, each at 24 degrees"><br><sub><b>March 2013</b>, <code>portfolio_asymm_sens</code>. One agent insulating a house between two neighbours, with colder air behind (top) than in front. Each run stops at 24 °C, after about 275–310 layers.</sub></td>
</tr>
</table>

## What didn't work

- **The agents were too simple to discover anything.** They all followed one hand-tuned rule, and only one number in it was ever adjusted.
- **The physics was a single-number heat balance.** One indoor temperature and one CO₂ level for the whole nest, with no airflow.
- **It ran too slowly for many generations.** Every frame stepped all 100 nests of a generation in the drawing loop, so the sketches stop at 20 generations.

## What I'd do differently now

I would let each agent learn its own behaviour from reward, rather than tuning one shared rule by hand. I would use a faster physics engine that includes airflow, so that ventilation is something the agents can actually shape. And I would check the simulated temperatures and CO₂ levels against measurements from real mounds or buildings.

## How to run it

- **In the browser:** [rdzeldenrust.github.io/termite-nests](https://rdzeldenrust.github.io/termite-nests/) runs `flow_7jun11_flow` as I exported it in January 2013, using Processing.js 1.4.1. The canvas is 400 px wide, so the W is cut off, and only the first few nests of each generation are visible.
- **In Processing:** the sketches were written for Processing 1.x. Open any `.pde` file whose name matches its folder, for example `2011_grow-flow/flow_7jun11_flow/flow_7jun11_flow.pde`. Keys: `p` pauses, `c` continues, `n` steps one frame, `f` saves a snapshot (in later sketches).
- **Processing 4:** not tested. Processing 3 and later changed how `size()` works, and most of these sketches work out the window size from variables, so expect to have to move that call into `settings()`.
- **Libraries:** `sketch_jun06a` was saved with the [Traer Physics](http://murderandcreate.com/physics/) library in its folder, and the old sketchbook also held BlobDetection. No sketch imports either, so neither is included or needed.
- **Left out:** build output (`applet/`, `applet.zip`, `.jar` files, a Mac application export, a second web export), LaTeX temp files, and a third-party site plan of north-west Cambridge (`site.jpg` and three snapshots drawn over it). Without `site.jpg`, `agent2_6jun_urban_masterplan` won't run; put any 577 × 577 image of that name in its folder to run it. The run logs (`.txt`), result PDFs and image snapshots are kept in each sketch's folder.

## About the history

I reconstructed the commit history from file dates in December 2026. The code was never in version control at the time. There is one commit per sketch, dated from its folder name (`agent2_22jun_gen1` → 22 June 2010). The time of day comes from a `.pde` file saved that day, or is set to 12:00 if there isn't one. Sketches with no date in the name (`agent0`, `agent1`, `agent12`, `normal_approach`, `portfolio_asymm_sens`) use the latest `.pde` modification time. Some files were edited after their folder date; `flow_7jun11_flow.pde`, for example, was changed in January 2013 for the web export. The last commit adds this README, the images and the browser demo.

## Licence

MIT; see [LICENSE](LICENSE). `docs/processing.js` is Processing.js, also MIT, by its own authors.
