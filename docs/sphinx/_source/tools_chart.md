
```mermaid
%%{init: {
  "theme": "base",
  "flowchart": {
    "curve": "stepAfter",
    "padding": 12,
    "nodeSpacing": 24,
    "rankSpacing": 40,
    "htmlLabels": true
  },
  "themeVariables": {
    "fontFamily": "'Vazirmatn', 'Tahoma', 'Noto Sans Arabic', sans-serif",
    "fontSize": "13px",
    "primaryColor": "#1e293b",
    "primaryTextColor": "#f8fafc",
    "primaryBorderColor": "#475569",
    "lineColor": "#64748b",
    "clusterBkg": "#111827",
    "clusterBorder": "#374151",
    "edgeLabelBackground": "#111827"
  }
}}%%
flowchart TB
    subgraph CATS["<span dir='rtl'><b>۱. دسته‌بندی‌های اکوسیستم دیتائیست</b></span>"]
        direction LR
        C_HW_CORE["<div dir='rtl'><b>زیرساخت و هسته</b><br/>• Auzar: ADM, DPOS, Tikan, MetaSavalan, Parivin<br/>• DataistBox<br/>• Foundation: Dataiso, Dormuz, Bon, Dotfiles, System Wide Config, Automation Scripts, Theme Manifests, Custom Packages, Workflow Hooks, System State Backup, Technical Specs, Hardware Abstraction, Secrets Management, Diagnostic Logs, Dependency Manifests, Recovery Protocols, Legacy Config Logs<br/>• Config: Vimist, Neofetch, GitHub, Dataflow<br/>• Scripts: Zir • Localization: Setahban</div>"]:::infra
        C_SSOT["<div dir='rtl'><b>منبع حقیقت (SSOT) و اپ‌ها</b><br/>• SSOT: Asha, Karan, Dat, DataBoss, Datistan, Datapackverse, DPIC, Negargar, Vazh, InviteHub, HyperAryaLand, Argenix, Persiatoon<br/>• City: my_estahban_city, estahban_city<br/>• OS &amp; Portal: Damavand, Sahand, Sima (Sphinext, Bluetoothctl, Ganjor)<br/>• Games: jadijadi, Setaverse, Chatrang</div>"]:::ssot
        C_SERV_TOOLS["<div dir='rtl'><b>سرویس‌ها، Datavore و ابزارهای هسته</b><br/>• Services: Instagram, Github, Donate, Sphinx, Excalidraw, Discourse, Gitea, Authentication, Jitsi, NextCloud, UptimeKoma, status_dataist_ir, Wiki.jS, WordPress, Zola, www_dataist_ir<br/>• Datavore: Khazaneh, Toosheh, Residname, Dizhan, Rokhdad, Rahnam, Rayaname, Vangah, Ketabek, Peris, Clicord, Karnama, Radin<br/>• Core Tools: IDNA, Evis, HaftKhan, Peyk, Parsva, Datasync, Daftarche, Rouz, Negar, ParsGeo, VimanD, Daricaria, DrStrategies, Avand, Bahoma, Bludreams, Caspian, DanceSync, DataismArt, DataistOS, DataPack, Dating4X, Deg, Dexa, Dopy, Estelamat, FigScan, GeoMelody, Ghazalique, GhostPort, Gitchat, Zhoubin, Tarem, Sudar, Sokhan, Simand, Saman, Iranotherium, Neya, Raymand, Sanjar, Kavosh, Metra, Surena, Varg, IranAccess, Pirouz, Mitra, Infovore, UpUpa, HuMaNager, RapCode, Sevenfy, RadarPet, RadGaller, LuGard, NetEcho, Veys, Rastin, IranShahr</div>"]:::data
    end

    subgraph CORE_ARCH["<span dir='rtl'><b>۲. معماری تعاملات و هسته‌های اصلی</b></span>"]
        direction TB
        A_HW["<div dir='rtl'><b>DataistBox &amp; Auzar</b><br/>ADM • DPOS • Tikan • MetaSavalan • Parivin</div>"]:::infra
        A_ISO["<div dir='rtl'><b>Dataiso</b><br/>Infrastructure Factory &amp; Build</div>"]:::infra
        A_SSOT["<div dir='rtl'><b>SSOT</b><br/>Karan • DataBoss • Vazh • HyperAryaLand</div>"]:::ssot
        A_SUB1["<div dir='rtl'><b>SSOT Sub-layer: Core Engines &amp; Design</b><br/>Asha (Design System) • Negargar (UI &amp; 3D Engine)</div>"]:::ssot
        A_SUB2["<div dir='rtl'><b>SSOT Sub-layer: Apps &amp; Services</b><br/>Datistan (Constitution • InviteHub (Customer Hub • Persiatoon (Animation) • DPIC (Certification</div>"]:::client
        A_IDNA["<div dir='rtl'><b>IDNA</b><br/>Identity &amp; Access Management</div>"]:::infra
        A_UPUPA["<div dir='rtl'><b>UpUpa</b><br/>Backend-as-a-Service Core</div>"]:::core
        A_BON["<div dir='rtl'><b>Bon</b><br/>Event Bus &amp; Communication</div>"]:::core
        A_DATAVORE["<div dir='rtl'><b>Datavore</b><br/>ERP: Khazaneh, Toosheh, Residname<br/>Archives: Dizhan, Rokhdad, Rahnam, Rayaname, Vangah, Ketabek, Peris, Clicord<br/>Personal: Karnama, Radin</div>"]:::data
        A_TOOLS["<div dir='rtl'><b>Dataist Management &amp; Core Tools</b><br/>IranShahr, Evis, HaftKhan, Peyk, Parsva, Datasync, Daftarche, Rouz, Negar, ParsGeo, VimanD, Daricaria, DrStrategies, Avand, Bahoma, Bludreams, Caspian, DanceSync, DataismArt, DataistOS, DataPack, Dating4X, Deg, Dexa, Dopy, Estelamat, FigScan, GeoMelody, Ghazalique, GhostPort, Gitchat, Zhoubin, Tarem, Sudar, Sokhan, Simand, Saman, Iranotherium, Neya, Raymand, Sanjar, Kavosh, Metra, Surena, Varg, IranAccess, Pirouz, Mitra, Infovore, UpUpa, HuMaNager, RapCode, Sevenfy, RadarPet, RadGaller, LuGard, NetEcho, Veys, Rastin</div>"]:::client

        A_HW --> A_ISO -->|"Infrastructure Provisioning"| A_SSOT --> A_SUB1 --> A_SUB2 --> A_IDNA -->|"Auth Tokens &amp; Security Context"| A_UPUPA -->|"Event Publishing &amp; Sync"| A_BON -->|"Data Streaming &amp; Ingestion"| A_DATAVORE -->|"Management &amp; Core Operations"| A_TOOLS
    end

    subgraph SYNC_FLOW["<span dir='rtl'><b>۳. جریان فنی همگام‌سازی و ثبت فایل (Upupa ↔ HuMaNager)</b></span>"]
        direction TB
        F_UP1["<div dir='rtl'><b>Upupa Backend (Go - پورت 8090) - گام ۱</b><br/>دریافت از کلاینت با POST /api/v1/files/sync<br/>ذخیره موقت (tmp_...) در storage/uploads و اعمال CollectionProfile</div>"]:::core
        F_HM["<div dir='rtl'><b>HuMaNager Daemon (Go - پورت 8081)</b><br/>دریافت با POST [http://127.0.0.1:8081/api/upload](http://127.0.0.1:8081/api/upload)<br/>مسیریابی هوشمند (RouteCollectionRecord / RouteFile)<br/>ذخیره در ~/5ec0ndbr41n/biological_system/.../&lt;A-Z&gt;/&lt;slug&gt;__&lt;id&gt;/... (avatar.jpg)</div>"]:::core
        F_UP2["<div dir='rtl'><b>Upupa Backend (پورت 8090) - گام ۲</b><br/>دریافت relative_path در پاسخ JSON و ثبت در فیلد مقصد رکورد (مثل avatarpath)<br/>حذف قطعی فایل موقت اضافه (defer os.Remove)</div>"]:::core
        F_CLI["<div dir='rtl'><b>کلاینت (via upupa_dart)</b><br/>دریافت relative_path (پاسخ 200 OK / واکشی‌های بعدی رکورد) و بارگذاری فایل</div>"]:::client

        F_UP1 -->|"انتخاب فایل + متادیتای رکورد"| F_HM -->|"بازگرداندن relative_path"| F_UP2 --> F_CLI
    end

    subgraph EVENT_FLOW["<span dir='rtl'><b>۴. جریان ایونت‌محور و نگاشت آناتومیک (Daftarche → UpUpa → Bon → HuMaNager)</b></span>"]
        direction TB
        E1["<div dir='rtl'><b>۱. ثبت داده در رابط کاربری</b><br/>کاربر با «دفترچه» (Daftarche) مشخصات مخاطب + عکس پروفایل را ثبت می‌کند</div>"]:::client
        E2["<div dir='rtl'><b>۲. دریافت و پردازش اولیه در هدهد (UpUpa)</b><br/>ذخیره داده‌های متنی/ساختاریافته (نام، شماره، ایمیل) در پایگاه داده و دریافت فایل باینری عکس به عنوان پیوست</div>"]:::core
        E3["<div dir='rtl'><b>۳. انتشار ایونت از طریق بُن (Bon - Bus of Nodes)</b><br/>هدهد به عنوان فرستنده (Sender)، رویداد را روی ایونت‌باس منتشر می‌کند: Event Payload (نوع، نسخه، زمان‌سنج و متادیتا) و انتقال امن پیام با بافر محلی و تلاش مجدد هوشمند</div>"]:::core
        E4["<div dir='rtl'><b>۴. دریافت و استخراج رویداد در HuMaNager</b><br/>دریافت پیام منتشرشده از طریق پروتکل ارتباطی بُن و خواندن متادیتا، MIME Type و برچسب ابزار مبدا (Daftarche)</div>"]:::core
        E5["<div dir='rtl'><b>۵. موتور نگاشت آناتومیک در HuMaNager (Content-Based Routing)</b><br/>بررسی نوع فایل (تشخیص پسوند تصویر) و بررسی مبدا و متادیتا (شناخت ابزار دفترچه و اطلاعات کوتاه‌مدت/فردی)</div>"]:::core
        E6["<div dir='rtl'><b>۶. تعیین مسیر در کالبد ارگانیک HuMaNager</b><br/>انتخاب شاخهٔ مرتبط در secondbrain.loc/biological_system/ (جزئیات کامل درخت در بلوک زیر)</div>"]:::core
        E7["<div dir='rtl'><b>۷. لینک‌دهی دوجانبه (Database-to-File Link)</b><br/>ذخیره فایل فیزیکی عکس در پوشهٔ اختصاصی HuMaNager و بازگرداندن مسیر دسترسی (Avatar URL/Path) به هدهد جهت به‌روزرسانی رک</div>"]:::core

        E1 --> E2 --> E3 --> E4 --> E5 --> E6 --> E7
    end

    C_HW_CORE -.->|"زیرساخت و باس"| A_HW
    C_SSOT -.->|"قوانین و زبان طراحی"| A_SSOT
    C_SERV_TOOLS -.->|"ابزارها و آرشیوها"| A_TOOLS
    A_UPUPA ==>|"همگام‌سازی فایل"| F_UP1
    A_TOOLS ==>|"ثبت از دفترچه"| E1
    A_BON ==>|"باس رویداد"| E3
    A_DATAVORE -.->|"آرشیو و تحلیل"| E7

    classDef infra fill:#1e3a8a,stroke:#60a5fa,stroke-width:1.2px,color:#eff6ff;
    classDef ssot fill:#3730a3,stroke:#a5b4fc,stroke-width:1.2px,color:#eef2ff;
    classDef client fill:#065f46,stroke:#34d399,stroke-width:1.2px,color:#ecfdf5;
    classDef core fill:#78350f,stroke:#fbbf24,stroke-width:1.2px,color:#fffbeb;
    classDef data fill:#581c87,stroke:#d8b4fe,stroke-width:1.2px,color:#faf5ff;
```

```text
secondbrain.loc/biological_system/
├── digestive_system/
│   ├── Anus
│   ├── Liver
│   ├── mouth
│   │   └── teeth
│   └── purchases
├── genital_system/
└── nervous_system/
    ├── Emotions
    ├── Mental disorders
    ├── Personality traits
    ├── Neurophysiology
    ├── central_nervous_system/
    │   └── brain/
    │       └── mind/
    │           ├── emotion/
    │           │   └── emotion_classification
    │           ├── memory/
    │           │   ├── fine_art/
    │           │   │   ├── Architecture
    │           │   │   ├── Dance
    │           │   │   ├── Drawing Art
    │           │   │   ├── Literature
    │           │   │   ├── Performing Art
    │           │   │   └── Visual Art
    │           │   ├── sports/
    │           │   │   ├── individual_sports
    │           │   │   ├── Mountaineering
    │           │   │   └── Team Sport
    │           │   ├── SQ3R/
    │           │   │   ├── 1001 Abbr
    │           │   │   ├── 1001 April Fools Day
    │           │   │   ├── 1001 Articles
    │           │   │   ├── 1001 ASMR
    │           │   │   ├── 1001 Awards
    │           │   │   ├── 1001 Blogeer
    │           │   │   ├── 1001 Book
    │           │   │   ├── 1001 Brand
    │           │   │   ├── 1001 Bugs
    │           │   │   ├── 1001 Cancel Culture File
    │           │   │   ├── 1001 Cancel Culture People
    │           │   │   ├── 1001 Cats
    │           │   │   ├── 1001 Characters
    │           │   │   ├── 1001 Comics
    │           │   │   ├── 1001 Computer Scientist
    │           │   │   ├── 1001 Democide
    │           │   │   ├── 1001 Digital Artist
    │           │   │   ├── 1001 Director
    │           │   │   ├── 1001 Email
    │           │   │   ├── 1001 Genres of social media
    │   │   │   ├── 1001 Hacker Group
    │   │   │   ├── 1001 Hack Report
    │   │   │   ├── 1001 Handwritten
    │   │   │   ├── 1001 HashTag
    │   │   │   ├── 1001 History
    │   │   │   ├── 1001 HTML
    │   │   │   ├── 1001 Jokes
    │   │   │   ├── 1001 Light Novel
    │   │   │   ├── 1001 Lists of deities
    │   │   │   ├── 1001 Magazine
    │   │   │   ├── 1001 Malware
    │   │   │   ├── 1001 Manga
    │   │   │   ├── 1001 Manhwa
    │   │   │   ├── 1001 Medals
    │   │   │   ├── 1001 Model
    │   │   │   ├── 1001 News
    │   │   │   ├── 1001 Observances
    │   │   │   ├── 1001 Opinion poll
    │   │   │   ├── 1001 People_Person
    │   │   │   ├── 1001 People_Public
    │   │   │   ├── 1001 Post
    │   │   │   ├── 1001 Publishing
    │   │   │   ├── 1001 Science
    │   │   │   ├── 1001 Screenplay
    │   │   │   ├── 1001 Tweet
    │   │   │   ├── 1001 Unusual deaths
    │   │   │   ├── 1001 Viral
    │   │   │   ├── 1001 Voice Actor
    │   │   │   └── 1001_repository.loc
    │   │   ├── timeline
    │   │   ├── socialRESP
    │   │   ├── places
    │   │   ├── my_self
    │   │   ├── backup
    │   │   └── socialization/
    │   │       ├── 1001 Characters
    │   │       ├── 1001 Director
    │   │       ├── 1001 Voice Actor
    │   │       ├── 1001 Cancel Culture File
    │   │       ├── 1001 Computer Scientist
    │   │       ├── 1001 Model
    │   │       ├── 1001 Cancel Culture People
    │   │       ├── 1001 Democide
    │   │       ├── 1001 People_Person
    │   │       ├── 1001 Cats
    │   │       ├── 1001 Digital Artist
    │   │       └── 1001 People_Public
    │   ├── personal_life/
    │   │   ├── places/
    │   │   │   ├── 1001 BookStore
    │   │   │   ├── 1001 Caves
    │   │   │   ├── 1001 Coffeeshop
    │   │   │   ├── 1001 Country
    │   │   │   ├── 1001 Cycling Tips
    │   │   │   ├── 1001 Galleries
    │   │   │   ├── 1001 Historic
    │   │   │   ├── 1001 Lake
    │   │   │   ├── 1001 Natural Wonders
    │   │   │   ├── 1001 Nature Tour
    │   │   │   ├── 1001 Restaurants
    │   │   │   ├── 1001 Road
    │   │   │   ├── 1001 Streets in
    │   │   │   ├── 1001 Tree
    │   │   │   ├── 1001 Unforgettable
    │   │   │   └── 1001 Waterfalls
    │   │   └── fine_art/
    │   └── learning/
    │       ├── soft_skills/
    │       │   ├── 1001_Critical_Thinking
    │       │   ├── 1001_Paradoxes
    │       │   ├── 1001_Strategy
    │       │   ├── 1001_Tactic
    │       │   ├── Logic puzzles
    │       │   ├── Paper&Pencil Games
    │       │   └── Video Games
    │       └── hard_skills/
    │           ├── Chef
    │           ├── Gardening
    │           ├── ICT
    │           ├── Influencer
    │           ├── Laborer
    │           ├── Language
    │           ├── Magic
    │           ├── Makeup
    │           ├── Musician
    │           ├── Sales
    │           └── Teacher
    ├── Peripheral nervous system/
    └── sensory_system/
        ├── Auditory system
        ├── Olfactory system
        └── visual
```

------------------------------------
------------------------------------
------------------------------------

```markdown
┌─────────────────────────────────────────────────────────────────────────┐
│                      Dataist Ecosystem Categories                       │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────┐ ┌─────────────────────────────┐
│ Auzar (Hardware & Infrastructure)       │ │ City (Citizen Services)     │
├─────────────────────────────────────────┤ ├─────────────────────────────┤
│ • ADM        • DPOS        • Tikan      │ │ • my_estahban_city          │
│ • MetaSavalan • Parivin                 │ │ • estahban_city             │
└─────────────────────────────────────────┘ └─────────────────────────────┘

┌─────────────────────────────────────────┐ ┌─────────────────────────────┐
│ Config (Central Management)             │ │ Damavand (Mobile OS)        │
├─────────────────────────────────────────┤ ├─────────────────────────────┤
│ • Vimist     • Neofetch                 │ │ • Damavand                  │
│ • GitHub     • Dataflow                 │ └─────────────────────────────┘
└─────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│ Foundation (Core Architecture)                                          │
├─────────────────────────────────────────────────────────────────────────┤
│ • Dataiso      • Dormuz        • Bon           • Dotfiles               │
│ • System Wide Config           • Automation Scripts                     │
│ • Theme Manifests              • Custom Packages                        │
│ • Workflow Hooks               • System State Backup                    │
│ • Technical Specs              • Hardware Abstraction                   │
│ • Secrets Management           • Diagnostic Logs                        │
│ • Dependency Manifests         • Recovery Protocols                     │
│ • Legacy Config Logs                                                    │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│ SSOT (Single Source of Truth)                                           │
├─────────────────────────────────────────────────────────────────────────┤
│ • Asha         • Karan         • Dat           • DataBoss               │
│ • Datistan     • Datapackverse • DPIC          • Negargar               │
│ • Vazh         • InviteHub     • HyperAryaLand • Argenix                │
│ • Persiatoon                                                            │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────┐ ┌─────────────────────────────┐
│ Sima (Visual & Interface Portal)        │ │ Games (Data-Driven Inter.)  │
├─────────────────────────────────────────┤ ├─────────────────────────────┤
│ • Sphinext                              │ │ • jadijadi                  │
│ • Bluetoothctl                          │ │ • Setaverse                 │
│ • Ganjor                                │ │ • Chatrang                  │
└─────────────────────────────────────────┘ └─────────────────────────────┘

┌─────────────────────────────────────────┐ ┌─────────────────────────────┐
│ Sahand (Smart Home OS)                  │ │ Scripts (System Maint.)     │
├─────────────────────────────────────────┤ ├─────────────────────────────┤
│ • Sahand                                │ │ • Zir                       │
└─────────────────────────────────────────┘ └─────────────────────────────┘

┌─────────────────────────────────────────┐ ┌─────────────────────────────┐
│ Localization (Localization Tools)       │ │ DataistBox (Hardware Proc.) │
├─────────────────────────────────────────┤ ├─────────────────────────────┤
│ • Setahban                              │ │ • DataistBox                │
└─────────────────────────────────────────┘ └─────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│ Services (Ecosystem Portals)                                            │
├─────────────────────────────────────────────────────────────────────────┤
│ • Instagram    • Github        • Donate        • Sphinx                 │
│ • Excalidraw   • Discourse     • Gitea         • Authentication         │
│ • Jitsi        • NextCloud     • UptimeKoma    • status_dataist_ir      │
│ • Wiki.jS      • WordPress     • Zola          • www_dataist_ir         │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│ Datavore (Data & ERP Management)                                        │
├─────────────────────────────────────────────────────────────────────────┤
│ • Khazaneh     • Toosheh       • Residname     • Dizhan                 │
│ • Rokhdad      • Rahnam        • Rayaname      • Vangah                 │
│ • Ketabek      • Peris         • Clicord       • Karnama                │
│ • Radin                                                                 │
└─────────────────────────────────────────────────────────────────────────┘

┌─────────────────────────────────────────────────────────────────────────┐
│                    Dataist Management & Core Tools                      │
│                                                                         │
│  • IDNA         • Evis         • HaftKhan     • Peyk        • Parsva    │
│  • Datasync     • Daftarche    • Rouz         • Negar       • ParsGeo   │
│  • VimanD       • Daricaria    • DrStrategies • Avand       • Bahoma    │
│  • Bludreams    • Caspian      • DanceSync    • DataismArt  • DataistOS │
│  • DataPack     • Dating4X     • Deg          • Dexa        • Dopy      │
│  • Estelamat    • FigScan      • GeoMelody    • Ghazalique  • GhostPort │
│  • Gitchat      • Zhoubin      • Tarem        • Sudar       • Sokhan    │
│  • Simand       • Saman        • Iranotherium • Neya        • Raymand   │
│  • Sanjar       • Kavosh       • Metra        • Surena      • Varg      │
│  • IranAccess   • Pirouz       • Mitra        • Infovore    • UpUpa     │
│  • HuMaNager    • RapCode      • Sevenfy      • RadarPet    • RadGaller │
│  • LuGard       • NetEcho      • Veys         • Rastin      • IranShahr │
└─────────────────────────────────────────────────────────────────────────┘

---------------------------------------------------------------------------

┌─────────────────────────────────────────────────────────────────────────┐
│                          Core Interconnections                          │
└─────────────────────────────────────────────────────────────────────────┘
                                     │
                                     │ (Hardware & Physical Infrastructure)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                    DataistBox (Hardware Processing)                     │
├─────────────────────────────────────────────────────────────────────────┤
│ • DataistBox                                                            │
│ • Auzar (Hardware & Infrastructure):                                    │
│   • ADM   • DPOS  • Tikan  • MetaSavalan  • Parivin                     │
└────────────────────────────────────┬────────────────────────────────────┘
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                                Dataiso                                  │
│                   (Infrastructure Factory & Build)                      │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     │ (Infrastructure Provisioning)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                      Single Source of Truth (SSOT)                      │
│                                                                         │
│  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐  ┌──────────────┐ │
│  │    Karan     │  │   DataBoss   │  │     Vazh     │  │HyperAryaLand │ │
│  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘  └──────┬───────┘ │
└─────────┼─────────────────┼─────────────────┼─────────────────┼─────────┘
          │                 │                 │                 │
          └─────────────────┴────────┬────────┴─────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│             Core Engines & Design Language (SSOT Sub-layer)             │
│                                                                         │
│       ┌──────────────────────┐   ┌──────────────────────┐               │
│       │        Asha          │   │       Negargar       │               │
│       │   (Design System)    │   │   (UI & 3D Engine)   │               │
│       └──────────┬───────────┘   └──────────┬───────────┘               │
└──────────────────┼──────────────────────────┼───────────────────────────┘
                   │                          │
                   └──────────────────────────┘
                                 │
                                 ▼
┌─────────────────────────────────────────────────────────────────────────┐
│            Applications & Ecosystem Services (SSOT Sub-layer)           │
│                                                                         │
│┌──────────────┐   ┌──────────────┐   ┌──────────────┐   ┌──────────────┐│
││   Datistan   │   │  InviteHub   │   │  Persiatoon  │   │     DPIC     ││
││ (Constitution│   │ (Customer Hub│   │ (Animation)  │   │(Certification││
│└──────────────┘   └──────────────┘   └──────────────┘   └──────────────┘│
└─────────────────────────────────────────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                                 IDNA                                    │
│                 (Identity & Access Management)                          │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     │ (Auth Tokens & Security Context)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                                UpUpa                                    │
│                     (Backend-as-a-Service Core)                         │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     │ (Event Publishing & Sync)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                                 Bon                                     │
│                     (Event Bus & Communication)                         │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     │ (Data Streaming & Ingestion)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                     Datavore (Data Aggregation & ERP)                   │
│                                                                         │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │ ERP & Financials                                                  │  │
│  │  • Khazaneh         • Toosheh         • Residname                 │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │ Content & System Archives                                         │  │
│  │  • Dizhan     • Rokhdad   • Rahnam    • Rayaname   • Vangah       │  │
│  │  • Ketabek    • Peris     • Clicord                               │  │
│  └───────────────────────────────────────────────────────────────────┘  │
│  ┌───────────────────────────────────────────────────────────────────┐  │
│  │ Personal & Achievements                                           │  │
│  │  • Karnama          • Radin                                       │  │
│  └───────────────────────────────────────────────────────────────────┘  │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     │ (Management & Core Operations)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                    Dataist Management & Core Tools                      │
│                                                                         │
│  • IranShahr    • Evis         • HaftKhan     • Peyk        • Parsva    │
│  • Datasync     • Daftarche    • Rouz         • Negar       • ParsGeo   │
│  • VimanD       • Daricaria    • DrStrategies • Avand       • Bahoma    │
│  • Bludreams    • Caspian      • DanceSync    • DataismArt  • DataistOS │
│  • DataPack     • Dating4X     • Deg          • Dexa        • Dopy      │
│  • Estelamat    • FigScan      • GeoMelody    • Ghazalique  • GhostPort │
│  • Gitchat      • Zhoubin      • Tarem        • Sudar       • Sokhan    │
│  • Simand       • Saman        • Iranotherium • Neya        • Raymand   │
│  • Sanjar       • Kavosh       • Metra        • Surena      • Varg      │
│  • IranAccess   • Pirouz       • Mitra        • Infovore    • UpUpa     │
│  • HuMaNager    • RapCode      • Sevenfy      • RadarPet    • RadGaller │
│  • LuGard       • NetEcho      • Veys         • Rastin                  │
└────────────────────────────────────┬────────────────────────────────────┘
```

---------------------------------------------------------------------------

```markdown
┌─────────────────────────────────────────────────────────────────────────┐
│              خلاصه فنی جریان و ثبت اطلاعات در توزیع دیتائیست              │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
      ▼ (انتخاب فایل + متادیتای رکورد)
┌─────────────────────────────────────────────────────────────────────────┐
│   کلاینت ──(POST /api/v1/files/sync)──▶ Upupa Backend (Go - پورت 8090)   │
├─────────────────────────────────────────────────────────────────────────┤
│ • ۱. ذخیره موقت (tmp_...) در storage/uploads                            │
│ • و اعمال پروفایل کالکشن (CollectionProfile)                            │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                        ارسال به HuMaNager Daemon                        │
├─────────────────────────────────────────────────────────────────────────┤
│ • (POST http://127.0.0.1:8081/api/upload)                               │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                 HuMaNager Daemon (Go - پورت 8081)                       │
├─────────────────────────────────────────────────────────────────────────┤
│ • مسیریابی هوشمند (RouteCollectionRecord / RouteFile)                   │
│ • ذخیره در ~/5ec0ndbr41n/biological_system/.../<A-Z>/<slug>__<id>/...   │
│   (avatar.jpg)                                                          │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │ 
│ (۲. بازگرداندن relative_path در پاسخ JSON)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│                     Upupa Backend (پورت 8090)                           │
├─────────────────────────────────────────────────────────────────────────┤
│ • ثبت relative_path در فیلد مقصد رکورد (مثل avatarpath)                 │
│ • حذف قطعی فایل موقت اضافه (defer os.Remove)                            │
└────────────────────────────────────┬────────────────────────────────────┘
                                     │
 │ (پاسخ 200 OK / واکشی‌های بعدی رکورد)
                                     ▼
┌─────────────────────────────────────────────────────────────────────────┐
│ کلاینت (via upupa_dart) ◀──────── دریافت relative_path و بارگذاری فایل   │
└─────────────────────────────────────────────────────────────────────────┘
```

---------------------------------------------------------------------------

```markdown
┌─────────────────────────────────────────────────────────────────────────────┐
│                  جریان و ثبت اطلاعات در توزیع دیتائیست                       │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 1. ثبت داده در رابط کاربری                                                  │
│    کاربر با «دفترچه» (Daftarche) مشخصات مخاطب + عکس پروفایل را ثبت می‌کند    │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 2. دریافت و پردازش اولیه در هدهد (UpUpa)                                    │
│    • ذخیره داده‌های متنی/ساختاریافته (نام، شماره، ایمیل) در پایگاه داده      │
│    • دریافت فایل باینری عکس به عنوان پیوست                                  │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 3. انتشار ایونت از طریق بُن (Bon - Bus of Nodes)                             │
│    هدهد به عنوان فرستنده (Sender)، رویداد را روی ایونت‌باس منتشر می‌کند:      │
│    • ساختار رویداد (Event Payload: نوع، نسخه، زمان‌سنج و متادیتا)            │
│    • انتقال امن پیام (با پشتیبانی از بافر محلی و تلاش مجدد هوشمند)           │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 4. دریافت و استخراج رویداد در HuMaNager                                     │
│    • دریافت پیام منتشرشده از طریق پروتکل ارتباطی بُن                         │
│    • خواندن متادیتا، نوع محتوا (MIME Type) و برچسب ابزار مبدا (Daftarche)   │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 5. موتور نگاشت آناتومیک در HuMaNager (Content-Based Routing)                │
│    • بررسی نوع فایل (تشخیص پسوند تصویر)                                     │
│    • بررسی مبدا و متادیتا (شناخت ابزار دفترچه و اطلاعات کوتاه‌مدت/فردی)       │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 6. تعیین مسیر در کالبد ارگانیک HuMaNager                                    │
│    انتخاب شاخهٔ مرتبط در کالبد ارگانیک HuMaNager:                            │
│                                                                             │
│    secondbrain.loc/biological_system/                                       │
│    ├── digestive_system/                                                    │
│    │   ├── Anus                                                             │
│    │   ├── Liver                                                            │
│    │   ├── mouth                                                            │
│    │   │   └── teeth                                                        │
│    │   └── purchases                                                        │
│    ├── genital_system/                                                      │
│    └── nervous_system/                                                      │
│        ├── Emotions                                                         │
│        ├── Mental disorders                                                 │
│        ├── Personality traits                                               │
│        ├── Neurophysiology                                                  │
│        ├── central_nervous_system/                                          │
│        │   └── brain/                                                       │
│        │       └── mind/                                                    │
│        │           ├── emotion/                                             │
│        │           │   └── emotion_classification                           │
│        │           ├── memory/                                              │
│        │           │   ├── fine_art/                                        │
│        │           │   │   ├── Architecture                                 │
│        │           │   │   ├── Dance                                        │
│        │           │   │   ├── Drawing Art                                  │
│        │           │   │   ├── Literature                                   │
│        │           │   │   ├── Performing Art                               │
│        │           │   │   └── Visual Art                                   │
│        │           │   ├── sports/                                          │
│        │           │   │   ├── individual_sports                            │
│        │           │   │   ├── Mountaineering                               │
│        │           │   │   └── Team Sport                                   │
│        │           │   ├── SQ3R/                                            │
│        │           │   │   ├── 1001 Abbr                                    │
│        │           │   │   ├── 1001 April Fools Day                         │
│        │           │   │   ├── 1001 Articles                                │
│        │           │   │   ├── 1001 ASMR                                    │
│        │           │   │   ├── 1001 Awards                                  │
│        │           │   │   ├── 1001 Blogeer                                 │
│        │           │   │   ├── 1001 Book                                    │
│        │           │   │   ├── 1001 Brand                                   │
│        │           │   │   ├── 1001 Bugs                                    │
│        │           │   │   ├── 1001 Cancel Culture File                     │
│        │           │   │   ├── 1001 Cancel Culture People                   │
│        │           │   │   ├── 1001 Cats                                    │
│        │           │   │   ├── 1001 Characters                              │
│        │           │   │   ├── 1001 Comics                                  │
│        │           │   │   ├── 1001 Computer Scientist                      │
│        │           │   │   ├── 1001 Democide                                │
│        │           │   │   ├── 1001 Digital Artist                          │
│        │           │   │   ├── 1001 Director                                │
│        │           │   │   ├── 1001 Email                                   │
│        │           │   │   ├── 1001 Genres of social media                  │
│        │           │   │   ├── 1001 Hacker Group                            │
│        │           │   │   ├── 1001 Hack Report                             │
│        │           │   │   ├── 1001 Handwritten                             │
│        │           │   │   ├── 1001 HashTag                                 │
│        │           │   │   ├── 1001 History                                 │
│        │           │   │   ├── 1001 HTML                                    │
│        │           │   │   ├── 1001 Jokes                                   │
│        │           │   │   ├── 1001 Light Novel                             │
│        │           │   │   ├── 1001 Lists of deities                        │
│        │           │   │   ├── 1001 Magazine                                │
│        │           │   │   ├── 1001 Malware                                 │
│        │           │   │   ├── 1001 Manga                                   │
│        │           │   │   ├── 1001 Manhwa                                  │
│        │           │   │   ├── 1001 Medals                                  │
│        │           │   │   ├── 1001 Model                                   │
│        │           │   │   ├── 1001 News                                    │
│        │           │   │   ├── 1001 Observances                             │
│        │           │   │   ├── 1001 Opinion poll                            │
│        │           │   │   ├── 1001 People_Person                           │
│        │           │   │   ├── 1001 People_Public                           │
│        │           │   │   ├── 1001 Post                                    │
│        │           │   │   ├── 1001 Publishing                              │
│        │           │   │   ├── 1001 Science                                 │
│        │           │   │   ├── 1001 Screenplay                              │
│        │           │   │   ├── 1001 Tweet                                   │
│        │           │   │   ├── 1001 Unusual deaths                          │
│        │           │   │   ├── 1001 Viral                                   │
│        │           │   │   ├── 1001 Voice Actor                             │
│        │           │   │   └── 1001_repository.loc                          │
│        │           │   ├── timeline                                         │
│        │           │   ├── socialRESP                                       │
│        │           │   ├── places                                           │
│        │           │   ├── my_self                                          │
│        │           │   ├── backup                                           │
│        │           │   └── socialization/                                   │
│        │           │       ├── 1001 Characters                              │
│        │           │       ├── 1001 Director                                │
│        │           │       ├── 1001 Voice Actor                             │
│        │           │       ├── 1001 Cancel Culture File                     │
│        │           │       ├── 1001 Computer Scientist                      │
│        │           │       ├── 1001 Model                                   │
│        │           │       ├── 1001 Cancel Culture People                   │
│        │           │       ├── 1001 Democide                                │
│        │           │   │       ├── 1001 People_Person                           │
│        │           │       ├── 1001 Cats                                    │
│        │           │       ├── 1001 Digital Artist                          │
│        │           │       └── 1001 People_Public                           │
│        │           ├── personal_life/                                       │
│        │           │   ├── places/                                          │
│        │           │   │   ├── 1001 BookStore                               │
│        │           │   │   ├── 1001 Caves                                   │
│        │           │   │   ├── 1001 Coffeeshop                              │
│        │           │   │   ├── 1001 Country                                 │
│        │           │   │   ├── 1001 Cycling Tips                            │
│        │           │   │   ├── 1001 Galleries                               │
│        │           │   │   ├── 1001 Historic                                │
│        │           │   │   ├── 1001 Lake                                    │
│        │           │   │   ├── 1001 Natural Wonders                         │
│        │           │   │   ├── 1001 Nature Tour                             │
│        │           │   │   ├── 1001 Restaurants                             │
│        │           │   │   ├── 1001 Road                                    │
│        │           │   │   ├── 1001 Streets in                              │
│        │           │   │   ├── 1001 Tree                                    │
│        │           │   │   ├── 1001 Unforgettable                           │
│        │           │   │   └── 1001 Waterfalls                              │
│        │           │   └── fine_art/                                        │
│        │           └── learning/                                            │
│        │               ├── soft_skills/                                     │
│        │               │   ├── 1001_Critical_Thinking                       │
│        │               │   ├── 1001_Paradoxes                               │
│        │               │   ├── 1001_Strategy                                │
│        │               │   ├── 1001_Tactic                                  │
│        │               │   ├── Logic puzzles                                │
│        │               │   ├── Paper&Pencil Games                           │
│        │               │   └── Video Games                                  │
│        │               └── hard_skills/                                     │
│        │                   ├── Chef                                         │
│        │                   ├── Gardening                                    │
│        │                   ├── ICT                                          │
│        │                   ├── Influencer                                   │
│        │                   ├── Laborer                                      │
│        │                   ├── Language                                     │
│        │                   ├── Magic                                        │
│        │                   ├── Makeup                                       │
│        │                   ├── Musician                                     │
│        │                   ├── Sales                                        │
│        │                   └── Teacher                                      │
│        ├── Peripheral nervous system/                                       │
│        └── sensory_system/                                                  │
│            ├── Auditory system                                              │
│            ├── Olfactory system                                             │
│            └── visual                                                       │
└──────────────────────────────────────┬──────────────────────────────────────┘
                                       │
                                       ▼
┌─────────────────────────────────────────────────────────────────────────────┐
│ 7. لینک‌دهی دوجانبه (Database-to-File Link)                                  │
│    • ذخیره فایل فیزیکی عکس در پوشهٔ اختصاصی HuMaNager                        │
│    • بازگرداندن مسیر دسترسی (Avatar URL/Path) به هدهد جهت به‌روزرسانی رکورد  │
└─────────────────────────────────────────────────────────────────────────────┘
```

---------------------------------------------------------------------------

