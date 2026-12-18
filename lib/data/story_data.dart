import '../models/quest_model.dart';

// Stories for Weeks 1-6 follow PEDAGOGICAL-FINAL-na-jud.docx. The document splits Week 1 into
// "manageable reading sections" without listing them, so paragraph breaks are the app's own.
// Weeks 7 and 8 have NO passage in the document: those two are DRAFTS for teacher review.

final Story story1 = Story(
  title: 'Jenny’s School Garden Mission',
  paragraphs: [
    'Jenny was a Grade 6 learner at Maglambing Integrated School in Maglambing, Surigao del Sur. One day, their teacher announced a school gardening contest. Jenny and her classmates decided to plant pechay.',
    'First, they cleaned the garden, removed the weeds, and planted the seeds. Jenny was assigned to record the growth of the plants. Every day, the group watered the pechay and checked its progress.',
    'After several days of heavy rain, the soil became too wet. Some leaves turned yellow, and the plants started to wilt. Jenny and her classmates were worried because their plants might not survive the contest.',
    'Instead of giving up, they asked their teacher for help. They learned that too much water could harm plants. They made small canals to remove excess water and changed their watering schedule. They also checked the soil before watering the plants.',
    'After a few days, some pechay plants grew new, healthy leaves. On contest day, the group presented their garden and explained how they solved the problem. Their teacher praised them for working together and finding a solution.',
    'Jenny learned that growing plants requires patience, teamwork, and responsibility. She also realized that mistakes can teach valuable lessons and help people solve problems.',
  ],
  vocab: [
    VocabEntry('contest', 'A game or competition where people try to do their best to win.', 'The class joined a gardening contest.'),
    VocabEntry('pechay', 'A leafy green vegetable that is easy to grow in a garden.', 'Jenny and her classmates planted pechay.'),
    VocabEntry('weeds', 'Wild plants that grow where people do not want them.', 'They removed the weeds from the garden.', forms: ['weed']),
    VocabEntry('wilt', 'To become weak and droop because a plant is damaged or has the wrong amount of water.', 'The plants started to wilt.'),
    VocabEntry('canals', 'Small channels that carry water from one place to another.', 'They made small canals to remove excess water.', forms: ['canal']),
    VocabEntry('excess', 'More than is needed.', 'Excess water can harm plants.'),
  ],
  details: [
    DetailItem('Characters', 'Jenny, her classmates, and their teacher.'),
    DetailItem('Setting', 'Maglambing Integrated School in Maglambing, Surigao del Sur — the school garden.'),
    DetailItem('Problem', 'After several days of heavy rain, the soil became too wet, some leaves turned yellow, and the plants started to wilt.'),
    DetailItem('Important events', 'The group planted pechay, Jenny recorded its growth, heavy rain made the soil too wet, and they asked their teacher for help.'),
    DetailItem('Resolution', 'They made small canals, changed their watering schedule, and checked the soil before watering. New, healthy leaves grew.'),
    DetailItem('Moral lesson', 'Growing plants requires patience, teamwork, and responsibility. Mistakes can teach valuable lessons.'),
  ],
  moral: 'Growing plants requires patience, teamwork, and responsibility.',
);

final Story story2 = Story(
  title: 'Mia and the Clean Cold Spring',
  paragraphs: [
    'One sunny Saturday, Mia and her family visited Libuacan Cold Spring in Maglambing, Surigao del Sur. Mia was excited because she loved swimming in the cool water.',
    'While walking near the spring, Mia noticed plastic wrappers and empty bottles scattered on the ground. She wondered why people left their trash in such a beautiful place.',
    'Her mother explained that some people forgot to throw their garbage into the proper bins. Mia felt sad and decided that she wanted to help keep the spring clean.',
    'After swimming, Mia picked up the trash near their resting place and placed it in a trash bag. Her family joined her in cleaning the area.',
    'Her mother praised Mia for her effort and reminded everyone to take care of nature. Before going home, Mia reminded her family to bring their trash with them. She also encouraged her friends to keep the spring clean.',
    'Through this experience, Mia learned that everyone could help protect the environment. Even small actions, such as putting garbage in the proper bin, could make a big difference. From that day on, Mia always kept her surroundings clean.',
  ],
  vocab: [
    VocabEntry('scattered', 'Spread out in many places instead of being together.', 'Wrappers were scattered on the ground.'),
    VocabEntry('wrappers', 'Paper or plastic that covers food or other things.', 'Mia noticed plastic wrappers near the spring.', forms: ['wrapper']),
    VocabEntry('proper', 'Right or correct for a purpose.', 'Garbage goes into the proper bin.'),
    VocabEntry('environment', 'The land, water, air, plants, and animals around us.', 'Everyone can help protect the environment.'),
    VocabEntry('encouraged', 'Gave someone courage or support to do something.', 'Mia encouraged her friends to keep the spring clean.'),
  ],
  details: [
    DetailItem('Characters', 'Mia, her mother, her family, and her friends.'),
    DetailItem('Setting', 'Libuacan Cold Spring in Maglambing, Surigao del Sur, on a sunny Saturday.'),
    DetailItem('Beginning', 'Mia and her family visit the spring.'),
    DetailItem('Middle', 'Mia sees litter, learns why it is there, decides to help, and cleans with her family.'),
    DetailItem('Ending', 'Mia reminds others to take their trash home and learns that small actions make a big difference.'),
    DetailItem('Moral lesson', 'Everyone can help protect the environment, even with small actions.'),
  ],
  moral: 'Everyone can help protect the environment. Small actions make a big difference.',
);

final Story story3 = Story(
  title: 'Bea and the Tabo Day Market',
  paragraphs: [
    'One early morning, Bea went with her mother to the public market in Tagbina, Surigao del Sur. It was a tabo day. Many vendors came to sell their products at low prices. Bea saw fresh vegetables, fish, meat, and fruits on the tables. Many people were buying food for their families.',
    '“Mother, why are there so many people today?” Bea asked. “Today is tabo day,” her mother answered. “Vendors come here to sell their goods, and people can buy fresh food at affordable prices.”',
    'Bea helped her mother choose vegetables, fish, and bananas. She also saw farmers carrying baskets of fresh produce.',
    'As they walked around, Bea noticed some plastic bags and pieces of paper on the ground. “Mother, the market will look dirty if people leave their trash here,” Bea said. Her mother agreed. “That is why we should always put our garbage in the proper bin.”',
    'After buying their food, Bea and her mother went home. Bea was happy because she learned something new about their local market. She learned that the tabo helped vendors earn money and helped families buy food at low prices. She also learned that everyone should keep the market clean.',
    'From that day on, Bea always reminded her family to bring reusable bags and throw their garbage properly.',
  ],
  vocab: [
    VocabEntry('tabo', 'A market day when many vendors come to sell their goods at low prices.', 'It was a tabo day in Tagbina.'),
    VocabEntry('vendors', 'People who sell things.', 'Many vendors came to sell their products.', forms: ['vendor']),
    VocabEntry('affordable', 'Not too expensive; easy to pay for.', 'People can buy fresh food at affordable prices.'),
    VocabEntry('produce', 'Fresh fruits and vegetables from farms.', 'Farmers carried baskets of fresh produce.'),
    VocabEntry('reusable', 'Can be used again and again.', 'Bea reminded her family to bring reusable bags.'),
  ],
  details: [
    DetailItem('Characters', 'Bea, her mother, vendors, farmers, and people buying food.'),
    DetailItem('Setting', 'The public market in Tagbina, Surigao del Sur, on tabo day.'),
    DetailItem('Important details', 'Vendors sell goods at low prices; Bea helps choose vegetables, fish, and bananas; she sees plastic bags and paper on the ground.'),
    DetailItem('Lesson', 'Support local vendors, use reusable bags, and put trash in proper bins.'),
  ],
  moral: 'We should support our local vendors and keep our public market clean.',
);

final Story story4 = Story(
  title: 'Shane and the Rice Field',
  paragraphs: [
    'Shane lived in Purok 4B, Maglambing, Surigao del Sur. Her family had a rice field near their home. Her father worked hard to grow rice for their family.',
    'One Saturday morning, Shane went with her father to the rice field. She wanted to learn how rice was grown. When they arrived, she saw many green rice plants and weeds growing between them.',
    '“Father, why are there weeds in the field?” Shane asked. “Some weeds grow around the rice plants. They take water and nutrients from the soil,” her father explained. “We need to remove them so the rice plants can grow well.”',
    'Shane helped her father pull out the weeds. While working, she also saw plastic wrappers near the field. She picked them up and placed them in a bag.',
    'After working, Shane and her father sat under a tree to rest. Her father told her that farmers sometimes had problems with heavy rain, hot weather, and insects. These problems could damage the rice plants.',
    'Shane began to understand why farming was not easy. Farmers needed to care for their crops every day. They also needed patience while waiting for the rice to grow.',
    'Before going home, Shane thanked her father for teaching her about farming. She promised to value the rice on their table and avoid wasting food. That day, Shane learned that farmers worked hard to provide food for many families. She also learned that everyone could help by keeping the environment clean and appreciating the work of farmers.',
  ],
  vocab: [
    VocabEntry('weeds', 'Wild plants that grow where farmers do not want them.', 'Weeds grow between the rice plants.', forms: ['weed']),
    VocabEntry('nutrients', 'Food that plants take from the soil to grow strong.', 'Weeds take water and nutrients from the soil.', forms: ['nutrient']),
    VocabEntry('crops', 'Plants that farmers grow for food, like rice.', 'Farmers care for their crops every day.', forms: ['crop']),
    VocabEntry('patience', 'Being able to wait calmly for something good.', 'Farmers need patience while waiting for the rice to grow.'),
  ],
  details: [
    DetailItem('Characters', 'Shane and her father.'),
    DetailItem('Setting', 'Their family’s rice field near their home in Purok 4B, Maglambing, Surigao del Sur.'),
    DetailItem('Cause and effect', 'Weeds take water and nutrients from rice plants, so they must be removed.'),
    DetailItem('Farming challenges', 'Heavy rain, hot weather, and insects can damage rice plants.'),
    DetailItem('Shane’s actions', 'She pulls weeds, picks up plastic wrappers, and promises not to waste food.'),
  ],
  moral: 'Respect farmers, value food, and keep the environment clean.',
);

final Story story5 = Story(
  title: 'Cassandra and Her Friends at the Kaalimyon Festival',
  paragraphs: [
    'Cassandra and her friends, Niel, Carel, Eric, and Jelian, lived in Tagbina, Surigao del Sur. They were happy because the Kaalimyon Festival was near.',
    'One day, they went to the town center with their families. They saw many people, colorful flags, and local products.',
    '“Why do we celebrate this festival?” Niel asked. Cassandra said, “We celebrate it to show what makes Tagbina special. Tagbina is known for its coffee. The word Kaalimyon means a good smell.”',
    'The friends saw coffee beans, corn, and other farm products. They learned that farmers grow these products to earn money for their families.',
    'Carel watched the people at the festival. Eric enjoyed the dancers, while Jelian took pictures. “I am happy to learn more about our town,” Jelian said. “Me too! We should help our farmers by buying their products,” Cassandra said.',
    'The five friends enjoyed the festival. They went home with happy hearts.',
  ],
  vocab: [
    VocabEntry('Kaalimyon', 'In this story, it means “a good smell.”', 'The Kaalimyon Festival celebrates what makes Tagbina special.'),
    VocabEntry('festival', 'A special celebration with activities for a whole town.', 'The friends enjoyed the festival.'),
    VocabEntry('local', 'Coming from your own town or area.', 'They saw local products at the town center.'),
    VocabEntry('products', 'Things that are made or grown to be sold.', 'Farmers grow these products to earn money.', forms: ['product']),
  ],
  details: [
    DetailItem('Characters', 'Cassandra, Niel, Carel, Eric, and Jelian.'),
    DetailItem('Setting', 'The town center in Tagbina, Surigao del Sur, during the Kaalimyon Festival.'),
    DetailItem('Meaning', 'Kaalimyon means “a good smell.”'),
    DetailItem('Local products', 'Coffee beans, corn, and other farm products.'),
    DetailItem('Actions', 'Carel watched the people, Eric enjoyed the dancers, and Jelian took pictures.'),
    DetailItem('Lesson', 'Learn about and appreciate your town; support farmers by buying their products.'),
  ],
  moral: 'Love your town and help your farmers.',
);

final Story story6 = Story(
  title: 'A Fun Trip to Mount Kamayo',
  paragraphs: [
    'Mary, Andrei, Mae, Joshua, and Jea were good friends. One Saturday, they went with their families to visit Mount Kamayo in Tagbina, Surigao del Sur. They started their trip early in the morning.',
    'Along the way, they saw tall trees, green plants, and birds. The fresh air made them feel happy. “Look at those tall trees!” said Andrei. “The mountain is so beautiful,” Mary replied.',
    'After walking for a while, they stopped to rest under a tree. Mae looked at the fallen leaves, while Joshua took pictures of the trees and plants. Jea shared her snacks with her friends.',
    'Suddenly, Joshua saw a small bird near a bush. The bird was having trouble flying. He called Mary’s father for help. They watched the bird from a safe distance and did not hurt it.',
    'A little later, Jea saw an empty plastic bottle on the ground. “We should not leave trash on the mountain,” she said. She picked up the bottle and put it in their trash bag. Her friends also checked the place to make sure they had not left any trash behind.',
    'Before going home, the five friends looked at the mountain one more time. “I enjoyed our trip!” said Mae. “Me too! We should always keep nature clean,” Joshua replied. The friends went home happy.',
    'They learned that everyone can help protect Mount Kamayo by keeping the area clean and caring for plants and animals.',
  ],
  vocab: [
    VocabEntry('mount', 'A mountain. “Mount Kamayo” is the name of a mountain.', 'The friends visited Mount Kamayo.'),
    VocabEntry('suddenly', 'Happening quickly, without warning.', 'Suddenly, Joshua saw a small bird.'),
    VocabEntry('distance', 'The space between you and something else.', 'They watched the bird from a safe distance.'),
    VocabEntry('protect', 'To keep something safe from harm.', 'Everyone can help protect Mount Kamayo.'),
  ],
  details: [
    DetailItem('Characters', 'Mary, Andrei, Mae, Joshua, Jea, and their families.'),
    DetailItem('Setting', 'Mount Kamayo in Tagbina, Surigao del Sur, on a Saturday.'),
    DetailItem('Nature observed', 'Tall trees, green plants, birds, and fallen leaves.'),
    DetailItem('Animal care', 'Joshua called Mary’s father when he saw a bird having trouble flying; they watched it from a safe distance and did not hurt it.'),
    DetailItem('Cleanliness', 'Jea put an empty plastic bottle in their trash bag, and the friends checked for other trash.'),
  ],
  moral: 'Keep nature clean and protect plants and animals.',
);

const String draftNoticeText =
    'DRAFT STORY — the pedagogical document describes this story but does not include the passage. '
    'This text was written for the prototype to match the document’s description and test items. '
    'Teacher review is needed before classroom use.';

final Story story7 = Story(
  title: 'The Secret of the Broken Bridge',
  draftNotice: draftNoticeText,
  paragraphs: [
    'Nina, Paolo, and Ben lived in a small village beside a river. Every morning, they crossed an old wooden bridge to reach their school on the other side.',
    'One Monday morning, after three days of heavy rain, the children walked to the bridge. They stopped. Some of the wooden boards were broken, and one side of the bridge was leaning.',
    '“Look at the river!” said Paolo. The water was higher and faster than they had ever seen it. Brown water splashed against the posts of the bridge. That was the secret of the old bridge: its posts were weak, and the heavy rain showed it.',
    'Nina noticed a rope tied across the path. A sign from Mang Ramon, the barangay worker, said, “Danger. Do not cross.” Ben wanted to cross quickly so they would not be late.',
    '“Wait,” said Nina. “The bridge is damaged, and the river is still rising. If we cross, we might get hurt.” Paolo remembered the sign. Ben looked at the leaning boards and slowly stepped back.',
    'The children looked at the broken bridge, the rising river, and the warning sign. School was waiting on the other side. What would they do next?',
  ],
  vocab: [
    VocabEntry('prediction', 'An informed idea about what might happen next.', 'Her prediction was that the river would keep rising.'),
    VocabEntry('conclusion', 'A logical judgment drawn from information and clues in the text.', 'We can draw the conclusion that crossing is dangerous.'),
    VocabEntry('clues', 'Details in a story that help you figure something out.', 'The rising river is a clue.', forms: ['clue']),
    VocabEntry('damaged', 'Harmed or broken.', 'The bridge was damaged by heavy rain.'),
  ],
  details: [
    DetailItem('Characters', 'Nina, Paolo, Ben, and Mang Ramon (the barangay worker).'),
    DetailItem('Setting', 'A village beside a river, at the old wooden bridge, after three days of heavy rain.'),
    DetailItem('Clues', 'Broken boards, a leaning bridge, a fast and rising river, and a “Danger. Do not cross.” sign.'),
    DetailItem('Problem', 'The children must reach school, but the bridge is damaged and the river is rising.'),
    DetailItem('Lesson', 'Good readers use clues from the story to predict what may happen next and to draw conclusions.'),
  ],
  moral: 'Use clues to predict what may happen and to draw logical conclusions.',
);

final Story story8 = Story(
  title: 'The Choice That Made a Difference',
  draftNotice: draftNoticeText,
  paragraphs: [
    'On Monday, the teacher asked the Grade 6 class to work in groups and make a poster about caring for their school. Each group received paper, markers, and scissors.',
    'Ana’s group quickly began planning. They were excited to start. Then Ana looked across the room and noticed Luis. He was standing alone beside his desk. Luis was wearing bright red shoes, but nobody had invited him to join a group.',
    'Ana felt uncomfortable. She knew that Luis had no group and that he was too shy to ask. She remembered how it felt to be left out.',
    '“Let’s invite Luis,” Ana told her group. Some of her groupmates were worried that they might not finish on time. Ana answered, “If we work together, we can finish, and everyone will have a place.”',
    'The group agreed. Ana walked to Luis and invited him. Luis smiled and joined them. He was good at drawing, so he drew the big tree for the poster while the others wrote the words and colored.',
    'By the end of the day, the group finished their poster. The teacher praised their teamwork, and Luis felt like part of the class. Ana learned that one small choice to include someone can make a big difference.',
  ],
  vocab: [
    VocabEntry('main idea', 'The central point the text communicates.', 'The main idea is that including others makes a difference.'),
    VocabEntry('summary', 'A concise account of the most important events and ideas.', 'A good summary does not repeat every sentence.'),
    VocabEntry('cooperate', 'To work together with others.', 'The learners cooperate to finish their task.', forms: ['cooperation', 'cooperating']),
    VocabEntry('included', 'Made a part of a group.', 'Luis was included in the group.', forms: ['include', 'including']),
  ],
  details: [
    DetailItem('Characters', 'Ana, Luis, Ana’s groupmates, and the teacher.'),
    DetailItem('Setting', 'A Grade 6 classroom during a group poster activity.'),
    DetailItem('Problem', 'Luis was not invited to join a group.'),
    DetailItem('Key events', 'Ana notices Luis alone, encourages her group to invite him, and the learners cooperate to finish the poster.'),
    DetailItem('Resolution', 'Luis joins the group and the poster is finished.'),
    DetailItem('Main idea', 'Including others and cooperating can make a positive difference.'),
  ],
  moral: 'Including others and cooperating can make a positive difference.',
);
