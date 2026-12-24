import '../models/command_lesson.dart';

/// Structured, force-free lesson content for the four core commands.
abstract final class LessonsSeed {
  static const List<CommandLesson> lessons = [
    CommandLesson(
      id: CommandId.sit,
      title: 'Sit',
      subtitle: 'The foundation cue for calm, focused starts',
      difficulty: 'Beginner',
      estimatedMinutes: 5,
      cueWord: 'Sit',
      steps: [
        LessonStep(
          id: 'sit-1',
          title: 'Set up a reward station',
          instruction:
              'Choose a quiet room with non-slip flooring. Keep 8–10 pea-sized, high-value treats in a pouch at hand. Stand facing your dog with the treat hidden in your closed fist.',
          successCriteria:
              'Your dog is relaxed, interested in your hand, and takes treats gently.',
        ),
        LessonStep(
          id: 'sit-2',
          title: 'Lure the sit',
          instruction:
              'Hold a treat just above your dog\'s nose and slowly move it back over their head toward their shoulders. As their head tilts up, their bottom naturally touches the floor. Mark the exact moment with a click and give the treat.',
          successCriteria:
              'Their rear touches the floor without you pushing on their back or hips.',
        ),
        LessonStep(
          id: 'sit-3',
          title: 'Add the cue word',
          instruction:
              'Once the lure works smoothly 4–5 times in a row, say "Sit" clearly just before moving your hand. Click and reward when the bottom hits the floor. Repeat 5 short reps.',
          successCriteria:
              'Your dog sits after hearing the word, before the hand lure moves.',
        ),
        LessonStep(
          id: 'sit-4',
          title: 'Fade the lure',
          instruction:
              'Use an empty hand for the same gesture, then reward from your other hand or pouch. Only two or three empty-hand reps at a time so your dog stays confident.',
          successCriteria:
              'Your dog sits to the verbal cue and empty hand signal with no treat in front of their nose.',
        ),
        LessonStep(
          id: 'sit-5',
          title: 'Proof it in the real world',
          instruction:
              'Ask for a sit before meals, at the door, and on walks in low-distraction spots. Reward generously when they succeed near mild distractions.',
          successCriteria:
              'Your dog offers a sit on cue in at least three different places.',
        ),
      ],
      commonMistakes: [
        'Pushing down on your dog\'s rear — this can make them resistant or confused.',
        'Repeating "Sit, sit, sit" — say the cue once and help them succeed.',
        'Rewarding a slow or half sit; click the moment the bottom touches the floor.',
      ],
      proTips: [
        'Keep sessions under 2 minutes and end while your dog still wants more.',
        'If your dog jumps instead, lower the treat closer to their nose and move slowly.',
        'A click marks the exact behaviour; the treat always follows within 1–2 seconds.',
      ],
    ),
    CommandLesson(
      id: CommandId.stay,
      title: 'Stay',
      subtitle: 'Build calm duration and distance safely',
      difficulty: 'Intermediate',
      estimatedMinutes: 8,
      cueWord: 'Stay',
      steps: [
        LessonStep(
          id: 'stay-1',
          title: 'Start from a confident sit',
          instruction:
              'Ask for a sit and reward it twice. Show your open palm toward your dog and say "Stay" once. Wait just one second, then release with "Free" and reward.',
          successCriteria:
              'Your dog holds position for 1–2 seconds with a relaxed body.',
        ),
        LessonStep(
          id: 'stay-2',
          title: 'Build duration slowly',
          instruction:
              'Add 2–3 seconds at a time before you click and reward. If they break position, quietly reset without scolding and ask for an easier repetition.',
          successCriteria:
              'Your dog holds a stay for 15–20 seconds while you stand still.',
        ),
        LessonStep(
          id: 'stay-3',
          title: 'Add distance in small steps',
          instruction:
              'Take one step back, return to your dog, click and reward. Gradually increase to two, three, then five steps. Always return before releasing for the reward.',
          successCriteria:
              'Your dog stays while you step back 3–5 feet and return.',
        ),
        LessonStep(
          id: 'stay-4',
          title: 'Add gentle distraction',
          instruction:
              'Practise with a family member walking past or a toy on the floor. Lower your criteria (shorter time/distance) whenever the distraction increases.',
          successCriteria:
              'Your dog holds the stay through a mild distraction at close range.',
        ),
        LessonStep(
          id: 'stay-5',
          title: 'Use a clear release word',
          instruction:
              'Always finish with an unmistakable release like "Free" or "Okay" so your dog knows when the stay is over. Never call them to you from a stay — always go back to reward.',
          successCriteria:
              'Your dog waits for the release word before moving toward you.',
        ),
      ],
      commonMistakes: [
        'Increasing duration and distance at the same time.',
        'Calling your dog out of a stay, which teaches the cue is optional.',
        'Repeating "Stay" over and over instead of setting up an easier rep.',
      ],
      proTips: [
        'Reward in place at first; throwing treats from a distance can break the stay.',
        'End each repetition with the release word so the cue has a clean beginning and end.',
        'Use a leash or long line for safety around doors and streets.',
      ],
    ),
    CommandLesson(
      id: CommandId.recall,
      title: 'Recall',
      subtitle: 'Make coming when called the best decision',
      difficulty: 'Intermediate',
      estimatedMinutes: 10,
      cueWord: 'Come',
      steps: [
        LessonStep(
          id: 'recall-1',
          title: 'Charge the happy return',
          instruction:
              'In a hallway or fenced yard, say your dog\'s name in a cheerful voice. The moment they look at you, click and toss a high-value treat. Repeat 5–8 times until they whip around when you say their name.',
          successCriteria:
              'Your dog turns toward you immediately and eagerly on hearing their name.',
        ),
        LessonStep(
          id: 'recall-2',
          title: 'Short-distance happy recalls',
          instruction:
              'Stand 6–10 feet away with an excited "Come!" and open arms. Click the instant they start moving toward you and reward with several small treats when they arrive.',
          successCriteria:
              'Your dog runs to you happily from 6–10 feet away.',
        ),
        LessonStep(
          id: 'recall-3',
          title: 'Add the cue once it is reliable',
          instruction:
              'Now say "Come" right before they start toward you. Add a special jackpot (3–4 treats in a row) for fast responses. Practise 3 short sets per day.',
          successCriteria:
              'Your dog responds to "Come" without hesitation on the first word.',
        ),
        LessonStep(
          id: 'recall-4',
          title: 'Proof on a long line',
          instruction:
              'Attach a 15–30 ft long line in a safely fenced area. Let your dog wander, then call once. If they ignore you, gently guide them with the line and reward heavily when they arrive.',
          successCriteria:
              'Your dog returns on cue with mild distractions at 20+ feet.',
        ),
        LessonStep(
          id: 'recall-5',
          title: 'Never punish the return',
          instruction:
              'No matter how long it took, praise and reward every return before leashing up or ending play. A recall that predicts fun stays reliable for life.',
          successCriteria:
              'Your dog voluntarily comes to you even after being distracted.',
        ),
      ],
      commonMistakes: [
        'Calling your dog only when it is time to leave or go in the bath.',
        'Chasing a dog that ignores the cue — this turns recall into a game of keep-away.',
        'Scolding a slow return; the dog learns that coming to you is risky.',
      ],
      proTips: [
        'Carry better treats than anything else available in the environment.',
        'Use a long line, never a flexi-leash, for distance proofing.',
        'Add a distinctive whistle or word that is used only for recall.',
      ],
    ),
    CommandLesson(
      id: CommandId.leashManners,
      title: 'Leash Manners',
      subtitle: 'Enjoy relaxed walks without pulling',
      difficulty: 'Beginner',
      estimatedMinutes: 10,
      cueWord: "Let's go",
      steps: [
        LessonStep(
          id: 'leash-1',
          title: 'Choose comfortable gear',
          instruction:
              'Fit a front-clip harness or flat collar and a 6-foot non-retractable leash. Check that two fingers fit under the collar and let your dog sniff for a minute before moving.',
          successCriteria:
              'The gear is secure, comfortable, and the leash hangs in a loose U shape.',
        ),
        LessonStep(
          id: 'leash-2',
          title: 'Reward checking in',
          instruction:
              'Stand still and click + treat every time your dog looks back at you on the walk. Name the behaviour softly ("Nice check-in") so they learn that noticing you pays.',
          successCriteria:
              'Your dog looks at you voluntarily several times in a minute.',
        ),
        LessonStep(
          id: 'leash-3',
          title: 'Walk on a loose leash',
          instruction:
              'Say "Let\'s go" and start forward. Click and treat whenever the leash is slack, especially beside your leg. Aim for 3–5 rewards in the first 20 steps.',
          successCriteria:
              'Your dog walks beside you with a slack leash for several yards.',
        ),
        LessonStep(
          id: 'leash-4',
          title: 'Handle pulls calmly',
          instruction:
              'The instant the leash tightens, stop walking and become a tree. Wait for your dog to turn or ease the tension, click that moment, reward, and say "Let\'s go" to continue.',
          successCriteria:
              'Your dog learns that pulling pauses the walk and slack moves it forward.',
        ),
        LessonStep(
          id: 'leash-5',
          title: 'Proof around distractions',
          instruction:
              'Practise at increasing distances from squirrels, other dogs, and busy paths. Give treats more frequently near distractions and allow brief, controlled sniff breaks as a reward.',
          successCriteria:
              'Your dog keeps a loose leash past a mild distraction and responds to "Let\'s go".',
        ),
      ],
      commonMistakes: [
        'Using a retractable leash, which rewards pulling with more freedom.',
        'Yanking or constantly holding tension on the leash.',
        'Expecting loose-leash walking on a busy street on day one.',
      ],
      proTips: [
        'Bring high-value treats and a small clicker on every walk.',
        'Sniffing is enrichment — build it into the walk as a reward for checking in.',
        'Short, successful walks beat long frustrating ones.',
      ],
    ),
  ];

  static CommandLesson forCommand(CommandId id) =>
      lessons.firstWhere((lesson) => lesson.id == id);

  static int totalStepsFor(CommandId id) => forCommand(id).steps.length;

  static String nextStepKey(CommandId id, Set<String> completedStepIds) {
    final steps = forCommand(id).steps;
    for (final step in steps) {
      if (!completedStepIds.contains(step.id)) return step.id;
    }
    return '';
  }
}
