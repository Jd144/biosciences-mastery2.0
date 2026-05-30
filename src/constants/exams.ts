/**
 * Exam configuration
 */

export const EXAMS = {
  GATB: {
    id: "gatb",
    name: "GAT-B",
    fullName: "Graduate Aptitude Test - Biotechnology",
    description: "All India Gateway exam for biotechnology graduates",
    subjects: 10,
  },
  GATE: {
    id: "gate",
    name: "GATE",
    fullName: "Graduate Aptitude Test in Engineering - Biotechnology",
    description: "GATE exam for biotechnology stream",
    subjects: 10,
  },
  JAM: {
    id: "jam",
    name: "JAM",
    fullName: "Joint Admission Test - Biotechnology",
    description: "JAM exam for biotechnology and related fields",
    subjects: 8,
  },
  NET: {
    id: "net",
    name: "NET",
    fullName: "CSIR-NET - National Eligibility Test",
    description: "National Eligibility Test for biotechnology",
    subjects: 12,
  },
  PHD: {
    id: "phd",
    name: "PhD Entrance",
    fullName: "PhD Entrance Exams",
    description: "PhD entrance exams for various universities",
    subjects: 10,
  },
};

export const EXAM_LIST = Object.values(EXAMS);

export const SUBJECTS = {
  MOLECULAR_BIOLOGY: "Molecular Biology",
  CELL_BIOLOGY: "Cell Biology",
  GENETICS: "Genetics",
  BIOCHEMISTRY: "Biochemistry",
  MICROBIOLOGY: "Microbiology",
  IMMUNOLOGY: "Immunology",
  PLANT_PHYSIOLOGY: "Plant Physiology",
  ANIMAL_PHYSIOLOGY: "Animal Physiology",
  ECOLOGY_EVOLUTION: "Ecology & Evolution",
  BIOSTATISTICS: "Biostatistics",
};

export const SUBJECT_LIST = Object.values(SUBJECTS);

export const DIFFICULTY_LEVELS = {
  BEGINNER: "Beginner",
  INTERMEDIATE: "Intermediate",
  ADVANCED: "Advanced",
} as const;

export const DIFFICULTY_LIST = Object.values(DIFFICULTY_LEVELS);

export const QUESTION_TYPES = {
  MCQ: "MCQ",
  NUMERICAL: "NUMERICAL",
  MULTIPLE_SELECT: "MULTIPLE_SELECT",
  MATRIX_MATCH: "MATRIX_MATCH",
} as const;

export const ACCOUNT_TYPES = {
  FREE: "FREE",
  PRO: "PRO",
} as const;

export const PRICING = {
  FULL_COURSE: process.env.NEXT_PUBLIC_FULL_COURSE_PRICE
    ? parseInt(process.env.NEXT_PUBLIC_FULL_COURSE_PRICE)
    : 999,
  SINGLE_EXAM: process.env.NEXT_PUBLIC_SINGLE_EXAM_PRICE
    ? parseInt(process.env.NEXT_PUBLIC_SINGLE_EXAM_PRICE)
    : 449,
  MONTHLY: process.env.NEXT_PUBLIC_MONTHLY_PRICE
    ? parseInt(process.env.NEXT_PUBLIC_MONTHLY_PRICE)
    : 199,
  QUARTERLY: process.env.NEXT_PUBLIC_QUARTERLY_PRICE
    ? parseInt(process.env.NEXT_PUBLIC_QUARTERLY_PRICE)
    : 499,
};

export const PAYMENT_STATUS = {
  PENDING: "PENDING",
  PAID: "PAID",
  FAILED: "FAILED",
  REFUNDED: "REFUNDED",
} as const;

export const FREE_TIER_LIMITS = {
  SUBJECTS_VIEW: 3,
  TOPICS_PER_SUBJECT: 5,
  QUESTIONS_PER_TOPIC: 10,
  MONTHLY_MOCK_TESTS: 1,
  AI_REQUESTS_PER_DAY: 5,
};

export const PREMIUM_TIER_LIMITS = {
  SUBJECTS_VIEW: null, // Unlimited
  TOPICS_PER_SUBJECT: null, // Unlimited
  QUESTIONS_PER_TOPIC: null, // Unlimited
  MONTHLY_MOCK_TESTS: null, // Unlimited
  AI_REQUESTS_PER_DAY: null, // Unlimited
};

export const VIDEO_QUALITIES = {
  LOW: "480p",
  MEDIUM: "720p",
  HIGH: "1080p",
} as const;

export const LANGUAGES = {
  ENGLISH: "en",
  HINDI: "hi",
  MARATHI: "mr",
  TELUGU: "te",
  KANNADA: "kn",
  TAMIL: "ta",
  BENGALI: "bn",
  GUJARATI: "gu",
} as const;

export const LANGUAGE_NAMES = {
  en: "English",
  hi: "हिन्दी",
  mr: "मराठी",
  te: "తెలుగు",
  kn: "ಕನ್ನಡ",
  ta: "தமிழ்",
  bn: "বাংলা",
  gu: "ગુજરાતી",
} as const;
