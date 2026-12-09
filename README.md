# Қызметкерлердің кестесін ескере отырып, университеттің тұрақ орындарын жоспарлаудың интеллектуалды жүйесі

Автор: Ермекұлы Қуаныш, ВтиПО ук 25-5

## Мәселе

Университет аумағындағы тұрақ орындары шектеулі, ал қызметкерлердің жұмыс кестесі әртүрлі болғандықтан, орындар біркелкі пайдаланылмайды: бір уақытта тығыздық пайда болады, басқа уақытта орындар бос тұрады. Жүйе қызметкердің кестесін ескеріп, тұрақ орнын алдын ала жоспарлайды және брондайды. Ол университет қызметкерлеріне және тұрақты басқаратын әкімшілікке керек.

## Акторлар

* Қызметкер
* Әкімші (тұрақ орындарын және брондауларды басқарады)

## Талаптар

### Функционалдық

1. Жүйе қызметкердің жұмыс кестесін ескеріп, келу уақытын анықтауы керек
2. Жүйе таңдалған күні бос тұрақ орындарын көрсетуі керек
3. Жүйе қызметкерге оңтайлы орынды ұсынып, брондауды сақтауы керек
4. Орын жоқ болса, жүйе қызметкерді күту тізіміне қосуы керек

### Функционалдық емес

1. ...

## Диаграммалар

### 1\. Use Case

<!-- кейін толтырылады: diagrams/01-usecase.png -->

### 2\. Class

<!-- кейін толтырылады: diagrams/02-class.png -->

### 3\. Activity: Тұрақ орнын брондау

<img src="diagrams/03-activity.png" alt="Activity" width="600">

### 4\. Sequence: Тұрақ орнын брондау

<img src="diagrams/04-sequence.png" alt="Sequence" width="800">


### 5. ER диаграммасы

![ER](diagrams/05-er.png)

Деректер қоры: db/schema.sql, db/queries.sql

### 6. Архитектура (C4)

![Context](diagrams/05-c4-context.png)
![Container](diagrams/05-c4-container.png)

### 7. Интерфейс
Figma: https://www.figma.com/proto/LJBrVsJsAyaYZAW9AB4zFn/%D0%B4%D0%B8%D0%BF%D0%BB%D0%BE%D0%BC-%D0%BF%D0%B0%D1%80%D0%BA%D0%B8%D0%BD%D0%B3?node-id=0-1&t=RoexIUU49xRcSMGc-1

![Экран 1](diagrams/ui/01_Login.svg)
![Экран 2](diagrams/ui/02_Dashboard_AI.svg)
![Экран 3](diagrams/ui/03_Parking_Map.svg)
![Экран 4](diagrams/ui/04_QR_Pass.svg)
![Экран 5](diagrams/ui/05_Waitlist_AI.svg)
![Экран 6](diagrams/ui/06_My_Vehicles.svg)
![Экран 7](diagrams/ui/07_Guard_KPP.svg)
![Экран 8](diagrams/ui/08_Admin_Analytics.svg)

### 8. Сапа

Тест-кейстер: [tests.md](docs/tests.md)

Жобалау үлгісі (Strategy), қауіпсіздік (STRIDE), өнімділік талаптары: [quality.md](docs/quality.md)

Жобалау үлгісінің коды: [code/SpotAllocationStrategy.php](code/SpotAllocationStrategy.php)
