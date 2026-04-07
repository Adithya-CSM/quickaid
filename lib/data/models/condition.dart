class EmergencyCondition {
  final String id;
  final String name;
  final String category;
  final String severity;
  final String icon;
  final List<String> steps;
  final String? warning;
  final List<String> keywords;

  const EmergencyCondition({
    required this.id,
    required this.name,
    required this.category,
    required this.severity,
    required this.icon,
    required this.steps,
    this.warning,
    required this.keywords,
  });

  factory EmergencyCondition.fromJson(Map<String, dynamic> json) {
    return EmergencyCondition(
      id: json['id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      severity: json['severity'] as String,
      icon: json['icon'] as String,
      steps: List<String>.from(json['steps'] as List),
      warning: json['warning'] as String?,
      keywords: List<String>.from(json['keywords'] as List),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'severity': severity,
      'icon': icon,
      'steps': steps,
      'warning': warning,
      'keywords': keywords,
    };
  }
}
