enum PlatformFilter {
  all('All work'),
  flutter('Flutter'),
  ios('Native iOS');

  const PlatformFilter(this.label);
  final String label;
}

class Project {
  const Project(
    this.name,
    this.category,
    this.platform,
    this.description,
    this.tags,
  );
  final String name, category, description;
  final PlatformFilter platform;
  final List<String> tags;
}

const projects = [
  Project(
    'Private Client Servicing',
    'FINANCIAL SERVICES',
    PlatformFilter.flutter,
    'A mobile platform for private-client servicing at BDO India. Local ledger access keeps financial records available when connectivity drops.',
    ['Flutter', 'GetX', 'Offline access'],
  ),
  Project(
    'OstoBuddy',
    'HEALTH & WELLNESS',
    PlatformFilter.flutter,
    'An ostomy-management app for tracking supplies, output, and day-to-day wellness.',
    ['Flutter', 'Local storage'],
  ),
  Project(
    'MedBound',
    'HEALTHCARE COMMUNITY',
    PlatformFilter.flutter,
    'A professional network where members of the medical community can connect and share knowledge.',
    ['Flutter', 'Firebase'],
  ),
  Project(
    'The Wine Network',
    'HOSPITALITY',
    PlatformFilter.flutter,
    'Member and restaurant apps for wine networking, reservations, and venue discovery.',
    ['Flutter', 'Maps APIs'],
  ),
  Project(
    'Doors Open Connect',
    'REAL ESTATE',
    PlatformFilter.flutter,
    'A mobile platform for discovering properties, browsing listings, and connecting with agents.',
    ['Flutter', 'REST APIs'],
  ),
  Project(
    'ConnectInk',
    'BUSINESS NETWORKING',
    PlatformFilter.flutter,
    'A business-networking app that helps companies connect and manage professional conversations.',
    ['Flutter', 'State management'],
  ),
  Project(
    'ParkStreet',
    'ENTERPRISE OPERATIONS',
    PlatformFilter.ios,
    'A native iOS app for beverage portfolio management, logistics tracking, and back-office workflows.',
    ['iOS', 'Swift'],
  ),
  Project(
    'PocketRehab',
    'HEALTHCARE',
    PlatformFilter.ios,
    'A recovery-support app with sobriety tracking, community features, and resources.',
    ['iOS', 'Core Data'],
  ),
  Project(
    'Swan+',
    'RETAIL LOYALTY',
    PlatformFilter.ios,
    'A native iOS customer loyalty app for rewards, points, and targeted offers.',
    ['iOS', 'Swift'],
  ),
];

const experience = [
  (
    dates: 'FEB 2024 – PRESENT',
    role: 'Senior Software Developer',
    company: 'BDO India',
    detail:
        'Lead Flutter development for Private Client Servicing, with a focus on architecture, performance, and API integration.',
  ),
  (
    dates: 'JUL 2021 – FEB 2024',
    role: 'Senior Software Developer',
    company: 'Agile Infoways',
    detail:
        'Delivered Flutter and iOS apps, worked with clients, mentored junior developers, and shipped apps to the stores.',
  ),
  (
    dates: 'DEC 2018 – JUN 2021',
    role: 'Software Developer',
    company: 'byPeople Technologies',
    detail:
        'Built and shipped Flutter and iOS apps, taking features from implementation through release.',
  ),
];
