import Foundation

struct ConstellationDatabase {
    static let winter: [Constellation] = [orion, cassiopeia, gemini, taurus, auriga]
    static let spring: [Constellation] = [leo, ursaMajor, cancer, bootes, virgo]
    static let summer: [Constellation] = [cygnus, aquila, lyra, hercules, coronaBorealis]
    static let autumn: [Constellation] = [pegasus, perseus, andromeda, aries]
    static var all: [Constellation] { winter + spring + summer + autumn }

    // ━━━ WINTER ━━━

    static let orion = Constellation(
        id: "orion", name: "Orion", latinName: "Orion", emoji: "🏹",
        difficulty: .easy, season: .winter,
        stars: [
            Star(name: "Betelgeuse", x: 0.35, y: 0.28, isAnchor: true, brightness: 0.95),
            Star(name: "Bellatrix",  x: 0.65, y: 0.30, brightness: 0.80),
            Star(name: "Alnitak",    x: 0.38, y: 0.50, brightness: 0.75),
            Star(name: "Alnilam",    x: 0.50, y: 0.48, brightness: 0.85),
            Star(name: "Mintaka",    x: 0.62, y: 0.46, brightness: 0.78),
            Star(name: "Saiph",      x: 0.40, y: 0.72, brightness: 0.70),
            Star(name: "Rigel",      x: 0.66, y: 0.70, brightness: 0.98)
        ],
        validConnections: [(0,1),(0,2),(1,4),(2,3),(3,4),(2,5),(4,6)],
        funFact: "Orion's three belt stars — Alnitak, Alnilam, and Mintaka — point directly to Sirius, the brightest star in our entire sky. Ancient Egyptian pyramids were aligned to these three stars.",
        greekMythology: "Orion was the greatest hunter in all of ancient Greece — a giant son of Poseidon who could walk on water and whose voice shook the mountains. He hunted alongside the goddess Artemis on the island of Crete. When he died — some say killed by a scorpion sent by Gaia, others say by Artemis herself in a moment of grief — Artemis wept and placed him among the stars so the world would never forget him. Even now, Scorpius the Scorpion sits on the opposite side of the sky, forever chasing him across the heavens. They never share the same sky.",
        romanMythology: "The Romans kept Orion as a warrior beloved by Diana, their goddess of the hunt. Before battles, Roman soldiers would search for Orion in the sky as a good omen. His belt was called 'Jugula' — the three stars of the jugular — and his appearance in winter skies signaled both the hunting season and the hardest months of the year.",
        relatedConstellations: [("Taurus", "Orion faces Taurus the Bull in the winter sky — eternally locked in confrontation"), ("Gemini", "The twins Castor and Pollux stand just above Orion's shoulder")]
    )

    static let cassiopeia = Constellation(
        id: "cassiopeia", name: "Cassiopeia", latinName: "Cassiopeia", emoji: "👑",
        difficulty: .easy, season: .winter,
        stars: [
            Star(name: "Schedar", x: 0.30, y: 0.45, isAnchor: true, brightness: 0.88),
            Star(name: "Caph",    x: 0.18, y: 0.28, brightness: 0.80),
            Star(name: "Cih",     x: 0.45, y: 0.55, brightness: 0.92),
            Star(name: "Ruchbah", x: 0.62, y: 0.38, brightness: 0.75),
            Star(name: "Segin",   x: 0.76, y: 0.48, brightness: 0.70)
        ],
        validConnections: [(1,0),(0,2),(2,3),(3,4)],
        funFact: "Cassiopeia never sets below the horizon in northern latitudes. She circles the North Star endlessly — visible every single clear night of the year, in every season, without exception.",
        greekMythology: "Cassiopeia was a queen of Ethiopia and she made one fatal mistake: she boasted that she was more beautiful than the Nereids, the sea nymphs beloved by Poseidon. The god of the sea was enraged. As punishment, he placed her in the sky spinning around the North Pole — sometimes right-side up, sometimes completely upside down, humbled for eternity. Her daughter Andromeda was chained to a rock as further punishment, to be devoured by a sea monster, until Perseus arrived to save her. The whole royal family — Cassiopeia, Cepheus, Andromeda, and Perseus — are all nearby in the sky.",
        romanMythology: "Romans called her Regina, the Queen, and saw her distinctive W shape as a royal throne rotating in the heavens. Because she circles Polaris without ever setting, sailors used her as a reliable navigation guide through all seasons. Her position relative to the North Star helped Roman ships cross the Mediterranean without losing their way.",
        relatedConstellations: [("Andromeda", "Cassiopeia's vanity caused her daughter Andromeda to be chained to a rock"), ("Perseus", "Perseus rescued Andromeda and married into Cassiopeia's royal family")]
    )

    static let gemini = Constellation(
        id: "gemini", name: "Gemini", latinName: "Gemini", emoji: "👯",
        difficulty: .medium, season: .winter,
        stars: [
            Star(name: "Castor",  x: 0.32, y: 0.22, isAnchor: true, brightness: 0.85),
            Star(name: "Pollux",  x: 0.58, y: 0.25, brightness: 0.90),
            Star(name: "Alhena",  x: 0.62, y: 0.52, brightness: 0.72),
            Star(name: "Wasat",   x: 0.40, y: 0.50, brightness: 0.65),
            Star(name: "Mebsuta", x: 0.36, y: 0.36, brightness: 0.68),
            Star(name: "Tejat",   x: 0.55, y: 0.40, brightness: 0.70)
        ],
        validConnections: [(0,4),(4,3),(3,2),(1,5),(5,2),(4,5)],
        funFact: "Castor looks like one star to the naked eye but is actually six stars held together by gravity — one of the most complex star systems visible from Earth without a telescope.",
        greekMythology: "Castor and Pollux were twin brothers but with a twist: Pollux was immortal because his father was Zeus, while Castor was mortal because his father was a human king. Despite this, they were inseparable — adventurers who sailed with Jason and the Argonauts searching for the Golden Fleece. When Castor was killed in battle, Pollux was so devastated that he begged Zeus to let him share his immortality. Zeus, moved by this act of love, placed them both in the sky together — forever side by side, neither death nor time able to separate them.",
        romanMythology: "Romans called them Gemini and believed they were the protectors of sailors. When lightning struck ship masts during storms, creating the glowing phenomenon called St. Elmo's fire, Roman sailors believed it was Castor and Pollux watching over them. Two flames meant both brothers were present and the ship would survive. One flame meant danger ahead. Roman soldiers also invoked the twins before cavalry charges.",
        relatedConstellations: [("Aries", "The twins sailed with Jason to retrieve Aries' Golden Fleece"), ("Orion", "Gemini stands just above the great hunter in the winter sky")]
    )

    static let taurus = Constellation(
        id: "taurus", name: "Taurus", latinName: "Taurus", emoji: "🐂",
        difficulty: .medium, season: .winter,
        stars: [
            Star(name: "Aldebaran", x: 0.50, y: 0.45, isAnchor: true, brightness: 0.95),
            Star(name: "Elnath",    x: 0.70, y: 0.22, brightness: 0.82),
            Star(name: "Hyadum I",  x: 0.38, y: 0.36, brightness: 0.68),
            Star(name: "Hyadum II", x: 0.30, y: 0.48, brightness: 0.65),
            Star(name: "Ain",       x: 0.60, y: 0.35, brightness: 0.70),
            Star(name: "Tianguan",  x: 0.72, y: 0.38, brightness: 0.62)
        ],
        validConnections: [(0,2),(2,3),(0,4),(4,1),(1,5),(4,5)],
        funFact: "Aldebaran is a red giant star so large that if it replaced our Sun, it would extend nearly to the orbit of Mercury. It is 65 light years away and visibly orange-red to the naked eye on a dark night.",
        greekMythology: "Taurus represents Zeus himself, who transformed into a magnificent white bull to approach the Phoenician princess Europa. She was enchanted by the gentle, beautiful bull and climbed onto its back. Zeus then carried her across the sea to the island of Crete, where she became the mother of Minos, who built the famous labyrinth. The Pleiades — a cluster of stars near Taurus — represent the seven daughters of Atlas, who were also transformed into stars by Zeus to save them from the hunter Orion.",
        romanMythology: "Romans saw the bull as Jupiter, their king of the gods, in disguise. The feast of Taurilia honored this bull and agricultural fertility. Taurus rising in spring was the signal for Roman farmers to begin plowing their fields — the bull literally guided the rhythm of Roman civilization through the agricultural calendar.",
        relatedConstellations: [("Orion", "The hunter Orion eternally faces the charging bull Taurus"), ("Auriga", "Auriga the charioteer rides directly above Taurus in the winter sky")]
    )

    static let auriga = Constellation(
        id: "auriga", name: "Auriga", latinName: "Auriga", emoji: "🪄",
        difficulty: .medium, season: .winter,
        stars: [
            Star(name: "Capella",    x: 0.45, y: 0.20, isAnchor: true, brightness: 0.98),
            Star(name: "Menkalinan", x: 0.68, y: 0.28, brightness: 0.82),
            Star(name: "Mahasim",    x: 0.72, y: 0.50, brightness: 0.70),
            Star(name: "Haedus I",   x: 0.55, y: 0.58, brightness: 0.65),
            Star(name: "Haedus II",  x: 0.40, y: 0.55, brightness: 0.63),
            Star(name: "Almaaz",     x: 0.28, y: 0.42, brightness: 0.60)
        ],
        validConnections: [(0,1),(1,2),(2,3),(3,4),(4,5),(5,0)],
        funFact: "Capella, Auriga's anchor star, is actually four stars — two pairs of binary stars orbiting each other. It is the sixth brightest star in the entire night sky and appears slightly golden-yellow to careful observers.",
        greekMythology: "Auriga was Erichthonius, a lame prince of Athens who could not walk. Unable to ride horses like other warriors, he invented the four-horse chariot so he could move with speed and dignity despite his disability. Athena, impressed by his ingenuity and determination, placed him in the stars as a tribute to intelligence overcoming physical limitation. He is often depicted carrying young goats on his arm — represented by the three faint stars called the Haedi, or the Kids.",
        romanMythology: "Romans identified Auriga as a charioteer of the gods — a master driver whose skill in controlling four horses simultaneously was unmatched. Roman chariot racers in the Circus Maximus would look to Auriga as their patron constellation, praying for steady hands and fast horses before entering the arena.",
        relatedConstellations: [("Taurus", "Auriga shares the star Elnath with Taurus, linking charioteer and bull"), ("Gemini", "Both winter constellations visible together in the northern sky")]
    )

    // ━━━ SPRING ━━━

    static let leo = Constellation(
        id: "leo", name: "Leo", latinName: "Leo", emoji: "🦁",
        difficulty: .easy, season: .spring,
        stars: [
            Star(name: "Regulus",  x: 0.50, y: 0.68, isAnchor: true, brightness: 0.95),
            Star(name: "Denebola", x: 0.78, y: 0.40, brightness: 0.82),
            Star(name: "Algieba",  x: 0.42, y: 0.48, brightness: 0.80),
            Star(name: "Zosma",    x: 0.62, y: 0.38, brightness: 0.72),
            Star(name: "Rasalas",  x: 0.30, y: 0.32, brightness: 0.68),
            Star(name: "Adhafera", x: 0.38, y: 0.38, brightness: 0.65)
        ],
        validConnections: [(0,2),(2,5),(5,4),(4,2),(2,3),(3,1)],
        funFact: "Regulus is one of the few bright stars that sits almost perfectly on the ecliptic — the path the Sun travels through the sky. This means the Moon and planets pass very close to it regularly, sometimes appearing to cover it entirely.",
        greekMythology: "Leo represents the Nemean Lion — the first of Hercules's twelve impossible labors. This lion had golden fur that no weapon could pierce and claws sharper than any sword. Hercules strangled it with his bare hands because no weapon could harm it. He then wore its indestructible golden pelt as armor for the rest of his labors. Zeus placed the lion in the stars to honor the beast that tested the greatest hero of the ancient world.",
        romanMythology: "Romans saw Leo as the lion of the goddess Cybele, the great mother of the gods, who rode through the heavens in a chariot pulled by lions. Leo rising in the sky marked the height of summer and the hottest, most dangerous days — when the lion's heat was felt most strongly on Earth. Roman emperors often adopted the lion as their personal symbol, making Leo a constellation of power and divine authority.",
        relatedConstellations: [("Hercules", "Leo was the Nemean Lion — the first of Hercules' twelve labors"), ("Cancer", "Cancer sits next to Leo; both faced Hercules in battle")]
    )

    static let ursaMajor = Constellation(
        id: "ursa_major", name: "Ursa Major", latinName: "Ursa Major", emoji: "🐻",
        difficulty: .easy, season: .spring,
        stars: [
            Star(name: "Dubhe",  x: 0.28, y: 0.30, isAnchor: true, brightness: 0.88),
            Star(name: "Merak",  x: 0.32, y: 0.45, brightness: 0.85),
            Star(name: "Phecda", x: 0.48, y: 0.50, brightness: 0.80),
            Star(name: "Megrez", x: 0.44, y: 0.32, brightness: 0.72),
            Star(name: "Alioth", x: 0.60, y: 0.26, brightness: 0.90),
            Star(name: "Mizar",  x: 0.72, y: 0.22, brightness: 0.85),
            Star(name: "Alkaid", x: 0.84, y: 0.18, brightness: 0.88)
        ],
        validConnections: [(0,1),(1,2),(2,3),(3,0),(3,4),(4,5),(5,6)],
        funFact: "Dubhe and Merak are called the Pointer Stars. Draw an imaginary line through them and extend it five times their distance apart — that line ends exactly at Polaris, the North Star. Sailors have used this trick for thousands of years.",
        greekMythology: "Zeus fell in love with a beautiful nymph named Callisto, a devoted follower of Artemis who had sworn to never love a man. When Zeus's wife Hera discovered their love, she transformed Callisto into a bear out of jealousy and rage. Callisto wandered the forests as a bear for years, until one day her own son Arcas — now a hunter — almost killed her, not knowing she was his mother. Zeus intervened at the last moment and swept them both into the sky: Callisto became Ursa Major, the Great Bear, and Arcas became Ursa Minor beside her. Hera, still furious, convinced the sea gods to never let the bears rest below the horizon — which is why they circle the pole and never set.",
        romanMythology: "Romans called her Ursa Major and told a similar tale but emphasized the tragedy of a human consciousness permanently trapped in an animal's body — aware of everything but unable to speak or explain. Jupiter placed her in the sky both as protection and as a reminder that divine love carries consequences that outlast the love itself. Roman astronomers used Ursa Major as their primary circumpolar reference point.",
        relatedConstellations: [("Boötes", "Boötes the Herdsman eternally drives the Great Bear around the pole"), ("Leo", "Both spring constellations linked to the celestial hunt")]
    )

    static let cancer = Constellation(
        id: "cancer", name: "Cancer", latinName: "Cancer", emoji: "🦀",
        difficulty: .medium, season: .spring,
        stars: [
            Star(name: "Acubens",          x: 0.28, y: 0.55, isAnchor: true, brightness: 0.55),
            Star(name: "Asellus Borealis", x: 0.48, y: 0.35, brightness: 0.58),
            Star(name: "Asellus Australis",x: 0.52, y: 0.50, brightness: 0.60),
            Star(name: "Tarf",             x: 0.70, y: 0.62, brightness: 0.68),
            Star(name: "Iota Cancri",      x: 0.38, y: 0.28, brightness: 0.52)
        ],
        validConnections: [(0,4),(4,1),(1,2),(2,3),(1,0)],
        funFact: "Cancer is the faintest of all the zodiac constellations — its stars are so dim they can only be seen on a truly dark night far from city lights. At its heart lies the Beehive Cluster, a group of over a thousand stars visible to the naked eye as a faint fuzzy patch.",
        greekMythology: "While Hercules was battling the Lernaean Hydra — the serpent that grew two heads for every one cut off — Hera sent a giant crab to distract him by pinching his foot. It was a small act in a great battle. The crab was crushed almost immediately by Hercules. But Hera, honoring its loyalty and small act of bravery, placed it in the sky. Cancer is a tribute to trying, even when the odds are impossibly against you.",
        romanMythology: "Romans saw Cancer as the gateway through which souls descended from heaven into human bodies at birth — the Cancer Gate, or Janua Coeli. It was considered a portal between the divine and mortal worlds. Because the Sun once reached its northernmost point in Cancer during the summer solstice, it held special significance in Roman religious calendars, though this has shifted over millennia due to the wobble of the Earth.",
        relatedConstellations: [("Hercules", "Cancer was sent by Hera to distract Hercules during his labors"), ("Leo", "Sits beside Leo, the Nemean Lion that Hercules also fought")]
    )

    static let bootes = Constellation(
        id: "bootes", name: "Boötes", latinName: "Boötes", emoji: "🌾",
        difficulty: .medium, season: .spring,
        stars: [
            Star(name: "Arcturus",   x: 0.50, y: 0.55, isAnchor: true, brightness: 0.98),
            Star(name: "Izar",       x: 0.42, y: 0.38, brightness: 0.80),
            Star(name: "Muphrid",    x: 0.65, y: 0.48, brightness: 0.75),
            Star(name: "Seginus",    x: 0.32, y: 0.28, brightness: 0.70),
            Star(name: "Rho Boötes", x: 0.55, y: 0.28, brightness: 0.60),
            Star(name: "Nekkar",     x: 0.45, y: 0.22, brightness: 0.65)
        ],
        validConnections: [(0,2),(0,1),(1,3),(3,5),(5,4),(4,1)],
        funFact: "Arcturus is the brightest star in the northern hemisphere's sky and the fourth brightest in the entire night sky. In 1933, its light was used to power the lights at the Chicago World's Fair — chosen because that same starlight had left Arcturus exactly 40 years earlier, during the previous World's Fair.",
        greekMythology: "Boötes is the Bear Driver — the figure who eternally chases Ursa Major and Ursa Minor around the North Pole, night after night, century after century. He is identified as Arcas, the son of Callisto, placed near his bear-mother in the sky by Zeus. Some myths say he was the inventor of the plow and the wagon, and that Demeter placed him among the stars to honor his role in teaching humanity to farm and survive winter. He carries a staff and his hunting dogs, the constellation Canes Venatici, run beside him.",
        romanMythology: "Romans called him Arctophylax, the Bear Guardian, and saw his eternal circling of the pole as the cosmic act of a faithful shepherd guarding his flock. Arcturus, his brightest star, was one of the most important navigation stars for Roman sailors, especially when sailing north into unknown waters beyond the Mediterranean.",
        relatedConstellations: [("Ursa Major", "Boötes eternally herds the Great Bear around the celestial pole"), ("Virgo", "Both spring constellations; Boötes guards the harvest maiden")]
    )

    static let virgo = Constellation(
        id: "virgo", name: "Virgo", latinName: "Virgo", emoji: "🌿",
        difficulty: .medium, season: .spring,
        stars: [
            Star(name: "Spica",       x: 0.55, y: 0.68, isAnchor: true, brightness: 0.97),
            Star(name: "Porrima",     x: 0.42, y: 0.48, brightness: 0.82),
            Star(name: "Auva",        x: 0.35, y: 0.35, brightness: 0.70),
            Star(name: "Vindemiatrix",x: 0.65, y: 0.35, brightness: 0.78),
            Star(name: "Zaniah",      x: 0.30, y: 0.52, brightness: 0.65),
            Star(name: "Heze",        x: 0.60, y: 0.52, brightness: 0.68)
        ],
        validConnections: [(0,1),(1,2),(2,4),(1,3),(3,5),(5,0)],
        funFact: "Spica is actually two massive stars orbiting so close to each other that they are egg-shaped — distorted by each other's gravity. They orbit their common center once every four days. Spica's brightness helped the ancient astronomer Hipparchus discover the precession of the Earth's axis.",
        greekMythology: "Virgo represents Demeter, the goddess of the harvest, or her daughter Persephone. When Persephone was taken to the underworld by Hades each autumn, Demeter's grief caused all crops to wither and die — winter. When Persephone returned each spring, Demeter's joy brought the crops back to life. Virgo visible in spring skies is Persephone returning from the underworld, bringing warmth and growth with her. The ear of grain she holds is Spica.",
        romanMythology: "Romans identified Virgo as Ceres — their goddess of grain and agriculture, from whose name we get the word 'cereal.' Her festival, the Cerealia, was celebrated in April when Virgo rises prominently. Roman farmers believed that honoring Virgo with offerings would ensure a good harvest. Spica's position in the sky was used to calibrate the Roman calendar and determine planting seasons.",
        relatedConstellations: [("Boötes", "The herdsman watches over the harvest maiden Virgo"), ("Leo", "Leo leads Virgo across the spring sky")]
    )

    // ━━━ SUMMER ━━━

    static let cygnus = Constellation(
        id: "cygnus", name: "Cygnus", latinName: "Cygnus", emoji: "Swan",
        difficulty: .easy, season: .summer,
        stars: [
            Star(name: "Deneb",       x: 0.48, y: 0.18, isAnchor: true, brightness: 0.95),
            Star(name: "Sadr",        x: 0.48, y: 0.42, brightness: 0.85),
            Star(name: "Albireo",     x: 0.48, y: 0.72, brightness: 0.75),
            Star(name: "Gienah",      x: 0.25, y: 0.42, brightness: 0.78),
            Star(name: "Delta Cygni", x: 0.70, y: 0.42, brightness: 0.72),
            Star(name: "Zeta Cygni",  x: 0.68, y: 0.28, brightness: 0.65)
        ],
        validConnections: [(0,1),(1,2),(3,1),(1,4),(0,5)],
        funFact: "Deneb is one of the most luminous stars known — if it were as close to us as Sirius, it would cast shadows at night and be as bright as a crescent moon. It is roughly 2,600 light years away, yet still one of the brightest stars in our sky.",
        greekMythology: "Zeus disguised himself as a swan to visit the Spartan queen Leda — and this myth is the most debated of all. Their union resulted in four children hatched from eggs, including Helen of Troy, whose beauty launched a thousand ships and began the Trojan War. The swan in the stars is Zeus himself, returning to Olympus after the encounter. Some myths say Cygnus is Orpheus, transformed into a swan after his death and placed next to his lyre — Lyra — in the sky forever.",
        romanMythology: "Romans called the cross shape of Cygnus the Northern Cross and associated it with the story of Phaethon, the son of Sol (the Sun god), who begged to drive the solar chariot. Unable to control the horses, he scorched the Earth. Jupiter struck him down with lightning. His best friend Cycnus dove into the river where Phaethon fell, weeping so deeply that the gods took pity and transformed him into a swan, placing him in the sky to eternally search the waters below.",
        relatedConstellations: [("Lyra", "Orpheus became Cygnus the Swan, placed beside his Lyra forever"), ("Aquila", "Together with Lyra, they form the Summer Triangle")]
    )

    static let aquila = Constellation(
        id: "aquila", name: "Aquila", latinName: "Aquila", emoji: "🦅",
        difficulty: .easy, season: .summer,
        stars: [
            Star(name: "Altair",        x: 0.50, y: 0.50, isAnchor: true, brightness: 0.96),
            Star(name: "Tarazed",       x: 0.38, y: 0.38, brightness: 0.82),
            Star(name: "Alshain",       x: 0.62, y: 0.42, brightness: 0.72),
            Star(name: "Delta Aquilae", x: 0.42, y: 0.62, brightness: 0.68),
            Star(name: "Zeta Aquilae",  x: 0.58, y: 0.65, brightness: 0.65)
        ],
        validConnections: [(1,0),(0,2),(0,3),(3,4)],
        funFact: "Altair rotates so fast — once every 9 hours compared to our Sun's 25 days — that it bulges noticeably at its equator. It is measurably wider than it is tall, making it one of the few stars whose actual shape has been directly observed from Earth.",
        greekMythology: "Aquila is the eagle of Zeus — the most powerful bird of the most powerful god. This eagle carried Zeus's thunderbolts across the sky and also carried the young Trojan prince Ganymede up to Olympus to become the cupbearer of the gods. In some myths, Aquila is also the eagle who tortured the Titan Prometheus daily, eating his regenerating liver for centuries as punishment for giving fire to humanity — until Hercules freed him.",
        romanMythology: "Romans saw Aquila as Jupiter's personal messenger and weapon-carrier. The Roman legions adopted the eagle as their supreme symbol — the Aquila standard that led every Roman army into battle. Losing the Aquila standard was the greatest disgrace a Roman legion could suffer. By placing the eagle in the stars, the Romans connected their earthly military power directly to divine authority.",
        relatedConstellations: [("Hercules", "Aquila's eagle tortured Prometheus until Hercules freed him"), ("Cygnus", "Together with Lyra, they form the Summer Triangle")]
    )

    static let lyra = Constellation(
        id: "lyra", name: "Lyra", latinName: "Lyra", emoji: "🎵",
        difficulty: .medium, season: .summer,
        stars: [
            Star(name: "Vega",           x: 0.50, y: 0.22, isAnchor: true, brightness: 0.98),
            Star(name: "Sulafat",        x: 0.38, y: 0.55, brightness: 0.75),
            Star(name: "Sheliak",        x: 0.50, y: 0.58, brightness: 0.72),
            Star(name: "Delta-1 Lyrae",  x: 0.62, y: 0.55, brightness: 0.65),
            Star(name: "Epsilon Lyrae",  x: 0.65, y: 0.35, brightness: 0.62)
        ],
        validConnections: [(0,1),(1,2),(2,3),(3,0),(0,4)],
        funFact: "Vega will become Earth's North Star in about 12,000 years due to the slow wobble of Earth's axis. It was also the very first star ever recorded on a photograph and the first star other than the Sun to have its spectrum analyzed in 1872.",
        greekMythology: "Lyra is the lyre of Orpheus — the greatest musician who ever lived. His music was so beautiful that rivers stopped flowing to listen, trees uprooted themselves to follow him, and wild animals lay down peacefully beside each other. When his wife Eurydice died, Orpheus descended into the underworld and played for Hades himself. Hades wept — the only time in all of mythology the god of death cried — and agreed to return Eurydice, on one condition: Orpheus must not look back. He looked back. He lost her forever. After his death, Zeus placed his lyre in the sky so his music would never truly be gone.",
        romanMythology: "Romans associated Lyra with Mercury, inventor of the lyre, who crafted the first one from a tortoise shell. The lyre became the instrument of Apollo, god of music and the sun, and Roman poets prayed to it for inspiration. The stars of Lyra were considered auspicious for artists, musicians, and those whose work required divine inspiration.",
        relatedConstellations: [("Cygnus", "Orpheus became a swan and was placed beside his lyre"), ("Hercules", "Both summer constellations; Hercules kneels near the lyre")]
    )

    static let hercules = Constellation(
        id: "hercules", name: "Hercules", latinName: "Hercules", emoji: "💪",
        difficulty: .medium, season: .summer,
        stars: [
            Star(name: "Rasalgethi",     x: 0.50, y: 0.25, isAnchor: true, brightness: 0.80),
            Star(name: "Kornephoros",    x: 0.42, y: 0.42, brightness: 0.88),
            Star(name: "Marsic",         x: 0.28, y: 0.50, brightness: 0.72),
            Star(name: "Pi Herculis",    x: 0.58, y: 0.42, brightness: 0.70),
            Star(name: "Sarin",          x: 0.68, y: 0.52, brightness: 0.68),
            Star(name: "Delta Herculis", x: 0.40, y: 0.58, brightness: 0.65),
            Star(name: "Zeta Herculis",  x: 0.55, y: 0.62, brightness: 0.78)
        ],
        validConnections: [(0,1),(1,2),(1,3),(3,4),(1,5),(5,6),(6,3)],
        funFact: "At the heart of Hercules lies the Great Hercules Cluster — M13 — a ball of 300,000 stars packed tightly together. On a dark night it is barely visible to the naked eye as a fuzzy dot. In 1974, humanity sent a radio message toward it from the Arecibo telescope. It will arrive in about 21,000 years.",
        greekMythology: "Hercules was the greatest hero of the ancient world — the son of Zeus and a mortal woman, gifted with strength that no god or monster could match. But Hera, jealous of Zeus's love for his mother, drove Hercules temporarily mad, causing him to harm those he loved most. To atone, the Oracle at Delphi commanded him to complete twelve impossible tasks — the Twelve Labors. He strangled the Nemean Lion, slew the nine-headed Hydra, cleaned the Augean Stables in a single day, captured the Golden Hind, and eleven more. He succeeded at all twelve. Zeus placed him in the sky as the ultimate symbol of mortal potential — what a human being can achieve when they refuse to give up.",
        romanMythology: "Romans worshipped Hercules more intensely than almost any other hero-god, building him temples throughout the empire. They called him Hercules Victor — Hercules the Conqueror — and merchants paid tribute to him for safe trade routes. Roman athletes, soldiers, and anyone facing impossible odds prayed to Hercules. His presence in the sky meant that impossible things are achievable, and that strength of character matters more than strength of body.",
        relatedConstellations: [("Leo", "Hercules strangled Leo the Nemean Lion as his first labor"), ("Cancer", "The crab attacked Hercules during his battle with the Hydra"), ("Corona Borealis", "The crown Hercules won for Ariadne from Dionysus")]
    )

    static let coronaBorealis = Constellation(
        id: "corona_borealis", name: "Corona Borealis", latinName: "Corona Borealis", emoji: "💍",
        difficulty: .medium, season: .summer,
        stars: [
            Star(name: "Alphecca",    x: 0.50, y: 0.45, isAnchor: true, brightness: 0.85),
            Star(name: "Nusakan",     x: 0.35, y: 0.40, brightness: 0.70),
            Star(name: "Gamma CrB",   x: 0.28, y: 0.52, brightness: 0.62),
            Star(name: "Theta CrB",   x: 0.65, y: 0.38, brightness: 0.60),
            Star(name: "Delta CrB",   x: 0.72, y: 0.50, brightness: 0.58),
            Star(name: "Epsilon CrB", x: 0.58, y: 0.58, brightness: 0.55)
        ],
        validConnections: [(2,1),(1,0),(0,3),(3,4),(0,5)],
        funFact: "Within Corona Borealis lies a star called T Coronae Borealis — a recurrent nova that periodically explodes, becoming visible to the naked eye as a new bright star appearing in the crown. Astronomers predict it will do this again around 2024-2025, temporarily creating what looks like a new star in the crown.",
        greekMythology: "This crown belongs to Ariadne, the princess of Crete who saved Theseus from the Minotaur's labyrinth. She gave him a ball of thread so he could find his way out after slaying the beast. Theseus promised to take her with him when he left Crete. He did — but then abandoned her on the island of Naxos while she slept. The god Dionysus found her weeping alone on the shore. He fell in love with her immediately. At their wedding feast, he took her jeweled crown and threw it into the sky, where it became the Northern Crown — a symbol of love that outlasted betrayal.",
        romanMythology: "Romans called it Corona and associated it with Bacchus, their god of wine and celebration, who gave the crown to Ariadne. It was also seen as the crown of a victorious general returning from war — the triumphant wreath placed on a conqueror's head. Roman emperors connected themselves symbolically to the Northern Crown to claim divine right to rule.",
        relatedConstellations: [("Hercules", "The crown sits beside Hercules, who kneels in the summer sky"), ("Lyra", "Both celestial treasures — Ariadne's crown and Orpheus' lyre")]
    )

    // ━━━ AUTUMN ━━━

    static let pegasus = Constellation(
        id: "pegasus", name: "Pegasus", latinName: "Pegasus", emoji: "🐴",
        difficulty: .easy, season: .autumn,
        stars: [
            Star(name: "Markab",  x: 0.25, y: 0.70, isAnchor: true, brightness: 0.80),
            Star(name: "Scheat",  x: 0.25, y: 0.30, brightness: 0.82),
            Star(name: "Algenib", x: 0.70, y: 0.70, brightness: 0.75),
            Star(name: "Enif",    x: 0.12, y: 0.50, brightness: 0.85),
            Star(name: "Matar",   x: 0.45, y: 0.18, brightness: 0.70)
        ],
        validConnections: [(0,1),(1,4),(0,2),(1,3)],
        funFact: "The Great Square of Pegasus is so large in the sky that you can fit the entire constellation of Aries inside it with room to spare. On a dark night, the number of faint stars visible inside the square is used by astronomers to measure sky darkness and light pollution.",
        greekMythology: "Pegasus was born from the blood of Medusa when Perseus beheaded her — the winged horse sprang fully formed from her severed neck. The hero Bellerophon tamed Pegasus using a golden bridle given by Athena and rode him to defeat the fearsome Chimera — a fire-breathing monster with a lion's head, a goat's body, and a serpent's tail. Bellerophon then attempted to ride Pegasus all the way to Mount Olympus to join the gods. Zeus, angered by this human arrogance, sent a fly to sting Pegasus. The horse bucked, Bellerophon fell back to Earth, and Pegasus continued to Olympus alone, where Zeus placed him in the stars.",
        romanMythology: "Romans kept Pegasus as a symbol of poetic inspiration — the sacred winged horse carried the Muses' gifts to deserving poets and artists. The spring Hippocrene on Mount Helicon, sacred to the Muses, was said to have been created by a single strike of Pegasus's hoof. Roman poets invoked Pegasus before beginning their greatest works, asking for the divine inspiration the horse represented.",
        relatedConstellations: [("Perseus", "Pegasus was born from Medusa's blood when Perseus slew her"), ("Andromeda", "Andromeda shares the star Alpheratz with the Great Square of Pegasus")]
    )

    static let perseus = Constellation(
        id: "perseus", name: "Perseus", latinName: "Perseus", emoji: "⚔️",
        difficulty: .easy, season: .autumn,
        stars: [
            Star(name: "Mirfak",         x: 0.45, y: 0.30, isAnchor: true, brightness: 0.92),
            Star(name: "Algol",          x: 0.28, y: 0.48, brightness: 0.88),
            Star(name: "Zeta Persei",    x: 0.55, y: 0.48, brightness: 0.75),
            Star(name: "Xi Persei",      x: 0.65, y: 0.40, brightness: 0.72),
            Star(name: "Epsilon Persei", x: 0.58, y: 0.25, brightness: 0.68),
            Star(name: "Delta Persei",   x: 0.35, y: 0.38, brightness: 0.70)
        ],
        validConnections: [(0,5),(5,1),(0,4),(0,2),(2,3),(0,1)],
        funFact: "Algol in Perseus is called the Demon Star because it visibly dims every 2.87 days — ancient astronomers noticed it blinked like a malevolent eye. We now know it's actually two stars orbiting each other, one regularly blocking the other's light. It was the first eclipsing binary star system ever discovered.",
        greekMythology: "Perseus was sent on what everyone believed was a suicide mission: bring back the head of Medusa, the Gorgon whose gaze turned anyone who looked at her to stone. The gods secretly equipped him: Athena gave him a mirrored shield, Hermes gave him winged sandals and an adamantine sword. Using the reflection in his shield, Perseus beheaded Medusa without ever looking at her directly. On his way home, he spotted Andromeda chained to a cliff, left as a sacrifice to a sea monster. He killed the monster, freed her, and married her. Perseus is the ultimate story of intelligence, preparation, and courage over seemingly impossible odds.",
        romanMythology: "Romans saw Perseus as the model Roman hero — the man who uses his mind as much as his sword, who accepts help from the gods with humility, and who protects the innocent with his power. His story was popular in Roman art and theater. Algol, his demon star, was considered an ill omen by Roman astrologers when it was at its dimmest — a sign that evil forces were temporarily stronger than good.",
        relatedConstellations: [("Andromeda", "Perseus rescued Andromeda from the sea monster Cetus"), ("Cassiopeia", "Cassiopeia's vanity led to Andromeda's peril and Perseus' heroism"), ("Pegasus", "Pegasus was born when Perseus slew Medusa")]
    )

    static let andromeda = Constellation(
        id: "andromeda", name: "Andromeda", latinName: "Andromeda", emoji: "⛓️",
        difficulty: .medium, season: .autumn,
        stars: [
            Star(name: "Alpheratz",        x: 0.22, y: 0.55, isAnchor: true, brightness: 0.88),
            Star(name: "Mirach",           x: 0.45, y: 0.45, brightness: 0.85),
            Star(name: "Almach",           x: 0.68, y: 0.35, brightness: 0.82),
            Star(name: "Delta Andromedae", x: 0.38, y: 0.62, brightness: 0.68),
            Star(name: "Pi Andromedae",    x: 0.55, y: 0.28, brightness: 0.65)
        ],
        validConnections: [(0,1),(1,2),(1,3),(2,4)],
        funFact: "The Andromeda Galaxy — visible near this constellation — is the farthest object visible to the naked eye, at 2.5 million light years away. The light you see left it before humans existed. It is also heading toward our Milky Way and will collide with it in about 4.5 billion years.",
        greekMythology: "Andromeda was the princess of Ethiopia, daughter of Cassiopeia and Cepheus. When her mother boasted of her beauty and angered Poseidon, it was Andromeda who paid the price — chained naked to a sea cliff as a sacrifice to the monster Cetus. She could not escape. She could only wait. Perseus arrived on his winged sandals, fresh from slaying Medusa. He saw her, loved her instantly, and made a deal with her father: he would kill the monster in exchange for her hand. He kept his word. Andromeda's story is one of survival, not helplessness — she endured the impossible and was rewarded with a hero, a kingdom, and eventually the stars.",
        romanMythology: "Romans called her Andromeda and kept her story largely intact, admiring it as a tale of loyalty — her suffering caused by her mother's vanity, her rescue by a worthy hero. Roman women were encouraged to see Andromeda as a model of dignified endurance under unjust circumstances. Her galaxy, not visible to Romans without telescopes, was discovered centuries later but was named for her constellation — a galaxy carrying her name into infinity.",
        relatedConstellations: [("Perseus", "Perseus rescued Andromeda from the sea monster"), ("Cassiopeia", "Andromeda's mother, whose vanity caused her chains"), ("Pegasus", "Shares the star Alpheratz with the Great Square of Pegasus")]
    )

    static let aries = Constellation(
        id: "aries", name: "Aries", latinName: "Aries", emoji: "🐏",
        difficulty: .medium, season: .autumn,
        stars: [
            Star(name: "Hamal",           x: 0.42, y: 0.38, isAnchor: true, brightness: 0.88),
            Star(name: "Sheratan",        x: 0.58, y: 0.42, brightness: 0.82),
            Star(name: "Mesarthim",       x: 0.65, y: 0.50, brightness: 0.68),
            Star(name: "Delta Arietis",   x: 0.30, y: 0.52, brightness: 0.62),
            Star(name: "Epsilon Arietis", x: 0.35, y: 0.28, brightness: 0.58)
        ],
        validConnections: [(0,4),(0,3),(0,1),(1,2)],
        funFact: "Two thousand years ago, the Sun was in Aries during the spring equinox — the first day of spring — making it the first sign of the zodiac. The Earth's wobble has since shifted this to Pisces, but Aries is still officially called the First Point of Aries in astronomy, and all celestial coordinates are measured from this point.",
        greekMythology: "Aries is the Golden Ram — the most extraordinary animal in all of Greek mythology. When the prince Phrixus and his sister Helle were about to be sacrificed by their wicked stepmother, the god Hermes sent a winged golden ram to rescue them. They climbed onto its back. During the flight, Helle fell into the sea — that strait is still called the Hellespont, the Sea of Helle. Phrixus reached safety in Colchis, where he sacrificed the ram to Zeus in gratitude and gave its Golden Fleece to the king. That Fleece became the prize that sent Jason and the Argonauts on their greatest quest.",
        romanMythology: "Romans associated Aries with Mars, their god of war, and considered it the most powerful zodiac sign — the first, the leader, the initiator of the cosmic year. Roman generals born under Aries were considered naturally gifted with military instinct. The beginning of the Roman new year was tied to Aries rising, and major military campaigns were often launched when the Sun entered this constellation, seeking Mars's blessing for battle.",
        relatedConstellations: [("Gemini", "Castor and Pollux sailed with Jason to retrieve the Golden Fleece"), ("Pegasus", "Both mounted creatures of the sky in neighboring autumn constellations")]
    )
}
