import 'package:jaspr/dom.dart';
import 'package:jaspr/jaspr.dart';
import 'dart:math';

void main() {
  runApp(const App());
}

class App extends StatefulComponent {
  const App({super.key});

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  int step = 0;

  String? selectedRace;
  String? selectedClass;
  String characterName = "";

  Map<String, Map<String, dynamic>> stats = {};

  final races = [
    {
      "name": "Human",
      "desc":
          "Normal run of the mill person in a fantasy world, but they are good at pretty much anything. Recommended for new players",
    },
    {
      "name": "Elf",
      "desc":
          "Wanna life until 300 years old? There, choose this. They are 'beautiful' but can act all high and mightly...and they are really good at magic",
    },
    {
      "name": "Dwarf",
      "desc":
          " 'I am a dwarf and im digging a hole' Really tough people usually known for their toughness and crafts ",
    },
    {
      "name": "Dragonborn",
      "desc":
          "What do you get when a dragon and a human fuse? Thats right, a dragonborn. Awesome (no bias) and THEY CAN BREATH FIRE...or lightning or posion. your pick",
    },

    {
      "name": "Tieflings",
      "desc":
          "Someone in your family tree messes with a couple of demons and here you are, Awesome role play and usually known for mischief",
    },

    {
      "name": "Goliath",
      "desc":
          "BIG GIANTS THAT ARE TOUGH AND HIT VERY HARD. Just watch out for a slingshot",
    },

    {
      "name": "Half-Elves",
      "desc":
          "Half Human, Half Elf. NEXT!! A nice balance between magic and versitility. ALso the most played race ever",
    },

    {
      "name": "Aasimar",
      "desc":
          "Remember Tieflings? They are the complete opposite as they were touched by 'HOLY...somegthing' great thing tot thing about when making a backstory",
    },

    {
      "name": "Gnomes",
      "desc":
          "Small and clever little things. Wanna be the opposite of a Gremlin? Choose this",
    },
  ];

  final classes = [
    {
      "name": "Fighter",
      "desc":
          "Usually a front liner, and can use pretty much every weapon made under the night sky",
    },

    {
      "name": "Wizard",
      "desc":
          "Book nerd!! But a powerful one at that. it takes times but you will be able to weild insane power",
    },

    {
      "name": "Rogue",
      "desc":
          "Thief or assassin? All i know is that you are for the shadows and occasionally say 'Im Batman'",
    },

    {
      "name": "Cleric",
      "desc":
          "A woman (or man) of a god. Has very powerful magic that is used to heal people but you can do more then that",
    },

    {
      "name": "Paladin",
      "desc":
          "A man (or woman) of a god. You are tanky and smite things to death for you oath",
    },

    {
      "name": "Bard",
      "desc":
          "The center of attention. Music and charm are an embodyment of them",
    },

    {
      "name": "Monk",
      "desc":
          "You're left, you're right, you're right, you're left. You throw hands all day coz your fists are rated E for EVERYBODY",
    },

    {"name": "Barbarian", "desc": "BIG MAN, BIG SMASH"},

    {
      "name": "Warlock",
      "desc":
          "Someone made a deal with a demon and now you have a sugar mommy, or daddy that grants you power",
    },
  ];

  // STATS STATS STATS
  Map<String, dynamic> rollStatDetailed() {
    List<int> rolls = List.generate(4, (_) => Random().nextInt(6) + 1);
    List<int> sorted = List.from(rolls)..sort();
    int dropped = sorted.first;
    int total = sorted.skip(1).reduce((a, b) => a + b);

    return {"rolls": rolls, "dropped": dropped, "total": total};
  }

  void generateStats() {
    stats = {
      "STR": rollStatDetailed(),
      "DEX": rollStatDetailed(),
      "CON": rollStatDetailed(),
      "INT": rollStatDetailed(),
      "WIS": rollStatDetailed(),
      "CHA": rollStatDetailed(),
    };
  }

  int getModifier(int stat) {
    return ((stat - 10) / 2).floor();
  }

  @override
  Component build(BuildContext context) {
    return div([
      h1([text("D&D Character Creator")]),

      //initiation step
      if (step == 0) ...[
        p([text("Create your character step by step.")]),
        button(
          [text("Start")],
          events: {'click': (_) => setState(() => step = 1)},
        ),
      ],

      //step 1 – Race
      if (step == 1) ...[
        h2([text("Select Your Race")]),

        ...races.map((race) {
          final isSelected = selectedRace == race["name"];

          return div(
            [
              h3([text(race["name"]!)]),
              p([text(race["desc"]!)]),
              if (isSelected) p([text("Your selection?")]),
            ],

            //plz work for a good look
            classes: isSelected ? 'card selected' : 'card',
            events: {
              'click': (_) {
                setState(() {
                  selectedRace = race["name"];
                });
              },
            },
          );
        }),

        button(
          [text("Next")],
          events: selectedRace == null
              ? {}
              : {'click': (_) => setState(() => step = 2)},
        ),
      ],

      //step 2 – Class
      if (step == 2) ...[
        h2([text("Select Your Class")]),

        ...classes.map((c) {
          final isSelected = selectedClass == c["name"];

          return div(
            [
              h3([text(c["name"]!)]),
              p([text(c["desc"]!)]),
              if (isSelected) p([text("You sure?")]),
            ],

            //good looks (hopefully)
            classes: isSelected ? 'card selected' : 'card',
            events: {
              'click': (_) {
                setState(() {
                  selectedClass = c["name"];
                });
              },
            },
          );
        }),

        button(
          [text("Next")],
          events: selectedClass == null
              ? {}
              : {'click': (_) => setState(() => step = 3)},
        ),
      ],

      //step 3 – Stats
      if (step == 3) ...[
        h2([text("Generate Stats")]),

        p([
          text(
            "Stats are generated by rolling 4 Six sided dice (4d6), dropping the lowest, and adding the rest. The results are your stats",
          ),
        ]),

        button(
          [text("Roll Stats")],
          events: {'click': (_) => setState(() => generateStats())},
        ),

        if (stats.isNotEmpty)
          div([
            h3([text("Your Rolls")]),

            //calculation in progress
            ...stats.entries.map((entry) {
              final rolls = entry.value["rolls"] as List<int>;
              final dropped = entry.value["dropped"];
              final total = entry.value["total"];
              final mod = getModifier(total);

              return p([
                text(
                  "${entry.key}: ${rolls.join(", ")} → drop $dropped → $total (${mod >= 0 ? "+" : ""}$mod)",
                ),
              ]);
            }),

            h3([text("How Modifiers Work")]),

            p([
              text(
                "In D&D we dont use your stat points but modifiers that are determinded by your stats",
              ),
            ]),
          ]),

        button(
          [text("Next")],
          events: stats.isEmpty
              ? {}
              : {'click': (_) => setState(() => step = 4)},
        ),
      ],

      //step 4 – Summary
      if (step == 4) ...[
        h2([text("Character Summary")]),

        input(
          attributes: {
            'type': 'text',
            'placeholder': 'Enter character name',
            'value': characterName,
          },
          events: {
            'input': (event) {
              final value = (event.target as dynamic).value;
              setState(() {
                characterName = value ?? "";
              });
            },
          },
        ),

        if (characterName.isNotEmpty) h3([text("Name: $characterName")]),

        p([text("Race: $selectedRace")]),
        p([text("Class: $selectedClass")]),

        h3([text("Stats")]),
        ...stats.entries.map((entry) {
          final total = entry.value["total"];
          final mod = getModifier(total);
          return p([text("${entry.key}: $total (${mod >= 0 ? "+" : ""}$mod)")]);
        }),

        //the great reset
        button(
          [text("Create New Character")],
          events: {
            'click': (_) {
              setState(() {
                step = 0;
                selectedRace = null;
                selectedClass = null;
                stats = {};
                characterName = "";
              });
            },
          },
        ),
      ],
    ]);
  }
}
