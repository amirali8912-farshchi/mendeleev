UPDATE mendeleev1_element
SET
persian_name = CASE id
WHEN 1 THEN 'هیدروژن'
WHEN 2 THEN 'هلیم'
WHEN 3 THEN 'لیتیم'
WHEN 4 THEN 'بریلیم'
WHEN 5 THEN 'بور'
WHEN 6 THEN 'کربن'
WHEN 7 THEN 'نیتروژن'
WHEN 8 THEN 'اکسیژن'
WHEN 9 THEN 'فلوئور'
WHEN 10 THEN 'نئون'
WHEN 11 THEN 'سدیم'
WHEN 12 THEN 'منیزیم'
WHEN 13 THEN 'آلومینیوم'
WHEN 14 THEN 'سیلیسیم'
WHEN 15 THEN 'فسفر'
WHEN 16 THEN 'گوگرد'
WHEN 17 THEN 'کلر'
WHEN 18 THEN 'آرگون'
WHEN 19 THEN 'پتاسیم'
WHEN 20 THEN 'کلسیم'
WHEN 21 THEN 'اسکاندیم'
WHEN 22 THEN 'تیتانیوم'
WHEN 23 THEN 'وانادیم'
WHEN 24 THEN 'کروم'
WHEN 25 THEN 'منگنز'
WHEN 26 THEN 'آهن'
WHEN 27 THEN 'کبالت'
WHEN 28 THEN 'نیکل'
WHEN 29 THEN 'مس'
WHEN 30 THEN 'روی'
WHEN 31 THEN 'گالیم'
WHEN 32 THEN 'ژرمانیم'
WHEN 33 THEN 'آرسنیک'
WHEN 34 THEN 'سلنیم'
WHEN 35 THEN 'برم'
WHEN 36 THEN 'کریپتون'
WHEN 37 THEN 'روبیدیم'
WHEN 38 THEN 'استرانسیم'
WHEN 39 THEN 'ایتریم'
WHEN 40 THEN 'زیرکونیم'
WHEN 41 THEN 'نیوبیم'
WHEN 42 THEN 'مولیبدن'
WHEN 43 THEN 'تکنسیم'
WHEN 44 THEN 'روتنیم'
WHEN 45 THEN 'رودیم'
WHEN 46 THEN 'پالادیم'
WHEN 47 THEN 'نقره'
WHEN 48 THEN 'کادمیم'
WHEN 49 THEN 'ایندیم'
WHEN 50 THEN 'قلع'
WHEN 51 THEN 'آنتیموان'
WHEN 52 THEN 'تلوریم'
WHEN 53 THEN 'ید'
WHEN 54 THEN 'زنون'
WHEN 55 THEN 'سزیم'
WHEN 56 THEN 'باریم'
WHEN 57 THEN 'لانتان'
WHEN 58 THEN 'سریم'
WHEN 59 THEN 'پرازئودیمیم'
WHEN 60 THEN 'نئودیمیم'
WHEN 61 THEN 'پرومتیم'
WHEN 62 THEN 'ساماریم'
WHEN 63 THEN 'یوروپیم'
WHEN 64 THEN 'گادولینیم'
WHEN 65 THEN 'تربیم'
WHEN 66 THEN 'دیسپروزیم'
WHEN 67 THEN 'هولمیم'
WHEN 68 THEN 'اربیم'
WHEN 69 THEN 'تولیم'
WHEN 70 THEN 'ایتربیم'
WHEN 71 THEN 'لوتتیم'
WHEN 72 THEN 'هافنیم'
WHEN 73 THEN 'تانتال'
WHEN 74 THEN 'تنگستن'
WHEN 75 THEN 'رنیم'
WHEN 76 THEN 'اسمیم'
WHEN 77 THEN 'ایریدیم'
WHEN 78 THEN 'پلاتین'
WHEN 79 THEN 'طلا'
WHEN 80 THEN 'جیوه'
WHEN 81 THEN 'تالیم'
WHEN 82 THEN 'سرب'
WHEN 83 THEN 'بیسموت'
WHEN 84 THEN 'پولونیم'
WHEN 85 THEN 'استاتین'
WHEN 86 THEN 'رادون'
WHEN 87 THEN 'فرانسیم'
WHEN 88 THEN 'رادیم'
WHEN 89 THEN 'اکتینیم'
WHEN 90 THEN 'توریم'
WHEN 91 THEN 'پروتاکتینیم'
WHEN 92 THEN 'اورانیوم'
WHEN 93 THEN 'نپتونیم'
WHEN 94 THEN 'پلوتونیم'
WHEN 95 THEN 'آمریسیم'
WHEN 96 THEN 'کوریم'
WHEN 97 THEN 'برکلیم'
WHEN 98 THEN 'کالیفرنیم'
WHEN 99 THEN 'اینشتینیم'
WHEN 100 THEN 'فرمیم'
WHEN 101 THEN 'مندلیفیم'
WHEN 102 THEN 'نوبلیم'
WHEN 103 THEN 'لارنسیم'
WHEN 104 THEN 'رادرفوردیم'
WHEN 105 THEN 'دوبنیم'
WHEN 106 THEN 'سیبورگیم'
WHEN 107 THEN 'بوهریم'
WHEN 108 THEN 'هاسیم'
WHEN 109 THEN 'مایتنریم'
WHEN 110 THEN 'دارمشتاتیم'
WHEN 111 THEN 'رونتگنیم'
WHEN 112 THEN 'کوپرنیسیم'
WHEN 113 THEN 'نیهونیم'
WHEN 114 THEN 'فلروویم'
WHEN 115 THEN 'مسکوویم'
WHEN 116 THEN 'لیورموریم'
WHEN 117 THEN 'تنسین'
WHEN 118 THEN 'اوگانسون'
END,

isotops = CASE id

WHEN 1 THEN '[
{"mass":1,"name_en":"Hydrogen-1","name_fa":"هیدروژن-۱","stability":"stable","origin":"natural"},
{"mass":2,"name_en":"Hydrogen-2","name_fa":"دوتریم","stability":"stable","origin":"natural"},
{"mass":3,"name_en":"Hydrogen-3","name_fa":"تریتیوم","stability":"radioactive","origin":"both"}
]'

WHEN 2 THEN '[
{"mass":3,"name_en":"Helium-3","name_fa":"هلیم-۳","stability":"stable","origin":"natural"},
{"mass":4,"name_en":"Helium-4","name_fa":"هلیم-۴","stability":"stable","origin":"natural"},
{"mass":6,"name_en":"Helium-6","name_fa":"هلیم-۶","stability":"radioactive","origin":"synthetic"}
]'

WHEN 3 THEN '[
{"mass":6,"name_en":"Lithium-6","name_fa":"لیتیم-۶","stability":"stable","origin":"natural"},
{"mass":7,"name_en":"Lithium-7","name_fa":"لیتیم-۷","stability":"stable","origin":"natural"},
{"mass":8,"name_en":"Lithium-8","name_fa":"لیتیم-۸","stability":"radioactive","origin":"synthetic"}
]'

WHEN 4 THEN '[
{"mass":9,"name_en":"Beryllium-9","name_fa":"بریلیم-۹","stability":"stable","origin":"natural"},
{"mass":10,"name_en":"Beryllium-10","name_fa":"بریلیم-۱۰","stability":"radioactive","origin":"natural"},
{"mass":7,"name_en":"Beryllium-7","name_fa":"بریلیم-۷","stability":"radioactive","origin":"natural"}
]'

WHEN 5 THEN '[
{"mass":10,"name_en":"Boron-10","name_fa":"بور-۱۰","stability":"stable","origin":"natural"},
{"mass":11,"name_en":"Boron-11","name_fa":"بور-۱۱","stability":"stable","origin":"natural"}
]'

WHEN 6 THEN '[
{"mass":12,"name_en":"Carbon-12","name_fa":"کربن-۱۲","stability":"stable","origin":"natural"},
{"mass":13,"name_en":"Carbon-13","name_fa":"کربن-۱۳","stability":"stable","origin":"natural"},
{"mass":14,"name_en":"Carbon-14","name_fa":"کربن-۱۴","stability":"radioactive","origin":"natural"}
]'

WHEN 7 THEN '[
{"mass":14,"name_en":"Nitrogen-14","name_fa":"نیتروژن-۱۴","stability":"stable","origin":"natural"},
{"mass":15,"name_en":"Nitrogen-15","name_fa":"نیتروژن-۱۵","stability":"stable","origin":"natural"}
]'

WHEN 8 THEN '[
{"mass":16,"name_en":"Oxygen-16","name_fa":"اکسیژن-۱۶","stability":"stable","origin":"natural"},
{"mass":17,"name_en":"Oxygen-17","name_fa":"اکسیژن-۱۷","stability":"stable","origin":"natural"},
{"mass":18,"name_en":"Oxygen-18","name_fa":"اکسیژن-۱۸","stability":"stable","origin":"natural"}
]'

WHEN 9 THEN '[
{"mass":19,"name_en":"Fluorine-19","name_fa":"فلوئور-۱۹","stability":"stable","origin":"natural"},
{"mass":18,"name_en":"Fluorine-18","name_fa":"فلوئور-۱۸","stability":"radioactive","origin":"synthetic"}
]'

WHEN 10 THEN '[
{"mass":20,"name_en":"Neon-20","name_fa":"نئون-۲۰","stability":"stable","origin":"natural"},
{"mass":21,"name_en":"Neon-21","name_fa":"نئون-۲۱","stability":"stable","origin":"natural"},
{"mass":22,"name_en":"Neon-22","name_fa":"نئون-۲۲","stability":"stable","origin":"natural"}
]'

WHEN 11 THEN '[
{"mass":23,"name_en":"Sodium-23","name_fa":"سدیم-۲۳","stability":"stable","origin":"natural"},
{"mass":22,"name_en":"Sodium-22","name_fa":"سدیم-۲۲","stability":"radioactive","origin":"synthetic"},
{"mass":24,"name_en":"Sodium-24","name_fa":"سدیم-۲۴","stability":"radioactive","origin":"synthetic"}
]'

WHEN 12 THEN '[
{"mass":24,"name_en":"Magnesium-24","name_fa":"منیزیم-۲۴","stability":"stable","origin":"natural"},
{"mass":25,"name_en":"Magnesium-25","name_fa":"منیزیم-۲۵","stability":"stable","origin":"natural"},
{"mass":26,"name_en":"Magnesium-26","name_fa":"منیزیم-۲۶","stability":"stable","origin":"natural"}
]'

WHEN 13 THEN '[
{"mass":27,"name_en":"Aluminium-27","name_fa":"آلومینیوم-۲۷","stability":"stable","origin":"natural"},
{"mass":26,"name_en":"Aluminium-26","name_fa":"آلومینیوم-۲۶","stability":"radioactive","origin":"natural"}
]'

WHEN 14 THEN '[
{"mass":28,"name_en":"Silicon-28","name_fa":"سیلیسیم-۲۸","stability":"stable","origin":"natural"},
{"mass":29,"name_en":"Silicon-29","name_fa":"سیلیسیم-۲۹","stability":"stable","origin":"natural"},
{"mass":30,"name_en":"Silicon-30","name_fa":"سیلیسیم-۳۰","stability":"stable","origin":"natural"}
]'

WHEN 15 THEN '[
{"mass":31,"name_en":"Phosphorus-31","name_fa":"فسفر-۳۱","stability":"stable","origin":"natural"},
{"mass":32,"name_en":"Phosphorus-32","name_fa":"فسفر-۳۲","stability":"radioactive","origin":"synthetic"},
{"mass":33,"name_en":"Phosphorus-33","name_fa":"فسفر-۳۳","stability":"radioactive","origin":"synthetic"}
]'

WHEN 16 THEN '[
{"mass":32,"name_en":"Sulfur-32","name_fa":"گوگرد-۳۲","stability":"stable","origin":"natural"},
{"mass":33,"name_en":"Sulfur-33","name_fa":"گوگرد-۳۳","stability":"stable","origin":"natural"},
{"mass":34,"name_en":"Sulfur-34","name_fa":"گوگرد-۳۴","stability":"stable","origin":"natural"},
{"mass":35,"name_en":"Sulfur-35","name_fa":"گوگرد-۳۵","stability":"radioactive","origin":"synthetic"}
]'

WHEN 17 THEN '[
{"mass":35,"name_en":"Chlorine-35","name_fa":"کلر-۳۵","stability":"stable","origin":"natural"},
{"mass":37,"name_en":"Chlorine-37","name_fa":"کلر-۳۷","stability":"stable","origin":"natural"},
{"mass":36,"name_en":"Chlorine-36","name_fa":"کلر-۳۶","stability":"radioactive","origin":"natural"}
]'

WHEN 18 THEN '[
{"mass":36,"name_en":"Argon-36","name_fa":"آرگون-۳۶","stability":"stable","origin":"natural"},
{"mass":38,"name_en":"Argon-38","name_fa":"آرگون-۳۸","stability":"stable","origin":"natural"},
{"mass":40,"name_en":"Argon-40","name_fa":"آرگون-۴۰","stability":"stable","origin":"natural"}
]'

WHEN 19 THEN '[
{"mass":39,"name_en":"Potassium-39","name_fa":"پتاسیم-۳۹","stability":"stable","origin":"natural"},
{"mass":40,"name_en":"Potassium-40","name_fa":"پتاسیم-۴۰","stability":"radioactive","origin":"natural"},
{"mass":41,"name_en":"Potassium-41","name_fa":"پتاسیم-۴۱","stability":"stable","origin":"natural"}
]'

WHEN 20 THEN '[
{"mass":40,"name_en":"Calcium-40","name_fa":"کلسیم-۴۰","stability":"stable","origin":"natural"},
{"mass":42,"name_en":"Calcium-42","name_fa":"کلسیم-۴۲","stability":"stable","origin":"natural"},
{"mass":43,"name_en":"Calcium-43","name_fa":"کلسیم-۴۳","stability":"stable","origin":"natural"},
{"mass":44,"name_en":"Calcium-44","name_fa":"کلسیم-۴۴","stability":"stable","origin":"natural"},
{"mass":46,"name_en":"Calcium-46","name_fa":"کلسیم-۴۶","stability":"stable","origin":"natural"},
{"mass":48,"name_en":"Calcium-48","name_fa":"کلسیم-۴۸","stability":"stable","origin":"natural"}
]'

WHEN 26 THEN '[
{"mass":54,"name_en":"Iron-54","name_fa":"آهن-۵۴","stability":"stable","origin":"natural"},
{"mass":56,"name_en":"Iron-56","name_fa":"آهن-۵۶","stability":"stable","origin":"natural"},
{"mass":57,"name_en":"Iron-57","name_fa":"آهن-۵۷","stability":"stable","origin":"natural"},
{"mass":58,"name_en":"Iron-58","name_fa":"آهن-۵۸","stability":"stable","origin":"natural"}
]'

WHEN 29 THEN '[
{"mass":63,"name_en":"Copper-63","name_fa":"مس-۶۳","stability":"stable","origin":"natural"},
{"mass":65,"name_en":"Copper-65","name_fa":"مس-۶۵","stability":"stable","origin":"natural"},
{"mass":64,"name_en":"Copper-64","name_fa":"مس-۶۴","stability":"radioactive","origin":"synthetic"}
]'

WHEN 47 THEN '[
{"mass":107,"name_en":"Silver-107","name_fa":"نقره-۱۰۷","stability":"stable","origin":"natural"},
{"mass":109,"name_en":"Silver-109","name_fa":"نقره-۱۰۹","stability":"stable","origin":"natural"}
]'

WHEN 53 THEN '[
{"mass":127,"name_en":"Iodine-127","name_fa":"ید-۱۲۷","stability":"stable","origin":"natural"},
{"mass":129,"name_en":"Iodine-129","name_fa":"ید-۱۲۹","stability":"radioactive","origin":"natural"},
{"mass":131,"name_en":"Iodine-131","name_fa":"ید-۱۳۱","stability":"radioactive","origin":"synthetic"}
]'

WHEN 79 THEN '[
{"mass":197,"name_en":"Gold-197","name_fa":"طلا-۱۹۷","stability":"stable","origin":"natural"},
{"mass":198,"name_en":"Gold-198","name_fa":"طلا-۱۹۸","stability":"radioactive","origin":"synthetic"}
]'

WHEN 82 THEN '[
{"mass":204,"name_en":"Lead-204","name_fa":"سرب-۲۰۴","stability":"stable","origin":"natural"},
{"mass":206,"name_en":"Lead-206","name_fa":"سرب-۲۰۶","stability":"stable","origin":"natural"},
{"mass":207,"name_en":"Lead-207","name_fa":"سرب-۲۰۷","stability":"stable","origin":"natural"},
{"mass":208,"name_en":"Lead-208","name_fa":"سرب-۲۰۸","stability":"stable","origin":"natural"},
{"mass":210,"name_en":"Lead-210","name_fa":"سرب-۲۱۰","stability":"radioactive","origin":"natural"}
]'

WHEN 90 THEN '[
{"mass":232,"name_en":"Thorium-232","name_fa":"توریم-۲۳۲","stability":"radioactive","origin":"natural"},
{"mass":230,"name_en":"Thorium-230","name_fa":"توریم-۲۳۰","stability":"radioactive","origin":"natural"},
{"mass":228,"name_en":"Thorium-228","name_fa":"توریم-۲۲۸","stability":"radioactive","origin":"natural"}
]'

WHEN 92 THEN '[
{"mass":234,"name_en":"Uranium-234","name_fa":"اورانیوم-۲۳۴","stability":"radioactive","origin":"natural"},
{"mass":235,"name_en":"Uranium-235","name_fa":"اورانیوم-۲۳۵","stability":"radioactive","origin":"natural"},
{"mass":238,"name_en":"Uranium-238","name_fa":"اورانیوم-۲۳۸","stability":"radioactive","origin":"natural"},
{"mass":233,"name_en":"Uranium-233","name_fa":"اورانیوم-۲۳۳","stability":"radioactive","origin":"synthetic"}
]'

WHEN 94 THEN '[
{"mass":238,"name_en":"Plutonium-238","name_fa":"پلوتونیم-۲۳۸","stability":"radioactive","origin":"synthetic"},
{"mass":239,"name_en":"Plutonium-239","name_fa":"پلوتونیم-۲۳۹","stability":"radioactive","origin":"both"},
{"mass":240,"name_en":"Plutonium-240","name_fa":"پلوتونیم-۲۴۰","stability":"radioactive","origin":"both"},
{"mass":241,"name_en":"Plutonium-241","name_fa":"پلوتونیم-۲۴۱","stability":"radioactive","origin":"both"}
]'

WHEN 118 THEN '[
{"mass":294,"name_en":"Oganesson-294","name_fa":"اوگانسون-۲۹۴","stability":"radioactive","origin":"synthetic"}
]'

ELSE '[]'
END

WHERE id BETWEEN 1 AND 118;