-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Хост: 127.0.0.1
-- Время создания: Апр 02 2025 г., 02:58
-- Версия сервера: 10.4.32-MariaDB
-- Версия PHP: 8.0.30

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- База данных: `autosalon_jktv24`
--

-- --------------------------------------------------------

--
-- Структура таблицы `cars`
--

CREATE TABLE `cars` (
  `Car_id` int(11) NOT NULL,
  `Make` varchar(50) NOT NULL,
  `Model` varchar(50) NOT NULL,
  `Type` varchar(50) NOT NULL,
  `Year` year(4) NOT NULL,
  `VIN` varchar(20) NOT NULL,
  `Price` float NOT NULL,
  `Status` enum('В наличии','Нет в наличии') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `customers`
--

CREATE TABLE `customers` (
  `Customer_id` int(11) NOT NULL,
  `Name` varchar(20) NOT NULL,
  `Surname` varchar(30) NOT NULL,
  `Email` varchar(30) NOT NULL,
  `Phone` varchar(20) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Дамп данных таблицы `customers`
--

INSERT INTO `customers` (`Customer_id`, `Name`, `Surname`, `Email`, `Phone`) VALUES
(1, 'Иван', 'Петров', 'ivan.petrov@example.com', '+79123456789');

-- --------------------------------------------------------

--
-- Структура таблицы `employee`
--

CREATE TABLE `employee` (
  `Employee_id` int(11) NOT NULL,
  `Name` varchar(20) NOT NULL,
  `Surname` varchar(30) NOT NULL,
  `Email` varchar(30) NOT NULL,
  `Phone` varchar(20) NOT NULL,
  `Role` enum('Продавец','Механик','Администратор') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `insurance`
--

CREATE TABLE `insurance` (
  `Insurance_id` int(11) NOT NULL,
  `Amount` float NOT NULL,
  `Provider` varchar(50) NOT NULL,
  `Policy_number` varchar(30) NOT NULL,
  `Expiration_date` date NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `parts_and_services`
--

CREATE TABLE `parts_and_services` (
  `Item_id` int(11) NOT NULL,
  `Name` varchar(200) NOT NULL,
  `Type_item` enum('Запчасти','Услуги') NOT NULL,
  `Price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `parts_orders`
--

CREATE TABLE `parts_orders` (
  `Order_id` int(11) NOT NULL,
  `Request_id` int(11) NOT NULL,
  `Item_id` int(11) NOT NULL,
  `Quantity` int(11) NOT NULL,
  `Order_date` date NOT NULL,
  `Expected_delivery` date NOT NULL,
  `Status` enum('Заказ принят','В пути','Получен','Отменён') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `payments`
--

CREATE TABLE `payments` (
  `Payment_id` int(11) NOT NULL,
  `Sale_id` int(11) NOT NULL,
  `Amount` float NOT NULL,
  `Payment_date` date NOT NULL,
  `Payment_method` enum('Наличными','Карта','Оплата частями') NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `sales`
--

CREATE TABLE `sales` (
  `Sale_id` int(11) NOT NULL,
  `Car_id` int(11) NOT NULL,
  `Customer_id` int(11) NOT NULL,
  `Employee_id` int(11) NOT NULL,
  `Sale_date` date NOT NULL,
  `Sale_price` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `service_requests`
--

CREATE TABLE `service_requests` (
  `Request_id` int(11) NOT NULL,
  `Car_id` int(11) NOT NULL,
  `Customer_id` int(11) NOT NULL,
  `Employee_id` int(11) NOT NULL,
  `Request_date` date NOT NULL,
  `Status` enum('Ожидание','В процессе','Завершено') NOT NULL,
  `Total_cost` float NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- --------------------------------------------------------

--
-- Структура таблицы `testdrives`
--

CREATE TABLE `testdrives` (
  `TestDrive_id` int(11) NOT NULL,
  `Car_id` int(11) NOT NULL,
  `Customer_id` int(11) NOT NULL,
  `Employee_id` int(11) NOT NULL,
  `TestDriveDate` datetime NOT NULL,
  `Comment` text NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

--
-- Индексы сохранённых таблиц
--

--
-- Индексы таблицы `cars`
--
ALTER TABLE `cars`
  ADD PRIMARY KEY (`Car_id`),
  ADD UNIQUE KEY `VIN` (`VIN`);

--
-- Индексы таблицы `customers`
--
ALTER TABLE `customers`
  ADD PRIMARY KEY (`Customer_id`),
  ADD UNIQUE KEY `Phone` (`Phone`),
  ADD UNIQUE KEY `Email` (`Email`);

--
-- Индексы таблицы `employee`
--
ALTER TABLE `employee`
  ADD PRIMARY KEY (`Employee_id`),
  ADD UNIQUE KEY `Email` (`Email`),
  ADD UNIQUE KEY `Phone` (`Phone`);

--
-- Индексы таблицы `parts_and_services`
--
ALTER TABLE `parts_and_services`
  ADD PRIMARY KEY (`Item_id`);

--
-- Индексы таблицы `parts_orders`
--
ALTER TABLE `parts_orders`
  ADD PRIMARY KEY (`Order_id`),
  ADD KEY `Item_id` (`Item_id`),
  ADD KEY `Request_id` (`Request_id`);

--
-- Индексы таблицы `payments`
--
ALTER TABLE `payments`
  ADD PRIMARY KEY (`Payment_id`);

--
-- Индексы таблицы `sales`
--
ALTER TABLE `sales`
  ADD PRIMARY KEY (`Sale_id`),
  ADD KEY `Car_id` (`Car_id`),
  ADD KEY `Customer_id` (`Customer_id`),
  ADD KEY `Employee_id` (`Employee_id`);

--
-- Индексы таблицы `service_requests`
--
ALTER TABLE `service_requests`
  ADD PRIMARY KEY (`Request_id`),
  ADD KEY `Customer_id` (`Customer_id`),
  ADD KEY `Employee_id` (`Employee_id`),
  ADD KEY `Car_id` (`Car_id`);

--
-- Индексы таблицы `testdrives`
--
ALTER TABLE `testdrives`
  ADD PRIMARY KEY (`TestDrive_id`),
  ADD KEY `Car_id` (`Car_id`),
  ADD KEY `Customer_id` (`Customer_id`),
  ADD KEY `Employee_id` (`Employee_id`);

--
-- AUTO_INCREMENT для сохранённых таблиц
--

--
-- AUTO_INCREMENT для таблицы `cars`
--
ALTER TABLE `cars`
  MODIFY `Car_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `customers`
--
ALTER TABLE `customers`
  MODIFY `Customer_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=2;

--
-- AUTO_INCREMENT для таблицы `employee`
--
ALTER TABLE `employee`
  MODIFY `Employee_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `parts_and_services`
--
ALTER TABLE `parts_and_services`
  MODIFY `Item_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `parts_orders`
--
ALTER TABLE `parts_orders`
  MODIFY `Order_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `payments`
--
ALTER TABLE `payments`
  MODIFY `Payment_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `sales`
--
ALTER TABLE `sales`
  MODIFY `Sale_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `service_requests`
--
ALTER TABLE `service_requests`
  MODIFY `Request_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT для таблицы `testdrives`
--
ALTER TABLE `testdrives`
  MODIFY `TestDrive_id` int(11) NOT NULL AUTO_INCREMENT;

--
-- Ограничения внешнего ключа сохраненных таблиц
--

--
-- Ограничения внешнего ключа таблицы `parts_orders`
--
ALTER TABLE `parts_orders`
  ADD CONSTRAINT `parts_orders_ibfk_1` FOREIGN KEY (`Item_id`) REFERENCES `parts_and_services` (`Item_id`),
  ADD CONSTRAINT `parts_orders_ibfk_2` FOREIGN KEY (`Request_id`) REFERENCES `service_requests` (`Request_id`);

--
-- Ограничения внешнего ключа таблицы `sales`
--
ALTER TABLE `sales`
  ADD CONSTRAINT `sales_ibfk_1` FOREIGN KEY (`Car_id`) REFERENCES `cars` (`Car_id`),
  ADD CONSTRAINT `sales_ibfk_2` FOREIGN KEY (`Customer_id`) REFERENCES `customers` (`Customer_id`),
  ADD CONSTRAINT `sales_ibfk_3` FOREIGN KEY (`Employee_id`) REFERENCES `employee` (`Employee_id`);

--
-- Ограничения внешнего ключа таблицы `service_requests`
--
ALTER TABLE `service_requests`
  ADD CONSTRAINT `service_requests_ibfk_1` FOREIGN KEY (`Customer_id`) REFERENCES `customers` (`Customer_id`),
  ADD CONSTRAINT `service_requests_ibfk_2` FOREIGN KEY (`Employee_id`) REFERENCES `employee` (`Employee_id`),
  ADD CONSTRAINT `service_requests_ibfk_3` FOREIGN KEY (`Car_id`) REFERENCES `cars` (`Car_id`);

--
-- Ограничения внешнего ключа таблицы `testdrives`
--
ALTER TABLE `testdrives`
  ADD CONSTRAINT `testdrives_ibfk_1` FOREIGN KEY (`Car_id`) REFERENCES `cars` (`Car_id`),
  ADD CONSTRAINT `testdrives_ibfk_2` FOREIGN KEY (`Customer_id`) REFERENCES `customers` (`Customer_id`),
  ADD CONSTRAINT `testdrives_ibfk_3` FOREIGN KEY (`Employee_id`) REFERENCES `employee` (`Employee_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
