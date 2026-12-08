-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1:3307
-- Время создания: Дек 08 2026 г., 22:32
-- Версия сервера: 8.0.30
-- Версия PHP: 8.1.9

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `consultations_db`
--

-- --------------------------------------------------------

--
-- Структура таблицы `appointments`
--

CREATE TABLE `appointments` (
  `id` int NOT NULL,
  `slot_id` int NOT NULL,
  `student_id` int NOT NULL,
  `topic` text COLLATE utf8mb4_general_ci NOT NULL,
  `status` enum('active','completed') COLLATE utf8mb4_general_ci DEFAULT 'active'
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `appointments`
--

INSERT INTO `appointments` (`id`, `slot_id`, `student_id`, `topic`, `status`) VALUES
(1, 1, 13, 'Вопрос 1 по верстке', 'active'),
(2, 2, 6, 'Вопрос 2 по стилям', 'active'),
(3, 3, 13, 'Вопрос 3 по скриптам', 'active'),
(4, 4, 14, 'Вопрос 4 по формам', 'active'),
(5, 5, 13, 'Вопрос 5 по БД', 'active'),
(6, 6, 4, 'Вопрос 6 по SQL', 'active'),
(8, 8, 13, 'Вопрос 8 по ключам', 'active'),
(11, 11, 7, 'Вопрос 11 по сортировке', 'active'),
(12, 12, 4, 'Вопрос 12 по поиску', 'active'),
(13, 13, 13, 'Вопрос 13 по рекурсии', 'active'),
(14, 14, 6, 'Вопрос 14 по графам', 'active'),
(15, 15, 4, 'Вопрос 15 по деревьям', 'active'),
(16, 16, 7, 'Вопрос 16 по PHP', 'active'),
(17, 17, 3, 'Вопрос 17 по сессиям', 'active'),
(18, 18, 13, 'Вопрос 18 по массивам', 'active'),
(25, 42, 14, 'сверка работы', 'active'),
(26, 31, 6, 'вопросы по учебной практике', 'active'),
(34, 35, 6, 'вопрос по заданию', 'active'),
(35, 40, 1, 'проверка работы', 'active'),
(49, 21, 3, 'ри', 'completed');

-- --------------------------------------------------------

--
-- Структура таблицы `slots`
--

CREATE TABLE `slots` (
  `id` int NOT NULL,
  `teacher_id` int NOT NULL,
  `subject` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `start_time` datetime NOT NULL,
  `subject_id` int DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `slots`
--

INSERT INTO `slots` (`id`, `teacher_id`, `subject`, `start_time`, `subject_id`) VALUES
(1, 1, 'Веб-разработка', '2026-01-08 17:00:40', 1),
(2, 1, 'Веб-разработка', '2027-01-08 17:01:40', 1),
(3, 2, 'Базы данных', '2027-01-08 17:02:40', 2),
(4, 2, 'Базы данных', '2027-01-08 17:03:40', 2),
(5, 1, 'Веб-разработка', '2027-01-08 17:04:40', 1),
(6, 1, 'Веб-разработка', '2027-01-08 17:05:40', 1),
(7, 2, 'Базы данных', '2027-01-08 17:06:40', 2),
(8, 2, 'Базы данных', '2027-01-08 17:07:40', 2),
(11, 1, 'Веб-разработка', '2027-01-08 17:10:40', 1),
(12, 1, 'Веб-разработка', '2027-01-08 17:11:40', 1),
(13, 1, 'Веб-разработка', '2027-01-08 17:12:40', 1),
(14, 1, 'Веб-разработка', '2027-01-08 17:13:40', 1),
(15, 1, 'Веб-разработка', '2027-01-08 17:14:40', 1),
(16, 2, 'Базы данных', '2027-01-08 17:15:40', 2),
(17, 2, 'Базы данных', '2027-01-08 17:16:40', 2),
(18, 2, 'Базы данных', '2027-01-08 17:17:40', 2),
(21, 3, 'Программирование', '2026-01-08 17:20:40', 4),
(22, 3, 'Алгоритмы', '2027-01-08 17:21:40', 3),
(23, 3, 'Алгоритмы', '2027-01-08 17:22:40', 3),
(24, 3, 'Алгоритмы', '2027-01-08 17:23:40', 3),
(25, 3, 'Алгоритмы', '2027-01-08 17:24:40', 3),
(26, 1, 'Веб-разработка', '2027-01-08 17:25:40', 1),
(27, 2, 'Базы данных', '2027-01-08 17:26:40', 2),
(28, 3, 'Алгоритмы', '2027-01-08 17:27:40', 3),
(31, 1, 'уп', '2027-01-08 17:30:40', 5),
(32, 2, 'Программирование', '2027-01-08 17:31:40', 4),
(33, 2, 'программирование', '2027-01-08 17:32:40', 4),
(34, 5, 'уп', '2027-01-08 17:33:40', 5),
(35, 5, 'Программирование', '2027-01-08 17:34:40', 4),
(36, 14, 'Базы данных', '2027-01-08 17:35:40', 2),
(40, 14, 'оптимизация', '2027-01-08 17:39:40', 6),
(41, 1, 'ио', '2027-01-08 17:40:40', 7),
(42, 1, 'уп', '2027-01-08 17:41:40', 5);

-- --------------------------------------------------------

--
-- Структура таблицы `subjects`
--

CREATE TABLE `subjects` (
  `id` int NOT NULL,
  `name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `subjects`
--

INSERT INTO `subjects` (`id`, `name`) VALUES
(1, 'Веб-разработка'),
(2, 'Базы данных'),
(3, 'Алгоритмы'),
(4, 'Программирование'),
(5, 'уп'),
(6, 'оптимизация'),
(7, 'архитектура аппаратных средств');

-- --------------------------------------------------------

--
-- Структура таблицы `users`
--

CREATE TABLE `users` (
  `id` int NOT NULL,
  `full_name` varchar(100) COLLATE utf8mb4_general_ci NOT NULL,
  `login` varchar(50) COLLATE utf8mb4_general_ci NOT NULL,
  `password` varchar(255) COLLATE utf8mb4_general_ci NOT NULL,
  `role` enum('student','teacher') COLLATE utf8mb4_general_ci NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Дамп данных таблицы `users`
--

INSERT INTO `users` (`id`, `full_name`, `login`, `password`, `role`) VALUES
(1, 'Иванов Иван Иванович', 'teacher1', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'teacher'),
(2, 'Петров Петр Петрович', 'teacher2', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'teacher'),
(3, 'Сидорова Анна Сергеевна', 'student1', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student'),
(4, 'Смирнов Алексей Дмитриевич', 'student2', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student'),
(5, 'Сидоров С.С.', 'teacher3', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'teacher'),
(6, 'Кузнецова А.А.', 'student3', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student'),
(7, 'Волков В.В.', 'student4', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student'),
(13, 'Петров Артур Сергеевич', 'user@mail.ru', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student'),
(14, 'Соколов Дмитрий Андреевич', 'teacher4', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'teacher'),
(15, 'студент', 'student', '$2y$10$eWS9J66oPwsfjVe4JcxYfuX51.KGPYez265V5M4HZHwMLNaKPBYfy', 'student');

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `appointments`
--
ALTER TABLE `appointments`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `slot_id` (`slot_id`),
  ADD KEY `student_id` (`student_id`);

--
-- Индексы таблицы `slots`
--
ALTER TABLE `slots`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `teacher_id` (`teacher_id`,`start_time`),
  ADD KEY `fk_subject` (`subject_id`);

--
-- Индексы таблицы `subjects`
--
ALTER TABLE `subjects`
  ADD PRIMARY KEY (`id`);

--
-- Индексы таблицы `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`),
  ADD UNIQUE KEY `login` (`login`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `appointments`
--
ALTER TABLE `appointments`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=50;

--
-- AUTO_INCREMENT для таблицы `slots`
--
ALTER TABLE `slots`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=44;

--
-- AUTO_INCREMENT для таблицы `subjects`
--
ALTER TABLE `subjects`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=8;

--
-- AUTO_INCREMENT для таблицы `users`
--
ALTER TABLE `users`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=16;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `appointments`
--
ALTER TABLE `appointments`
  ADD CONSTRAINT `appointments_ibfk_1` FOREIGN KEY (`slot_id`) REFERENCES `slots` (`id`) ON DELETE CASCADE,
  ADD CONSTRAINT `appointments_ibfk_2` FOREIGN KEY (`student_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;

--
-- Ограничения внешнего ключа таблицы `slots`
--
ALTER TABLE `slots`
  ADD CONSTRAINT `fk_subject` FOREIGN KEY (`subject_id`) REFERENCES `subjects` (`id`) ON DELETE SET NULL,
  ADD CONSTRAINT `slots_ibfk_1` FOREIGN KEY (`teacher_id`) REFERENCES `users` (`id`) ON DELETE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
