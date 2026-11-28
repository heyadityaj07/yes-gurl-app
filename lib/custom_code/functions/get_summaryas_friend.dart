import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:timeago/timeago.dart' as timeago;
import '/flutter_flow/custom_functions.dart';
import '/flutter_flow/lat_lng.dart';
import '/flutter_flow/place.dart';
import '/flutter_flow/uploaded_file.dart';
import '/backend/backend.dart';
import 'package:cloud_firestore/cloud_firestore.dart' hide Type;
import '/backend/schema/structs/index.dart';
import '/backend/schema/enums/enums.dart';
import '/flutter_flow/ff_builtin_enums.dart';
import '/auth/firebase_auth/auth_util.dart';

String? getSummaryasFriend(String type) {
  if (type.toLowerCase() == "intj") {
    return "INTJS see the world around them as one big complex puzzle they can solve. They tend to be ambitious and enjoy strategising using logic. They think big and strive towards their goals, but prefer to keep their visionary plans to thenmselves.";
  } else if (type.toLowerCase() == "intp") {
    return "INTPs are highly reflective and analytical. They’ll analyse everything and are often found deep in thought, solving countless problems and puzzles. They’ll mull over past events and over-analyse people’s actions and behaviours. This constant thinking can sometimes turn negative, leaving an INTP dissatisfied with their actions or life.";
  } else if (type.toLowerCase() == "entj") {
    return "ENTJs are leaders by nature. Confident and charismatic, they can rally a group to work towards a single shared goal. But their dogged determination can marginalise more timid and sensitive types. ENTJs are likely to assert their presence in anything they set their mind, heart, and soul to.";
  } else if (type.toLowerCase() == "entp") {
    return "ENTPs are natural visionaries and debaters. They like to draw on a broad base of knowledge to prove a point and will happily play the devil’s advocate in any discussion. While likely to clash with more conflict-averse personality types, their charisma and conversational nature work well in business environments.";
  } else if (type.toLowerCase() == "infj") {
    return "An INFJ is idealistic. Seeing the positives in the world and other people, they believe they can create a happier, more harmonious environment. Their tendency for altruism means they care deeply for other people’s feelings. An INFJ has a strong moral code. Personal integrity is important to them.";
  } else if (type.toLowerCase() == "infp") {
    return "INFPs are often quiet, introspective souls. Their beautiful sensitivity, empathetic and introspective nature, lend themselves perfectly to artistic pursuits. They make fantastic writers, poets and artists and can create highly emotional and touching art. It’s key for them to follow their heart and pursue meaningful goals.";
  } else if (type.toLowerCase() == "enfj") {
    return "ENFJS are full of idealism, aiming to make a difference in the world and in the lives of people close to them. They are natural-born leaders and love doing good, using their charisma and passion to motivate others.";
  } else if (type.toLowerCase() == "enfp") {
    return "ENFPs are warm, passionate, and people-focused individuals. Helping others express and explore their creativity is their thing. They tend to enjoy content creation and idea generation, but may struggle with finishing what they start. Art’s ability to express and create is appealing to the ENFP personality type.";
  } else if (type.toLowerCase() == "istj") {
    return "ISTJs can come across as serious people. They are sometimes referred to as logisticians with no-frills aesthetics and a no-nonsense approach to life. They’re respectful and good at remembering small details. ISTJs would rather follow rules than make them and appreciate structure in their lives.";
  } else if (type.toLowerCase() == "isfj") {
    return "ISFJs are natural helpers who assist others wherever they can. They tend to be humble, practical and compassionate. They are valued by family and friends for taking on others’ issues as if they were their own. An ISFJ’s quiet passion will burn bright for those they are close to.";
  } else if (type.toLowerCase() == "estj") {
    return "ESTJs are traditional and orderly. Organising, managing and regulating are their specialities. They tend to have clear rules on how best to navigate oneself through the world in a systematic, methodical way. ESTJs are good at taking charge and tend to embrace traditional values of honesty, industry, and conscientious dignity.";
  } else if (type.toLowerCase() == "esfj") {
    return "ESFJs are highly attuned to the needs of others. They navigate emotions well and can quickly tell how others are feeling. ESFJs are dutiful and loyal, readily giving time to their friends and family when needed, but often take on others’ problems, sometimes burdening themselves with the responsibility.";
  } else if (type.toLowerCase() == "istp") {
    return "ISTPs are inquisitive, curious learners and adventurers. Discoveries and inventions hold their attention, and they are driven to find ways to improve the way things work. They typically love to unearth life’s mysteries and forever seek new adventures and answers. Their industriousness and confidence make them great achievers.";
  } else if (type.toLowerCase() == "isfp") {
    return "ISFPs are peaceful, caring and open individuals. Happy to love by their own set of rules, they carve their path in the world. An ISFP’s hidden creativity will take many people by surprise. They are modest in their quiet achievements and will harness their imaginative creativity as an outlet for expression.";
  } else if (type.toLowerCase() == "estp") {
    return "An ESTP is the soul of the party and loves to be the centre of attention. They relish an action-packed life full of adventure and obstacles and enjoy living in the moment. People often gravitate towards ESTPs because of their charisma and strong social skills.";
  } else if (type.toLowerCase() == "esfp") {
    return "ESFPs are extroverted and observant, making them great entertainers. They tend to be talkative, spontaneous and always up for a good activity. ESFPs are often the centre of attention as they employ humour and a playful attitude while speaking to others. This helps them get on with most other personality types.";
  }
}
