# How different are two village endings?

2026-12-15 · An editorial spot check of 24 worlds, sampled with `random.Random(777).sample(sorted(audit["worlds"]), 24)` from the [published audit](audit-1728.json). Each happened to have two standard endings. Both appeared in the first ten sampled plays of every one of these worlds (seed 27). I compared the goal, mutual exclusions and closing action descriptions in the Hy source, checking the dialogue where the summary obscured what changed. This is a judgment of the difference **within** each pair. It does not establish whether worlds share a plot, or rate prose quality.

In **14 of 24** pairs the decision changed the agreement, what someone made or could do afterwards, or the outcome of a story being told. In **8** it varied the method, order, or presentation within the same solution. In **2** the same operation filled a slot with a different object or location. Under that strict first reading the 48 labels represent 38 local problem–resolution combinations. Giving the middle group full credit makes 46. Neither is a count of globally different plots. In particular, the two folded shows below are close relatives.

| World in draw order | What changed | Reading |
|---|---|---|
| [Cora’s page](../../storylisps/village/worlds/dovecote_cora_page.hy) | Press the crease now or leave the fold with a divider | Outcome |
| [Chair bay](../../storylisps/village/worlds/gorsewell_haw_lane_lunch_room_chair_bay_location_marker.hy) | Put the same marker on the counter or tray | Slot |
| [Grip mat](../../storylisps/village/worlds/gorsewell_haw_lane_lunch_room_back_step_grip_mat.hy) | Score landing or distance. Kiran wins either way | Method |
| [Drying cord](../../storylisps/village/worlds/fernwick_cress_print_room_drying_cord_location_marker.hy) | Change which piece moves to make both visible | Method |
| [Third cup](../../storylisps/village/worlds/kingfisher_counter_third_cup.hy) | Split the extra portion now or save it whole | Outcome |
| [Florist](../../storylisps/village/worlds/dovecote_stone_arch_florist.hy) | Reverse whose turn comes first, still honor both turns | Method |
| [Puzzle book](../../storylisps/village/worlds/primrose_tariq_bakr_puzzle_book.hy) | Reveal an open or folded clue in the return trick | Method |
| [Hatch queue](../../storylisps/village/worlds/eastgate_parcel_room_hatch_queue_location_marker.hy) | Move the screen or move the marker to test visibility | Method |
| [Chalk box](../../storylisps/village/worlds/hazelcross_oded_lowe_chalk_box.hy) | Return the box or let Pio borrow it | Outcome |
| [Sorting scoop](../../storylisps/village/worlds/northmere_mirror_embroidery_shop_color_tray_sorting_scoop.hy) | Take turns or make a support, changing who gets the scoop | Outcome |
| [Flour door](../../storylisps/village/worlds/alderbank_mill_bakehouse_flour_door_location_marker.hy) | The baker bargains from a roof or sails away and gets breakfast from the water | Outcome |
| [Mina’s spacer](../../storylisps/village/worlds/maplefold_mina_spacer.hy) | Make two gap spacers or a single card rest | Outcome |
| [Tara’s story](../../storylisps/village/worlds/kingfisher_tara_story_turn.hy) | Eli gets to move the boat or draw while Tara keeps it | Outcome |
| [Pio’s notebook](../../storylisps/village/worlds/hazelcross_pio_kish_notebook.hy) | Realign the dots or keep both views documented | Outcome |
| [Library star](../../storylisps/village/worlds/fernwick_library_tab_star.hy) | Authorize a copy or lend the original temporarily | Outcome |
| [Oar reach](../../storylisps/village/worlds/kingfisher_oar_reach_choice.hy) | Same reach test, lesson and return with a short or long oar | Slot |
| [Bench game](../../storylisps/village/worlds/eastgate_bench_game.hy) | Finish the game elsewhere or pack it away unfinished | Outcome |
| [Apple chute](../../storylisps/village/worlds/birchfield_orchard_press_apple_chute_location_marker.hy) | Show the paper open or folded | Method |
| [Naji’s kite](../../storylisps/village/worlds/birchfield_naji_hess.hy) | Mend the kite or preserve the break for inspection | Outcome |
| [Stitch](../../storylisps/village/worlds/maplefold_stitch.hy) | Change the sound in the same listening game with a lid or cloth | Method |
| [Ruler](../../storylisps/village/worlds/birchfield_anwar_ruler_start.hy) | Mark the board or give Noel a written explanation | Outcome |
| [Nia’s tin](../../storylisps/village/worlds/eastgate_nia_gray_pocket_tin.hy) | Show the pattern open or folded | Method |
| [Lily](../../storylisps/village/worlds/birchfield_lily.hy) | Wait quietly or take the short walk and return | Outcome |
| [Side vent](../../storylisps/village/worlds/northmere_greenhouse_side_vent_location_marker.hy) | Reinstate an interrupted turn or start a new round | Outcome |
