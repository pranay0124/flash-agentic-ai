-- Regenerate CKP header subtitles for taxonomy_page_configs.
-- Sets ONLY header->'subtitle' per config id via jsonb_set; header.type, header.title,
-- and the entire body/footer/entry_point are left untouched. Source: taxonomy_ckp_subtitles.json
-- Subtitles follow the CKP artifact spec (2 sentences, <=35 words, agent voice).
-- Covers all 99 rows: 98 ACTIVE + 1 INACTIVE (id 637, Nose Strips). Runs in one transaction.
-- Review the SELECT at the bottom before COMMIT if running manually.

BEGIN;

-- id 568 | taxonomy_id 35 | IN | ACTIVE | Antiperspirants
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A weak antiperspirant quits by afternoon; a harsh one leaves underarms raw and stinging. What decides a good one: how long the sweat block holds, tolerance on shaved skin, and scent weight.'::text))
WHERE id = 568;

-- id 277 | taxonomy_id 37 | IN | ACTIVE | Deodorants
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Deodorant that only masks odour fails by midday, and the wrong base can sting or stain shirts. What matters: how long the odour control lasts, skin tolerance, and whether it leaves marks on fabric.'::text))
WHERE id = 277;

-- id 278 | taxonomy_id 59 | IN | ACTIVE | Attars & Perfume Oils
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Attars vary wildly in concentration and purity — a diluted or synthetic one fades in an hour and smells off. What matters: oil concentration, how true the note stays on skin, and longevity.'::text))
WHERE id = 278;

-- id 279 | taxonomy_id 60 | IN | ACTIVE | Body Mists
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Most body mists fade within the hour, so paying more for one buys nothing. What separates the good ones: how long the scent actually holds, how it settles on skin, and alcohol content.'::text))
WHERE id = 279;

-- id 280 | taxonomy_id 61 | IN | ACTIVE | Colognes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Colognes run lighter than perfume, so a weak one disappears before you reach the office. What matters: how long it lasts, how the notes develop over hours, and how it holds up in heat.'::text))
WHERE id = 280;

-- id 281 | taxonomy_id 62 | IN | ACTIVE | Perfumes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A perfume smelled once in a store tells you little — it shifts over hours on skin, and many fade fast. What matters: longevity, projection, and how the notes settle on you.'::text))
WHERE id = 281;

-- id 157 | taxonomy_id 70 | IN | ACTIVE | Sunscreens
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Skin damage from UV compounds daily when your SPF underdelivers or goes unworn. What separates the good ones: verified broad-spectrum protection, a finish you''ll reapply without hating, and no white cast on deeper skin.'::text))
WHERE id = 157;

-- id 790 | taxonomy_id 70 | US | ACTIVE | Sunscreens
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('UV damage adds up every day an SPF underperforms or goes unworn. What separates the good ones: verified broad-spectrum protection, a texture you''ll actually reapply, and no cast on deeper skin tones.'::text))
WHERE id = 790;

-- id 754 | taxonomy_id 75 | IN | ACTIVE | Baby & Kids Body Wash
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Baby skin is thinner and more reactive, so a harsh wash leaves it dry and irritated. What matters: a gentle cleansing base, minimal fragrance, and a pH close to skin''s own.'::text))
WHERE id = 754;

-- id 752 | taxonomy_id 79 | IN | ACTIVE | Baby Wipes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Wipes touch the most sensitive skin there is, and the cheapest ones trade rashes for a little saved money. What matters: a clean ingredient list, enough moisture to wipe without scrubbing, and no drying alcohol.'::text))
WHERE id = 752;

-- id 753 | taxonomy_id 80 | IN | ACTIVE | Baby & Kids Lotions
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Baby skin loses moisture faster than adult skin and reacts more to added fragrance. What matters: how long the hydration holds, a short low-irritant ingredient list, and whether it absorbs without leaving a greasy film.'::text))
WHERE id = 753;

-- id 282 | taxonomy_id 85 | IN | ACTIVE | Bar Soaps
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Many bar soaps clean by stripping, leaving skin tight after every wash. What separates the good ones: a mild cleansing base, moisture that survives the rinse, and a bar that actually lasts.'::text))
WHERE id = 282;

-- id 283 | taxonomy_id 86 | IN | ACTIVE | Body Scrubs
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Dead skin buildup blocks moisturiser and leaves skin rough, but an over-harsh scrub tears the barrier. What matters: grit that exfoliates without micro-tears, a base that rinses clean, and skin left smooth, not stripped.'::text))
WHERE id = 283;

-- id 284 | taxonomy_id 87 | IN | ACTIVE | Body Wash
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A daily body wash with the wrong surfactants leaves skin tight and itchy right after the shower. What matters: a gentle cleansing base, added moisture that stays after rinsing, and a scent that doesn''t irritate.'::text))
WHERE id = 284;

-- id 671 | taxonomy_id 89 | IN | ACTIVE | Body Butters
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A thin body butter vanishes in minutes; the job is to hold moisture for hours. What matters: how rich the butters and oils are, how long skin stays soft, and how well it absorbs.'::text))
WHERE id = 671;

-- id 285 | taxonomy_id 90 | IN | ACTIVE | Body Lotions
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A lotion too heavy for summer or too light for dry skin gets abandoned either way. What matters: a texture matched to your skin and climate, lasting hydration, and how fast it absorbs.'::text))
WHERE id = 285;

-- id 750 | taxonomy_id 112 | IN | ACTIVE | Makeup Bags
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A makeup bag gets thrown around a tote, so cheap ones fail at zippers and stain through the lining. What matters: zipper and seam durability, a wipe-clean lining, and a size that fits your kit.'::text))
WHERE id = 750;

-- id 749 | taxonomy_id 113 | IN | ACTIVE | Makeup Organizers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Makeup you can''t see is makeup you forget to use, so a bad organizer quietly wastes what you bought. What matters: visibility across the collection, compartments sized for your products, and sturdy daily-use build.'::text))
WHERE id = 749;

-- id 756 | taxonomy_id 119 | IN | ACTIVE | Scalp Massagers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A scalp massager only helps if it reaches the skin without snagging hair or feeling too sharp for daily use. What matters: bristles that stimulate without scratching and a grip that holds when wet.'::text))
WHERE id = 756;

-- id 751 | taxonomy_id 137 | IN | ACTIVE | Face Massagers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A face massager works only if it''s easy to reach for daily — the elaborate ones sit in a drawer. What matters: a shape that suits your face and materials that stay cool and clean.'::text))
WHERE id = 751;

-- id 318 | taxonomy_id 150 | IN | ACTIVE | Electric Trimmers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The wrong trimmer pulls hair and leaves ingrowns, turning a five-minute job into days of irritation. What matters: blade sharpness and guard range, how close it cuts without nicking, and battery life between charges.'::text))
WHERE id = 318;

-- id 319 | taxonomy_id 152 | IN | ACTIVE | Hair Removal Creams
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Depilatory creams can leave smooth skin or a chemical burn, depending on the formula and your skin. What matters: how fast it dissolves hair, how harsh the actives and smell are, and skin tolerance.'::text))
WHERE id = 319;

-- id 634 | taxonomy_id 164 | IN | ACTIVE | Eyebrow Razors
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A dull or awkward eyebrow razor drags and nicks delicate brow skin instead of shaping cleanly. What matters: blade sharpness with a safe guard, control at a fine angle, and a steady, grippable handle.'::text))
WHERE id = 634;

-- id 320 | taxonomy_id 165 | IN | ACTIVE | Facial Trimmers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Facial skin is delicate, and body trimmers are too coarse for it, catching peach fuzz and nicking. What matters: fine blades that catch short hair, a gentle guard for sensitive skin, and precision around brows.'::text))
WHERE id = 320;

-- id 199 | taxonomy_id 168 | IN | ACTIVE | Scalp Scrubs
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Regular shampoo just moves oil around; without exfoliation, buildup and dead skin stay stuck to the scalp. What matters: exfoliation that clears buildup without over-drying, gentleness on the barrier, and a clean rinse.'::text))
WHERE id = 199;

-- id 198 | taxonomy_id 169 | IN | ACTIVE | Shampoos
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The wrong shampoo strips colour, triggers oil rebound, or leaves hair flat. What matters: a cleansing base matched to your scalp and hair type, how it handles oil and colour, and scalp balance.'::text))
WHERE id = 198;

-- id 823 | taxonomy_id 169 | US | ACTIVE | Shampoos
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Most people pick shampoo for their hair, but the scalp is where healthy hair starts. What matters: a cleansing base matched to your scalp, how it handles oil and buildup, and manageable hair.'::text))
WHERE id = 823;

-- id 636 | taxonomy_id 171 | IN | ACTIVE | Natural Hair Dyes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Plant-based dyes skip ammonia and peroxide, but many trade that for patchy grey coverage or short-lived colour. What matters: how fully it covers grey, how long it holds, and whether it conditions or dries hair.'::text))
WHERE id = 636;

-- id 210 | taxonomy_id 172 | IN | ACTIVE | Permanent Hair Color
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Permanent colour either fails to cover greys or wrecks hair to get there. What matters: full, even grey coverage, how much the developer damages hair, and how long the colour lasts before fading.'::text))
WHERE id = 210;

-- id 638 | taxonomy_id 173 | IN | ACTIVE | Root Touch-Up Products
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A root touch-up has to blend instantly and stay put, or it flags your greys instead of hiding them. What matters: shade match, whether it holds through sweat and touch, and clean washout.'::text))
WHERE id = 638;

-- id 211 | taxonomy_id 174 | IN | ACTIVE | Temporary Hair Color
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Temporary colour lets you try a shade without commitment, but the payoff swings with your base colour. What matters: how it reads on your natural shade, how many washes it survives, and hair damage.'::text))
WHERE id = 211;

-- id 200 | taxonomy_id 175 | IN | ACTIVE | Conditioners
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Skip conditioner or pick the wrong one and hair tangles, breaks, or goes limp. What matters: a formula matched to your hair type, how well it detangles and smooths, and whether it weighs hair down.'::text))
WHERE id = 200;

-- id 856 | taxonomy_id 175 | US | ACTIVE | Conditioners
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Conditioner undoes shampoo''s stripping, but pick wrong and you flatten fine hair or weigh down curls. What matters: a formula matched to your hair type, how well it detangles, and whether it builds up.'::text))
WHERE id = 856;

-- id 202 | taxonomy_id 176 | IN | ACTIVE | Hair Masks & Treatments
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Regular conditioner sits on the surface; damaged hair needs a weekly treatment that rebuilds it. What matters: how deeply it repairs rather than coats, results that hold between washes, and a match to your damage.'::text))
WHERE id = 202;

-- id 890 | taxonomy_id 176 | US | ACTIVE | Hair Masks
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A hair mask is the weekly step that fixes what daily conditioning can''t reach. What matters: how deeply it penetrates the shaft, results that survive washes, and a formula matched to your hair''s damage.'::text))
WHERE id = 890;

-- id 201 | taxonomy_id 177 | IN | ACTIVE | Leave-In Conditioners
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Hair dries out and frizzes hours after washing; a leave-in keeps working in between. What matters: lasting hydration through the day, detangling and frizz control, and a weight that won''t leave hair limp.'::text))
WHERE id = 201;

-- id 203 | taxonomy_id 179 | IN | ACTIVE | Hair Oils
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Everyone recommends oiling, but the wrong oil weighs hair down or does nothing for your concern. What matters: whether it penetrates or just coats and a match to your scalp and hair need.'::text))
WHERE id = 203;

-- id 891 | taxonomy_id 179 | US | ACTIVE | Hair Oils
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Hair oil is the cheapest treatment for damage, but only if it penetrates the shaft, not just the surface. What matters: whether it actually absorbs, a match to your hair need, and a clean rinse.'::text))
WHERE id = 891;

-- id 204 | taxonomy_id 180 | IN | ACTIVE | Hair Serums & Essences
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Frizzy and polished hair are often one serum apart, but a heavy formula just coats and builds up. What matters: frizz control that lasts, heat protection where claimed, and a light, non-greasy weight.'::text))
WHERE id = 204;

-- id 857 | taxonomy_id 180 | US | ACTIVE | Hair Serums
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Most people use hair serum for shine, but the good ones also smooth, protect from heat, and prevent breakage. What matters: frizz control that lasts, real heat protection, and a non-greasy weight.'::text))
WHERE id = 857;

-- id 601 | taxonomy_id 181 | IN | ACTIVE | Curl Creams
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A curl cream should define and hydrate, but the wrong one weighs curls down or dries into crunch. What matters: definition without stiffness, hold that lasts the day, and a weight matched to your curls.'::text))
WHERE id = 601;

-- id 208 | taxonomy_id 184 | IN | ACTIVE | Hair Spray
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A weak hairspray lets your style collapse by noon; a heavy one leaves hair stiff and flaking. What matters: how strong the hold is, whether it stays flexible or crunchy, and a clean brush-out.'::text))
WHERE id = 208;

-- id 207 | taxonomy_id 185 | IN | ACTIVE | Hair Wax
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Most styling waxes either don''t hold or leave hair stiff and greasy. What matters: hold strength for the look you want, a finish from matte to shine, and whether it restyles or locks stiff.'::text))
WHERE id = 207;

-- id 209 | taxonomy_id 186 | IN | ACTIVE | Heat Protectants
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Heat styling without protection is slow, cumulative damage that shows up months later. What matters: the temperature it actually shields against, how light it sits before styling, and whether it leaves residue.'::text))
WHERE id = 209;

-- id 206 | taxonomy_id 187 | IN | ACTIVE | Hair Growth Treatments
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Growth treatments can work, but only the right active at the right dose, used consistently for months. What matters: an active with real evidence, an effective concentration, and a format you''ll keep using daily.'::text))
WHERE id = 206;

-- id 205 | taxonomy_id 188 | IN | ACTIVE | Scalp Serums & Treatments
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The scalp is skin, and shampoo alone won''t fix dandruff, itch, or oiliness that keeps returning. What matters: an active matched to your scalp problem, a dose that works, and a texture that absorbs cleanly.'::text))
WHERE id = 205;

-- id 321 | taxonomy_id 219 | IN | ACTIVE | Toothbrushes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The best toothbrush is the one you use correctly for two minutes; the wrong bristles make that harder. What matters: bristle softness that cleans without abrading gums and a head that reaches the back teeth.'::text))
WHERE id = 321;

-- id 322 | taxonomy_id 220 | IN | ACTIVE | Toothpastes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Toothpaste should target your dental issue, not just taste minty; whitening paste on sensitive teeth makes things worse. What matters: the active matched to your problem, fluoride level, and abrasiveness on enamel.'::text))
WHERE id = 322;

-- id 151 | taxonomy_id 237 | IN | ACTIVE | Cleansing Balms & Oils
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Serums and moisturisers can''t work through a layer of sunscreen, makeup, and grime; that''s the first cleanse''s job. What matters: how fully it breaks down makeup and SPF, and whether it rinses without stripping.'::text))
WHERE id = 151;

-- id 100 | taxonomy_id 240 | IN | ACTIVE | Face Wash
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A face wash that strips instead of cleaning leaves skin tight, and the wrong one triggers the breakouts it promises to stop. What matters: a gentle cleansing base and a match to your skin type.'::text))
WHERE id = 100;

-- id 926 | taxonomy_id 240 | US | ACTIVE | Face Wash
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Stripping isn''t cleansing. A harsh face wash leaves skin tight and can push it to overproduce oil. What matters: a gentle cleansing base, a match to your skin type, and skin clean but never tight.'::text))
WHERE id = 926;

-- id 748 | taxonomy_id 241 | IN | ACTIVE | Makeup Remover Wipes
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Old makeup wipes stripped skin and tugged at lashes; newer ones are gentler, but many still leave residue. What matters: how well they remove makeup in one pass and gentleness on the eye area.'::text))
WHERE id = 748;

-- id 715 | taxonomy_id 242 | IN | ACTIVE | Micellar Water
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Micellar water can replace a cleanser and toner, but a weak one smears makeup around instead of lifting it. What matters: how completely it removes makeup and SPF, and whether it leaves skin sticky.'::text))
WHERE id = 715;

-- id 153 | taxonomy_id 243 | IN | ACTIVE | Chemical Exfoliants
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The wrong acid or too high a strength burns and inflames instead of smoothing. What matters: an acid matched to your skin and concern, a concentration your skin tolerates, and a barrier-safe formula.'::text))
WHERE id = 153;

-- id 152 | taxonomy_id 245 | IN | ACTIVE | Face Scrubs
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A too-harsh scrub tears the skin barrier, doing more damage than the dead cells it removes. What matters: grit fine enough to exfoliate without micro-tears, a match to your skin, and skin left smooth.'::text))
WHERE id = 152;

-- id 164 | taxonomy_id 247 | IN | ACTIVE | Eye Creams & Serums
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The skin around the eyes is thin and shows age first, yet most eye creams do little for circles or lines. What matters: actives with real evidence, a texture that won''t cause milia, and gentleness.'::text))
WHERE id = 164;

-- id 165 | taxonomy_id 248 | IN | ACTIVE | Under-Eye Patches
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Under-eye patches deliver quick de-puffing and brightening, but many are just cold gel that does nothing lasting. What matters: whether the actives address your concern, how well they adhere and stay put, and visible results.'::text))
WHERE id = 165;

-- id 757 | taxonomy_id 250 | IN | ACTIVE | Peel-Off Masks
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The satisfying peel is theatre; whether a peel-off mask helps skin depends entirely on what''s inside. What matters: actives that actually treat your concern, gentleness that won''t tug or irritate, and results beyond the tightening.'::text))
WHERE id = 757;

-- id 160 | taxonomy_id 251 | IN | ACTIVE | Sheet Masks
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Most sheet masks are a photo op; a good one is fifteen minutes of real treatment. What matters: an essence with actives for your concern, a sheet that holds them to skin, and no irritation.'::text))
WHERE id = 160;

-- id 163 | taxonomy_id 252 | IN | ACTIVE | Overnight Masks
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Skin repairs itself overnight, and a sleeping mask either supports that or just sits on top. What matters: actives suited to overnight repair, hydration that lasts till morning, and no pillow transfer.'::text))
WHERE id = 163;

-- id 161 | taxonomy_id 253 | IN | ACTIVE | Clay Masks
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Clay pulls out oil and impurities, but too strong a clay leaves skin tight, red, and irritated. What matters: clay strength matched to your skin and added ingredients that offset the dry-out.'::text))
WHERE id = 161;

-- id 635 | taxonomy_id 254 | IN | ACTIVE | Lip Balms
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Lips have almost no oil glands, so a weak balm just recoats every hour instead of healing. What matters: ingredients that repair the barrier, how long the relief lasts, and whether it seals moisture in.'::text))
WHERE id = 635;

-- id 959 | taxonomy_id 254 | US | ACTIVE | Lip Balms
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Lips have almost no oil glands, so a bad balm makes the dryness worse. What matters: ingredients that repair the barrier, how long the relief lasts, and whether it seals moisture in.'::text))
WHERE id = 959;

-- id 150 | taxonomy_id 257 | IN | ACTIVE | Face Moisturizers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Every skin type needs moisture, but the wrong texture clogs pores or leaves skin greasy. What matters: a texture matched to your skin type, hydration that lasts without heaviness, and whether it clogs pores.'::text))
WHERE id = 150;

-- id 925 | taxonomy_id 257 | US | ACTIVE | Face Moisturizers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Even oily skin needs moisturiser; the right one signals skin to stop overproducing oil. What matters: a texture matched to your skin type, hydration that lasts all day, and actives suited to day or night.'::text))
WHERE id = 925;

-- id 244 | taxonomy_id 258 | IN | ACTIVE | Face Serums
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A serum is your most concentrated step, so the active matters far more than the brand. What matters: an active with evidence for your concern, a concentration that works without irritating, and a stable formula.'::text))
WHERE id = 244;

-- id 924 | taxonomy_id 258 | US | ACTIVE | Face Serums
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A serum is the most concentrated thing you''ll put on your face; the active matters more than the brand. What matters: an active with evidence for your concern and a concentration that works without irritation.'::text))
WHERE id = 924;

-- id 156 | taxonomy_id 259 | IN | ACTIVE | Pimple Patches
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A pimple patch works only on the right spot; on the wrong one it does nothing overnight. What matters: a match to your pimple type and how well the patch adheres and drains it.'::text))
WHERE id = 156;

-- id 155 | taxonomy_id 260 | IN | ACTIVE | Spot Treatments
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('When a breakout hits before a big day, a spot treatment has to actually shrink it fast. What matters: an active proven to calm inflammation, a strength that works without burning, and quick action.'::text))
WHERE id = 155;

-- id 159 | taxonomy_id 261 | IN | ACTIVE | Face Mists
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Many face mists are just scented water that evaporates and leaves skin drier than before. What matters: humectants that actually hold water to skin, whether it doubles as a setting spray, and a fine mist.'::text))
WHERE id = 159;

-- id 158 | taxonomy_id 263 | IN | ACTIVE | Toners
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Old toners were harsh astringents that stripped skin; modern ones should hydrate and prep instead. What matters: a formula that hydrates rather than strips and actives suited to your skin type.'::text))
WHERE id = 158;

-- id 960 | taxonomy_id 263 | US | ACTIVE | Toners
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A good toner now does half your serum''s job, prepping skin so everything after works better. What matters: a formula that hydrates rather than strips, actives suited to your skin, and how well it preps.'::text))
WHERE id = 960;

-- id 358 | taxonomy_id 4066 | IN | ACTIVE | Smartphones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The priciest phone isn''t the best one; each budget tier hides sharp trade-offs. What separates the good ones: real-world battery life, camera output beyond the spec sheet, and how many years of software updates.'::text))
WHERE id = 358;

-- id 424 | taxonomy_id 4606 | IN | ACTIVE | Laptops
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The best laptop fits your work, not the spec sheet; the wrong one bottlenecks or dies by afternoon. What separates the good ones: sustained performance under load, real battery life, and display and keyboard quality.'::text))
WHERE id = 424;

-- id 425 | taxonomy_id 4607 | IN | ACTIVE | Monitors
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A monitor''s size and resolution matter less than matching the panel to what you actually do. What separates the good ones: panel type suited to your work, and accurate colour or fast refresh.'::text))
WHERE id = 425;

-- id 675 | taxonomy_id 4626 | IN | ACTIVE | Televisions
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Panel technology and correct size decide a TV far more than the brand on the bezel. What separates the good ones: panel type matched to your room''s light, and real contrast and motion handling.'::text))
WHERE id = 675;

-- id 682 | taxonomy_id 4629 | IN | ACTIVE | Tablets
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A tablet''s value depends on how you''ll use it; buyers routinely overpay for unused power. What separates the good ones: performance matched to your use, battery and screen for long sessions, and ecosystem fit.'::text))
WHERE id = 682;

-- id 681 | taxonomy_id 4632 | IN | ACTIVE | Smartwatches
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A smartwatch is only as useful as the features you''ll actually check daily. What separates the good ones: sensor accuracy you can trust, battery life between charges, and full compatibility with your phone.'::text))
WHERE id = 681;

-- id 426 | taxonomy_id 5358 | IN | ACTIVE | Keyboards
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The best keyboard disappears under your fingers; the wrong switches or layout fight you all day. What separates the good ones: switch feel matched to how you type and a layout that fits your desk.'::text))
WHERE id = 426;

-- id 530 | taxonomy_id 5429 | IN | ACTIVE | Neckband Earphones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A neckband lives around your neck for hours, so comfort and battery matter more than the sound spec. What separates the good ones: all-day battery, a fit that stays comfortable, and a balanced, clear sound.'::text))
WHERE id = 530;

-- id 464 | taxonomy_id 5430 | IN | ACTIVE | True Wireless Earbuds (TWS)
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Spec sheets in this category converge; the real differences show up in use. What separates the good ones: measured battery with the case, call clarity in real noise, a secure fit, and stable multipoint.'::text))
WHERE id = 464;

-- id 497 | taxonomy_id 5431 | IN | ACTIVE | Wired Earphones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Wired earphones skip battery and pairing, so it comes down to driver quality and tuning, not brand. What separates the good ones: how the drivers are tuned, a fit that seals, and cable durability.'::text))
WHERE id = 497;

-- id 532 | taxonomy_id 5432 | IN | ACTIVE | On-Ear Headphones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('On-ears sit between earbuds and over-ears, but clamp pressure and pad quality decide whether you can wear them for hours. What separates the good ones: comfort over long wear and a clear, balanced sound.'::text))
WHERE id = 532;

-- id 531 | taxonomy_id 5433 | IN | ACTIVE | Over-Ear Headphones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Over-ears live on your head for long stretches, so comfort and noise handling matter as much as the sound. What separates the good ones: comfort over hours, how well noise cancellation works, and sound tuning.'::text))
WHERE id = 531;

-- id 533 | taxonomy_id 5450 | IN | ACTIVE | Bluetooth Speakers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A Bluetooth speaker has to fill the room without filling your bag, and cheap ones distort at volume. What separates the good ones: clean volume without distortion, real battery life, and durable build.'::text))
WHERE id = 533;

-- id 535 | taxonomy_id 5455 | IN | ACTIVE | Smart Speakers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A smart speaker plays music and runs your home, and the wrong ecosystem locks you in. What separates the good ones: sound quality for the price, how well the assistant understands you, and smart-home compatibility.'::text))
WHERE id = 535;

-- id 534 | taxonomy_id 5456 | IN | ACTIVE | Soundbars
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A soundbar upgrades TV audio without a wiring nightmare, but the wrong size leaves it thin or boomy. What separates the good ones: clear dialogue, bass matched to your room, and connections your TV needs.'::text))
WHERE id = 534;

-- id 680 | taxonomy_id 5475 | IN | ACTIVE | DSLR Cameras
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A DSLR''s real value is its lens ecosystem, not the megapixels on the body you buy first. What separates the good ones: sensor size for your shooting, a reliable autofocus system, and a lens lineup.'::text))
WHERE id = 680;

-- id 679 | taxonomy_id 5477 | IN | ACTIVE | Instant / Polaroid Cameras
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Instant cameras are about the joy of a physical print, not technical perfection — but film cost adds up fast. What separates the good ones: print quality, film price per shot, and format size.'::text))
WHERE id = 679;

-- id 678 | taxonomy_id 5478 | IN | ACTIVE | Mirrorless Cameras
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('Mirrorless has overtaken DSLRs, but only with the right sensor and lens system. What separates the good ones: full-frame versus APS-C for your needs, autofocus speed and tracking, and the lens ecosystem.'::text))
WHERE id = 678;

-- id 677 | taxonomy_id 5480 | IN | ACTIVE | Camera Drones
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The best camera drone is the one you''ll actually fly, so stability and portability beat specs. What separates the good ones: how stable it holds in wind, camera quality in real footage, and flight time.'::text))
WHERE id = 677;

-- id 430 | taxonomy_id 5653 | IN | ACTIVE | External Hard Drives
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('An external drive holds data you can''t afford to lose, so reliability matters more than a headline price. What separates the good ones: real-world read/write speed, proven reliability, and capacity matched to your use.'::text))
WHERE id = 430;

-- id 431 | taxonomy_id 5673 | IN | ACTIVE | Drawing Tablets / Pen Tablets
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A drawing tablet should feel like your own hand; lag or a poor pen ruins the work. What separates the good ones: pen pressure and tilt accuracy, and an active area matched to your workflow.'::text))
WHERE id = 431;

-- id 427 | taxonomy_id 5676 | IN | ACTIVE | Mice
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('You only notice a mouse when it''s bad — the wrong grip or sensor shows up as fatigue and missed clicks. What separates the good ones: a grip-matched shape, sensor accuracy, and connection reliability.'::text))
WHERE id = 427;

-- id 428 | taxonomy_id 5677 | IN | ACTIVE | Webcams
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A webcam decides whether you look present or pixelated on every call, and most laptop cameras do you no favours. What separates the good ones: real detail in your actual lighting and autofocus that holds.'::text))
WHERE id = 428;

-- id 429 | taxonomy_id 5685 | IN | ACTIVE | Printers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The best printer matches your print volume; the wrong one bleeds money on ink or jams under load. What separates the good ones: running cost per page and reliability at your everyday volume.'::text))
WHERE id = 429;

-- id 676 | taxonomy_id 5732 | IN | ACTIVE | Home Projectors
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A projector turns a wall into a cinema, but buyers underestimate brightness, throw distance, and room light. What separates the good ones: brightness for your room''s light, native resolution and contrast, and correct throw distance.'::text))
WHERE id = 676;

-- id 755 | taxonomy_id 7594 | IN | ACTIVE | Baby Carriers
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('The right baby carrier disappears under load; the wrong one is why your back and shoulders ache. What matters: weight distribution across hips and shoulders, ergonomic support for the baby, and easy solo wearing.'::text))
WHERE id = 755;

-- id 637 | taxonomy_id 246 | IN | INACTIVE | Nose Strips
UPDATE discovery.taxonomy_page_configs
SET header = jsonb_set(header, '{subtitle}', to_jsonb('A nose strip that doesn''t grip lifts nothing; an over-aggressive one leaves skin red and irritated. What matters: how well it adheres and pulls blackheads, gentleness on surrounding skin, and whether pores actually stay clearer.'::text))
WHERE id = 637;

-- Sanity check (expect 99 rows; verify new subtitle present, title/body unchanged):
-- SELECT id, taxonomy_id, country_code, status, header->>'title' AS title, header->>'subtitle' AS subtitle
-- FROM discovery.taxonomy_page_configs WHERE id IN (568, 277, 278, 279, 280, 281, 157, 790, 754, 752, 753, 282, 283, 284, 671, 285, 750, 749, 756, 751, 318, 319, 634, 320, 199, 198, 823, 636, 210, 638, 211, 200, 856, 202, 890, 201, 203, 891, 204, 857, 601, 208, 207, 209, 206, 205, 321, 322, 151, 100, 926, 748, 715, 153, 152, 164, 165, 757, 160, 163, 161, 635, 959, 150, 925, 244, 924, 156, 155, 159, 158, 960, 358, 424, 425, 675, 682, 681, 426, 530, 464, 497, 532, 531, 533, 535, 534, 680, 679, 678, 677, 430, 431, 427, 428, 429, 676, 755, 637) ORDER BY taxonomy_id, country_code;

COMMIT;
