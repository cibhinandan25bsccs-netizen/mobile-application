import '../models/dog_profile.dart';
import '../models/problem_plan.dart';

/// Tailored behaviour plans for puppies and rescue dogs.
abstract final class SolverSeed {
  static const List<ProblemPlan> plans = [
    // ---------------- PUPPY ----------------
    ProblemPlan(
      id: 'puppy_barking',
      problemType: ProblemType.barking,
      stage: 'puppy',
      title: 'Puppy Barking & Whining',
      summary:
          'Teach your puppy that quiet gets attention, while loud demand barking waits.',
      whyItHappens:
          'Puppies bark to ask for food, play, or comfort, and to react to new sights and sounds. Every time barking instantly earns attention or a treat, it grows stronger.',
      dos: [
        'Reward quiet with calm praise and treats within 2 seconds.',
        'Give a chew or stuffed toy before predictable trigger times (meals, departures).',
        'Keep naps and crate time on a routine — overtired puppies bark more.',
      ],
      donts: [
        'Do not shout back; loud voices sound like you are joining in.',
        'Do not hand over the treat while barking, even to "shush" them.',
        'Do not punish alarm barking — reassure calmly and reduce exposure.',
      ],
      phases: [
        PlanPhase(
          id: 'puppy_barking-1',
          title: 'Phase 1 · Catch the quiet',
          durationHint: 'Days 1–3',
          actions: [
            'Keep treats on you and click/mark any 2-second pause in barking.',
            'Wait for a quiet beat before opening the door or putting down the bowl.',
            'Note which times of day barking peaks (tired, hungry, window time).',
          ],
        ),
        PlanPhase(
          id: 'puppy_barking-2',
          title: 'Phase 2 · Teach an alternative',
          durationHint: 'Days 4–10',
          actions: [
            'Teach "Quiet" by pairing the word with a treat the moment barking stops.',
            'Offer a mat or chew as the default when you are preparing food.',
            'Use white noise or a covered window during high-traffic hours.',
          ],
        ),
        PlanPhase(
          id: 'puppy_barking-3',
          title: 'Phase 3 · Proof the habit',
          durationHint: 'Weeks 2–4',
          actions: [
            'Practise short calm greetings at the door with a helper.',
            'Reward spontaneous quiet while a mild distraction passes outside.',
            'Keep a predictable sleep-and-play rhythm and review triggers weekly.',
          ],
        ),
      ],
    ),
    ProblemPlan(
      id: 'puppy_chewing',
      problemType: ProblemType.chewing,
      stage: 'puppy',
      title: 'Puppy Chewing & Mouthing',
      summary:
          'Redirect natural teething onto the right items and make your hands boring.',
      whyItHappens:
          'Puppies explore the world with their mouths and teethe between 3 and 7 months. Without clear boundaries and appealing chew options, shoes and fingers become easy targets.',
      dos: [
        'Offer 2–3 safe chews of different textures (rubber, rope, frozen wet towel).',
        'Yelp softly and freeze for 2 seconds when teeth touch skin, then offer a toy.',
        'Rotate toys every few days to keep them novel.',
      ],
      donts: [
        'Do not wrestle with bare hands or wave fingers in front of your puppy.',
        'Do not swap a shoe for a treat — that rewards grabbing shoes.',
        'Do not give old shoes or socks to chew; everything looks alike to a puppy.',
      ],
      phases: [
        PlanPhase(
          id: 'puppy_chewing-1',
          title: 'Phase 1 · Manage the environment',
          durationHint: 'Days 1–3',
          actions: [
            'Puppy-proof one room: pick up shoes, cords, and soft items.',
            'Set up a playpen or crate with an approved chew for short alone time.',
            'Keep a toy within arm\'s reach wherever you sit.',
          ],
        ),
        PlanPhase(
          id: 'puppy_chewing-2',
          title: 'Phase 2 · Teach "Leave it" and gentle mouths',
          durationHint: 'Days 4–14',
          actions: [
            'Trade an item in your hand for a better treat, then return it sometimes.',
            'Practise "Take it" / "Leave it" with low-value objects first.',
            'End play immediately for 10 seconds if teeth touch skin, then redirect.',
          ],
        ),
        PlanPhase(
          id: 'puppy_chewing-3',
          title: 'Phase 3 · Build lasting habits',
          durationHint: 'Weeks 3–6',
          actions: [
            'Schedule a chew after exercise and before naps to prevent boredom chewing.',
            'Reward your puppy for choosing their bed or toy independently.',
            'Gradually expand free-roam time as reliability improves.',
          ],
        ),
      ],
    ),
    ProblemPlan(
      id: 'puppy_jumping_up',
      problemType: ProblemType.jumpingUp,
      stage: 'puppy',
      title: 'Puppy Jumping Up',
      summary:
          'Make four paws on the floor the fastest route to attention and play.',
      whyItHappens:
          'Puppies jump to reach your face and to say hello. Even pushing them down or talking to them while they jump rewards the behaviour with attention.',
      dos: [
        'Turn away and fold your arms the instant paws leave the floor.',
        'Click and treat the moment all four paws touch the ground.',
        'Ask for a sit at the door before greeting or leashing.',
      ],
      donts: [
        'Do not push, knee, or say "No" while they jump — touch is still attention.',
        'Do not greet or pick them up during a jump.',
        'Do not expect impulse control before they have had a nap and a potty break.',
      ],
      phases: [
        PlanPhase(
          id: 'puppy_jumping_up-1',
          title: 'Phase 1 · Remove the reward',
          durationHint: 'Days 1–4',
          actions: [
            'Keep treats ready and turn your back silently for any jump.',
            'Mark and reward "four on the floor" within one second of landing.',
            'Have family members follow the exact same rule every time.',
          ],
        ),
        PlanPhase(
          id: 'puppy_jumping_up-2',
          title: 'Phase 2 · Give a job instead',
          durationHint: 'Days 5–14',
          actions: [
            'Ask for a sit before every greeting, meal, and door opening.',
            'Toss a treat to the floor to send your puppy into a down at hello time.',
            'Practise 3 calm arrivals through the door each day.',
          ],
        ),
        PlanPhase(
          id: 'puppy_jumping_up-3',
          title: 'Phase 3 · Generalise the greeting',
          durationHint: 'Weeks 3–4',
          actions: [
            'Rehearse with a calm friend who ignores jumps and rewards sits.',
            'Keep greetings short and low-key until your puppy settles.',
            'Maintain the sit-to-say-hello rule with visitors and on walks.',
          ],
        ),
      ],
    ),

    // ---------------- RESCUE DOG ----------------
    ProblemPlan(
      id: 'rescue_barking',
      problemType: ProblemType.barking,
      stage: 'rescue',
      title: 'Rescue Dog Barking & Alarm',
      summary:
          'Build safety and trust first, then gradually teach quiet around triggers.',
      whyItHappens:
          'Rescue dogs may bark from fear, resource guarding, separation distress, or an unmet need for exercise and mental enrichment. Force or punishment usually increases anxiety-based barking.',
      dos: [
        'Give a predictable routine for meals, walks, rest, and alone time.',
        'Create a safe retreat (crate or bed) where nobody disturbs the dog.',
        'Reward calm observation of triggers from a comfortable distance.',
      ],
      donts: [
        'Do not flood your dog with loud, scary situations to "get used to it".',
        'Do not punish fear barking; it confirms the world is unsafe.',
        'Do not leave long alone stretches before the dog is settled in.',
      ],
      phases: [
        PlanPhase(
          id: 'rescue_barking-1',
          title: 'Phase 1 · Settle and observe',
          durationHint: 'Week 1',
          actions: [
            'Log when barking happens and what preceded it (trigger, time, people).',
            'Set up a quiet safe space and a consistent daily routine.',
            'Give enrichment (sniff walks, lick mats, puzzle feeders) twice daily.',
          ],
        ),
        PlanPhase(
          id: 'rescue_barking-2',
          title: 'Phase 2 · Change the association',
          durationHint: 'Weeks 2–4',
          actions: [
            'Find the distance where your dog notices a trigger but stays under threshold.',
            'Click and feed high-value treats as the trigger appears and exits.',
            'Teach "Go to your mat" as an incompatible, calming default.',
          ],
        ),
        PlanPhase(
          id: 'rescue_barking-3',
          title: 'Phase 3 · Build resilience',
          durationHint: 'Weeks 4–8',
          actions: [
            'Decrease distance slowly, only when body language stays relaxed.',
            'Practise short, positive alone-time reps with a chew or stuffed toy.',
            'Consult a certified force-free behaviourist if panic or aggression appears.',
          ],
        ),
      ],
    ),
    ProblemPlan(
      id: 'rescue_chewing',
      problemType: ProblemType.chewing,
      stage: 'rescue',
      title: 'Rescue Dog Chewing & Destruction',
      summary:
          'Address boredom, anxiety, and teething with enrichment and safe outlets.',
      whyItHappens:
          'Destructive chewing often signals boredom, under-exercise, separation stress, or a history of never having appropriate chew outlets. It is rarely spite.',
      dos: [
        'Provide long-lasting, species-appropriate chews and scent games daily.',
        'Use a crate or gated area only when you cannot supervise, paired with positive associations.',
        'Return calmly and reward whatever is intact when you get home.',
      ],
      donts: [
        'Do not scold a dog hours after the chewing happened.',
        'Do not leave unsupervised free roam in a newly adopted home.',
        'Do not take away a resource roughly — trade for something better.',
      ],
      phases: [
        PlanPhase(
          id: 'rescue_chewing-1',
          title: 'Phase 1 · Prevent rehearsals',
          durationHint: 'Week 1',
          actions: [
            'Secure cabinets, shoes, textiles, and trash in all accessible rooms.',
            'Prepare a rotation of 4–6 safe chews and stuffed food toys.',
            'Use a gated safe zone whenever you step out, even briefly.',
          ],
        ),
        PlanPhase(
          id: 'rescue_chewing-2',
          title: 'Phase 2 · Enrich the day',
          durationHint: 'Weeks 2–3',
          actions: [
            'Add two 10-minute sniff-and-search sessions to the daily walk.',
            ' practise short alone-time reps (1 → 2 → 5 minutes) with a food puzzle.',
            'Reward calm chewing on approved items whenever you pass by.',
          ],
        ),
        PlanPhase(
          id: 'rescue_chewing-3',
          title: 'Phase 3 · Expand trust',
          durationHint: 'Weeks 4–6',
          actions: [
            'Gradually increase unsupervised time only after 2 calm weeks.',
            'Teach "Leave it" and "Drop it" with calm trades, never grabbing.',
            'Track triggers and ask a vet or behaviourist if anxiety remains high.',
          ],
        ),
      ],
    ),
    ProblemPlan(
      id: 'rescue_jumping_up',
      problemType: ProblemType.jumpingUp,
      stage: 'rescue',
      title: 'Rescue Dog Jumping Up',
      summary:
          'Replace overexcited greetings with predictable, low-pressure habits.',
      whyItHappens:
          'Many rescue dogs were rewarded for jumping in a previous home or are simply overwhelmed by new people. Some jump because they are anxious and seek reassurance.',
      dos: [
        'Keep arrivals and greetings calm and quiet for the first few weeks.',
        'Ask for a sit or a mat settle and reward generously before petting.',
        'Give the dog an exit option; never trap them in a doorway.',
      ],
      donts: [
        'Do not lean over, hug, or lift a nervous dog during greetings.',
        'Do not use physical corrections or kneeing — these can heighten fear.',
        'Do not invite excited visitors in until the dog has a calm routine.',
      ],
      phases: [
        PlanPhase(
          id: 'rescue_jumping_up-1',
          title: 'Phase 1 · Calm arrivals',
          durationHint: 'Week 1',
          actions: [
            'Enter the home quietly and ignore the dog for the first 2 minutes.',
            'Toss treats onto the floor to encourage a natural down/settle.',
            'Keep greetings on leash in a room with space to step aside.',
          ],
        ),
        PlanPhase(
          id: 'rescue_jumping_up-2',
          title: 'Phase 2 · Reward an alternative',
          durationHint: 'Weeks 2–3',
          actions: [
            'Mark and reward four paws on the floor before any attention.',
            'Practise "Go to your mat" with a helper entering and leaving calmly.',
            'Build a reliable sit at the door before clipping on the leash.',
          ],
        ),
        PlanPhase(
          id: 'rescue_jumping_up-3',
          title: 'Phase 3 · Real-world greetings',
          durationHint: 'Weeks 4–6',
          actions: [
            'Arrange controlled greetings with calm visitors who follow your rules.',
            'Keep sessions short and end on a successful, relaxed rep.',
            'Maintain consistency across everyone who interacts with your dog.',
          ],
        ),
      ],
    ),
  ];

  static List<ProblemPlan> forStage(DogStage stage) =>
      plans.where((plan) => plan.stage == stage.key).toList();

  static ProblemPlan planFor(ProblemType type, DogStage stage) => plans.firstWhere(
        (plan) => plan.problemType == type && plan.stage == stage.key,
      );

  static String actionKey(String planId, String phaseId, int index) =>
      '$planId:$phaseId:$index';
}
