import '../models/quest_model.dart';

// EXPLORE and SIMULATE content. Card lists and correct answers come from the activity
// descriptions in PEDAGOGICAL-FINAL-na-jud.docx. Where the document names only the correct
// answer, wrong options (distractors) were taken from the document's own PLAY distractors or
// written by the app; those are listed in CURRICULUM_REVIEW.md.

// ───────────────────────── WEEK 1 ─────────────────────────
final ActivityDef w1Explore = ActivityDef(
  title: 'Story Element Explorer',
  intro: 'Drag each card to the correct category. Tap a card, then tap a category if you prefer.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Story Element Explorer',
      instruction: 'Drag each card to the correct story element.',
      hints: [
        'Who is in the story?',
        'Where did Jenny and her classmates plant their pechay?',
        'What problem did Jenny and her classmates encounter after several days of heavy rain?',
        'What did the group do to help the pechay plants grow healthy again?',
      ],
      categories: ['Characters', 'Setting', 'Problem', 'Major Events', 'Resolution'],
      cards: [
        SortCardData('Jenny and her classmates', 'Characters', emoji: '👧'),
        SortCardData('Maglambing Integrated School', 'Setting', emoji: '🏫'),
        SortCardData('The school garden', 'Setting', emoji: '🌱'),
        SortCardData('Heavy rain made the soil too wet', 'Problem', emoji: '🌧️'),
        SortCardData('The pechay leaves turned yellow', 'Problem', emoji: '🍂'),
        SortCardData('They cleaned the garden and planted the seeds', 'Major Events', emoji: '🧑‍🌾'),
        SortCardData('Jenny recorded the growth of the plants', 'Major Events', emoji: '📝'),
        SortCardData('They made small canals to remove excess water', 'Resolution', emoji: '💧'),
        SortCardData('They changed their watering schedule', 'Resolution', emoji: '🗓️'),
      ],
    ),
  ],
);

final ActivityDef w1Simulate = ActivityDef(
  title: 'Build Jenny’s Story Map',
  intro: 'Complete the story map using the correct details from the story. You can change your answers before you submit.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Story Map: Character, Setting, Problem',
      instruction: 'Choose the correct detail for each part of the story map.',
      hints: ['Reread the first and third paragraphs.'],
      choices: [
        ChoiceItem('Character', 'Who planted pechay for the school gardening contest?',
            ['Jenny and her classmates', 'The school principal', 'A market vendor', 'The school gardener'], [0],
            clue: 'Reread the first paragraph. Who decided to plant pechay?'),
        ChoiceItem('Setting', 'Where did Jenny and her classmates plant their pechay?',
            ['At Maglambing Integrated School', 'At Libuacan Cold Spring', 'At the public market', 'At Mount Kamayo'], [0],
            clue: 'Where did Jenny study? Look at the first sentence.'),
        ChoiceItem('Problem', 'What happened to the pechay plants after several days of heavy rain?',
            ['The soil became too wet and the leaves turned yellow.', 'The seeds went missing.', 'The teacher cancelled the contest.', 'The students forgot to clean the garden.'], [0],
            clue: 'Reread the paragraph that begins with “After several days…”.'),
      ],
    ),
    ActivityStep(
      type: StepType.sequence,
      title: 'Story Map: Major Events',
      instruction: 'What did Jenny and her classmates do after they noticed the yellow leaves? Arrange the events in order.',
      hints: ['What did they do first, instead of giving up?'],
      sequence: [
        SeqItem('They asked their teacher for help.', emoji: '🙋', clue: 'What did they do first, instead of giving up?'),
        SeqItem('They learned that too much water could harm plants.', emoji: '💡', clue: 'What did they learn after asking for help?'),
        SeqItem('They made small canals to remove excess water.', emoji: '💧', clue: 'How did they remove the extra water?'),
        SeqItem('They changed their watering schedule.', emoji: '🗓️', clue: 'What did they change after making canals?'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Story Map: Resolution',
      instruction: 'Choose how the problem was solved.',
      hints: ['Reread the fourth and fifth paragraphs.'],
      choices: [
        ChoiceItem('Resolution', 'How did the group help the pechay plants grow healthy again?',
            ['They improved drainage and changed their watering schedule.', 'They abandoned the contest.', 'The teacher planted a different crop.', 'Jenny took the plants home.'], [0],
            clue: 'Look for what the group did with the extra water and with their watering routine.'),
      ],
    ),
  ],
  summary: [
    DetailItem('Character', 'Jenny and her classmates planted pechay.'),
    DetailItem('Setting', 'Maglambing Integrated School, in the school garden.'),
    DetailItem('Problem', 'Heavy rain made the soil too wet, and the leaves turned yellow.'),
    DetailItem('Major Events', 'They asked their teacher for help, learned that too much water harms plants, made canals, and changed the watering schedule.'),
    DetailItem('Resolution', 'They improved drainage and changed their watering schedule, and the pechay grew new, healthy leaves.'),
  ],
);

// ───────────────────────── WEEK 2 ─────────────────────────
final List<SeqItem> miaEvents = [
  SeqItem('A Visit to Libuacan Cold Spring',
      emoji: '🏞️',
      detail: 'Mia and her family visited Libuacan Cold Spring in Maglambing, Surigao del Sur.',
      clue: 'What did Mia and her family do at the beginning of the story?'),
  SeqItem('The Trash on the Ground',
      emoji: '🗑️',
      detail: 'Mia noticed plastic wrappers and empty bottles scattered on the ground.',
      clue: 'What did Mia see on the ground when she arrived at the spring?'),
  SeqItem('A Mother’s Explanation',
      emoji: '👩',
      detail: 'Mia’s mother explained that some people forget to throw their garbage into proper bins.',
      clue: 'What did Mia’s mother say about the garbage on the ground?'),
  SeqItem('Mia’s Decision to Help',
      emoji: '💪',
      detail: 'Mia felt sad about the litter and decided to help keep the spring clean.',
      clue: 'How did Mia feel about the litter, and what did she decide to do?'),
  SeqItem('Picking Up the Trash',
      emoji: '🧺',
      detail: 'After swimming, Mia picked up the trash near their resting place and put it into a trash bag.',
      clue: 'What did Mia do after swimming?'),
  SeqItem('Cleaning Together',
      emoji: '👨‍👩‍👧',
      detail: 'Mia’s family joined her in cleaning the area around their resting place.',
      clue: 'Who helped Mia clean the area around their resting place?'),
  SeqItem('Reminding Others',
      emoji: '📣',
      detail: 'Before going home, Mia reminded her family to take their trash with them and encouraged her friends to keep the spring clean.',
      clue: 'What did Mia say before going home?'),
  SeqItem('Mia Helps the Environment',
      emoji: '🌍',
      detail: 'Mia learned that everyone could help protect nature through small actions.',
      clue: 'What lesson did Mia learn at the end of the story?'),
];

final ActivityDef w2Explore = ActivityDef(
  title: 'Arrange the Events — Put the Story in Order!',
  intro: 'What happened first, next, after that, and last? Put the eight event cards in order.',
  steps: [
    ActivityStep(
      type: StepType.sequence,
      title: 'Put the Story in Order',
      instruction: 'Drag the event cards into the numbered spaces, from the beginning to the end of the story.',
      hints: [
        'Where did Mia and her family go at the beginning of the story?',
        'What did Mia see on the ground when they arrived?',
        'What did Mia decide to do after seeing the litter?',
        'What did Mia do after swimming?',
      ],
      sequence: miaEvents,
    ),
  ],
);

final ActivityDef w2Simulate = ActivityDef(
  title: 'Reconstruct the Mystery',
  intro: 'Rebuild Mia’s day. Arrange all eight events, check your sequence, then explore your timeline.',
  steps: [
    ActivityStep(
      type: StepType.sequence,
      title: 'Reconstruct the Timeline',
      instruction: 'Place the eight shuffled events in the correct order, then press Check Sequence.',
      hints: [
        'Use sequencing words: first, next, after that, later, finally.',
        'Which event had to happen before Mia could decide to help?',
      ],
      sequence: miaEvents,
      showTimeline: true,
    ),
  ],
);

// ───────────────────────── WEEK 3 ─────────────────────────
final ActivityDef w3Explore = ActivityDef(
  title: 'Market Detail Detective',
  intro: 'Look for matching details in the story. Drag each card to the right work area.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Market Detail Detective',
      instruction: 'Sort the cards into Characters, Setting, Market Goods, and Clean-Market Actions.',
      hints: ['Where did Bea go?', 'What food did she choose with her mother?', 'What did she notice on the ground?'],
      categories: ['Characters', 'Setting', 'Market Goods', 'Clean-Market Actions'],
      cards: [
        SortCardData('Bea and her mother', 'Characters', emoji: '👧'),
        SortCardData('Farmers carrying baskets', 'Characters', emoji: '🧑‍🌾'),
        SortCardData('The public market in Tagbina', 'Setting', emoji: '🏪'),
        SortCardData('Vegetables', 'Market Goods', emoji: '🥬'),
        SortCardData('Fish', 'Market Goods', emoji: '🐟'),
        SortCardData('Bananas', 'Market Goods', emoji: '🍌'),
        SortCardData('Reusable bags', 'Clean-Market Actions', emoji: '👜'),
        SortCardData('Putting garbage in a proper bin', 'Clean-Market Actions', emoji: '🗑️'),
      ],
    ),
  ],
);

final ActivityDef w3Simulate = ActivityDef(
  title: 'Build Bea’s Market Story Map',
  intro: 'Choose a card for each section of the story map, then connect the details to explain how the story develops.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Characters and Setting',
      instruction: 'Choose the correct card for each section.',
      hints: ['Reread the first paragraph.'],
      choices: [
        ChoiceItem('Characters', 'Who visited the market together?',
            ['Bea and her mother', 'Bea and her teacher', 'Bea and her father', 'Bea and her classmates'], [0],
            clue: 'Who went with Bea in the first sentence?'),
        ChoiceItem('Setting', 'Where and when did the story happen?',
            ['The public market in Tagbina, Surigao del Sur, on tabo day', 'A rice field in Purok 4B', 'Libuacan Cold Spring', 'The town center during a festival'], [0],
            clue: 'Reread the first paragraph for the place and the day.'),
      ],
    ),
    ActivityStep(
      type: StepType.sequence,
      title: 'Important Events',
      instruction: 'Put these events in the order they happened.',
      hints: ['What did Bea see when she first arrived?'],
      sequence: [
        SeqItem('Bea sees the food and vendors.', emoji: '🛒', clue: 'What did Bea see when she first arrived?'),
        SeqItem('She helps her mother choose vegetables, fish, and bananas.', emoji: '🥬', clue: 'What did she do with her mother at the tables?'),
        SeqItem('She notices plastic bags and paper on the ground.', emoji: '🚮', clue: 'What did she notice as they walked around?'),
        SeqItem('She learns to dispose of garbage properly.', emoji: '♻️', clue: 'What did her mother say about the proper bin?'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Problem and Lesson',
      instruction: 'Complete the last two sections of the story map.',
      hints: ['What could make the market look dirty?', 'What did Bea recommend?'],
      choices: [
        ChoiceItem('Problem / Concern', 'Which detail could make the market dirty?',
            ['Plastic bags and paper left on the ground', 'Vendors selling goods at low prices', 'Bea choosing bananas', 'Farmers carrying baskets'], [0],
            clue: 'What did Bea notice on the ground?'),
        ChoiceItem('Resolution', 'Which actions does Bea recommend? Choose two.',
            ['Bring reusable bags', 'Put garbage in the proper bins', 'Throw paper on the ground after shopping', 'Leave rubbish beside the tables'], [0, 1],
            clue: 'Look at the last paragraph and at what Bea’s mother said.'),
        ChoiceItem('Lesson', 'Which lesson does the story teach?',
            ['Support local vendors and keep the market clean.', 'People should avoid public markets.', 'Only vendors are responsible for cleanliness.', 'People should use more plastic bags.'], [0],
            clue: 'Look for the moral lesson at the end of the story.'),
      ],
    ),
  ],
  summary: [
    DetailItem('Characters', 'Bea and her mother (also vendors and farmers at the market).'),
    DetailItem('Setting', 'The public market in Tagbina, Surigao del Sur, on tabo day.'),
    DetailItem('What Bea did', 'She saw the vendors’ goods and helped choose vegetables, fish, and bananas.'),
    DetailItem('Concern', 'Plastic bags and paper on the ground could make the market dirty.'),
    DetailItem('Lesson', 'Bring reusable bags, put garbage in proper bins, and support local vendors.'),
  ],
);

// ───────────────────────── WEEK 4 ─────────────────────────
final ActivityDef w4Explore = ActivityDef(
  title: 'Rice Field Investigator',
  intro: 'Investigate the cards and sort them. Select any card to think about the matching line in the story.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Rice Field Investigator',
      instruction: 'Sort the cards into four categories.',
      hints: [
        'What do weeds take from the soil?',
        'Which three problems did Shane’s father mention?',
        'What did Shane do when she saw plastic wrappers?',
        'What promise did Shane make before going home?',
      ],
      categories: ['People and Place', 'Caring for Rice Plants', 'Threats to Crops', 'Responsible Actions'],
      cards: [
        SortCardData('Shane and her father', 'People and Place', emoji: '👨‍👧'),
        SortCardData('The rice field near their home', 'People and Place', emoji: '🌾'),
        SortCardData('Pulling out weeds', 'Caring for Rice Plants', emoji: '🌿'),
        SortCardData('Heavy rain', 'Threats to Crops', emoji: '🌧️'),
        SortCardData('Hot weather', 'Threats to Crops', emoji: '☀️'),
        SortCardData('Insects', 'Threats to Crops', emoji: '🐛'),
        SortCardData('Picking up plastic wrappers', 'Responsible Actions', emoji: '🧹'),
        SortCardData('Valuing rice', 'Responsible Actions', emoji: '🍚'),
        SortCardData('Not wasting food', 'Responsible Actions', emoji: '🍽️'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Why do farmers need care and patience?',
      instruction: 'Choose the sentence that best explains why farmers need care and patience when growing rice.',
      hints: ['Reread the sixth paragraph.'],
      choices: [
        ChoiceItem('', 'Which sentence explains it best?',
            ['Farmers care for their crops every day and need patience while waiting for the rice to grow.', 'Rice grows quickly without any help from farmers.', 'Weeds help rice plants grow faster, so farmers do nothing.', 'Farmers only work when the weather is perfect.'], [0],
            clue: 'Reread what Shane began to understand about farming.'),
      ],
    ),
  ],
);

final ActivityDef w4Simulate = ActivityDef(
  title: 'Help Shane Care for the Rice Field',
  intro: 'For each situation, choose the best action and the reason from the passage. You can revise before you submit.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Scenario 1 — Weeds',
      instruction: 'Weeds are growing between rice plants.',
      hints: ['What do weeds take from the soil?'],
      choices: [
        ChoiceItem('Action', 'Choose the action:',
            ['Pull out the weeds.', 'Let the weeds grow beside the rice.', 'Plant more weeds in the field.'], [0], clue: 'What did Shane and her father do about the weeds?'),
        ChoiceItem('Reason', 'Choose the reason:',
            ['Weeds take water and nutrients from the soil, making it harder for rice plants to grow well.', 'Weeds help rice plants grow faster.', 'Weeds make the field colorful.'], [0], clue: 'Reread what Shane’s father explained.'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Scenario 2 — Plastic wrappers',
      instruction: 'Plastic wrappers are lying near the field.',
      hints: ['What did Shane do when she saw plastic wrappers?'],
      choices: [
        ChoiceItem('Action', 'Choose the action:',
            ['Pick them up and put them in a bag or proper bin.', 'Leave them beside the rice plants.', 'Bury them in the field.'], [0], clue: 'Reread the paragraph where Shane helps her father.'),
        ChoiceItem('Reason', 'Choose the reason:',
            ['Keeping the environment clean helps care for the place where food is grown.', 'Wrappers help rice plants grow.', 'Wrappers are decorations for the field.'], [0], clue: 'Think about the last paragraph of the story.'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Scenario 3 — Uneaten rice',
      instruction: 'A learner is about to throw away uneaten rice.',
      hints: ['What promise did Shane make before going home?'],
      choices: [
        ChoiceItem('Action', 'Choose the action:',
            ['Take only what can be eaten and avoid wasting food.', 'Throw the rice away anyway.', 'Take much more rice than needed.'], [0], clue: 'What did Shane promise about the rice on their table?'),
        ChoiceItem('Reason', 'Choose the reason:',
            ['Farmers work hard to grow rice for families.', 'Rice cooks by itself.', 'Rice is not important.'], [0], clue: 'What did Shane learn about farmers?'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Scenario 4 — “Farming is easy”',
      instruction: 'A learner says farming is easy. Choose the evidence card from the story.',
      hints: ['What problems could damage rice plants?'],
      choices: [
        ChoiceItem('Evidence', 'Which evidence shows that farming is not easy?',
            ['Farmers care for crops every day and face heavy rain, hot weather, and insects.', 'Farmers have no problems when growing rice.', 'Rice grows by itself without any care.'], [0], clue: 'Reread what Shane’s father told her under the tree.'),
      ],
    ),
    ActivityStep(
      type: StepType.text,
      title: 'My Three-Step Organizer',
      instruction: 'Write your own answers. Your teacher can read them.',
      prompts: [
        TextPrompt('What happened?', hint: 'Tell one thing that happened in the story.'),
        TextPrompt('Why does it matter?', hint: 'Explain why it is important.'),
        TextPrompt('What lesson can I apply?', hint: 'Tell how you can use the lesson.'),
      ],
    ),
  ],
);

// ───────────────────────── WEEK 5 ─────────────────────────
final ActivityDef w5Explore = ActivityDef(
  title: 'Festival Fact Finder',
  intro: 'Sort the festival cards into the right group. Use the story to fix any card in the wrong place.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Festival Fact Finder',
      instruction: 'Sort the cards into four groups.',
      hints: [
        'What makes Tagbina special, according to Cassandra?',
        'Which products showed the work of local farmers?',
        'What did Carel, Eric, and Jelian each do at the festival?',
      ],
      categories: ['Characters', 'Setting and Festival Details', 'Local Farm Products', 'Friends’ Activities'],
      cards: [
        SortCardData('Cassandra', 'Characters', emoji: '👧'),
        SortCardData('Niel', 'Characters', emoji: '👦'),
        SortCardData('Carel', 'Characters', emoji: '👦'),
        SortCardData('Eric', 'Characters', emoji: '👦'),
        SortCardData('Jelian', 'Characters', emoji: '👧'),
        SortCardData('The town center in Tagbina', 'Setting and Festival Details', emoji: '🏘️'),
        SortCardData('Colorful flags', 'Setting and Festival Details', emoji: '🚩'),
        SortCardData('Coffee beans', 'Local Farm Products', emoji: '☕'),
        SortCardData('Corn', 'Local Farm Products', emoji: '🌽'),
        SortCardData('Other farm products', 'Local Farm Products', emoji: '🧺'),
        SortCardData('Carel watched the people', 'Friends’ Activities', emoji: '👀'),
        SortCardData('Eric enjoyed the dancers', 'Friends’ Activities', emoji: '💃'),
        SortCardData('Jelian took pictures', 'Friends’ Activities', emoji: '📷'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Vocabulary in context',
      instruction: 'Tap Kaalimyon in the story to review it. What does it mean?',
      hints: ['Reread what Cassandra said to Niel.'],
      choices: [
        ChoiceItem('', 'What does Kaalimyon mean in the story?',
            ['A good smell', 'A colorful flag', 'A local dance', 'A kind of corn'], [0], clue: 'Cassandra explains the word in the third paragraph.'),
      ],
    ),
  ],
);

final ActivityDef w5Simulate = ActivityDef(
  title: 'Plan a Kaalimyon Festival Guide',
  intro: 'You are a junior festival guide. Fill in the guide using information from the story.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Festival Place and Name',
      instruction: 'Complete the first two sections of the guide.',
      hints: ['Reread the second and third paragraphs.'],
      choices: [
        ChoiceItem('Festival Place', 'Where is the festival held?',
            ['The town center in Tagbina, Surigao del Sur', 'The public market in Tagbina', 'Mount Kamayo', 'A rice field in Purok 4B'], [0], clue: 'Where did the friends go with their families?'),
        ChoiceItem('Meaning of the Name', 'Match “Kaalimyon” with its meaning.',
            ['A good smell', 'A colorful flag', 'A local dance', 'A kind of corn'], [0], clue: 'Cassandra explains the word to Niel.'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Local Products and Friends’ Activities',
      instruction: 'Complete the next sections of the guide.',
      hints: ['What did the friends see at the festival?', 'Reread the fifth paragraph.'],
      choices: [
        ChoiceItem('Local Products', 'Which items did the friends see? Choose three.',
            ['Coffee beans', 'Corn', 'Other farm products', 'Fish stalls', 'Mountain birds'], [0, 1, 2], clue: 'Reread the fourth paragraph.'),
        ChoiceItem('Carel', 'What did Carel do?',
            ['Watched the people', 'Enjoyed the dancers', 'Took pictures'], [0], clue: 'Reread the fifth paragraph.'),
        ChoiceItem('Eric', 'What did Eric do?',
            ['Watched the people', 'Enjoyed the dancers', 'Took pictures'], [1], clue: 'Reread the fifth paragraph.'),
        ChoiceItem('Jelian', 'What did Jelian do?',
            ['Watched the people', 'Enjoyed the dancers', 'Took pictures'], [2], clue: 'Reread the fifth paragraph.'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'How Visitors Can Help Farmers',
      instruction: 'Choose a practical way to support farmers, then pick two story details that support the visitor message: “The Kaalimyon Festival helps us appreciate what makes Tagbina special and reminds us to support our farmers.”',
      hints: ['What did Cassandra suggest?', 'Which details show why farmers matter?'],
      choices: [
        ChoiceItem('Support Farmers', 'How can visitors help farmers?',
            ['Buy local farm products', 'Damage the crops', 'Avoid local products', 'Leave litter at the festival'], [0], clue: 'What did Cassandra say at the end of the story?'),
        ChoiceItem('Evidence', 'Choose two details that support the message.',
            ['Tagbina is known for its coffee.', 'Farmers grow these products to earn money for their families.', 'Jelian took pictures.', 'Eric enjoyed the dancers.'], [0, 1], clue: 'Choose details about Tagbina and its farmers.'),
      ],
    ),
  ],
  summary: [
    DetailItem('Festival Place', 'The town center in Tagbina, Surigao del Sur.'),
    DetailItem('Meaning of the Festival Name', 'Kaalimyon means “a good smell.”'),
    DetailItem('Local Products', 'Coffee beans, corn, and other farm products.'),
    DetailItem('How Visitors Can Help Farmers', 'Buy local farm products.'),
  ],
);

// ───────────────────────── WEEK 6 ─────────────────────────
final ActivityDef w6Explore = ActivityDef(
  title: 'Mount Kamayo Nature Explorer',
  intro: 'Sort the illustrated cards into four groups. Reread the story if a card does not fit.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Mount Kamayo Nature Explorer',
      instruction: 'Sort the cards into four groups.',
      hints: [
        'What did Joshua notice near a bush?',
        'Why did he call Mary’s father?',
        'What did Jea do with the plastic bottle?',
        'How did the friends make sure the place was clean before leaving?',
      ],
      categories: ['People and Place', 'Nature They Saw', 'Protecting Animals', 'Keeping the Mountain Clean'],
      cards: [
        SortCardData('Mary, Andrei, Mae, Joshua, and Jea', 'People and Place', emoji: '🧑‍🤝‍🧑'),
        SortCardData('Mount Kamayo in Tagbina, Surigao del Sur', 'People and Place', emoji: '⛰️'),
        SortCardData('Tall trees', 'Nature They Saw', emoji: '🌲'),
        SortCardData('Green plants', 'Nature They Saw', emoji: '🌿'),
        SortCardData('Birds', 'Nature They Saw', emoji: '🐦'),
        SortCardData('Fallen leaves', 'Nature They Saw', emoji: '🍂'),
        SortCardData('Call Mary’s father', 'Protecting Animals', emoji: '📞'),
        SortCardData('Watch the bird from a safe distance', 'Protecting Animals', emoji: '🔭'),
        SortCardData('Put the empty bottle in the trash bag', 'Keeping the Mountain Clean', emoji: '🧴'),
        SortCardData('Check the area for leftover trash', 'Keeping the Mountain Clean', emoji: '🔍'),
      ],
    ),
  ],
);

final ActivityDef w6Simulate = ActivityDef(
  title: 'Make a Safe and Clean Mountain Plan',
  intro: 'Choose a safe, responsible action for each situation. Then complete the sentence frame.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Protect Mount Kamayo Checklist',
      instruction: 'Choose the safest, most responsible action for each situation.',
      hints: ['Think about what the five friends did in the story.'],
      choices: [
        ChoiceItem('Situation 1', 'A small bird is having trouble flying near a bush.',
            ['Tell a responsible adult and watch the bird from a safe distance without hurting it.', 'Take the bird home.', 'Frighten the bird so it flies away.'], [0], clue: 'Who did Joshua call, and how did the friends watch the bird?'),
        ChoiceItem('Situation 2', 'An empty plastic bottle is on the ground.',
            ['Pick it up safely and place it in a trash bag or proper bin.', 'Leave it on the ground.', 'Throw it into the bush.'], [0], clue: 'What did Jea do with the bottle?'),
        ChoiceItem('Situation 3', 'The group is preparing to leave its resting place.',
            ['Check the area and collect any trash the group brought.', 'Leave the snack wrappers under the tree.', 'Pick flowers to take home.'], [0], clue: 'How did the friends make sure they left no trash?'),
        ChoiceItem('Situation 4', 'A visitor wants to pull leaves or disturb a bird for a photograph.',
            ['Leave plants and animals undisturbed and observe them respectfully.', 'Pull the leaves for a better photo.', 'Disturb the bird so it will pose.'], [0], clue: 'What did the friends do when they saw the bird?'),
      ],
    ),
    ActivityStep(
      type: StepType.text,
      title: 'Sentence Frame',
      instruction: 'Complete the sentence in your own words. Your teacher can read it.',
      prompts: [
        TextPrompt('I can help protect nature by…', hint: 'Example: picking up trash and putting it in a bag.'),
        TextPrompt('…because…', hint: 'Give a reason from the story or from real life.'),
      ],
    ),
  ],
);

// ───────────────────────── WEEK 7 ─────────────────────────
final ActivityDef w7Explore = ActivityDef(
  title: 'Clue Collector',
  intro: 'Collect the clues that help you predict what happens next. Then think about what conclusion the evidence supports.',
  steps: [
    ActivityStep(
      type: StepType.sort,
      title: 'Evidence Board',
      instruction: 'Place each detail on the Evidence Board: is it a clue that helps predict what happens next?',
      hints: ['What information does the text provide?', 'Which details are about the danger at the bridge?'],
      categories: ['Useful Clue', 'Not a Useful Clue'],
      cards: [
        SortCardData('The river is rising.', 'Useful Clue', emoji: '🌊'),
        SortCardData('A warning sign says “Danger. Do not cross.”', 'Useful Clue', emoji: '⚠️'),
        SortCardData('The bridge boards are broken.', 'Useful Clue', emoji: '🌉'),
        SortCardData('The children are carrying notebooks.', 'Not a Useful Clue', emoji: '📓'),
        SortCardData('The village has a garden.', 'Not a Useful Clue', emoji: '🌻'),
        SortCardData('The sky was clear last week.', 'Not a Useful Clue', emoji: '☀️'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Predict and Conclude',
      instruction: 'Use your evidence to answer both questions.',
      hints: ['What might happen next?', 'What conclusion can be drawn from the evidence?'],
      choices: [
        ChoiceItem('Prediction', 'What might happen next?',
            ['The children may need to use a safer route.', 'The river will turn into a road.', 'The bridge will become a school.'], [0], clue: 'Use the clues about the river and the bridge.'),
        ChoiceItem('Conclusion', 'What conclusion can be drawn from the evidence?',
            ['Crossing the bridge now would be dangerous.', 'The bridge is perfectly safe.', 'The river has disappeared.'], [0], clue: 'A conclusion must be supported by the clues.'),
      ],
    ),
  ],
);

final ActivityDef w7Simulate = ActivityDef(
  title: 'Choose the Next Move',
  intro: 'The story pauses before the ending. Choose the most likely ending and support it with evidence.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Choose an Ending',
      instruction: 'Which ending is plausible given the clues in the story?',
      hints: ['Which ending is supported by the story, not just imaginable?'],
      choices: [
        ChoiceItem('Ending', 'Choose one possible ending.',
            ['The children inform responsible adults and help arrange a safe alternative route.', 'The children ignore the warning and cross the damaged bridge.', 'The children decide that the river has disappeared.'], [0], clue: 'Look at what Nina said and what the sign warned.'),
        ChoiceItem('Evidence', 'Choose two clues that support your ending.',
            ['The bridge is damaged and the river is rising.', 'A sign warns “Danger. Do not cross.”', 'The children are carrying notebooks.', 'The village has a garden.'], [0, 1], clue: 'Choose the clues about danger.'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Conclusion Builder',
      instruction: 'Match each statement with the clue that supports it.',
      hints: ['A conclusion needs evidence from the story.'],
      choices: [
        ChoiceItem('Statement 1', 'Crossing the bridge could hurt the children.',
            ['The boards are broken and the river is rising.', 'The village has a garden.', 'The sky was clear last week.'], [0], clue: 'Which clue shows danger?'),
        ChoiceItem('Statement 2', 'The children care about safety.',
            ['Nina warns that they might get hurt, and Ben steps back.', 'Ben wants to cross quickly.', 'The children carry notebooks.'], [0], clue: 'Which clue shows careful actions?'),
      ],
    ),
  ],
  summary: [
    DetailItem('Possible ending', 'The children tell responsible adults about the damaged bridge, and together they arrange a safe alternative route to school.'),
  ],
);

// ───────────────────────── WEEK 8 ─────────────────────────
final ActivityDef w8Explore = ActivityDef(
  title: 'Find the Meaning',
  intro: 'Three workspaces: find the main idea, build a summary, and connect the lesson to real life.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Workspace A — Main Idea Finder',
      instruction: 'Select the statement that best expresses the story’s central message.',
      hints: ['A main idea is bigger than one small detail.'],
      choices: [
        ChoiceItem('Main Idea', 'Which statement is the main idea?',
            ['Including others and cooperating can make a positive difference.', 'Classroom materials should always be new.', 'Group work should be finished quickly.', 'Learners should work alone whenever possible.'], [0], clue: 'Which statement fits the whole story, not just one part?'),
      ],
    ),
    ActivityStep(
      type: StepType.sort,
      title: 'Workspace B — Summary Builder',
      instruction: 'Sort the cards: which belong in a short summary, and which can be left out?',
      hints: ['A summary keeps the main character, problem, key events, and resolution.'],
      categories: ['Put in the summary', 'Leave out'],
      cards: [
        SortCardData('Ana notices Luis standing alone.', 'Put in the summary', emoji: '👀'),
        SortCardData('Ana asks her group to invite Luis.', 'Put in the summary', emoji: '🗣️'),
        SortCardData('The learners cooperate to finish the poster.', 'Put in the summary', emoji: '🤝'),
        SortCardData('Luis was wearing bright red shoes.', 'Leave out', emoji: '👟'),
        SortCardData('Each group received paper, markers, and scissors.', 'Leave out', emoji: '✂️'),
      ],
    ),
    ActivityStep(
      type: StepType.choice,
      title: 'Workspace C — Real-Life Connections',
      instruction: 'Match the lesson from the story with a realistic situation.',
      hints: ['Think about where you can include someone and cooperate.'],
      choices: [
        ChoiceItem('Real life', 'Which situation connects best with the lesson “Including others makes a difference”?',
            ['Inviting a classmate who is alone to join your group activity.', 'Finishing your work as fast as possible.', 'Choosing new school materials.'], [0], clue: 'Which choice is about including someone?'),
      ],
    ),
  ],
);

final ActivityDef w8Simulate = ActivityDef(
  title: 'Build the Story’s Meaning',
  intro: 'Complete the three-part organizer. Your answers are saved for your teacher.',
  steps: [
    ActivityStep(
      type: StepType.choice,
      title: 'Part 1 — Main Idea and Details',
      instruction: 'Select the main idea and two supporting details from the story.',
      hints: ['Supporting details are events in the story that prove the main idea.'],
      choices: [
        ChoiceItem('Main Idea', 'Which is the main idea?',
            ['Including others and cooperating can make a positive difference.', 'Learners should work alone whenever possible.', 'Classroom materials should always be new.'], [0], clue: 'Which statement fits the whole story?'),
        ChoiceItem('Supporting Details', 'Choose two supporting details.',
            ['Ana invited Luis to join her group.', 'The learners cooperated to finish the poster.', 'Luis was wearing bright red shoes.', 'Each group received paper, markers, and scissors.'], [0, 1], clue: 'Choose details that show the lesson.'),
      ],
    ),
    ActivityStep(
      type: StepType.text,
      title: 'Part 2 — Summary',
      instruction: 'Use the sentence starters to write a short summary of the story.',
      hints: ['Do not copy every sentence. Keep only the most important events.'],
      prompts: [
        TextPrompt('At the beginning…'),
        TextPrompt('The main problem was…'),
        TextPrompt('The important events included…'),
        TextPrompt('In the end…'),
      ],
      modelAnswer: 'Model summary: At the beginning, the Grade 6 class worked in groups on a poster. The main problem was that Luis was not invited to join a group. The important events included Ana noticing Luis, asking her group to invite him, and the group cooperating. In the end, they finished the poster and Luis felt included.',
    ),
    ActivityStep(
      type: StepType.text,
      title: 'Part 3 — Real-Life Connection',
      instruction: 'Choose a lesson from the story and explain how it could guide a decision at school or at home.',
      hints: ['Think of a time when you could include someone or cooperate.'],
      prompts: [
        TextPrompt('The lesson I choose is…'),
        TextPrompt('This could guide my decision at school or at home because…'),
      ],
    ),
  ],
);
