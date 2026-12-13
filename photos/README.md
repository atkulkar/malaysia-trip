# Adding our own trip photos

Each stop has its own folder. Drop photos (JPG, PNG or iPhone HEIC) into the matching folder, then run:

```bash
./update-photos.sh
git add -A && git commit -m "Add photos" && git push
```

The script converts HEIC to JPG, shrinks big photos to 1800 px, and rebuilds `photos.json`.
Your photos appear first in each album, before the preview photos. Photos sort by file name.

| Folder | Stop |
| --- | --- |
| `d1-klia-arrival` | Day 1: Arrive KUL Terminal 1 (MH 175) |
| `d1-sakura-elite` | Day 1: Stay: Sakura Elite, Jalan Pudu |
| `d2-frim-skywalk` | Day 2: FRIM Forest Skywalk, Kepong |
| `d2-sunway-lagoon` | Day 2: Sunway Lagoon |
| `d2-pavilion-christmas` | Day 2: Pavilion KL on Christmas Eve |
| `d3-my-hotel-sentral` | Day 3: Stay: My Hotel @ Sentral, Brickfields |
| `d3-merdeka-118` | Day 3: The View at 118, Merdeka 118 |
| `d3-kl-forest-eco-park` | Day 3: KL Forest Eco Park canopy walk |
| `d3-petronas-klcc` | Day 3: Petronas Twin Towers & KLCC Park |
| `d4-genting-skyworlds` | Day 4: Genting: Awana SkyWay & SkyWorlds |
| `d4-ets-overnight` | Day 4: Overnight ETS train to Arau |
| `d5-arau` | Day 5: Arau railway station |
| `d5-ferry-to-langkawi` | Day 5: Ferry: Kuala Perlis to Langkawi |
| `d5-kuah-jetty` | Day 5: Kuah Jetty, Langkawi |
| `d5-pantai-cenang` | Day 5: Stay: Sandy Beach Resort, Pantai Cenang |
| `d6-skycab-sky-bridge` | Day 6: SkyCab & Sky Bridge |
| `d6-kilim-geoforest` | Day 6: Kilim Geoforest Park mangroves |
| `d7-tanjung-rhu` | Day 7: Tanjung Rhu beach |
| `d7-return-journey` | Day 7: Ferry & ETS train back to KL Sentral |
| `d7-klia-hotel` | Day 7: Stay: KUL airport T1 hotel (to book) |
| `d8-departure` | Day 8: Depart KUL T1 to Mumbai (MH 174) |
