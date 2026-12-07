class AccessMatrixService {
  static final Map<String, Map<String, String>> serviceMetadata = {
    "فرد حقیقی": {"desc": "فرد حقیقی", "link": ""},
    "فرد حقوقی": {"desc": "فرد حقوقی", "link": ""},
    "مالک باغ": {"desc": "مالک باغ", "link": ""},
    "مشارکت‌کننده": {"desc": "مشارکت‌کننده", "link": ""},
    "دونیت مالی": {"desc": "دونیت مالی", "link": ""},
    "سرمایه‌گذار RBF": {"desc": "سرمایه‌گذار RBF", "link": ""},
    "برندهای طرف قرارداد": {"desc": "برندهای طرف قرارداد", "link": ""},
    "تبلیغات": {"desc": "تبلیغات", "link": ""},
    "خدمات نکس‌کلود": {"desc": "خدمات نکس‌کلود", "link": ""},
    "پردازش زیرساخت": {"desc": "پردازش زیرساخت", "link": ""},
    "کاربر توزیع دیتائیست": {"desc": "کاربر توزیع دیتائیست", "link": ""},
    "ویراستار داده‌سالار": {"desc": "ویراستار داده‌سالار", "link": ""},
    "کارمند و پشتیبان": {
      "desc": "کارمند و پشتیبان",
      "link": "https://peyk.dataist.ir>`_",
    },
  };

  static Map<String, String>? getServiceDetails(String serviceName) {
    return serviceMetadata[serviceName];
  }

  static List<String> getAvailableServices({
    required String userType,
    required List<String> roles,
    required String tier,
  }) {
    List<String> services = [];

    if (userType == 'legal') {
      if (tier == 'free') {
        services.addAll([
          "فرد حقیقی",
          "فرد حقوقی",
          "مالک باغ",
          "مشارکت‌کننده",
          "دونیت مالی",
          "سرمایه‌گذار RBF",
          "برندهای طرف قرارداد",
          "تبلیغات",
          "خدمات نکس‌کلود",
          "پردازش زیرساخت",
        ]);
      } else if (tier == 'bronze') {
        services.addAll([
          "کاربر توزیع دیتائیست",
          "ویراستار داده‌سالار",
          "کارمند و پشتیبان",
        ]);
      } else if (tier == 'gold') {
        services.addAll([]);
      } else if (tier == 'silver') {
        services.addAll([]);
      }
    } else if (userType == 'individual') {
      if (tier == 'free') {
        services.addAll([
          "فرد حقیقی",
          "فرد حقوقی",
          "مالک باغ",
          "مشارکت‌کننده",
          "دونیت مالی",
          "سرمایه‌گذار RBF",
          "برندهای طرف قرارداد",
          "تبلیغات",
          "خدمات نکس‌کلود",
          "پردازش زیرساخت",
        ]);
      } else if (tier == 'bronze') {
        services.addAll([
          "کاربر توزیع دیتائیست",
          "ویراستار داده‌سالار",
          "کارمند و پشتیبان",
        ]);
      } else if (tier == 'gold') {
        services.addAll([]);
      } else if (tier == 'silver') {
        services.addAll([]);
      }
    }

    if (roles.contains('malek')) {
      if (tier == 'free') {
        services.addAll([
          "فرد حقیقی",
          "فرد حقوقی",
          "مالک باغ",
          "مشارکت‌کننده",
          "دونیت مالی",
          "سرمایه‌گذار RBF",
          "برندهای طرف قرارداد",
          "تبلیغات",
          "خدمات نکس‌کلود",
          "پردازش زیرساخت",
        ]);
      } else if (tier == 'gold' || tier == 'silver') {
        services.addAll([]);
      }
    }

    if (roles.contains('participant') || roles.contains('donation')) {
      services.add("حضور و فعالیت در اکوسیستم به عنوان شریک و همکار");
    }

    if (roles.contains('investor')) {
      services.add("تأمین مالی مبتنی بر درآمد (RBF)");
    }

    if (roles.contains('brand')) {
      services.add("همکاری تجاری و پروموت برند");
    }

    if (roles.contains('advertising')) {
      services.add("کمپین‌های بنری و پروموت هدفمند");
    }

    if (roles.contains('nextcloud')) {
      services.addAll([]);
    }

    if (roles.contains('dass')) {
      services.addAll([]);
    }

    if (roles.contains('dataist')) {
      if (tier == 'free') {
        services.addAll([]);
      } else {
        services.addAll([]);
      }
    }

    if (roles.contains('databoss')) {
      services.add("ثبت و مدیریت داده‌ها در داده‌سالار (DataBoss)");
    }

    if (roles.contains('staff')) {
      services.addAll([]);
    }

    return services.toSet().toList();
  }

  static List<Map<String, dynamic>> getAllServicesWithStatus({
    required String userType,
    required List<String> roles,
    required String currentTier,
  }) {
    const List<String> allPossibleTiers = ['free', 'bronze', 'silver', 'gold'];
    List<Map<String, dynamic>> allServicesWithStatus = [];

    for (var t in allPossibleTiers) {
      List<String> tierServices = getAvailableServices(
        userType: userType,
        roles: roles,
        tier: t,
      );

      bool isAllowed = _isTierAllowed(currentTier, t);

      for (var service in tierServices) {
        if (!allServicesWithStatus.any((item) => item['service'] == service)) {
          allServicesWithStatus.add({
            'tier': t,
            'service': service,
            'isAllowed': isAllowed,
          });
        }
      }
    }

    return allServicesWithStatus;
  }

  static bool _isTierAllowed(String currentTier, String serviceTier) {
    const tierHierarchy = {'free': 0, 'bronze': 1, 'silver': 2, 'gold': 3};
    int currentVal = tierHierarchy[currentTier] ?? 0;
    int serviceVal = tierHierarchy[serviceTier] ?? 0;
    return currentVal >= serviceVal;
  }
}
