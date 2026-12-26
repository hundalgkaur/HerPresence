import '../../domain/entities/communication_entities.dart';

/// Local mock catalog for Module 5:
/// - Daily Communication Tip
/// - 28 Lessons (7 Speak with Confidence, 7 Professional, 7 Social, 7 Speak & Listen)
/// - 6 Interactive Conversation Simulator Scenarios
/// - 5 Daily Speaking Challenges
abstract final class LocalCommunicationMockData {
  static const DailyCommunicationTip dailyTip = DailyCommunicationTip(
    title: 'Speaking with Calm Authority',
    scenarioLabel: 'SCENARIO 01',
    promptQuote:
        'Thank you for sharing that perspective. Let us align on the next two milestones.',
    guidance:
        'Read aloud at a steady pace with a relaxed downward inflection at the end of each sentence.',
  );

  static const List<Map<String, dynamic>> lessonsJson = [
    // =========================================================================
    // FEATURE 2: SPEAK WITH CONFIDENCE (7 Lessons)
    // =========================================================================
    {
      'id': 'conf_01_introducing_yourself',
      'track': 'speak_with_confidence',
      'lessonNumber': 1,
      'title': 'Introducing yourself',
      'summary':
          'Deliver a warm, concise introduction that shares your name, role, and interest without rushing.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Pause one beat before stating your name clearly so listeners catch it.',
        'Use a simple 3-part frame: Name, what you focus on, and a warm connector.',
        'End with a steady tone rather than an upward question inflection.',
      ],
      'realWorldExample':
          '"Hello, I am Elena Vance. I lead product design for our mobile studio—lovely to meet you. What brings you to today’s session?"',
      'phraseTemplates': [
        'Hello, I am [Name]. I work in [Field] focusing on [Impact].',
        'So glad to meet you—I am [Name], part of the [Team] group.',
      ],
      'practicePrompt':
          'Say your full name and one sentence about your work aloud at a calm, unhurried pace.',
      'authenticityNote':
          'Your introduction does not need to sound rehearsed—clarity and warmth matter more than cleverness.',
    },
    {
      'id': 'conf_02_speaking_clearly',
      'track': 'speak_with_confidence',
      'lessonNumber': 2,
      'title': 'Speaking clearly',
      'summary':
          'Articulate consonants cleanly and project gentle resonance so you are heard effortlessly on the first try.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Breathe low into your ribs before longer sentences so your voice stays supported.',
        'Finish the last word of each sentence clearly instead of trailing off.',
        'Relax your jaw and lips to keep articulation crisp without sounding rigid.',
      ],
      'realWorldExample':
          'In a busy conference room, project gently toward the person farthest from you rather than raising pitch.',
      'phraseTemplates': [
        'Let me share two key details for our timeline.',
        'Here is the clearest path forward from my perspective.',
      ],
      'practicePrompt':
          'Read a 3-sentence summary aloud while focusing on crisp endings on every sentence.',
      'authenticityNote':
          'Clear speech respects your own voice and accent—clarity is about steady pacing and breath, not changing who you are.',
    },
    {
      'id': 'conf_03_comfortable_pace',
      'track': 'speak_with_confidence',
      'lessonNumber': 3,
      'title': 'Speaking at a comfortable pace',
      'summary':
          'Replace nervous speed with a grounded, conversational rhythm around 125–140 words per minute.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Insert brief half-second pauses at commas and full-second pauses at periods.',
        'Slow down slightly when sharing numbers, names, or key decisions.',
        'Let silence replace filler words ("um", "like", "you know") while gathering thoughts.',
      ],
      'realWorldExample':
          'When presenting quarterly results, pause after stating the headline metric so the room absorbs it.',
      'phraseTemplates': [
        'First, here is where we stand today. [pause] Second, here is our next step.',
        'Let us take a moment to review the main priority.',
      ],
      'practicePrompt':
          'Explain your morning routine aloud while deliberately pausing at the end of every sentence.',
      'authenticityNote':
          'A calm pace signals that your time and ideas deserve space.',
    },
    {
      'id': 'conf_04_expressing_opinions',
      'track': 'speak_with_confidence',
      'lessonNumber': 4,
      'title': 'Expressing opinions',
      'summary':
          'State your viewpoint directly and warmly without shrinking it behind unnecessary hedging.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Replace minimizing openers ("This might be silly, but...") with clear ownership ("I recommend...").',
        'Pair your viewpoint with one concise reason to anchor credibility.',
        'Invite dialogue calmly after stating your view.',
      ],
      'realWorldExample':
          '"I recommend launching with the streamlined onboarding first because it reduces drop-off for new users. How does that align with engineering’s timeline?"',
      'phraseTemplates': [
        'From my experience, [Option A] gives us the strongest outcome because...',
        'My view is that we should prioritize [X] first.',
      ],
      'practicePrompt':
          'State your opinion on a book, film, or work tool in two clear sentences without hedging.',
      'authenticityNote':
          'Directness paired with kindness is confident, never aggressive.',
    },
    {
      'id': 'conf_05_disagreeing_politely',
      'track': 'speak_with_confidence',
      'lessonNumber': 5,
      'title': 'Disagreeing politely',
      'summary':
          'Voice a different perspective respectfully while keeping collaboration warm and constructive.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Acknowledge the merit or intent of the other person’s point first.',
        'Focus on ideas, trade-offs, and shared goals—never personal critique.',
        'Offer a concrete alternative or curious question.',
      ],
      'realWorldExample':
          '"I appreciate the speed of that proposal. My concern is customer clarity—could we test a two-step version before rolling it out broadly?"',
      'phraseTemplates': [
        'I see why that approach is appealing; I have a slightly different perspective on...',
        'I value that goal, and I would suggest we also consider...',
      ],
      'practicePrompt':
          'Practice disagreeing politely with a proposed meeting time or project plan in two calm sentences.',
      'authenticityNote':
          'Respectful disagreement strengthens trust and shows thoughtful leadership.',
    },
    {
      'id': 'conf_06_avoiding_overexplaining',
      'track': 'speak_with_confidence',
      'lessonNumber': 6,
      'title': 'Avoiding unnecessary explanations',
      'summary':
          'Deliver clear answers and decisions cleanly without over-justifying or apologizing unnecessarily.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Answer the question directly in one or two sentences, then stop calmly.',
        'Notice when nervousness tempts you to add extra excuses after a "no" or update.',
        'Trust that the listener will ask if they need deeper context.',
      ],
      'realWorldExample':
          'Instead of a long personal excuse for declining an evening event: "Thank you for thinking of me—I will not be able to make it this week, and I hope it goes wonderfully."',
      'phraseTemplates': [
        'I will not be able to join today, thank you for understanding.',
        'That timeline does not work for my current workload; I can deliver it on Thursday.',
      ],
      'practicePrompt':
          'Practice declining an extra commitment warmly in under fifteen words, then pause comfortably.',
      'authenticityNote':
          'Concise honesty is polite and clear—you do not owe exhaustive justifications.',
    },
    {
      'id': 'conf_07_speaking_in_groups',
      'track': 'speak_with_confidence',
      'lessonNumber': 7,
      'title': 'Speaking confidently in groups',
      'summary':
          'Enter group conversations smoothly, hold the floor with steady pacing, and include listeners warmly.',
      'durationMinutes': 7,
      'keyPrinciples': [
        'Use a brief bridge phrase ("Building on what Maya shared...") to enter naturally.',
        'Share brief eye contact across two or three people as you speak.',
        'If interrupted, stay calm and finish smoothly: "Let me wrap up this thought, then I would love to hear yours."',
      ],
      'realWorldExample':
          'In a 6-person team discussion, sit upright, make eye contact with the speaker, and chime in on a natural breath pause.',
      'phraseTemplates': [
        'Building on that point, I noticed...',
        'Before we move on, I would like to add one consideration.',
      ],
      'practicePrompt':
          'Practice a 30-second group contribution starting with a smooth bridge phrase.',
      'authenticityNote':
          'You do not need to be the loudest voice in the room to be the clearest one.',
    },

    // =========================================================================
    // FEATURE 3: PROFESSIONAL COMMUNICATION (7 Lessons with Workplace Examples)
    // =========================================================================
    {
      'id': 'prof_01_talking_to_managers',
      'track': 'professional',
      'lessonNumber': 1,
      'title': 'Talking to managers',
      'summary':
          'Lead with solutions, clear priorities, and concise context during 1:1s and leadership check-ins.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Start with the headline conclusion before sharing supporting details.',
        'Bring one or two recommended options whenever raising a blocker.',
        'Confirm alignment on priorities and next steps before closing.',
      ],
      'realWorldExample':
          'Workplace example: "The Q3 launch is on track for Friday. One dependency with vendor QA needs a decision—I recommend Option A to keep scope intact. Do you agree?"',
      'phraseTemplates': [
        'Here is the quick headline, followed by the decision I need your input on.',
        'Given our current priorities, would you prefer I focus on A or B first?',
      ],
      'practicePrompt':
          'Summarize a real or sample work blocker to a manager in 3 crisp sentences with a proposed solution.',
      'authenticityNote':
          'Treating 1:1s as collaborative partnerships builds mutual executive respect.',
    },
    {
      'id': 'prof_02_communicating_colleagues',
      'track': 'professional',
      'lessonNumber': 2,
      'title': 'Communicating with colleagues',
      'summary':
          'Foster warm, reliable peer collaboration with clear expectations, appreciation, and direct handoffs.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Be specific about what you need, why it matters, and by when.',
        'Acknowledge colleagues’ contributions openly in group channels and meetings.',
        'Address minor misunderstandings early via a brief, friendly conversation.',
      ],
      'realWorldExample':
          'Workplace example: "Thanks for sending the draft so quickly, Priya. Could you confirm the pricing figures by 3 PM today so I can finalize the client deck?"',
      'phraseTemplates': [
        'Could you share [X] by [Time] so we can stay aligned on [Goal]?',
        'I appreciated how clearly you handled [Task] earlier today.',
      ],
      'practicePrompt':
          'Practice making a clear, appreciative peer request with a specific deadline.',
      'authenticityNote':
          'Clear expectations are one of the kindest gifts you can offer teammates.',
    },
    {
      'id': 'prof_03_participating_meetings',
      'track': 'professional',
      'lessonNumber': 3,
      'title': 'Participating in meetings',
      'summary':
          'Contribute early, synthesize complex threads, and leave meetings with crisp action items.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Aim to speak within the first 10 minutes—even a brief clarifying question builds momentum.',
        'Use concise summaries to bring wandering discussions back to the decision.',
        'Close your point cleanly without trailing off.',
      ],
      'realWorldExample':
          'Workplace example: "To summarize what we have aligned on: Design finalizes the screens Tuesday, and Engineering begins integration Wednesday. Did I capture that accurately?"',
      'phraseTemplates': [
        'To make sure we leave with clear next steps, here is what I heard...',
        'One risk worth flagging before we finalize is...',
      ],
      'practicePrompt':
          'Practice a 20-second meeting synthesis that names owners and timelines.',
      'authenticityNote':
          'Thoughtful synthesis is valued just as highly as pitching brand-new ideas.',
    },
    {
      'id': 'prof_04_project_updates',
      'track': 'professional',
      'lessonNumber': 4,
      'title': 'Giving project updates',
      'summary':
          'Deliver structured, confidence-building status updates using Progress, Risk, and Next Steps.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Use the 3-part frame: Done, Next, and Any Blockers.',
        'Keep status updates under 60 seconds unless stakeholders ask to dive deeper.',
        'Flag risks calmly and early alongside your mitigation plan.',
      ],
      'realWorldExample':
          'Workplace example: "Profile screens passed QA this morning. Next, we start Fashion Stylist integration tomorrow. No blockers—we remain on schedule for Thursday."',
      'phraseTemplates': [
        'We completed [Milestone]. Next up is [Task], and we are [on track / watching X].',
        'Flagging one early risk on [Item]; here is how we plan to mitigate it.',
      ],
      'practicePrompt':
          'Deliver a 45-second project update using the Completed → Next → Risk structure.',
      'authenticityNote':
          'Structured updates save everyone time and immediately signal reliability.',
    },
    {
      'id': 'prof_05_professional_questions',
      'track': 'professional',
      'lessonNumber': 5,
      'title': 'Asking professional questions',
      'summary':
          'Ask sharp, thoughtful questions that clarify expectations and elevate team decision-making.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Drop self-deprecating disclaimers ("Sorry, dumb question...").',
        'Ask open-ended "What" and "How" questions to unlock strategic clarity.',
        'Share brief context so listeners understand why you are asking.',
      ],
      'realWorldExample':
          'Workplace example: "To make sure our solution supports Q4 targets, what does success look like to the client ninety days after launch?"',
      'phraseTemplates': [
        'Could you clarify how we are defining success for this milestone?',
        'What trade-off matters most here: speed, scope, or polish?',
      ],
      'practicePrompt':
          'Turn a hesitant question into a confident, open-ended clarifying question.',
      'authenticityNote':
          'Curiosity is a leadership strength—asking clear questions often helps half the room.',
    },
    {
      'id': 'prof_06_constructive_criticism',
      'track': 'professional',
      'lessonNumber': 6,
      'title': 'Handling constructive criticism',
      'summary':
          'Receive feedback with calm grace, separate work from identity, and turn insights into growth.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Pause and breathe before responding so defensiveness does not take over.',
        'Thank the person for the perspective and ask one clarifying example if needed.',
        'Agree on one concrete adjustment without over-apologizing.',
      ],
      'realWorldExample':
          'Workplace example: "Thank you for flagging that the executive summary felt dense. I will tighten it to three bullet points before sending the revised version at 2 PM."',
      'phraseTemplates': [
        'Thank you for sharing that—could you point to one example so I can adjust accurately?',
        'That is helpful context. I will incorporate that into the next iteration.',
      ],
      'practicePrompt':
          'Practice responding calmly to feedback about a rushed presentation slide.',
      'authenticityNote':
          'Feedback is information about a deliverable, never a verdict on your worth.',
    },
    {
      'id': 'prof_07_workplace_boundaries',
      'track': 'professional',
      'lessonNumber': 7,
      'title': 'Communicating workplace boundaries',
      'summary':
          'Protect your focus, bandwidth, and work hours with warm, professional clarity.',
      'durationMinutes': 7,
      'keyPrinciples': [
        'State what you can do alongside what you cannot do.',
        'Avoid guilt-driven over-explaining when protecting off-hours or deep work.',
        'Align on priority trade-offs when urgent requests arrive.',
      ],
      'realWorldExample':
          'Workplace example: "I am offline after 6:30 PM today, so I will review your notes first thing at 9 AM tomorrow and send feedback before noon."',
      'phraseTemplates': [
        'I can take this on if we shift [Task B] to next week—which should take priority?',
        'I am heads-down until 2 PM; I will reply right after that block.',
      ],
      'practicePrompt':
          'Practice setting a polite boundary around an after-hours request while offering a clear morning timeline.',
      'authenticityNote':
          'Consistent, respectful boundaries build sustainable excellence and trust.',
    },

    // =========================================================================
    // FEATURE 4: SOCIAL COMMUNICATION (7 Lessons)
    // =========================================================================
    {
      'id': 'soc_01_starting_conversations',
      'track': 'social',
      'lessonNumber': 1,
      'title': 'Starting conversations',
      'summary':
          'Open warm, effortless conversations using shared surroundings and genuine curiosity.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Comment lightly on something shared in the room (the venue, speaker, or menu).',
        'Follow with an easy open-ended question rather than a yes/no prompt.',
        'Offer your name naturally after the first exchange.',
      ],
      'realWorldExample':
          '"The lighting in this gallery is lovely—have you seen the ceramics room yet? By the way, I am Elena."',
      'phraseTemplates': [
        'How do you know the host?',
        'What has been your favourite part of the evening so far?',
      ],
      'practicePrompt':
          'Practice two effortless conversation openers you could use at a dinner or networking mixer.',
      'authenticityNote':
          'Simple warmth beats impressive small talk every time.',
    },
    {
      'id': 'soc_02_unfamiliar_people',
      'track': 'social',
      'lessonNumber': 2,
      'title': 'Talking to unfamiliar people',
      'summary':
          'Move beyond stiff small talk by listening for emotional threads and sharing light personal context.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Listen for one detail they mention with energy and ask a gentle follow-up.',
        'Share a brief relatable detail of your own so the exchange feels mutual, not like an interview.',
        'Keep your posture relaxed and welcoming.',
      ],
      'realWorldExample':
          'When someone mentions travelling back from Lisbon: "Lisbon is wonderful—what was the highlight of your trip? I have been wanting to visit the tile museum."',
      'phraseTemplates': [
        'That sounds fascinating—what drew you into that?',
        'I would love to hear more about how you got started with that.',
      ],
      'practicePrompt':
          'Practice turning a brief answer ("I just moved here from Pune") into a warm follow-up.',
      'authenticityNote':
          'Genuine interest makes unfamiliar people feel instantly comfortable around you.',
    },
    {
      'id': 'soc_03_responding_compliments',
      'track': 'social',
      'lessonNumber': 3,
      'title': 'Responding to compliments',
      'summary':
          'Receive compliments gracefully without deflecting, shrinking, or discounting your effort.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Smile warmly, make eye contact, and say a clean "Thank you—that is so kind of you to say."',
        'Avoid deflecting ("Oh, this old thing? It was on sale!").',
        'Optionally add one warm detail if it feels natural.',
      ],
      'realWorldExample':
          '"Thank you so much! I love wearing ivory and camel together—it always makes mornings easier."',
      'phraseTemplates': [
        'Thank you, I really appreciate you saying that.',
        'That is very kind of you—thank you!',
      ],
      'practicePrompt':
          'Say "Thank you, that means a lot to me" aloud with a calm smile and zero deflection.',
      'authenticityNote':
          'Accepting a compliment gracefully honors both yourself and the person who offered it.',
    },
    {
      'id': 'soc_04_awkward_silence',
      'track': 'social',
      'lessonNumber': 4,
      'title': 'Handling awkward silence',
      'summary':
          'Stay completely relaxed during natural lulls and bridge gently back into conversation when ready.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Remember a 3-second pause is a natural breath, not a social failure.',
        'Take a calm sip of water or smile softly rather than rushing to fill air.',
        'Revisit an earlier topic or ask a light forward-looking question ("Any exciting plans this weekend?").',
      ],
      'realWorldExample':
          '"You mentioned earlier you enjoy pottery—are you working on a piece right now?"',
      'phraseTemplates': [
        'Earlier you mentioned [Topic]—I would love to hear more about that.',
        'Have you read or watched anything great lately?',
      ],
      'practicePrompt':
          'Sit comfortably with a 3-second pause, then practice smoothly introducing a warm bridge question.',
      'authenticityNote':
          'When you stay calm during a lull, the other person relaxes immediately too.',
    },
    {
      'id': 'soc_05_ending_conversations',
      'track': 'social',
      'lessonNumber': 5,
      'title': 'Ending conversations politely',
      'summary':
          'Exit social and networking chats gracefully so both people leave feeling respected and energized.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Express sincere appreciation for the conversation.',
        'Reference one specific thing you enjoyed discussing.',
        'State your gentle next step cleanly ("I am going to say hello to our host / grab some tea").',
      ],
      'realWorldExample':
          '"It was truly lovely chatting about sustainable design, Maya. I am going to refresh my tea and say hello to a colleague—let us stay in touch!"',
      'phraseTemplates': [
        'I have really enjoyed speaking with you—I am going to mingle a bit more, enjoy the rest of the evening!',
        'So glad we met today. Let us connect on LinkedIn soon.',
      ],
      'practicePrompt':
          'Practice a warm 2-sentence exit that leaves a gracious lasting impression.',
      'authenticityNote':
          'Knowing how to close warmly frees you to enjoy every event without feeling trapped.',
    },
    {
      'id': 'soc_06_meeting_new_people',
      'track': 'social',
      'lessonNumber': 6,
      'title': 'Meeting new people',
      'summary':
          'Build effortless first-meeting rapport through name recall, open body language, and balanced curiosity.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Repeat the person’s name warmly once in your greeting to remember it.',
        'Keep introductions balanced—listen warmly and offer a glimpse of your own story.',
        'Follow up within 24 hours if you genuinely want to keep the connection.',
      ],
      'realWorldExample':
          '"Lovely to meet you, Rohan. What inspired you to join the design community here?"',
      'phraseTemplates': [
        'Wonderful to meet you, [Name].',
        'I enjoyed our conversation—would love to grab coffee sometime next month.',
      ],
      'practicePrompt':
          'Practice greeting a new acquaintance, repeating their name, and offering a warm question.',
      'authenticityNote':
          'Aim for one or two genuine conversations rather than trying to impress everyone in the room.',
    },
    {
      'id': 'soc_07_personal_boundaries',
      'track': 'social',
      'lessonNumber': 7,
      'title': 'Maintaining personal boundaries',
      'summary':
          'Uphold personal comfort, time, and privacy in social circles with calm kindness and zero guilt.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Keep your tone warm and matter-of-fact—firmness never requires harshness.',
        'Use brief redirect statements when someone pries into private topics.',
        'Hold your boundary calmly even if asked twice.',
      ],
      'realWorldExample':
          '"I prefer to keep my personal finances private, thank you for understanding—how has your new kitchen renovation been going?"',
      'phraseTemplates': [
        'I prefer not to discuss that, thank you for understanding.',
        'I am taking a quiet evening to recharge tonight, let us plan for next week!',
      ],
      'practicePrompt':
          'Practice a calm boundary phrase followed by a graceful topic redirect.',
      'authenticityNote':
          'Honoring your own boundaries models healthy respect for everyone around you.',
    },

    // =========================================================================
    // FEATURE 5: WHEN TO SPEAK AND WHEN TO LISTEN (7 Interactive Lessons)
    // =========================================================================
    {
      'id': 'bal_01_active_listening',
      'track': 'speak_and_listen',
      'lessonNumber': 1,
      'title': 'Active listening',
      'summary':
          'Listen with full presence and reflect back key meaning so people feel deeply understood—then share your own view clearly.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Give full attention without mentally drafting your counterargument mid-sentence.',
        'Reflect the core takeaway briefly before adding your perspective.',
        'Balance listening deeply with voicing your own insights authentically.',
      ],
      'realWorldExample':
          '"It sounds like the main concern is customer onboarding speed—is that right? Here is one idea that could solve both speed and clarity."',
      'phraseTemplates': [
        'If I am hearing you right, the core priority is...',
        'Thank you for explaining that—here is how I see the next step.',
      ],
      'practicePrompt':
          'Practice summarizing a friend’s or colleague’s concern in one sentence before adding your suggestion.',
      'authenticityNote':
          'Active listening is a bridge to richer mutual dialogue—not a reason to stay silent about your own needs.',
    },
    {
      'id': 'bal_02_avoiding_interruptions',
      'track': 'speak_and_listen',
      'lessonNumber': 2,
      'title': 'Avoiding interruptions',
      'summary':
          'Let others finish their thoughts smoothly while also knowing how to hold your own turn respectfully.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Jot down a 2-word note when an exciting thought arises so you do not cut in.',
        'Wait for a natural breath pause before speaking.',
        'If you accidentally interrupt, apologize briefly and hand the floor back warmly.',
      ],
      'realWorldExample':
          '"Oh, forgive me for jumping in—please finish your thought, I want to hear the rest."',
      'phraseTemplates': [
        'Please go ahead—I did not mean to cut you off.',
        'Let me finish this sentence, and then I would love to hear your take.',
      ],
      'practicePrompt':
          'Practice both recovering gracefully after interrupting and calmly reclaiming your turn if interrupted.',
      'authenticityNote':
          'Mutual respect means listening generously AND ensuring your own voice is heard.',
    },
    {
      'id': 'bal_03_pausing_before_responding',
      'track': 'speak_and_listen',
      'lessonNumber': 3,
      'title': 'Pausing before responding',
      'summary':
          'Use a calm two-second pause to shift from reactive answers to thoughtful, poised communication.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'A brief pause signals depth and composure rather than uncertainty.',
        'In tense moments, a quiet exhale keeps your tone steady and respectful.',
        'When you need real reflection time, say so directly.',
      ],
      'realWorldExample':
          '"That is an important question—let me think for a moment so I give you a clear answer."',
      'phraseTemplates': [
        'Let me take a second to think through that carefully.',
        'I want to give this proper thought—can I follow up by 3 PM?',
      ],
      'practicePrompt':
          'Practice pausing two full seconds before answering: "What is your biggest priority this quarter?"',
      'authenticityNote':
          'Pausing gives your authentic voice clarity—it is about intentional timing, never holding back.',
    },
    {
      'id': 'bal_04_handling_gossip',
      'track': 'speak_and_listen',
      'lessonNumber': 4,
      'title': 'Handling gossip',
      'summary':
          'Step away from workplace or social gossip with poised neutrality without sounding preachy.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Decline to speculate about someone who is not in the room.',
        'Offer a grounded, empathetic observation or calmly pivot the topic.',
        'Protect your reputation as someone people trust with integrity.',
      ],
      'realWorldExample':
          '"I have not worked closely on that with her, so I cannot say—have you tried the new café downstairs yet?"',
      'phraseTemplates': [
        'I prefer not to speculate when someone is not here—I hope it works out smoothly.',
        'I do not know the full story there; speaking of the project, how is your side going?',
      ],
      'practicePrompt':
          'Practice pivoting calmly out of a speculative workplace comment in one gracious sentence.',
      'authenticityNote':
          'Speaking up gently to redirect gossip reflects integrity and quiet leadership.',
    },
    {
      'id': 'bal_05_respectful_disagreement',
      'track': 'speak_and_listen',
      'lessonNumber': 5,
      'title': 'Respectful disagreement',
      'summary':
          'Know when to speak up clearly on matters that count, expressing dissent with poise and openness.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Speak up whenever a decision impacts quality, fairness, or your values—do not stay silent just to keep superficial peace.',
        'Separate the person from the idea and use calm, grounded phrasing.',
        'Listen openly to their response while holding clarity on key principles.',
      ],
      'realWorldExample':
          '"I hear why cutting testing feels faster, and I respectfully disagree—skipping QA risks client trust. Let us trim two non-essential items instead."',
      'phraseTemplates': [
        'I respect your view, and I see this differently because...',
        'It is important for me to voice a concern here before we commit.',
      ],
      'practicePrompt':
          'Practice voicing a respectful disagreement on an important team decision.',
      'authenticityNote':
          'Silence is not always golden—authentic, respectful truth-telling builds real trust.',
    },
    {
      'id': 'bal_06_when_response_unnecessary',
      'track': 'speak_and_listen',
      'lessonNumber': 6,
      'title': 'Knowing when a response is unnecessary',
      'summary':
          'Conserve your energy by distinguishing meaningful dialogue from bait, nitpicking, or venting.',
      'durationMinutes': 5,
      'keyPrinciples': [
        'Ask yourself: Does replying add clarity, kindness, or protect a boundary?',
        'You do not have to attend every minor argument or defend against every passing remark.',
        'Choose intentionally between a brief neutral acknowledgment and speaking up directly.',
      ],
      'realWorldExample':
          'When someone makes a mildly snarky comment in passing, a calm "Noted, thank you" or warm smile keeps your peace intact without escalating.',
      'phraseTemplates': [
        'Thank you for sharing your view.',
        'I hear you—let us keep moving forward on our plan.',
      ],
      'practicePrompt':
          'Reflect on one recent moment where choosing a brief, composed response protected your peace.',
      'authenticityNote':
          'Choosing not to engage in bait is a deliberate act of power—never fear of speaking up when it truly matters.',
    },
    {
      'id': 'bal_07_uncomfortable_questions',
      'track': 'speak_and_listen',
      'lessonNumber': 7,
      'title': 'Handling uncomfortable questions',
      'summary':
          'Navigate intrusive personal or unexpected professional questions with calm poise and clear boundaries.',
      'durationMinutes': 6,
      'keyPrinciples': [
        'Remember you always control how much personal detail you choose to share.',
        'Use a calm three-step formula: Acknowledge lightly, set a boundary, and redirect.',
        'Keep your voice warm and unhurried so the moment stays dignified.',
      ],
      'realWorldExample':
          'When asked an intrusive question about salary or family plans: "I appreciate your curiosity—I keep that private, though I would love to hear how your new role is going!"',
      'phraseTemplates': [
        'That is something I keep private—thanks for understanding.',
        'I am focusing on other priorities right now; tell me more about your project!',
      ],
      'practicePrompt':
          'Practice answering an overly personal question warmly without revealing information you prefer to keep private.',
      'authenticityNote':
          'You have every right to protect your privacy while remaining poised and courteous.',
    },
  ];

  // ===========================================================================
  // FEATURE 6: CONVERSATION SIMULATOR (6 Interactive Scenarios)
  // ===========================================================================
  static const List<ConversationScenario> scenarios = [
    ConversationScenario(
      id: 'sim_manager_update',
      title: 'Your manager asks for a project update',
      categoryTag: 'Workplace Leadership',
      context:
          'Your manager stops by mid-week and asks how the mobile release is progressing while one minor API dependency is still pending.',
      speakerLine: '"Hey, quick check—how are we looking for Friday’s release?"',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"We are on track for Friday. UI modules are complete; one API test is pending with DevOps by tomorrow noon, and we have a clean fallback if needed."',
          communicationStyle: 'Structured & Executive',
          isRecommended: true,
          explanation:
              'Leading with the headline ("on track"), giving crisp status, and pairing a risk with a mitigation plan signals calm ownership.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              '"Well, I have been working really hard all week, and everything on my end is done, except DevOps has not replied yet and I am a bit worried."',
          communicationStyle: 'Over-Explaining & Reactive',
          isRecommended: false,
          explanation:
              'Focusing on worry or blame lowers perceived composure. Framing dependencies neutrally alongside a clear timeline inspires confidence.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText: '"Everything is totally fine, nothing to worry about!"',
          communicationStyle: 'Vague / Under-Communicating',
          isRecommended: false,
          explanation:
              'Glossy reassurance without flagging real dependencies can create surprises later. Brief, transparent updates build lasting trust.',
        ),
      ],
    ),
    ConversationScenario(
      id: 'sim_colleague_disagrees',
      title: 'A colleague disagrees with your idea',
      categoryTag: 'Constructive Dialogue',
      context:
          'During a team review, a colleague pushes back on your proposed onboarding flow in front of the group.',
      speakerLine:
          '"Honestly, I think three onboarding steps is too long—users will drop off."',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"That is a valid concern—reducing drop-off is important to me too. The Skip button keeps it optional, and we can measure step-2 completion in beta. Would testing both feel fair?"',
          communicationStyle: 'Calm, Collaborative & Grounded',
          isRecommended: true,
          explanation:
              'You validated their shared goal without abandoning your idea, explained your reasoning cleanly, and proposed an objective next step.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              '"Oh, sorry! You are probably right—I can just delete the whole onboarding right now."',
          communicationStyle: 'Over-Accommodating',
          isRecommended: false,
          explanation:
              'Immediately retreating hides valuable reasoning. Your thoughtful design choices deserve calm discussion before major changes.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText:
              '"Well, I already spent days designing this and that is just how luxury apps work."',
          communicationStyle: 'Defensive',
          isRecommended: false,
          explanation:
              'Defensiveness shifts the room from problem-solving to ego. Anchoring on user outcomes keeps the tone poised and persuasive.',
        ),
      ],
    ),
    ConversationScenario(
      id: 'sim_compliment_outfit',
      title: 'Someone compliments your outfit',
      categoryTag: 'Social Poise',
      context:
          'At a conference coffee break, an attendee admires your tailored ivory and rose outfit.',
      speakerLine:
          '"I love your blazer and scarf—you always look so put together!"',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"Thank you so much—that is really kind of you to say! Ivory and rose are my favourite colours to wear."',
          communicationStyle: 'Warm & Self-Assured',
          isRecommended: true,
          explanation:
              'Receiving a compliment warmly with eye contact and zero deflection radiates quiet confidence and makes the other person feel good too.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              '"Oh no, this old thing? I grabbed it in a rush and it is wrinkled!"',
          communicationStyle: 'Self-Minimizing',
          isRecommended: false,
          explanation:
              'Deflecting compliments unintentionally contradicts the giver’s kindness. A simple, gracious "Thank you" is far more poised.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText: '"Thanks." (looks away immediately toward phone)',
          communicationStyle: 'Closed / Hurried',
          isRecommended: false,
          explanation:
              'A brief warm smile and half-second of eye contact turns a passing remark into a gracious connection.',
        ),
      ],
    ),
    ConversationScenario(
      id: 'sim_professional_event',
      title: 'You attend a professional event',
      categoryTag: 'Networking Presence',
      context:
          'You are standing near the refreshment table at an industry evening and notice another guest who just arrived.',
      speakerLine:
          '(Makes brief eye contact and smiles while picking up a cup of tea.)',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"Hello! The keynote had some fascinating takeaways—what brought you to tonight’s event? I am Elena."',
          communicationStyle: 'Warm & Confidently Open',
          isRecommended: true,
          explanation:
              'Combining a shared observation, an easy open-ended question, and your name makes starting a networking chat completely effortless.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              '"Hi, here is my card—I am looking for senior partnerships, do you know anyone hiring?"',
          communicationStyle: 'Transactional / Rushed',
          isRecommended: false,
          explanation:
              'Leading immediately with a pitch feels abrupt. Building two minutes of genuine rapport first opens far stronger doors.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText: 'Look down at your notes and wait silently.',
          communicationStyle: 'Hesitant / Missed Opportunity',
          isRecommended: false,
          explanation:
              'Most people at professional events appreciate a warm first hello. One relaxed opener builds instant ease.',
        ),
      ],
    ),
    ConversationScenario(
      id: 'sim_uncomfortable_question',
      title: 'Someone asks an uncomfortable personal question',
      categoryTag: 'Graceful Boundaries',
      context:
          'At a social dinner, an acquaintance asks an intrusive question about your personal life plans or salary.',
      speakerLine:
          '"So when are you finally settling down—or are you making too much to bother?"',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"I appreciate your curiosity—I like to keep those personal details private. Tell me, how has your new travel blog been going?"',
          communicationStyle: 'Poised Boundary & Redirect',
          isRecommended: true,
          explanation:
              'You set a clear, respectful boundary without over-explaining or losing warmth, then smoothly steered the table to a comfortable topic.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              'Share private financial and personal details awkwardly even though you feel uncomfortable.',
          communicationStyle: 'Boundary-Crossing Compliance',
          isRecommended: false,
          explanation:
              'Politeness never requires sharing private information you prefer to keep to yourself.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText: '"That is none of your business—how rude!"',
          communicationStyle: 'Sharp / Escalating',
          isRecommended: false,
          explanation:
              'While your frustration is understandable, a calm, firm boundary protects your dignity without raising tension at the table.',
        ),
      ],
    ),
    ConversationScenario(
      id: 'sim_introduce_colleague',
      title: 'You introduce yourself to a new colleague',
      categoryTag: 'First Impressions',
      context:
          'A new teammate joins your floor and sits near your workspace on their first morning.',
      speakerLine: '"Hi there! I am Sam—today is my first day on the team."',
      options: [
        ConversationResponseOption(
          id: 'a',
          responseText:
              '"Welcome aboard, Sam! I am Elena—I work on mobile design just down the row. If you need anything this week, feel free to stop by."',
          communicationStyle: 'Welcoming & Confident',
          isRecommended: true,
          explanation:
              'Repeating their name warmly, stating your name and role clearly, and offering calm support creates an immediate high-trust impression.',
        ),
        ConversationResponseOption(
          id: 'b',
          responseText:
              '"Hi, I am Elena, I only do a bit of design here, nothing too big, sorry my desk is messy."',
          communicationStyle: 'Self-Deprecating',
          isRecommended: false,
          explanation:
              'Downplaying your role weakens first impressions. Owning your work simply and warmly sets an authentic, confident tone.',
        ),
        ConversationResponseOption(
          id: 'c',
          responseText: '"Hey, good luck!" (keeps headphones on)',
          communicationStyle: 'Distant',
          isRecommended: false,
          explanation:
              'Taking ten unhurried seconds to remove headphones and share your name signals thoughtful leadership.',
        ),
      ],
    ),
  ];

  // ===========================================================================
  // FEATURE 7: DAILY SPEAKING CHALLENGES (5 Daily Activities)
  // ===========================================================================
  static const List<SpeakingChallenge> speakingChallenges = [
    SpeakingChallenge(
      id: 'speak_01_one_min_intro',
      title: 'Introduce yourself in one minute',
      prompt:
          'Deliver a warm, steady 60-second introduction covering who you are, what you enjoy working on, and one current interest.',
      suggestedSeconds: 60,
      deliveryTips: [
        'Pause one calm second before speaking your name.',
        'Maintain a relaxed 130 WPM pace with clear sentence endings.',
        'Close with a warm smile and open question.',
      ],
      sampleOpening:
          '"Hello, I am Elena Vance. I focus on designing calm, intuitive digital experiences..."',
    ),
    SpeakingChallenge(
      id: 'speak_02_explain_job',
      title: 'Explain your job in simple language',
      prompt:
          'Describe what you do in everyday, jargon-free language that anyone outside your field could immediately appreciate.',
      suggestedSeconds: 60,
      deliveryTips: [
        'Lead with the problem you solve or the people you help.',
        'Swap technical acronyms for one relatable everyday example.',
        'Keep your tone warm and enthusiastic without rushing.',
      ],
      sampleOpening:
          '"In simple terms, I help people feel more prepared and confident by turning complex tools into simple daily habits..."',
    ),
    SpeakingChallenge(
      id: 'speak_03_polite_disagreement',
      title: 'Practise polite disagreement',
      prompt:
          'Voice a respectful alternative to a colleague’s idea while acknowledging their intent and keeping collaboration warm.',
      suggestedSeconds: 90,
      deliveryTips: [
        'Acknowledge one strength in their idea first.',
        'State your perspective calmly using "I" language.',
        'Propose a constructive compromise or test.',
      ],
      sampleOpening:
          '"I appreciate how quickly this gets us moving. My perspective on the user experience is slightly different..."',
    ),
    SpeakingChallenge(
      id: 'speak_04_favourite_topic',
      title: 'Speak about your favourite topic',
      prompt:
          'Speak for two minutes on a book, craft, place, or idea you genuinely love—focusing on vocal warmth and natural pauses.',
      suggestedSeconds: 120,
      deliveryTips: [
        'Let natural enthusiasm brighten your vocal tone without speeding up.',
        'Use structured signposts ("First...", "What surprised me most...").',
        'Pause gently between ideas instead of using filler words.',
      ],
      sampleOpening:
          '"One topic I always love returning to is how subtle design details shape the way a space makes us feel..."',
    ),
    SpeakingChallenge(
      id: 'speak_05_interview_questions',
      title: 'Practise answering interview questions',
      prompt:
          'Answer "Tell me about a challenge you navigated and what you learned" using a clear Situation → Action → Result structure.',
      suggestedSeconds: 120,
      deliveryTips: [
        'Take a two-second breath before beginning your answer.',
        'Spend most of your time on the calm actions you took and the outcome.',
        'End cleanly with one sentence on the takeaway.',
      ],
      sampleOpening:
          '"Recently, our team faced a tight launch deadline when a key dependency shifted..."',
    ),
  ];
}
