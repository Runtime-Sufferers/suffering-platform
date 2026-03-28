-- skill nodes

insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('core', '0 Знаний', 'Точка отсчёта. Отсюда начинается путь универсального инженера.', '◈', 'core', 0, 50, 0) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('think', 'Мышление', 'Мета-навык: учиться, анализировать, проектировать и решать задачи.', '🧠', 'fundamental', 1, 50, 1) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('math', 'Математика', 'Язык точности: алгебра, геометрия, статистика — фундамент всего.', '📐', 'fundamental', 1, 50, 2) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('physics', 'Физика', 'Законы природы: механика, термодинамика, электромагнетизм.', '⚛️', 'fundamental', 1, 50, 3) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('matter', 'Вещество', 'Из чего сделан мир: металлы, полимеры, химия материалов.', '🧪', 'fundamental', 1, 50, 4) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('energy', 'Энергия', 'Электричество, тепло, механическая энергия — управление мощью.', '⚡', 'fundamental', 1, 50, 5) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('digital', 'Цифровой мир', 'Код, электроника, сигналы — язык современных машин.', '💻', 'fundamental', 1, 50, 6) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('ch_sys_think', 'Системное мышление', 'Контуры обратной связи, потоки, архитектура сложных систем.', '🕸️', 'practical', 2, 100, 7) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('ch_critical', 'Критическое мышление', 'Анализ аргументов, когнитивные искажения, оценка источников, логика.', '🔎', 'practical', 2, 100, 8) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('ch_eng_think', 'Инженерное мышление', 'Problem solving: ТРИЗ, 5 "почему", дерево отказов, инженерный метод.', '💡', 'practical', 2, 100, 9) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('ch_mental', 'Модели мышления', 'Первые принципы, инверсия, фреймворки для понимания сложных систем.', '🧩', 'practical', 2, 100, 10) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('ch_creative', 'Креативное мышление', 'Латеральное мышление, SCAMPER, мозговой штурм, нестандартные решения.', '🎨', 'practical', 2, 100, 11) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('algebra', 'Алгебра', 'Уравнения, функции, матрицы, линейные системы.', '🔢', 'practical', 2, 100, 12) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('geometry', 'Геометрия', 'Пространство, форма, координатные системы, векторы.', '📏', 'practical', 2, 100, 13) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('stats', 'Статистика', 'Вероятность, выборки, регрессия, анализ данных.', '📊', 'practical', 2, 100, 14) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('mech_phys', 'Механика', 'Сила, движение, моменты, работа и энергия.', '⚙️', 'practical', 2, 100, 15) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('thermo', 'Термодинамика', 'Теплота, энтропия, термодинамические циклы, фазовые переходы.', '🌡️', 'practical', 2, 100, 16) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('electromag', 'Электромагнетизм', 'Поля, волны, индукция, законы Максвелла.', '🔮', 'practical', 2, 100, 17) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('metals', 'Металлы', 'Сталь, алюминий, медь, сплавы — свойства, обработка, применение.', '🪨', 'practical', 2, 100, 18) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('polymers', 'Полимеры', 'Пластики, резина, волокна, клеи, синтетические материалы.', '🧴', 'practical', 2, 100, 19) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('chemistry', 'Химия', 'Реакции, pH, электрохимия, составы покрытий и адгезивов.', '⚗️', 'practical', 2, 100, 20) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('electrical', 'Электрика', 'Цепи, законы Кирхгофа, трансформаторы, электрические машины.', '🔌', 'practical', 2, 100, 21) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('thermal_eng', 'Теплотехника', 'Теплообменники, котлы, трубопроводы, теплоизоляция.', '♨️', 'practical', 2, 100, 22) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('mech_energy', 'Мех. энергия', 'Двигатели, турбины, приводы, аккумуляторы механической энергии.', '🔄', 'practical', 2, 100, 23) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('programming', 'Программирование', 'Алгоритмы, структуры данных, языки: C/C++, Python, JavaScript.', '👨‍💻', 'practical', 2, 100, 24) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('electronics', 'Электроника', 'Компоненты, схемотехника, пайка, печатные платы.', '🔋', 'practical', 2, 100, 25) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('signals', 'Сигналы', 'Датчики, аналогово-цифровое преобразование, протоколы передачи.', '📡', 'practical', 2, 100, 26) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('systems_thinking', 'Системный анализ', 'Контуры обратной связи, потоки, архитектура сложных систем.', '🕸️', 'system', 3, 150, 27) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('tech_drawing', 'Техн. чертежи', 'Проекции, допуски, посадки, ЕСКД, ISO, технические стандарты.', '✏️', 'system', 3, 150, 28) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('logic', 'Логика и аргументация', 'Дедукция, индукция, силлогизмы, ошибки в аргументах.', '⚖️', 'system', 3, 150, 29) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('bias_awareness', 'Когнитивные искажения', 'Подтверждение, доступность, иллюзия знания — как обходить ловушки мышления.', '🧠', 'system', 3, 150, 30) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('problem_solving', 'Решение задач', 'ТРИЗ, 5 "почему", дерево отказов, инженерный метод.', '💡', 'system', 3, 150, 31) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('prototyping', 'Прототипирование', 'Быстрый MVP, итерации, валидация идеи на железе.', '🔨', 'system', 3, 150, 32) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('mental_models', 'Ментальные модели', 'Первые принципы, инверсия, фреймворки для понимания сложных систем.', '🧩', 'system', 3, 150, 33) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('documentation', 'Документация', 'ТЗ, ТУ, ТО, паспорта изделий, инструкции по эксплуатации.', '📄', 'system', 3, 150, 34) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('lateral_thinking', 'Латеральное мышление', 'SCAMPER, случайный вход, провокация — разрыв шаблонов для новых идей.', '🌀', 'system', 3, 150, 35) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('brainstorming', 'Генерация идей', 'Мозговой штурм, майндмэппинг, морфологический анализ, синектика.', '⚡', 'system', 3, 150, 36) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('linear_algebra', 'Линейная алгебра', 'Матрицы, определители, собственные значения, преобразования.', '⊞', 'system', 3, 150, 37) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('diff_equations', 'Диф. уравнения', 'ОДУ, системы уравнений, численные методы решения.', '∫', 'system', 3, 150, 38) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('trigonometry', 'Тригонометрия', 'Функции, формулы, применение в механике, оптике, навигации.', '△', 'system', 3, 150, 39) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('vectors', 'Векторы и тензоры', 'Скалярные и векторные поля, градиент, дивергенция, ротор.', '→', 'system', 3, 150, 40) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('probability', 'Теория вероятностей', 'Распределения, стат. гипотезы, надёжность, риски.', '🎲', 'system', 3, 150, 41) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('data_analysis', 'Анализ данных', 'Регрессия, кластеризация, визуализация, Excel/Python.', '📈', 'system', 3, 150, 42) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('statics', 'Статика', 'Равновесие сил, моментов, расчёт конструкций на нагрузки.', '⚖️', 'system', 3, 150, 43) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('dynamics', 'Динамика', 'Движение, инерция, вибрации, удар, усталостные нагрузки.', '🌀', 'system', 3, 150, 44) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('heat_transfer', 'Теплопередача', 'Теплопроводность, конвекция, излучение, термическое сопротивление.', '🔥', 'system', 3, 150, 45) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('fluid_mech', 'Гидродинамика', 'Уравнение Бернулли, вязкость, турбулентность, гидравлические цепи.', '💧', 'system', 3, 150, 46) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('wave_optics', 'Волны и оптика', 'ЭМ спектр, интерференция, лазеры, волноводы, антенны.', '🌊', 'system', 3, 150, 47) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('em_fields', 'ЭМ поля', 'Индукция, трансформаторы, экранирование, EMC.', '🧲', 'system', 3, 150, 48) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('metalworking', 'Металлообработка', 'Токарное, фрезерное, сварка, слесарное, ЧПУ-обработка.', '🔩', 'system', 3, 150, 49) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('metallurgy', 'Металлургия', 'Термообработка, закалка, отжиг, легирование, стали и сплавы.', '⛏️', 'system', 3, 150, 50) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('plastic_proc', 'Обраб. пластиков', 'Литьё под давлением, экструзия, 3D-печать, формовка.', '🧱', 'system', 3, 150, 51) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('composites', 'Композиты', 'Углеволокно, стеклопластик, сэндвич-конструкции, намотка.', '🪵', 'system', 3, 150, 52) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('corrosion', 'Коррозия и защита', 'Механизмы коррозии, покрытия, катодная защита, ингибиторы.', '🛡️', 'system', 3, 150, 53) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('lubricants', 'Смазочные матер.', 'Масла, смазки, присадки, трение и износ, трибология.', '🛢️', 'system', 3, 150, 54) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('power_systems', 'Силовая электрика', 'Высокое напряжение, силовые кабели, щиты, ПЧ, двигатели.', '🏭', 'system', 3, 150, 55) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('wiring', 'Монтаж и кабели', 'Кабельные трассы, клеммники, маркировка, ПУЭ, безопасность.', '🔧', 'system', 3, 150, 56) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('hvac', 'Вентиляция', 'HVAC, кондиционирование, воздушный баланс, фильтрация.', '❄️', 'system', 3, 150, 57) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('heat_exchange', 'Теплообменники', 'Пластинчатые, кожухотрубные, расчёт теплообмена, обвязка.', '🌡️', 'system', 3, 150, 58) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('engines', 'Двигатели', 'ДВС, электродвигатели, гидромоторы, характеристики, КПД.', '🚂', 'system', 3, 150, 59) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('transmissions', 'Передачи', 'Зубчатые, ременные, цепные, червячные — расчёт и выбор.', '⚙️', 'system', 3, 150, 60) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('algorithms', 'Алгоритмы', 'Сортировка, поиск, графы, сложность, задачи оптимизации.', '🧮', 'system', 3, 150, 61) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('embedded', 'Встраив. системы', 'Arduino, STM32, ESP32, RTOS, периферия, прерывания.', '🖥️', 'system', 3, 150, 62) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('analog', 'Аналог. электрон.', 'ОУ, фильтры, источники питания, АЦП/ЦАП, усилители.', '📻', 'system', 3, 150, 63) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('digital_circuits', 'Цифр. электрон.', 'Логические схемы, FPGA, память, шины, микросхемы.', '💾', 'system', 3, 150, 64) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('sensors', 'Датчики', 'Температура, давление, ток, энкодеры, IMU, калибровка.', '🌡️', 'system', 3, 150, 65) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('protocols', 'Протоколы', 'UART, SPI, I2C, CAN, Modbus, MQTT, промышленные сети.', '📶', 'system', 3, 150, 66) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('cad_cam', 'CAD / CAM', 'SolidWorks, Fusion 360, FreeCAD, САПР, генерация управляющих программ.', '🖊️', 'advanced', 4, 250, 67) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('mechatronics', 'Мехатроника', 'Синтез механики, электроники и ПО в единой системе.', '🤖', 'advanced', 4, 250, 68) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('automation', 'Автоматизация', 'ПЛК, сервоприводы, SCADA, промышленная автоматика.', '🏗️', 'advanced', 4, 250, 69) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('iot', 'IoT', 'Подключённые устройства, облако, телеметрия, edge computing.', '🌐', 'advanced', 4, 250, 70) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('diagnostics', 'Диагностика', 'Поиск неисправностей, осциллограф, вибродиагностика, RCA.', '🔍', 'advanced', 4, 250, 71) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('manufacturing', 'Производство', 'Технологические процессы, допуски, ЧПУ, литьё, серийное производство.', '🔩', 'advanced', 4, 250, 72) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('structural_eng', 'Конструирование', 'Прочностной расчёт, МКЭ, конструкции из металла и композитов.', '🏗️', 'advanced', 4, 250, 73) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('power_eng', 'Силовая инженерия', 'Электростанции, ИБП, ВИЭ, проектирование энергосистем.', '⚡', 'advanced', 4, 250, 74) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('control_systems', 'Теория управления', 'ПИД, обратная связь, устойчивость, синтез регуляторов, Model Predictive Control.', '🎛️', 'advanced', 4, 250, 75) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('data_eng', 'Инженерия данных', 'Сбор, обработка, хранение и визуализация инженерных данных.', '📊', 'advanced', 4, 250, 76) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('materials_eng', 'Матер. инженерия', 'Выбор материала по задаче, испытания, сертификация, отказоустойчивость.', '🔬', 'advanced', 4, 250, 77) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('field_eng', 'Полевые решения', 'Автономная работа, ремонт в условиях ограниченных ресурсов, импровизация.', '🏕️', 'advanced', 4, 250, 78) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('robotics', 'Робототехника', 'Конструирование роботов: манипуляторы, мобильные платформы, дроны.', '🤖', 'endgame', 5, 500, 79) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('smart_factory', 'Умное производство', 'Industry 4.0: цифровой двойник, предиктивное ТО, умный цех.', '🏭', 'endgame', 5, 500, 80) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('green_tech', 'Зелёные технологии', 'ВИЭ, энергоэффективность, устойчивое проектирование, декарбонизация.', '🌱', 'endgame', 5, 500, 81) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('universal_eng', 'Универсальный инженер', 'Мастер на все руки: от идеи до готового изделия, от схемы до запуска.', '⭐', 'endgame', 5, 500, 82) on conflict (id) do nothing;
insert into skill_nodes(id, title, description, icon, type, level, rewards_xp, sort_order) values ('inventor', 'Изобретатель', 'Создание принципиально новых устройств и технологий. Патенты. Прорывы.', '💎', 'endgame', 5, 500, 83) on conflict (id) do nothing;

-- edges
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-think', 'think', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-math', 'math', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-physics', 'physics', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-matter', 'matter', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-energy', 'energy', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-core-digital', 'digital', 'core', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-think-ch_sys_think', 'ch_sys_think', 'think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-think-ch_critical', 'ch_critical', 'think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-think-ch_eng_think', 'ch_eng_think', 'think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-think-ch_mental', 'ch_mental', 'think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-think-ch_creative', 'ch_creative', 'think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-math-algebra', 'algebra', 'math', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-math-geometry', 'geometry', 'math', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-math-stats', 'stats', 'math', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-physics-mech_phys', 'mech_phys', 'physics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-physics-thermo', 'thermo', 'physics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-physics-electromag', 'electromag', 'physics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-matter-metals', 'metals', 'matter', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-matter-polymers', 'polymers', 'matter', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-matter-chemistry', 'chemistry', 'matter', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-energy-electrical', 'electrical', 'energy', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-energy-thermal_eng', 'thermal_eng', 'energy', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-energy-mech_energy', 'mech_energy', 'energy', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-digital-programming', 'programming', 'digital', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-digital-electronics', 'electronics', 'digital', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-digital-signals', 'signals', 'digital', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_sys_think-systems_thinking', 'systems_thinking', 'ch_sys_think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_sys_think-tech_drawing', 'tech_drawing', 'ch_sys_think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_critical-logic', 'logic', 'ch_critical', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_critical-bias_awareness', 'bias_awareness', 'ch_critical', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_eng_think-problem_solving', 'problem_solving', 'ch_eng_think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_eng_think-prototyping', 'prototyping', 'ch_eng_think', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_mental-mental_models', 'mental_models', 'ch_mental', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_mental-documentation', 'documentation', 'ch_mental', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_creative-lateral_thinking', 'lateral_thinking', 'ch_creative', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-ch_creative-brainstorming', 'brainstorming', 'ch_creative', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-algebra-linear_algebra', 'linear_algebra', 'algebra', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-algebra-diff_equations', 'diff_equations', 'algebra', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-geometry-trigonometry', 'trigonometry', 'geometry', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-geometry-vectors', 'vectors', 'geometry', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-stats-probability', 'probability', 'stats', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-stats-data_analysis', 'data_analysis', 'stats', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mech_phys-statics', 'statics', 'mech_phys', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mech_phys-dynamics', 'dynamics', 'mech_phys', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-thermo-heat_transfer', 'heat_transfer', 'thermo', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-thermo-fluid_mech', 'fluid_mech', 'thermo', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electromag-wave_optics', 'wave_optics', 'electromag', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electromag-em_fields', 'em_fields', 'electromag', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-metals-metalworking', 'metalworking', 'metals', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-metals-metallurgy', 'metallurgy', 'metals', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-polymers-plastic_proc', 'plastic_proc', 'polymers', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-polymers-composites', 'composites', 'polymers', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-chemistry-corrosion', 'corrosion', 'chemistry', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-chemistry-lubricants', 'lubricants', 'chemistry', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electrical-power_systems', 'power_systems', 'electrical', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electrical-wiring', 'wiring', 'electrical', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-thermal_eng-hvac', 'hvac', 'thermal_eng', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-thermal_eng-heat_exchange', 'heat_exchange', 'thermal_eng', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mech_energy-engines', 'engines', 'mech_energy', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mech_energy-transmissions', 'transmissions', 'mech_energy', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-programming-algorithms', 'algorithms', 'programming', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-programming-embedded', 'embedded', 'programming', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electronics-analog', 'analog', 'electronics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-electronics-digital_circuits', 'digital_circuits', 'electronics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-signals-sensors', 'sensors', 'signals', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-signals-protocols', 'protocols', 'signals', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-tech_drawing-cad_cam', 'cad_cam', 'tech_drawing', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-systems_thinking-cad_cam', 'cad_cam', 'systems_thinking', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-dynamics-mechatronics', 'mechatronics', 'dynamics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-digital_circuits-mechatronics', 'mechatronics', 'digital_circuits', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-embedded-mechatronics', 'mechatronics', 'embedded', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-embedded-automation', 'automation', 'embedded', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-sensors-automation', 'automation', 'sensors', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-transmissions-automation', 'automation', 'transmissions', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-protocols-iot', 'iot', 'protocols', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-embedded-iot', 'iot', 'embedded', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-sensors-iot', 'iot', 'sensors', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-sensors-diagnostics', 'diagnostics', 'sensors', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-problem_solving-diagnostics', 'diagnostics', 'problem_solving', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-dynamics-diagnostics', 'diagnostics', 'dynamics', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-metalworking-manufacturing', 'manufacturing', 'metalworking', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-cad_cam-manufacturing', 'manufacturing', 'cad_cam', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-prototyping-manufacturing', 'manufacturing', 'prototyping', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-statics-structural_eng', 'structural_eng', 'statics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-composites-structural_eng', 'structural_eng', 'composites', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-cad_cam-structural_eng', 'structural_eng', 'cad_cam', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-power_systems-power_eng', 'power_eng', 'power_systems', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-engines-power_eng', 'power_eng', 'engines', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-heat_exchange-power_eng', 'power_eng', 'heat_exchange', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-diff_equations-control_systems', 'control_systems', 'diff_equations', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mechatronics-control_systems', 'control_systems', 'mechatronics', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-sensors-control_systems', 'control_systems', 'sensors', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-algorithms-data_eng', 'data_eng', 'algorithms', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-data_analysis-data_eng', 'data_eng', 'data_analysis', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-protocols-data_eng', 'data_eng', 'protocols', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-composites-materials_eng', 'materials_eng', 'composites', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-metallurgy-materials_eng', 'materials_eng', 'metallurgy', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-corrosion-materials_eng', 'materials_eng', 'corrosion', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-problem_solving-field_eng', 'field_eng', 'problem_solving', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-diagnostics-field_eng', 'field_eng', 'diagnostics', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-prototyping-field_eng', 'field_eng', 'prototyping', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-mechatronics-robotics', 'robotics', 'mechatronics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-control_systems-robotics', 'robotics', 'control_systems', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-iot-robotics', 'robotics', 'iot', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-automation-smart_factory', 'smart_factory', 'automation', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-manufacturing-smart_factory', 'smart_factory', 'manufacturing', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-data_eng-smart_factory', 'smart_factory', 'data_eng', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-power_eng-green_tech', 'green_tech', 'power_eng', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-materials_eng-green_tech', 'green_tech', 'materials_eng', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-hvac-green_tech', 'green_tech', 'hvac', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-field_eng-universal_eng', 'universal_eng', 'field_eng', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-structural_eng-universal_eng', 'universal_eng', 'structural_eng', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-systems_thinking-universal_eng', 'universal_eng', 'systems_thinking', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-robotics-inventor', 'inventor', 'robotics', true) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-materials_eng-inventor', 'inventor', 'materials_eng', false) on conflict (id) do nothing;
insert into skill_node_parents(id, child_id, parent_id, is_primary) values ('e-control_systems-inventor', 'inventor', 'control_systems', false) on conflict (id) do nothing;

-- materials
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('d1de54d9-55e2-58ee-91fa-0bea6fd2ab2a', 'core', 'text', '0 Знаний — базовый материал', '# 0 Знаний

Стартовая точка дерева навыков.

- Изучи связанные ноды
- Выбери направление развития
- Продвигайся по квестам
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('4b23912c-f4f7-571f-83d5-a71301c7e52f', 'think', 'text', 'Мышление — базовый материал', '# Мышление

Мета-навык: учиться, анализировать, проектировать и решать задачи.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('3b515b53-03d9-5b73-91cf-04c2f0734380', 'math', 'text', 'Математика — базовый материал', '# Математика

Язык точности: алгебра, геометрия, статистика — фундамент всего.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('71f3d2b3-eb39-593f-b192-e41507901b25', 'physics', 'text', 'Физика — базовый материал', '# Физика

Законы природы: механика, термодинамика, электромагнетизм.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('7a5f5e11-2af1-544d-aed2-0da7b52e1cb6', 'matter', 'text', 'Вещество — базовый материал', '# Вещество

Из чего сделан мир: металлы, полимеры, химия материалов.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('9d84f7fb-70b6-56f8-be90-0f9a74df293b', 'energy', 'text', 'Энергия — базовый материал', '# Энергия

Электричество, тепло, механическая энергия — управление мощью.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('a49f435f-9838-51d3-b439-518d205f1646', 'digital', 'text', 'Цифровой мир — базовый материал', '# Цифровой мир

Код, электроника, сигналы — язык современных машин.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('8acf50b9-a923-5762-bce5-dbed7189df7e', 'ch_sys_think', 'text', 'Системное мышление — базовый материал', '# Системное мышление

Контуры обратной связи, потоки, архитектура сложных систем.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('6938208e-248d-5c11-8f86-fc0e2a12c5ed', 'ch_critical', 'text', 'Критическое мышление — базовый материал', '# Критическое мышление

Анализ аргументов, когнитивные искажения, оценка источников, логика.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('55f7f92e-d8ea-5c57-b650-c2c003892456', 'ch_eng_think', 'text', 'Инженерное мышление — базовый материал', '# Инженерное мышление

Problem solving: ТРИЗ, 5 "почему", дерево отказов, инженерный метод.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('cd009f91-a492-596e-a788-5f3cbfa10383', 'ch_mental', 'text', 'Модели мышления — базовый материал', '# Модели мышления

Первые принципы, инверсия, фреймворки для понимания сложных систем.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('8cc4b880-e102-5d7e-9fb5-3000f1e6cf8d', 'ch_creative', 'text', 'Креативное мышление — базовый материал', '# Креативное мышление

Латеральное мышление, SCAMPER, мозговой штурм, нестандартные решения.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('7ae5c5fa-b84b-5060-b300-d7c148a0118e', 'algebra', 'text', 'Алгебра — базовый материал', '# Алгебра

Уравнения, функции, матрицы, линейные системы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('e8add4b6-9312-5555-a44f-2f6b611b51cc', 'geometry', 'text', 'Геометрия — базовый материал', '# Геометрия

Пространство, форма, координатные системы, векторы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('dc37eb05-be27-5f71-9810-8f300a2f3e04', 'stats', 'text', 'Статистика — базовый материал', '# Статистика

Вероятность, выборки, регрессия, анализ данных.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('5e329262-3311-5a3f-a0f6-5aa8deabcbed', 'mech_phys', 'text', 'Механика — базовый материал', '# Механика

Сила, движение, моменты, работа и энергия.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('0a2e597c-d1ae-53e5-9b66-0aff330f0790', 'thermo', 'text', 'Термодинамика — базовый материал', '# Термодинамика

Теплота, энтропия, термодинамические циклы, фазовые переходы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('05ef815c-1020-5209-9416-c75602bf3b81', 'electromag', 'text', 'Электромагнетизм — базовый материал', '# Электромагнетизм

Поля, волны, индукция, законы Максвелла.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1deb6e8c-606a-5218-9770-be92f3996361', 'metals', 'text', 'Металлы — базовый материал', '# Металлы

Сталь, алюминий, медь, сплавы — свойства, обработка, применение.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1c8de52a-80f6-5128-91d6-6fde872ead12', 'polymers', 'text', 'Полимеры — базовый материал', '# Полимеры

Пластики, резина, волокна, клеи, синтетические материалы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('e22fdda3-3c0d-5671-b198-04dc347d4ec3', 'chemistry', 'text', 'Химия — базовый материал', '# Химия

Реакции, pH, электрохимия, составы покрытий и адгезивов.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('854a714f-90ea-5c34-9113-45039934e4ac', 'electrical', 'text', 'Электрика — базовый материал', '# Электрика

Цепи, законы Кирхгофа, трансформаторы, электрические машины.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1ef55793-60a7-5363-aac0-03b3dbaf8a8c', 'thermal_eng', 'text', 'Теплотехника — базовый материал', '# Теплотехника

Теплообменники, котлы, трубопроводы, теплоизоляция.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('7422b89e-2bea-5ca1-acda-647313c8457b', 'mech_energy', 'text', 'Мех. энергия — базовый материал', '# Мех. энергия

Двигатели, турбины, приводы, аккумуляторы механической энергии.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('ee13f8d9-6fbe-5ab2-82fa-fbbd0863bb8e', 'programming', 'text', 'Программирование — базовый материал', '# Программирование

Алгоритмы, структуры данных, языки: C/C++, Python, JavaScript.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('498907a9-ca59-5cd6-8de6-58570494a821', 'electronics', 'text', 'Электроника — базовый материал', '# Электроника

Компоненты, схемотехника, пайка, печатные платы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('63f784d6-acb2-5ac2-bf5f-4ada58eadb6f', 'signals', 'text', 'Сигналы — базовый материал', '# Сигналы

Датчики, аналогово-цифровое преобразование, протоколы передачи.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('b54d3df5-7942-5f50-84a1-0bb61b9674e7', 'systems_thinking', 'text', 'Системный анализ — базовый материал', '# Системный анализ

Контуры обратной связи, потоки, архитектура сложных систем.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('bd907fed-fe71-5112-914a-104d55fc61b1', 'tech_drawing', 'text', 'Техн. чертежи — базовый материал', '# Техн. чертежи

Проекции, допуски, посадки, ЕСКД, ISO, технические стандарты.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('6843cc5a-d6a2-5de5-a06b-192e47cdac90', 'logic', 'text', 'Логика и аргументация — базовый материал', '# Логика и аргументация

Дедукция, индукция, силлогизмы, ошибки в аргументах.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('ce578ab4-2a83-568e-b5ef-62c0179b8528', 'bias_awareness', 'text', 'Когнитивные искажения — базовый материал', '# Когнитивные искажения

Подтверждение, доступность, иллюзия знания — как обходить ловушки мышления.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('79eb3c29-b101-5ef5-bd59-c08e141d8ff7', 'problem_solving', 'text', 'Решение задач — базовый материал', '# Решение задач

ТРИЗ, 5 "почему", дерево отказов, инженерный метод.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('9ae80cf6-446c-51d4-8de8-595f224b3126', 'prototyping', 'text', 'Прототипирование — базовый материал', '# Прототипирование

Быстрый MVP, итерации, валидация идеи на железе.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('716ddad1-6a2d-5f57-8a38-c987047bfae4', 'mental_models', 'text', 'Ментальные модели — базовый материал', '# Ментальные модели

Первые принципы, инверсия, фреймворки для понимания сложных систем.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('ed032d55-7d09-5a31-9d85-e3a72ebdaa3a', 'documentation', 'text', 'Документация — базовый материал', '# Документация

ТЗ, ТУ, ТО, паспорта изделий, инструкции по эксплуатации.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('2430ba14-f790-5d6d-a441-bf5e96d0cc8b', 'lateral_thinking', 'text', 'Латеральное мышление — базовый материал', '# Латеральное мышление

SCAMPER, случайный вход, провокация — разрыв шаблонов для новых идей.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('c48f011d-69df-51c7-a1ab-d0182dbf65c4', 'brainstorming', 'text', 'Генерация идей — базовый материал', '# Генерация идей

Мозговой штурм, майндмэппинг, морфологический анализ, синектика.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('9304fe45-e628-56c1-95fc-27926ea08382', 'linear_algebra', 'text', 'Линейная алгебра — базовый материал', '# Линейная алгебра

Матрицы, определители, собственные значения, преобразования.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('a73f92a0-f8d7-5633-b9c2-4d5596b353c1', 'diff_equations', 'text', 'Диф. уравнения — базовый материал', '# Диф. уравнения

ОДУ, системы уравнений, численные методы решения.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('97082f76-b624-5482-9d12-1cbfbefefd84', 'trigonometry', 'text', 'Тригонометрия — базовый материал', '# Тригонометрия

Функции, формулы, применение в механике, оптике, навигации.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('2747730e-f47f-53c7-bed0-df08bbcb825a', 'vectors', 'text', 'Векторы и тензоры — базовый материал', '# Векторы и тензоры

Скалярные и векторные поля, градиент, дивергенция, ротор.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('361c6dc9-9d35-5f7b-b7bd-04465160ab0b', 'probability', 'text', 'Теория вероятностей — базовый материал', '# Теория вероятностей

Распределения, стат. гипотезы, надёжность, риски.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('136956ed-d5b5-52fd-b097-d5fb767f8e35', 'data_analysis', 'text', 'Анализ данных — базовый материал', '# Анализ данных

Регрессия, кластеризация, визуализация, Excel/Python.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('a2b3575e-cee0-5a0a-88d6-4a542e9f1594', 'statics', 'text', 'Статика — базовый материал', '# Статика

Равновесие сил, моментов, расчёт конструкций на нагрузки.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('f6a0e493-7482-583c-b2ed-6eb7fef3521a', 'dynamics', 'text', 'Динамика — базовый материал', '# Динамика

Движение, инерция, вибрации, удар, усталостные нагрузки.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('f769b175-deba-544e-8543-5815797918f7', 'heat_transfer', 'text', 'Теплопередача — базовый материал', '# Теплопередача

Теплопроводность, конвекция, излучение, термическое сопротивление.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('95725422-3727-5f55-b71c-3de194853ad9', 'fluid_mech', 'text', 'Гидродинамика — базовый материал', '# Гидродинамика

Уравнение Бернулли, вязкость, турбулентность, гидравлические цепи.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('186c57da-a6f7-544c-af92-65e954a4ed8e', 'wave_optics', 'text', 'Волны и оптика — базовый материал', '# Волны и оптика

ЭМ спектр, интерференция, лазеры, волноводы, антенны.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('dcbd8bce-19d0-5592-ac0c-25243b186c3a', 'em_fields', 'text', 'ЭМ поля — базовый материал', '# ЭМ поля

Индукция, трансформаторы, экранирование, EMC.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('e7636601-5429-57a1-a7ae-52d0704739e5', 'metalworking', 'text', 'Металлообработка — базовый материал', '# Металлообработка

Токарное, фрезерное, сварка, слесарное, ЧПУ-обработка.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('a7f35572-61a0-546f-8791-275473b0f320', 'metallurgy', 'text', 'Металлургия — базовый материал', '# Металлургия

Термообработка, закалка, отжиг, легирование, стали и сплавы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1bb2ba09-6119-5c51-b8fc-59406f7a4d7d', 'plastic_proc', 'text', 'Обраб. пластиков — базовый материал', '# Обраб. пластиков

Литьё под давлением, экструзия, 3D-печать, формовка.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('84335d72-1ac4-5614-b790-dacbffeb316a', 'composites', 'text', 'Композиты — базовый материал', '# Композиты

Углеволокно, стеклопластик, сэндвич-конструкции, намотка.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('57acedcb-5767-5e2d-87e9-5b54409b6e37', 'corrosion', 'text', 'Коррозия и защита — базовый материал', '# Коррозия и защита

Механизмы коррозии, покрытия, катодная защита, ингибиторы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('6926a51e-43f7-5e13-bc59-0913523dab64', 'lubricants', 'text', 'Смазочные матер. — базовый материал', '# Смазочные матер.

Масла, смазки, присадки, трение и износ, трибология.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('06e698d6-6b32-5d29-93c0-f61d87b3f063', 'power_systems', 'text', 'Силовая электрика — базовый материал', '# Силовая электрика

Высокое напряжение, силовые кабели, щиты, ПЧ, двигатели.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('3ef94b19-1786-5850-b382-633601bc4a2c', 'wiring', 'text', 'Монтаж и кабели — базовый материал', '# Монтаж и кабели

Кабельные трассы, клеммники, маркировка, ПУЭ, безопасность.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('dd4da37e-afe5-5120-86d8-a47d4064b4df', 'hvac', 'text', 'Вентиляция — базовый материал', '# Вентиляция

HVAC, кондиционирование, воздушный баланс, фильтрация.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('6884861f-0afd-5c86-86eb-bb006ee1d6a6', 'heat_exchange', 'text', 'Теплообменники — базовый материал', '# Теплообменники

Пластинчатые, кожухотрубные, расчёт теплообмена, обвязка.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1a5eafb7-6c63-5766-80d4-cf8f7bf54a2f', 'engines', 'text', 'Двигатели — базовый материал', '# Двигатели

ДВС, электродвигатели, гидромоторы, характеристики, КПД.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('82eb094f-1af1-51f9-b104-ccabdb0bb420', 'transmissions', 'text', 'Передачи — базовый материал', '# Передачи

Зубчатые, ременные, цепные, червячные — расчёт и выбор.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('76572739-af75-5e4c-8ea0-2f6d1d2143b9', 'algorithms', 'text', 'Алгоритмы — базовый материал', '# Алгоритмы

Сортировка, поиск, графы, сложность, задачи оптимизации.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('e27b89f6-66f7-5a56-b25d-0b39230f1394', 'embedded', 'text', 'Встраив. системы — базовый материал', '# Встраив. системы

Arduino, STM32, ESP32, RTOS, периферия, прерывания.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('67d9b7a7-4f52-5cb5-8b42-223be5cc77d6', 'analog', 'text', 'Аналог. электрон. — базовый материал', '# Аналог. электрон.

ОУ, фильтры, источники питания, АЦП/ЦАП, усилители.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('ec5c4ff0-f00b-5530-aafe-5148f95b20b7', 'digital_circuits', 'text', 'Цифр. электрон. — базовый материал', '# Цифр. электрон.

Логические схемы, FPGA, память, шины, микросхемы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('aec23cc0-03e7-57be-83d9-1353c13c2fe2', 'sensors', 'text', 'Датчики — базовый материал', '# Датчики

Температура, давление, ток, энкодеры, IMU, калибровка.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('0ddd484a-67ac-54c3-b8c3-251088475555', 'protocols', 'text', 'Протоколы — базовый материал', '# Протоколы

UART, SPI, I2C, CAN, Modbus, MQTT, промышленные сети.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('d6e70a3e-2a01-5d4a-9886-5ee1c16a29ce', 'cad_cam', 'text', 'CAD / CAM — базовый материал', '# CAD / CAM

SolidWorks, Fusion 360, FreeCAD, САПР, генерация управляющих программ.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('17802eb3-4446-5c05-9721-00b1b65e849b', 'mechatronics', 'text', 'Мехатроника — базовый материал', '# Мехатроника

Синтез механики, электроники и ПО в единой системе.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('04b2f4a7-13c7-5574-af4d-4a3c2745a2c7', 'automation', 'text', 'Автоматизация — базовый материал', '# Автоматизация

ПЛК, сервоприводы, SCADA, промышленная автоматика.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('26098923-ebca-5192-b2d3-11d19fb71052', 'iot', 'text', 'IoT — базовый материал', '# IoT

Подключённые устройства, облако, телеметрия, edge computing.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('36ed9698-bfe5-5c7d-9b12-76020654d4b0', 'diagnostics', 'text', 'Диагностика — базовый материал', '# Диагностика

Поиск неисправностей, осциллограф, вибродиагностика, RCA.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('47096029-0342-5f4d-a784-0c29a31e4e2d', 'manufacturing', 'text', 'Производство — базовый материал', '# Производство

Технологические процессы, допуски, ЧПУ, литьё, серийное производство.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('5daa43db-94af-575f-bb60-1427b8862522', 'structural_eng', 'text', 'Конструирование — базовый материал', '# Конструирование

Прочностной расчёт, МКЭ, конструкции из металла и композитов.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('326c1aab-3a8e-5cac-b198-f15f1346edf8', 'power_eng', 'text', 'Силовая инженерия — базовый материал', '# Силовая инженерия

Электростанции, ИБП, ВИЭ, проектирование энергосистем.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('972d8287-d1b6-5d28-9398-b10f29bc05f1', 'control_systems', 'text', 'Теория управления — базовый материал', '# Теория управления

ПИД, обратная связь, устойчивость, синтез регуляторов, Model Predictive Control.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('f4abfa20-d0e7-57ab-ad47-986d71426f99', 'data_eng', 'text', 'Инженерия данных — базовый материал', '# Инженерия данных

Сбор, обработка, хранение и визуализация инженерных данных.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('c2f55168-dca6-5f31-9116-df3a18e7dbfd', 'materials_eng', 'text', 'Матер. инженерия — базовый материал', '# Матер. инженерия

Выбор материала по задаче, испытания, сертификация, отказоустойчивость.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('48b22155-a8f2-55f1-bcb3-7d14ce5c5768', 'field_eng', 'text', 'Полевые решения — базовый материал', '# Полевые решения

Автономная работа, ремонт в условиях ограниченных ресурсов, импровизация.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('8bd4f3d1-c774-5c81-946f-fd068d064107', 'robotics', 'text', 'Робототехника — базовый материал', '# Робототехника

Конструирование роботов: манипуляторы, мобильные платформы, дроны.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('ee0003f8-bb00-5846-ba49-b6aea4262463', 'smart_factory', 'text', 'Умное производство — базовый материал', '# Умное производство

Industry 4.0: цифровой двойник, предиктивное ТО, умный цех.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('1864489f-a7f5-58f1-a4ed-9954a6a6daa2', 'green_tech', 'text', 'Зелёные технологии — базовый материал', '# Зелёные технологии

ВИЭ, энергоэффективность, устойчивое проектирование, декарбонизация.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('17e69935-cad2-5c8e-9475-f825ba286718', 'universal_eng', 'text', 'Универсальный инженер — базовый материал', '# Универсальный инженер

Мастер на все руки: от идеи до готового изделия, от схемы до запуска.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;
insert into node_materials(id, node_id, type, title, content_text, content_url, position) values ('d2b8c32a-bfb6-52df-b05b-8180439dc512', 'inventor', 'text', 'Изобретатель — базовый материал', '# Изобретатель

Создание принципиально новых устройств и технологий. Патенты. Прорывы.

## Что делать дальше

1. Изучи тему
2. Выполни практику
3. Закрой квест, связанный с нодой
', null, 0) on conflict (id) do nothing;

-- achievements
insert into achievements(id, title, description, icon, rarity, xp_reward, condition_type, condition_value) values ('d3788a64-0f06-51b6-8970-db51e5775900', 'Первый шаг', 'Освой любой один навык.', '🏁', 'common', 50, 'skills_count', '{"count":1}'::jsonb) on conflict (id) do nothing;
insert into achievements(id, title, description, icon, rarity, xp_reward, condition_type, condition_value) values ('abc630ac-9494-5dd7-9d89-640f7e564085', 'Пятый уровень', 'Достигни 5 уровня персонажа.', '⭐', 'rare', 100, 'level_reached', '{"level":5}'::jsonb) on conflict (id) do nothing;
insert into achievements(id, title, description, icon, rarity, xp_reward, condition_type, condition_value) values ('b6fb8bb7-5999-54eb-b3c4-d79f9bb6ac44', 'Математик', 'Освой ноду Математика.', '📐', 'rare', 150, 'skill_mastered', '{"node_id":"math"}'::jsonb) on conflict (id) do nothing;
insert into achievements(id, title, description, icon, rarity, xp_reward, condition_type, condition_value) values ('e9a10fc5-21ce-5e8c-9d44-2846626d889e', 'Квестер', 'Заверши 3 квеста.', '⚔️', 'rare', 120, 'quests_done', '{"count":3}'::jsonb) on conflict (id) do nothing;
insert into achievements(id, title, description, icon, rarity, xp_reward, condition_type, condition_value) values ('29dacd46-2475-56c8-8d0c-aec0a46439e5', 'Ритм', 'Удерживай streak 7 дней.', '🔥', 'epic', 180, 'streak_days', '{"days":7}'::jsonb) on conflict (id) do nothing;

-- system quests
insert into quests(id, user_id, title, description, status, difficulty, reward_xp, reward_stat_bonus, progress, total, due_date, linked_node_id, is_system) values ('292b84fe-0a3a-5cab-a34c-a51de98a705e', null, 'Освой математику', 'Закрой ноду математики и получи первый серьёзный XP буст.', 'active', 'medium', 300, 'intelligence+1', 0, 1, null, 'math', true) on conflict (id) do nothing;
insert into quests(id, user_id, title, description, status, difficulty, reward_xp, reward_stat_bonus, progress, total, due_date, linked_node_id, is_system) values ('0992243d-cc00-5829-be56-2019df5886e2', null, 'Войди в ритм', 'Отмечай привычки каждый день и собери streak.', 'active', 'easy', 120, 'focus+1', 0, 7, null, null, true) on conflict (id) do nothing;
