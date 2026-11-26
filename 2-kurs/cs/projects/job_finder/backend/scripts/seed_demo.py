"""Demo ma'lumot: ~1000 xil vakansiya + kompaniyalar.

Ishga tushirish:
    docker compose run --rm --build api python -m scripts.seed_demo
Qayta ishga tushirsa, avval demo ma'lumotni o'chirib, yangidan yaratadi.
"""

import asyncio
import random
from datetime import timedelta

from sqlalchemy import delete, select

from app.core.database import get_session_factory
from app.core.enums import JobStatus, JobType, Role
from app.core.security import hash_password
from app.modules.companies.model import CompanyModel
from app.modules.jobs.model import CategoryModel, JobModel
from app.modules.users.model import UserModel

TOTAL_JOBS = 1000
DEMO_PREFIX = "demo_hr_"
random.seed(42)

CITIES = ["Toshkent", "Samarqand", "Buxoro", "Andijon", "Namangan", "Farg'ona", "Nukus", "Qarshi"]
CITY_WEIGHTS = [10, 2, 1, 1.2, 1.2, 1, 0.6, 0.6]

# (kategoriya, rol nomi, bazaviy maosh USD (middle), vazifalar, talablar, texnologiyalar)
IT = "IT & Dev"
ROLES: list[tuple[str, str, int, list[str], list[str], list[str]]] = [
    (IT, "Flutter Developer", 1400,
     ["Flutter ilovalarini noldan yozish va qo'llab-quvvatlash", "Bloc yoki Riverpod bilan state management",
      "REST API bilan integratsiya (Dio, Retrofit)", "Clean Architecture asosida feature-first tuzilma",
      "Widget va unit testlar yozish", "Google Play va App Store'ga chiqarish"],
     ["Dart va Flutter bo'yicha tajriba", "Bloc/Cubit, freezed, get_it bilan ishlash", "Git va code review madaniyati",
      "Firebase yoki push notification tajribasi afzallik"],
     ["Flutter", "Dart", "Bloc", "Dio", "Firebase", "freezed", "GoRouter"]),
    (IT, "Android Developer", 1500,
     ["Kotlin bilan native Android ilovalar yaratish", "Jetpack Compose UI yozish", "Room va Retrofit bilan ishlash",
      "Ilova unumdorligini yaxshilash", "CI/CD orqali build avtomatlashtirish"],
     ["Kotlin, Coroutines, Flow", "MVVM/MVI arxitekturalari", "Hilt yoki Koin"],
     ["Kotlin", "Jetpack Compose", "Room", "Retrofit", "Hilt", "Coroutines"]),
    (IT, "iOS Developer", 1700,
     ["Swift va SwiftUI bilan ilova yozish", "App Store review jarayonini yuritish", "Combine/async-await bilan ishlash",
      "Dizaynerlar bilan pixel-perfect UI qilish"],
     ["Swift va UIKit/SwiftUI", "Core Data yoki SwiftData", "TestFlight bilan ishlash tajribasi"],
     ["Swift", "SwiftUI", "Combine", "Core Data", "XCTest"]),
    (IT, "React Native Developer", 1300,
     ["Cross-platform mobil ilovalar yaratish", "Native modullarni ulash", "Redux/Zustand bilan state boshqarish"],
     ["React Native va TypeScript", "Expo yoki bare workflow tajribasi", "REST/GraphQL"],
     ["React Native", "TypeScript", "Expo", "Redux", "Jest"]),
    (IT, "Frontend Developer", 1200,
     ["React asosida SPA yozish", "Tailwind bilan responsive interfeys", "API integratsiya va keshlash (TanStack Query)",
      "Komponent kutubxonasini yuritish", "Animatsiyalar (GSAP, Framer Motion)"],
     ["React, TypeScript, HTML/CSS", "Vite yoki Next.js", "Vitest/Testing Library bilan test yozish"],
     ["React", "TypeScript", "Tailwind", "Vite", "GSAP", "Next.js"]),
    (IT, "Vue.js Developer", 1100,
     ["Vue 3 va Pinia bilan interfeys yaratish", "Nuxt'da SSR sahifalar", "Mavjud kodni refaktor qilish"],
     ["Vue 3 Composition API", "TypeScript", "Vite"], ["Vue", "Nuxt", "Pinia", "TypeScript"]),
    (IT, "Python Backend Developer", 1500,
     ["FastAPI/Django asosida servis yozish", "PostgreSQL sxemasi va migratsiyalar", "Celery bilan fon vazifalari",
      "Unit va integratsion testlar"],
     ["Python 3, async dasturlash", "SQLAlchemy yoki Django ORM", "Docker asoslari"],
     ["Python", "FastAPI", "PostgreSQL", "Docker", "Redis", "Celery", "pytest"]),
    (IT, "Java Backend Developer", 1600,
     ["Spring Boot mikroservislarini yozish", "Kafka orqali xabar almashish", "JPA/Hibernate bilan ishlash"],
     ["Java 17+, Spring Boot", "SQL va indekslar", "Mikroservis arxitekturasi"],
     ["Java", "Spring Boot", "Kafka", "PostgreSQL", "Kubernetes"]),
    (IT, "Go Developer", 1800,
     ["Yuqori yuklamali servislar yozish", "gRPC va REST API", "Observability (Prometheus, Grafana)"],
     ["Go tilida 2+ yillik tajriba", "Concurrency (goroutine, channel)", "Docker"],
     ["Go", "gRPC", "PostgreSQL", "Prometheus", "Docker"]),
    (IT, "Node.js Developer", 1300,
     ["NestJS/Express servislari", "WebSocket real-time funksiyalar", "MongoDB/PostgreSQL bilan ishlash"],
     ["Node.js va TypeScript", "REST, JWT autentifikatsiya"], ["Node.js", "NestJS", "TypeScript", "MongoDB", "Redis"]),
    (IT, "PHP/Laravel Developer", 1000,
     ["Laravel loyihalarini rivojlantirish", "Admin panel va CRM yozish", "MySQL so'rovlarini optimallashtirish"],
     ["PHP 8, Laravel", "MySQL", "Git"], ["PHP", "Laravel", "MySQL", "Vue", "Redis"]),
    (IT, ".NET Developer", 1500,
     ["ASP.NET Core API yozish", "Entity Framework bilan ishlash", "Azure xizmatlariga deploy"],
     ["C# va .NET 8", "SQL Server", "xUnit"], ["C#", ".NET", "Entity Framework", "SQL Server", "Azure"]),
    (IT, "DevOps Engineer", 2000,
     ["CI/CD pipeline'larini qurish", "Kubernetes klasterlarini boshqarish", "Terraform bilan infratuzilma",
      "Monitoring va alertlar sozlash"],
     ["Linux, Docker, Kubernetes", "GitLab CI yoki GitHub Actions", "Bash/Python skriptlar"],
     ["Kubernetes", "Terraform", "Docker", "GitLab CI", "Prometheus", "AWS"]),
    (IT, "QA Engineer", 900,
     ["Test-keys va checklistlar tuzish", "Postman bilan API test", "Regression testlarni yuritish"],
     ["Testlash nazariyasi", "Jira, TestRail", "SQL asoslari"], ["Postman", "Jira", "TestRail", "SQL"]),
    (IT, "QA Automation Engineer", 1400,
     ["Playwright/Selenium bilan avtotest yozish", "CI'ga testlarni ulash", "Test framework'ni rivojlantirish"],
     ["Python yoki JS/TS", "Playwright, Selenium", "CI/CD"], ["Playwright", "Selenium", "pytest", "Docker"]),
    (IT, "Data Analyst", 1000,
     ["SQL orqali hisobotlar tayyorlash", "Power BI/Tableau dashboardlari", "A/B test natijalarini tahlil qilish"],
     ["SQL (window functions)", "Excel/Google Sheets", "Statistika asoslari"],
     ["SQL", "Power BI", "Tableau", "Python", "Excel"]),
    (IT, "Data Scientist", 1900,
     ["Bashoratlash modellarini yaratish", "Feature engineering", "Modellarni productionga chiqarish"],
     ["Python, pandas, scikit-learn", "ML nazariyasi", "SQL"], ["Python", "scikit-learn", "XGBoost", "MLflow", "SQL"]),
    (IT, "ML Engineer", 2300,
     ["Neyron tarmoq modellarini o'qitish", "Model serving va monitoring", "LLM asosidagi funksiyalar"],
     ["PyTorch yoki TensorFlow", "MLOps tajribasi", "Python"], ["PyTorch", "ONNX", "FastAPI", "Docker", "LLM"]),
    (IT, "Data Engineer", 1900,
     ["ETL/ELT pipeline'lari qurish", "Data warehouse loyihalash", "Airflow bilan orkestratsiya"],
     ["SQL, Python", "Spark yoki dbt", "Bulutli ombor (BigQuery, Redshift)"],
     ["Airflow", "Spark", "dbt", "BigQuery", "Kafka"]),
    (IT, "Cybersecurity Specialist", 1800,
     ["Zaifliklarni skanerlash va pentest", "SIEM monitoring", "Xavfsizlik siyosatlarini yozish"],
     ["OWASP Top 10", "Linux, tarmoq asoslari", "Burp Suite"], ["Burp Suite", "Wireshark", "SIEM", "Nmap"]),
    (IT, "System Administrator", 800,
     ["Server va tarmoqni qo'llab-quvvatlash", "Zaxira nusxalash", "Foydalanuvchilarga texnik yordam"],
     ["Linux/Windows Server", "Tarmoq asoslari (DHCP, DNS, VPN)", "Zabbix"], ["Linux", "Windows Server", "Zabbix", "VPN"]),
    (IT, "Product Manager", 1800,
     ["Mahsulot yo'l xaritasini yuritish", "Foydalanuvchi intervyulari va metrikalar", "Backlog va sprintlarni boshqarish"],
     ["Agile/Scrum", "Metrikalar bilan ishlash", "Ingliz tili (B2)"], ["Jira", "Figma", "Amplitude", "Notion"]),
    (IT, "Project Manager (IT)", 1500,
     ["Loyiha muddati va byudjetini nazorat qilish", "Mijoz bilan muloqot", "Jamoa ishini rejalashtirish"],
     ["IT loyihalarini boshqarish tajribasi", "Scrum/Kanban", "Risklarni boshqarish"], ["Jira", "Confluence", "Notion"]),
    (IT, "Business Analyst", 1300,
     ["Talablarni yig'ish va hujjatlash", "User story va BPMN diagrammalar", "Dasturchilar bilan ishlash"],
     ["Talablar tahlili", "UML/BPMN", "SQL asoslari"], ["Jira", "Confluence", "Draw.io", "SQL"]),
    (IT, "Unity Game Developer", 1300,
     ["Mobil o'yinlar yaratish", "Gameplay mexanikalarini yozish", "Unumdorlikni optimallash"],
     ["C# va Unity", "Fizika va animatsiya", "Mobil platformalar tajribasi"], ["Unity", "C#", "Shader Graph"]),
    (IT, "Technical Support Engineer", 700,
     ["Mijozlarning texnik murojaatlariga javob berish", "Xatoliklarni dasturchilarga uzatish", "Bilimlar bazasini yuritish"],
     ["Texnik fikrlash", "Ingliz tili", "API/log o'qiy olish"], ["Zendesk", "Postman", "SQL"]),

    ("Design", "UI/UX Designer", 1200,
     ["Mobil va veb interfeys dizayni", "Foydalanuvchi tadqiqotlari va prototiplar", "Design system'ni yuritish"],
     ["Figma", "UX tamoyillari", "Portfolio"], ["Figma", "FigJam", "Protopie", "Maze"]),
    ("Design", "Graphic Designer", 800,
     ["Ijtimoiy tarmoq va bosma maket dizayni", "Brend uslubini saqlash", "Reklama banner va kreativlar"],
     ["Photoshop, Illustrator", "Kompozitsiya va tipografiya"], ["Photoshop", "Illustrator", "InDesign"]),
    ("Design", "Motion Designer", 1000,
     ["Reklama roliklari va animatsiya", "Logo animatsiyalari", "Ijtimoiy tarmoqlar uchun reels"],
     ["After Effects", "Premiere Pro", "Storyboard"], ["After Effects", "Premiere Pro", "Cinema 4D"]),
    ("Design", "3D Artist", 1100,
     ["3D modellar va teksturalar yaratish", "Render va yoritish", "O'yin yoki arxitektura vizualizatsiyasi"],
     ["Blender yoki Maya", "Substance Painter"], ["Blender", "Maya", "Substance Painter", "ZBrush"]),
    ("Design", "Interior Designer", 900,
     ["Interyer loyihalarini ishlab chiqish", "Mijozlar bilan kelishuv", "Material va mebel tanlash"],
     ["ArchiCAD yoki 3ds Max", "Portfolio"], ["3ds Max", "ArchiCAD", "AutoCAD", "SketchUp"]),
    ("Design", "Video Editor", 700,
     ["YouTube va Instagram uchun montaj", "Rang korreksiyasi", "Ovoz bilan ishlash"],
     ["Premiere Pro yoki DaVinci Resolve", "Hikoya qurish ko'nikmasi"], ["Premiere Pro", "DaVinci Resolve", "CapCut"]),

    ("Marketing", "SMM Manager", 700,
     ["Instagram, Telegram, TikTok kontent rejasi", "Auditoriya bilan muloqot", "Hisobot va analitika"],
     ["Kontent yozish ko'nikmasi", "Canva/CapCut", "Targeting asoslari"], ["Instagram", "Telegram", "TikTok", "Canva"]),
    ("Marketing", "Digital Marketer", 1000,
     ["Reklama kampaniyalarini ishga tushirish", "Funnel tahlili", "Byudjetni optimallash"],
     ["Google Ads, Meta Ads", "Google Analytics"], ["Google Ads", "Meta Ads", "GA4", "Yandex Direct"]),
    ("Marketing", "Content Writer", 600,
     ["Maqola va postlar yozish", "SEO matnlar", "Brend ohangini saqlash"],
     ["O'zbek va rus tillarida yozish", "Tahririyat ko'nikmasi"], ["Notion", "Grammarly", "Google Docs"]),
    ("Marketing", "SEO Specialist", 900,
     ["Saytni texnik SEO audit qilish", "Kalit so'zlar tadqiqoti", "Backlink strategiyasi"],
     ["Ahrefs/Semrush", "HTML asoslari"], ["Ahrefs", "Semrush", "Search Console"]),
    ("Marketing", "Targetolog", 800,
     ["Instagram va Facebook reklamalari", "Kreativlar uchun A/B testlar", "Lead narxini kamaytirish"],
     ["Meta Ads Manager tajribasi", "Analitika"], ["Meta Ads", "Pixel", "Telegram Ads"]),
    ("Marketing", "PR Manager", 1000,
     ["OAV bilan aloqa", "Press-reliz tayyorlash", "Tadbirlar tashkil etish"],
     ["Aloqa ko'nikmalari", "OAV tarmog'i"], ["Telegram", "Meltwater", "Notion"]),
    ("Marketing", "Brand Manager", 1500,
     ["Brend strategiyasi", "Bozor tadqiqotlari", "Reklama agentliklari bilan ishlash"],
     ["Marketing bo'yicha 3+ yil", "Analitik fikrlash"], ["Excel", "Notion", "Google Analytics"]),

    ("Sales", "Sales Manager", 800,
     ["Yangi mijozlar topish va shartnoma tuzish", "CRM'da hisobot yuritish", "Savdo rejasini bajarish"],
     ["Muzokara ko'nikmasi", "Savdo tajribasi", "Faol hayotiy pozitsiya"], ["amoCRM", "Bitrix24", "Excel"]),
    ("Sales", "B2B Sales Representative", 1000,
     ["Korxonalar bilan uchrashuvlar", "Taklif (KP) tayyorlash", "Uzoq muddatli hamkorlik qurish"],
     ["B2B savdo tajribasi", "Prezentatsiya ko'nikmasi"], ["amoCRM", "Excel", "PowerPoint"]),
    ("Sales", "Account Manager", 1100,
     ["Mavjud mijozlar bilan ishlash", "Qayta sotuvlar va upsell", "Shikoyatlarni hal qilish"],
     ["Mijozlar bilan ishlash tajribasi", "Ingliz tili"], ["HubSpot", "Bitrix24", "Excel"]),
    ("Sales", "Shop Assistant", 350,
     ["Mijozlarga maslahat berish", "Tovarlarni joylashtirish", "Kassa bilan ishlash"],
     ["Muloyim muomala", "Smenali ish grafigi"], ["Kassa", "1C"]),
    ("Sales", "Real Estate Agent", 700,
     ["Ko'chmas mulk obyektlarini ko'rsatish", "Bitimlarni rasmiylashtirish", "Reklama joylashtirish"],
     ["Aloqa ko'nikmasi", "Shaxsiy avtomobil afzallik"], ["OLX", "Telegram", "CRM"]),
    ("Sales", "Call Center Sales Operator", 400,
     ["Kiruvchi va chiquvchi qo'ng'iroqlar", "Skriptga amal qilish", "Buyurtmalarni rasmiylashtirish"],
     ["Ravon nutq", "Stressga chidamlilik"], ["Oktell", "amoCRM"]),

    ("Finance", "Accountant", 700,
     ["Birlamchi hujjatlar bilan ishlash", "Soliq va statistika hisobotlari", "Yaxlit hisob yuritish"],
     ["1C bo'yicha tajriba", "Soliq qonunchiligi"], ["1C", "Didox", "Excel"]),
    ("Finance", "Chief Accountant", 1300,
     ["Kompaniya buxgalteriyasini boshqarish", "Auditorlar bilan ishlash", "Soliq rejalashtirish"],
     ["Bosh buxgalter sifatida 5+ yil", "Xalqaro standartlar (IFRS)"], ["1C", "IFRS", "Excel"]),
    ("Finance", "Financial Analyst", 1300,
     ["Budjet va prognoz modellari", "Oylik P&L tahlili", "Investitsiya takliflarini baholash"],
     ["Excel/Google Sheets ustalik", "Moliyaviy modellashtirish"], ["Excel", "Power BI", "SQL"]),
    ("Finance", "Credit Analyst", 900,
     ["Kredit arizalarini baholash", "Qarzdor moliyaviy holatini tahlil qilish", "Risk hisobotlari"],
     ["Bank sohasida tajriba", "Analitik fikrlash"], ["Excel", "1C", "SQL"]),
    ("Finance", "Auditor", 1200,
     ["Ichki audit o'tkazish", "Nazorat tizimini baholash", "Tavsiyalar tayyorlash"],
     ["ACCA yoki shunga o'xshash sertifikat afzallik", "Diqqat va aniqlik"], ["Excel", "IFRS", "1C"]),
    ("Finance", "Cashier", 350,
     ["Naqd va naqd pulsiz to'lovlarni qabul qilish", "Kassa hisobotini topshirish"],
     ["Diqqatlilik", "Mas'uliyat"], ["Kassa", "Terminal"]),

    ("Education", "English Teacher", 600,
     ["Guruh va individual darslar", "O'quv rejasini tuzish", "IELTS imtihoniga tayyorlash"],
     ["IELTS 7.0+ yoki CEFR C1", "O'qitish tajribasi"], ["IELTS", "CEFR", "Zoom"]),
    ("Education", "Math Teacher", 500,
     ["Maktab va abituriyentlar bilan ishlash", "Olimpiadaga tayyorlash", "Uy vazifalarini tekshirish"],
     ["Matematika bo'yicha oliy ma'lumot", "Sabr-toqat"], ["Zoom", "Google Classroom"]),
    ("Education", "Programming Instructor", 900,
     ["Dasturlash kurslarida dars berish", "O'quv materiallarini tayyorlash", "Talabalar loyihalarini ko'rib chiqish"],
     ["Dasturlashda 2+ yil tajriba", "Tushuntira olish qobiliyati"], ["Python", "JavaScript", "Git"]),
    ("Education", "Kindergarten Teacher", 350,
     ["Bolalar bilan rivojlantiruvchi mashg'ulotlar", "Ota-onalar bilan aloqa", "Kun tartibiga rioya qilish"],
     ["Pedagogik ma'lumot", "Bolalarga muhabbat"], ["Montessori"]),
    ("Education", "School Methodist", 700,
     ["O'quv dasturlarini ishlab chiqish", "O'qituvchilarni kuzatish va qo'llab-quvvatlash"],
     ["Pedagogik tajriba 3+ yil", "Hujjatlashtirish"], ["Google Workspace", "LMS"]),
    ("Education", "IELTS Speaking Mentor", 700,
     ["Speaking amaliyoti sessiyalari", "Talabalar nutqini tahlil qilish", "Mock testlar o'tkazish"],
     ["IELTS Speaking 8.0+", "Fikr bildirish ko'nikmasi"], ["IELTS", "Zoom"]),

    ("Customer Support", "Customer Support Specialist", 450,
     ["Chat va telefon orqali mijozlarga yordam", "Murojaatlarni tizimda qayd etish", "Sifat standartlariga amal qilish"],
     ["O'zbek va rus tillari", "Muloyimlik"], ["Zendesk", "Jivo", "Telegram"]),
    ("Customer Support", "Call Center Operator", 380,
     ["Kiruvchi qo'ng'iroqlarga javob", "Mijozni to'g'ri yo'naltirish", "Bilimlar bazasidan foydalanish"],
     ["Ravon nutq", "Smenali grafik"], ["Oktell", "CRM"]),
    ("Customer Support", "Support Team Lead", 900,
     ["Operatorlar jamoasini boshqarish", "KPI va sifat monitoringi", "O'qitish va coaching"],
     ["Support sohasida 2+ yil", "Rahbarlik tajribasi"], ["Zendesk", "Excel", "Looker"]),
    ("Customer Support", "Chat Support (English)", 600,
     ["Xorijiy mijozlar bilan yozishmalar", "Texnik masalalarni hal qilish"],
     ["Ingliz tili B2+", "Tez yozish"], ["Intercom", "Zendesk"]),
    ("Customer Support", "Complaint Manager", 650,
     ["Shikoyatlarni ko'rib chiqish", "Mijozni qoniqtiruvchi yechim topish", "Hisobotlar"],
     ["Muzokara ko'nikmasi", "Stressga chidamlilik"], ["CRM", "Excel"]),

    ("Logistics", "Courier", 400,
     ["Buyurtmalarni manzilga yetkazish", "Mijoz bilan aloqada bo'lish", "Marshrutni optimallash"],
     ["Velosiped yoki mototsikl", "Shaharni yaxshi bilish"], ["Yandex Go", "Telegram"]),
    ("Logistics", "Truck Driver (International)", 1100,
     ["Yuklarni xalqaro yetkazib berish", "Hujjatlarni rasmiylashtirish", "Transport holatini nazorat qilish"],
     ["C, E toifali guvohnoma", "Xalqaro reyslar tajribasi"], ["GPS", "TIR"]),
    ("Logistics", "Logistics Manager", 1100,
     ["Yetkazib berish zanjirini boshqarish", "Transport kompaniyalari bilan muzokara", "Xarajatlarni kamaytirish"],
     ["Logistika bo'yicha 3+ yil", "Bojxona hujjatlari"], ["1C", "Excel", "TMS"]),
    ("Logistics", "Warehouse Manager", 800,
     ["Ombor qoldig'ini nazorat qilish", "Qabul va jo'natish jarayoni", "Inventarizatsiya"],
     ["Ombor tajribasi", "1C"], ["1C", "WMS", "Excel"]),
    ("Logistics", "Dispatcher", 600,
     ["Haydovchilarni yo'naltirish", "Reys monitoringi", "Mijozlarni xabardor qilish"],
     ["Diqqatlilik", "Qaror qabul qilish tezligi"], ["GPS", "Telegram", "Excel"]),
    ("Logistics", "Customs Broker", 1000,
     ["Bojxona deklaratsiyalari", "Sertifikatlar bilan ishlash", "Yuklarni rasmiylashtirish"],
     ["Bojxona qonunchiligi", "Hujjatlar bilan ishlash"], ["ASYCUDA", "Excel", "1C"]),
    ("Logistics", "Supply Chain Analyst", 1200,
     ["Talabni bashoratlash", "Ta'minot narxlarini tahlil qilish", "Zaxira darajasini optimallash"],
     ["Excel/SQL", "Analitik fikrlash"], ["Excel", "SQL", "Power BI"]),
]

COMPANY_ROOTS = ["Orzu", "Silk", "Registon", "Tech", "Nur", "Navo", "Zarafshon", "Amir", "Baraka", "Bunyod",
                 "Chorsu", "Dilshod", "Eltex", "Fargo", "Gulbahor", "Humo", "Ipak", "Jahon", "Kamolot", "Lola",
                 "Mirzo", "Nodir", "Oltin", "Pamir", "Qutlug'", "Raqam", "Sohil", "Turon", "Umid", "Vatan",
                 "Yulduz", "Zafar", "Aloqa", "Bilim", "Cheksiz", "Davr", "Evrika", "Fayz", "Granit", "Hilol"]
COMPANY_TYPES = ["Group", "Soft", "Digital", "Holding", "Trade", "Logistics", "Academy", "Solutions", "Studio", "Bank"]

LEVELS = [("Junior", 0.55, 25), ("", 1.0, 40), ("Middle", 1.0, 0), ("Senior", 1.5, 22), ("Lead", 1.9, 6)]
BENEFITS = ["Ofis yaqinida bepul tushlik", "Rasmiy ishlash va ijtimoiy paket", "Yillik bonus", "Kasbiy rivojlanish uchun byudjet",
            "Moslashuvchan ish vaqti", "Sog'liqni sug'urtalash", "Yangi texnika bilan ta'minlash", "Jamoaviy tadbirlar",
            "Xorijiy konferensiyalarga yo'llanma", "Sinov muddatida to'liq maosh"]
INTROS = ["Tez rivojlanayotgan jamoamizga qo'shiling.", "Biz yangi yo'nalish ochmoqdamiz va mutaxassis qidiryapmiz.",
          "Kompaniyamiz kengayyapti, shu sababli yangi xodim kerak.", "Do'stona va professional muhitda ishlashni xohlaysizmi?",
          "Kuchli jamoaga ishonchli mutaxassis kerak.", "Mahsulotimiz yuz minglab foydalanuvchiga xizmat qiladi."]

SENIORITY_TECH = {"Junior": "1 yilgacha tajriba yetarli", "": "1-3 yil tajriba", "Middle": "2-4 yil tajriba",
                  "Senior": "5+ yil tajriba", "Lead": "7+ yil va jamoa boshqarish tajribasi"}


def pick_level(category: str) -> str:
    pool = LEVELS if category in (IT, "Design", "Finance", "Marketing") else LEVELS[:2] + LEVELS[3:4]
    names = [p[0] for p in pool]
    weights = [p[2] or 12 for p in pool]
    return random.choices(names, weights)[0]


def build_job(role, level: str) -> dict:
    category, name, base, tasks, reqs, stack = role
    mult = dict((p[0], p[1]) for p in LEVELS)[level]
    spread = random.uniform(0.8, 1.25)
    salary_min = int(round(base * mult * spread / 50) * 50)
    salary_max = int(round(salary_min * random.uniform(1.25, 1.7) / 50) * 50)
    if random.random() < 0.08:  # ba'zilarida maosh ko'rsatilmaydi ("Kelishiladi")
        salary_min = salary_max = None
    title = f"{level} {name}".strip()
    techs = random.sample(stack, k=min(len(stack), random.randint(3, 5)))
    my_tasks = random.sample(tasks, k=min(len(tasks), random.randint(3, 4)))
    my_reqs = random.sample(reqs, k=min(len(reqs), random.randint(2, 3)))
    description = (
        f"{random.choice(INTROS)} {name} lavozimiga {SENIORITY_TECH[level] if category == IT else level.lower() or 'tajribali'} "
        f"mutaxassis qidiramiz.\n\nVazifalar:\n"
        + "\n".join(f"- {t}" for t in my_tasks)
        + f"\n\nTexnologiyalar/vositalar: {', '.join(techs)}.\n\nBiz taklif qilamiz:\n"
        + "\n".join(f"- {b}" for b in random.sample(BENEFITS, k=3))
    )
    requirements = "\n".join(f"- {r}" for r in my_reqs) + f"\n- {', '.join(techs[:3])} bilan ishlash tajribasi"
    job_type = random.choices(
        [JobType.FULL_TIME, JobType.PART_TIME, JobType.REMOTE, JobType.INTERNSHIP],
        [60, 10, 22 if category == IT else 6, 8 if level == "Junior" else 1],
    )[0]
    if level == "Junior" and random.random() < 0.15:
        job_type = JobType.INTERNSHIP
        title = f"{name} Intern"
        salary_min, salary_max = (200, 450) if salary_min else (None, None)
    return dict(category=category, title=title, description=description, requirements=requirements,
                job_type=job_type.value, salary_min=salary_min, salary_max=salary_max)


async def main() -> None:
    factory = get_session_factory()
    async with factory() as s:
        # eski demo ma'lumotni tozalash
        await s.execute(delete(UserModel).where(UserModel.username.like(f"{DEMO_PREFIX}%")))
        await s.flush()

        cats = {c.name: c.id for c in (await s.execute(select(CategoryModel))).scalars()}
        pw = hash_password("demo12345")
        companies: list[CompanyModel] = []
        for i in range(40):
            user = UserModel(username=f"{DEMO_PREFIX}{i + 1:02d}", password_hash=pw, role=Role.EMPLOYER.value)
            s.add(user)
            await s.flush()
            name = f"{COMPANY_ROOTS[i]} {random.choice(COMPANY_TYPES)}"
            company = CompanyModel(
                owner_id=user.id, name=name, city=random.choices(CITIES, CITY_WEIGHTS)[0],
                description=f"{name} — O'zbekistonda faoliyat yurituvchi kompaniya.",
                website=f"https://{name.split()[0].lower().replace(chr(39), '')}.uz",
            )
            s.add(company)
            companies.append(company)
        await s.flush()

        from datetime import datetime

        now = datetime.now().astimezone()
        for n in range(TOTAL_JOBS):
            role = ROLES[n % len(ROLES)] if n < len(ROLES) * 3 else random.choice(ROLES)
            data = build_job(role, pick_level(role[0]))
            company = random.choice(companies)
            city = company.city if random.random() < 0.7 else random.choices(CITIES, CITY_WEIGHTS)[0]
            if data["job_type"] == JobType.REMOTE.value and random.random() < 0.5:
                city = "Masofaviy"
            job = JobModel(
                company_id=company.id, category_id=cats.get(data["category"]),
                title=data["title"], description=data["description"], requirements=data["requirements"],
                city=city, job_type=data["job_type"], salary_min=data["salary_min"], salary_max=data["salary_max"],
                status=JobStatus.OPEN.value,
            )
            job.created_at = now - timedelta(hours=random.randint(1, 24 * 40))
            s.add(job)
        await s.commit()
    print(f"Tayyor: {len(companies)} kompaniya, {TOTAL_JOBS} vakansiya. Employer parol: demo12345")


if __name__ == "__main__":
    asyncio.run(main())
