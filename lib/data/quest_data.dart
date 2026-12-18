import 'dart:math';

import '../models/question_model.dart';
import '../models/quest_model.dart';
import '../utils/app_constants.dart';
import 'activity_data.dart';
import 'assessment_data.dart';
import 'story_data.dart';

final List<Quest> allQuests = [
  Quest(
    week: 1,
    topic: 'Story Elements',
    storyTitle: 'Jenny’s School Garden Mission',
    introQuote: 'Read the story and discover how Jenny and her friends solved the problem in their school garden.',
    competencyChunk: 'Noting important elements (story grammar).',
    officialHeading: 'UNDERSTANDING STORY ELEMENTS',
    objectives: [
      'Identify the characters, setting, problem, major events, and resolution of a literary text.',
      'Analyze how the characters, setting, and major events contribute to the development of the story.',
      'Demonstrate their understanding of story elements by completing interactive activities in ReadQuest with at least 80% accuracy.',
    ],
    story: story1,
    learnCards: [
      LearnCard('👧', 'Character', 'The character is the person (or people) in the story.', example: 'Jenny and her classmates are the characters.'),
      LearnCard('📍', 'Setting', 'The setting is the place and time of the story.', example: 'The story happens at Maglambing Integrated School, in the school garden.'),
      LearnCard('❗', 'Problem', 'The problem is the main challenge in the story.', example: 'After several days of heavy rain, the soil became too wet and the plants started to wilt.'),
      LearnCard('⚙️', 'Major Events', 'Major events are the important actions that happen in the story.', example: 'They planted pechay, Jenny recorded its growth, and they asked their teacher for help.'),
      LearnCard('🏁', 'Resolution', 'The resolution shows how the problem is solved.', example: 'They made small canals, changed their watering schedule, and checked the soil.'),
      LearnCard('🧩', 'How the parts work together', 'The setting tells us where the story happens. The problem starts the action. The major events move the story forward. The resolution ends it. Together they develop the story.', example: 'Because the garden was too wet (problem), the group asked for help (event) and fixed it (resolution).'),
    ],
    explore: w1Explore,
    simulate: w1Simulate,
    playTitle: 'Jenny’s Story Challenge',
    questions: week1Questions,
    badgeName: 'Story Detective',
    badgeEmoji: '🔎',
    emoji: '🌱',
    reviewFlags: [
      'The document says learners answer “ten comprehension questions” in LEARN, but the PLAY section lists eight sample items (1-8) and calls it a “five-item” challenge. The app uses all eight items.',
      'The UI reference image shows a dry-soil garden problem, but the document story says heavy rain made the soil too wet. The app follows the document.',
      'The document lists EXPLORE card examples only in prose; the nine EXPLORE cards and the four events in SIMULATE were written from the story text.',
    ],
  ),
  Quest(
    week: 2,
    topic: 'Sequencing Story Events',
    storyTitle: 'Mia and the Clean Cold Spring',
    introQuote: 'Join Mia at Libuacan Cold Spring and put the events of her day in the correct order.',
    competencyChunk: 'Sequencing at least 8 events.',
    officialHeading: 'SEQUENCING STORY EVENTS',
    objectives: [
      'Identify the major events in a literary text.',
      'Organize at least eight events in the correct chronological order based on the story’s sequence.',
      'Demonstrate their understanding of the story’s sequence by completing ReadQuest’s interactive sequencing activity with at least 80% accuracy.',
    ],
    story: story2,
    learnCards: [
      LearnCard('🧭', 'Beginning, Middle, and Ending', 'Every story has a beginning, a middle, and an ending. Events happen in an order called the sequence.', example: 'Beginning: Mia visits the spring. Middle: she sees litter and cleans up. Ending: she learns that small actions help the environment.'),
      LearnCard('🔤', 'Sequencing words', 'Words such as first, next, after that, later, and finally help us understand the order of events.', example: 'After swimming, Mia picked up the trash.'),
      LearnCard('⏳', 'The eight major events', '1) A visit to Libuacan Cold Spring 2) The trash on the ground 3) A mother’s explanation 4) Mia’s decision to help 5) Picking up the trash 6) Cleaning together 7) Reminding others 8) Mia helps the environment.', example: 'Ask yourself: What happened first, next, after that, and last?'),
      LearnCard('🔁', 'Why order matters', 'Knowing the order shows how one event leads to the next.', example: 'Mia decided to help after she saw the litter and heard her mother’s explanation.'),
    ],
    explore: w2Explore,
    simulate: w2Simulate,
    playTitle: 'Timeline Quest',
    questions: week2Questions,
    badgeName: 'Timeline Keeper',
    badgeEmoji: '⏳',
    emoji: '🏞️',
    reviewFlags: [
      'PLAY lists eight items (9-16) while its scoring note says 5 points / 50 XP / 4 of 5. The app scores all eight items at 80% (7 of 8) and awards 10 XP per correct answer.',
      'The document does not name a Week 2 badge. “Timeline Keeper” was chosen by the app.',
      'The sequencing activity needs at least 7 of 8 correct positions (80% of 8 = 6.4). Unlocking Week 3 depends on the PLAY mastery result.',
    ],
  ),
  Quest(
    week: 3,
    topic: 'Bea and the Tabo Day Market',
    storyTitle: 'Bea and the Tabo Day Market',
    introQuote: 'Visit the Tabo Day market in Tagbina with Bea and find out how she helps keep it clean.',
    competencyChunk: 'Comprehending a literary text by identifying characters, setting, important details, events, and the moral lesson.',
    officialHeading: 'IDENTIFYING FLASHBACK',
    objectives: [
      'Identify the characters and setting of “Bea and the Tabo Day Market”.',
      'Locate specific details about the vendors, goods, litter, and Bea’s actions.',
      'Explain the lesson about supporting local vendors and keeping the public market clean, earning at least 4 out of 5 points in the ReadQuest challenge.',
    ],
    story: story3,
    learnCards: [
      LearnCard('👧', 'Characters', 'Characters are the people in the story.', example: 'Bea, her mother, vendors, farmers, and people buying food.'),
      LearnCard('📍', 'Setting', 'The setting tells where and when the story happens.', example: 'The public market in Tagbina, Surigao del Sur, on tabo day.'),
      LearnCard('🔎', 'Important details', 'Important details tell us more about what happens.', example: 'Vendors sell goods at low prices. Bea helps choose vegetables, fish, and bananas. She sees plastic bags and paper on the ground.'),
      LearnCard('💡', 'The lesson', 'The moral lesson is what the story teaches.', example: 'Support local vendors, use reusable bags, and put trash in proper bins.'),
    ],
    explore: w3Explore,
    simulate: w3Simulate,
    playTitle: 'Tabo Day Story Challenge',
    questions: week3Questions,
    badgeName: 'Market Helper',
    badgeEmoji: '🛒',
    emoji: '🛒',
    reviewFlags: [
      'The document heading says “IDENTIFYING FLASHBACK”, but the competency chunk, objectives, story, and activities cover characters, setting, details, events, and moral lesson. The story has no flashback. The app teaches the competency chunk; please confirm the intended competency.',
      'The EXPLORE description lists a “plastic bags and paper on the ground” card but no category for it, so that card was left out of the sorting task.',
      'Items 20 and 23 are identical in the document. Both are kept.',
    ],
  ),
  Quest(
    week: 4,
    topic: 'Shane and the Rice Field',
    storyTitle: 'Shane and the Rice Field',
    introQuote: 'Follow Shane to the rice field and discover why farmers need care and patience.',
    competencyChunk: 'Comprehending a literary text by identifying important details, cause-and-effect relationships, and the moral lesson.',
    officialHeading: 'INTERPRETING HYPERBOLE',
    objectives: [
      'Identify the setting and characters in “Shane and the Rice Field”.',
      'Explain why weeds are removed and name problems that can damage rice plants.',
      'Describe how Shane shows respect for farmers and food, scoring at least 4 out of 5 in the ReadQuest challenge.',
    ],
    story: story4,
    learnCards: [
      LearnCard('👨‍👧', 'Characters and setting', 'Characters are the people in the story. The setting is where it happens.', example: 'Shane and her father, at their rice field near their home in Purok 4B, Maglambing.'),
      LearnCard('🌿', 'Cause and effect', 'A cause is why something happens. An effect is what happens.', example: 'Cause: weeds take water and nutrients from the soil. Effect: rice plants may not grow well, so weeds must be removed.'),
      LearnCard('⚠️', 'Farming challenges', 'Farmers face problems that can damage their crops.', example: 'Heavy rain, hot weather, and insects can damage rice plants.'),
      LearnCard('💡', 'Shane’s actions and the lesson', 'Character actions show what a character values.', example: 'Shane pulls weeds, picks up plastic wrappers, and promises not to waste food. Lesson: respect farmers, value food, and keep the environment clean.'),
    ],
    explore: w4Explore,
    simulate: w4Simulate,
    playTitle: 'Rice Field Responsibility Challenge',
    questions: week4Questions,
    badgeName: 'Farmer’s Friend',
    badgeEmoji: '🌾',
    emoji: '🌾',
    reviewFlags: [
      'The document heading says “INTERPRETING HYPERBOLE”, but the story contains no hyperbole; the chunk and objectives cover details, cause and effect, and moral lesson. The app teaches the chunk; please confirm.',
      'SIMULATE gives only the correct action/reason for each scenario. Wrong options were written by the app (several reuse PLAY distractors).',
    ],
  ),
  Quest(
    week: 5,
    topic: 'Cassandra and Her Friends at the Kaalimyon Festival',
    storyTitle: 'Cassandra and Her Friends at the Kaalimyon Festival',
    introQuote: 'Celebrate the Kaalimyon Festival with Cassandra and her friends in Tagbina.',
    competencyChunk: 'Comprehending a literary text by identifying setting, important details, vocabulary in context, characters’ actions, and the moral lesson.',
    officialHeading: 'INTERPRETING IRONY',
    objectives: [
      'Identify the setting and important details in “Cassandra and Her Friends at the Kaalimyon Festival”.',
      'Explain the meaning of Kaalimyon and identify activities and products shown at the festival.',
      'Describe one way to support local farmers, earning at least 4 out of 5 points in the ReadQuest challenge.',
    ],
    story: story5,
    learnCards: [
      LearnCard('📍', 'Setting and details', 'The setting is where the story happens. Details tell what is seen and done.', example: 'The town center in Tagbina, Surigao del Sur, with many people, colorful flags, and local products.'),
      LearnCard('🔤', 'Vocabulary in context', 'We can learn a new word from the sentences around it.', example: 'Cassandra says, “The word Kaalimyon means a good smell.”'),
      LearnCard('🎭', 'Characters’ actions', 'What characters do tells us about the story.', example: 'Carel watched the people, Eric enjoyed the dancers, and Jelian took pictures.'),
      LearnCard('💡', 'The lesson', 'Learn about and appreciate your town. Support farmers by buying their products.', example: 'Moral lesson: Love your town and help your farmers.'),
    ],
    explore: w5Explore,
    simulate: w5Simulate,
    playTitle: 'Kaalimyon Festival Challenge',
    questions: week5Questions,
    badgeName: 'Local Supporter',
    badgeEmoji: '☕',
    emoji: '☕',
    reviewFlags: [
      'The document heading says “INTERPRETING IRONY”, but the story has no irony; the chunk covers setting, details, vocabulary in context, character actions, and moral lesson. Please confirm the intended competency.',
      'Items 36 and 39 are identical in the document. Both are kept.',
      'Quotation marks in the story were restored to show who is speaking; the wording is unchanged.',
    ],
  ),
  Quest(
    week: 6,
    topic: 'A Fun Trip to Mount Kamayo',
    storyTitle: 'A Fun Trip to Mount Kamayo',
    introQuote: 'Hike up Mount Kamayo with five friends and see how they protect nature.',
    competencyChunk: 'Comprehending a literary text by identifying setting, important events, character actions, and the message about protecting the environment.',
    officialHeading: 'INFERRING THE AUTHOR’S PURPOSE, MESSAGE, AND TARGET AUDIENCE',
    objectives: [
      'Identify the characters, setting, and important events in “A Fun Trip to Mount Kamayo”.',
      'Explain how the friends responded when they saw a bird in trouble and litter on the mountain.',
      'Select actions that protect plants, animals, and the environment, earning at least 4 out of 5 points in the ReadQuest challenge.',
    ],
    story: story6,
    learnCards: [
      LearnCard('🧑‍🤝‍🧑', 'Characters and setting', 'Characters are the people in the story. The setting is where and when it happens.', example: 'Mary, Andrei, Mae, Joshua, and Jea at Mount Kamayo in Tagbina on a Saturday.'),
      LearnCard('🌲', 'Nature observed', 'Details help us picture the place.', example: 'Tall trees, green plants, birds, and fallen leaves.'),
      LearnCard('🐦', 'Caring for animals', 'Character actions show how to respect animals.', example: 'Joshua called Mary’s father when he saw a bird having trouble flying. They watched from a safe distance and did not hurt it.'),
      LearnCard('🧹', 'Keeping nature clean', 'The story’s message is about protecting the environment.', example: 'Jea put an empty plastic bottle in their trash bag, and the friends checked for other trash. Lesson: keep nature clean and protect plants and animals.'),
    ],
    explore: w6Explore,
    simulate: w6Simulate,
    playTitle: 'Mount Kamayo Nature Quest',
    questions: week6Questions,
    badgeName: 'Nature Protector',
    badgeEmoji: '⛰️',
    emoji: '⛰️',
    reviewFlags: [
      'The document heading says “INFERRING THE AUTHOR’S PURPOSE, MESSAGE, AND TARGET AUDIENCE”, but the chunk and activities teach setting, events, character actions, and an environmental message; there is no author’s-purpose or target-audience task. Please confirm.',
      'Printed key error: item 47 is listed as D (“threw it toward the bush”), but the story says Jea put the bottle in the trash bag (C). The app scores C. Items 44 and 47 are near-duplicates.',
      'The last two PLAY items are numbered “4.” and “5.” in the document; they were treated as items 47 and 48 using the answer key.',
    ],
  ),
  Quest(
    week: 7,
    topic: 'The Secret of the Broken Bridge',
    storyTitle: 'The Secret of the Broken Bridge',
    introQuote: 'Look for clues at the broken bridge and predict what the children will do next.',
    competencyChunk: '1. Making predictions: possible ending. 2. Drawing conclusions',
    officialHeading: 'MAKING PREDICTIONS AND DRAWING CONCLUSIONS',
    objectives: [
      'Identify clues in a literary text that help predict what might happen next.',
      'Predict a possible ending and draw a logical conclusion based on details from the story.',
      'Show interest in reading by sharing predictions and listening respectfully to classmates’ ideas.',
    ],
    story: story7,
    learnCards: [
      LearnCard('🔮', 'Prediction', 'A prediction is an informed idea about what might happen next.', example: 'The river is rising and the bridge is damaged, so the children may need a safer route.'),
      LearnCard('⚖️', 'Conclusion', 'A conclusion is a logical judgment drawn from information and clues in the text.', example: 'The children tell an adult about the damaged bridge, so we can conclude they are seeking help in a dangerous situation.'),
      LearnCard('🔍', 'Clues', 'A character’s actions, earlier events, and clues in the setting can support a prediction. Tap the evidence to see why one prediction is more reasonable than another.', example: 'Evidence: broken boards, a fast river, a warning sign.'),
    ],
    explore: w7Explore,
    simulate: w7Simulate,
    playTitle: 'Prediction and Conclusion Quest',
    questions: week7Questions,
    badgeName: 'Prediction Pathfinder',
    badgeEmoji: '🧭',
    emoji: '🌉',
    reviewFlags: [
      'The document does not include the story text for “The Secret of the Broken Bridge”. A DRAFT passage was written from the document’s description; teacher review is needed.',
      'PLAY lists six items while the text says “five questions”. Items 49 and 50 are identical in the document. Both are kept.',
      'The EXPLORE/SIMULATE cards and the third-ending outcome were written by the app from the document’s description.',
      'The third learning objective (sharing predictions and listening respectfully to classmates) is a classroom discussion task the app cannot measure.',
    ],
  ),
  Quest(
    week: 8,
    topic: 'The Choice That Made a Difference',
    storyTitle: 'The Choice That Made a Difference',
    introQuote: 'Discover the choice that made a difference and share what the story means to you.',
    competencyChunk: '1. Identifying the main idea. 2. Summarizing story events. 3. Applying the important story elements to one’s schema: learning vicariously from the text.',
    officialHeading: 'MAIN IDEA, SUMMARIZATION, AND APPLICATION OF STORY LESSONS',
    objectives: [
      'Identify the main idea and at least three important events in a literary text.',
      'Write a short summary of the story and relate its lesson to a personal experience or real-life situation.',
      'Show appreciation for the lesson of the story by sharing a meaningful insight during class discussion.',
    ],
    story: story8,
    learnCards: [
      LearnCard('⭐', 'Main idea', 'The main idea is the central point the text communicates. Small details support it.', example: 'Main idea: Including others and cooperating can make a positive difference. Minor detail: the color of Luis’s shoes.'),
      LearnCard('📝', 'Summary', 'A summary is a concise account of the most important events and ideas. Include the main character, the problem, the key events, and the resolution — without repeating every sentence.', example: 'Ana notices Luis is left out, invites him, and the group cooperates to finish the poster.'),
      LearnCard('🔗', 'Applying story lessons', 'Connecting a story to your own experience or to real-life decisions helps you learn from the text.', example: 'You can include classmates during a group activity, just as Ana did.'),
    ],
    explore: w8Explore,
    simulate: w8Simulate,
    playTitle: 'Final Reading Quest',
    questions: week8Questions,
    badgeName: 'Meaning Maker',
    badgeEmoji: '🏆',
    emoji: '🤝',
    reviewFlags: [
      'The document does not include the Week 8 story; the PLAY items refer to Ana and Luis. A DRAFT passage was written to match those items; teacher review is needed.',
      'The document says PLAY uses “a new, age-appropriate literary passage”; the app uses the same passage as LEARN so every question can be answered from the text.',
      'The document does not name a Week 8 badge. “Meaning Maker” was chosen by the app.',
      'Written answers in SIMULATE (summary and real-life connection) are saved for teacher review and are not auto-scored.',
      'The document calls for a diagnostic assessment before Week 1 and a post-assessment after Week 8 but supplies no items. The pre/post comparison screen is therefore empty until items are added.',
    ],
  ),
];

class QuestData {
  static Quest byWeek(int week) => allQuests.firstWhere((q) => q.week == week);

  /// The items shown in PLAY. All items by default; a random subset if
  /// AppConstants.challengeItemLimit is set.
  static List<Question> challenge(Quest quest) {
    final items = List<Question>.from(quest.questions);
    final limit = AppConstants.challengeItemLimit;
    if (limit != null && items.length > limit) {
      items.shuffle(Random());
      final picked = items.take(limit).toList();
      picked.sort((a, b) => a.number.compareTo(b.number));
      return picked;
    }
    return items;
  }
}
