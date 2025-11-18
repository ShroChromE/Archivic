-- phpMyAdmin SQL Dump
-- version 5.2.0
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Nov 16, 2025 at 03:39 PM
-- Server version: 8.0.30
-- PHP Version: 8.1.10

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `archivic`
--

-- --------------------------------------------------------

--
-- Table structure for table `books`
--

CREATE TABLE `books` (
  `id` int NOT NULL,
  `name` varchar(255) NOT NULL,
  `author` varchar(255) NOT NULL,
  `genre` varchar(255) NOT NULL,
  `image` varchar(255) NOT NULL,
  `releaseDate` varchar(255) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `pages` varchar(255) NOT NULL,
  `languange` varchar(255) NOT NULL,
  `synopsis` varchar(9999) CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci NOT NULL,
  `availability` varchar(255) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

--
-- Dumping data for table `books`
--

INSERT INTO `books` (`id`, `name`, `author`, `genre`, `image`, `releaseDate`, `pages`, `languange`, `synopsis`, `availability`) VALUES
(1, 'Mein Kampf', 'Adolf Hitler', 'Autobiography', '/assets/images/books/mein-kampf.jpg', '18-07-1925', '720', 'German', 'This autobiographical manifesto outlines Hitler\'s political ideology and future plans for Germany. It combines elements of autobiography with an exposition of Hitler\'s political ideology. The book promotes key Nazi concepts including antisemitism and the need for German expansion.', 'Available'),
(2, 'The Kite Runner', 'Khaled Hosseini', 'Drama', '/assets/images/books/kite-runner.jpg', '29-05-2003', '371', 'English', 'The story follows Amir, a young boy from Kabul, and his journey of redemption. It explores the complex relationship between Amir and his friend Hassan against the backdrop of Afghanistan\'s turbulent history. This powerful novel deals with themes of friendship, betrayal, and forgiveness.', 'Borrowed'),
(3, 'The Book Thief', 'Markus Zusak', 'Historical Fiction', '/assets/images/books/book-thief.jpg', '01-09-2005', '552', 'English', 'Set in Nazi Germany, this novel follows a young girl named Liesel who finds solace in stealing books. Narrated by Death, the story explores how words and stories can provide comfort in dark times. It is a beautiful tale of resilience and the power of literature.', 'Available'),
(4, 'Thinking, Fast and Slow', 'Daniel Kahneman', 'Psychology', '/assets/images/books/thinking-fast-slow.jpg', '25-10-2011', '499', 'English', 'This book explores the two systems that drive how we think: fast, intuitive thinking and slow, deliberate thinking. Kahneman reveals the extraordinary capabilities and biases of both thinking systems. It provides profound insights into how choices are made in both business and personal life.', 'Available'),
(5, 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 'History', '/assets/images/books/sapiens.jpg', '01-01-2011', '443', 'English', 'This book explores the history of humankind from the evolution of archaic human species in the Stone Age. It examines how Homo sapiens came to dominate the world through cognitive, agricultural, and scientific revolutions. The book challenges readers to reconsider accepted narratives about human history.', 'Borrowed'),
(6, 'The Silent Patient', 'Alex Michaelides', 'Psychological Thriller', '/assets/images/books/silent-patient.jpg', '05-02-2019', '323', 'English', 'Alicia Berenson\'s life appears perfect until she shoots her husband and stops speaking. Theo Faber, a criminal psychotherapist, is determined to get her to talk and reveal her motive. This gripping thriller explores the complexities of the human mind and the nature of truth.', 'Available'),
(7, 'Where the Crawdads Sing', 'Delia Owens', 'Mystery', '/assets/images/books/crawdads-sing.jpg', '14-08-2018', '368', 'English', 'Kya Clark, known as the Marsh Girl, has survived for years alone in the marsh she calls home. When a local man is found dead, the community immediately suspects her. This beautiful novel combines a coming-of-age story with a compelling murder mystery.', 'Borrowed'),
(8, 'Atomic Habits', 'James Clear', 'Self-Help', '/assets/images/books/atomic-habits.jpg', '16-10-2018', '306', 'English', 'This book provides a practical framework for building good habits and breaking bad ones. Clear explains how tiny changes can yield remarkable results through the compound effect. It offers proven strategies that can be applied to business, relationships, and personal goals.', 'Available'),
(9, 'The Midnight Library', 'Matt Haig', 'Fantasy Fiction', '/assets/images/books/midnight-library.jpg', '13-08-2020', '304', 'English', 'Nora Seed finds herself in a library between life and death where each book represents a different life she could have lived. She has the chance to undo her regrets and try out different versions of her life. This novel explores the endless possibilities of what might have been.', 'Borrowed'),
(10, 'Circe', 'Madeline Miller', 'Mythology', '/assets/images/books/circe.jpg', '10-04-2018', '393', 'English', 'This novel reimagines the life of Circe, the sorceress from Homer\'s Odyssey. It follows her journey from an overlooked nymph to a powerful witch who challenges gods and heroes. Miller brings ancient mythology to life with beautiful prose and feminist themes.', 'Available'),
(11, 'Pachinko', 'Min Jin Lee', 'Historical Fiction', '/assets/images/books/pachinko.jpg', '07-02-2017', '490', 'English', 'This epic historical novel follows a Korean family through four generations as they move to Japan. It explores themes of identity, love, and survival against the backdrop of historical events. The story reveals the resilience of people facing discrimination and hardship.', 'Available'),
(12, 'Educated', 'Tara Westover', 'Memoir', '/assets/images/books/educated.jpg', '20-02-2018', '334', 'English', 'This memoir tells the story of a young woman who grows up in a survivalist family in rural Idaho. She never attended school until she entered a classroom for the first time at age seventeen. Her quest for knowledge transforms her life and creates tension with her family.', 'Borrowed'),
(13, 'The Seven Husbands of Evelyn Hugo', 'Taylor Jenkins Reid', 'Historical Fiction', '/assets/images/books/evelyn-hugo.jpg', '13-06-2017', '389', 'English', 'Aging Hollywood icon Evelyn Hugo finally tells her life story to an unknown journalist. She reveals the truth about her glamorous life and seven marriages in 1950s Hollywood. This novel explores the complex nature of fame, love, and sacrifice in the entertainment industry.', 'Available'),
(14, 'Project Hail Mary', 'Andy Weir', 'Science Fiction', '/assets/images/books/hail-mary.jpg', '04-05-2021', '476', 'English', 'A lone astronaut wakes up millions of miles from home with no memory of who he is. He must piece together his mission to save Earth from an astronomical threat. This thrilling space adventure combines scientific accuracy with heartwarming friendship.', 'Borrowed'),
(15, 'Klara and the Sun', 'Kazuo Ishiguro', 'Science Fiction', '/assets/images/books/klara-sun.jpg', '02-03-2021', '307', 'English', 'Klara is an Artificial Friend who observes the behavior of those who come into the store. She remains hopeful that a customer will soon choose her and provide a loving home. This novel explores what it means to love through the eyes of an unforgettable narrator.', 'Available'),
(16, 'The Vanishing Half', 'Brit Bennett', 'Literary Fiction', '/assets/images/books/vanishing-half.jpg', '02-06-2020', '343', 'English', 'The Vignes twin sisters grow up in a small southern black community and run away at age sixteen. As adults, one sister lives with her black daughter in the same community while the other passes for white. Their lives unfold against the backdrop of twentieth-century America.', 'Borrowed'),
(17, 'A Gentleman in Moscow', 'Amor Towles', 'Historical Fiction', '/assets/images/books/gentleman-moscow.jpg', '06-09-2016', '462', 'English', 'In 1922, Count Alexander Rostov is sentenced to house arrest in a luxury hotel across from the Kremlin. He has never worked a day in his life but must now live in an attic room. This charming novel shows how even in confinement, a life of purpose can be built.', 'Available'),
(18, 'Normal People', 'Sally Rooney', 'Literary Fiction', '/assets/images/books/normal-people.jpg', '28-08-2018', '266', 'English', 'Connell and Marianne grow up in the same small town in Ireland but are from different social classes. The story follows their complex relationship through their school years and into university at Trinity College. This novel explores how one person can transform another\'s life.', 'Borrowed'),
(19, 'The Night Circus', 'Erin Morgenstern', 'Fantasy', '/assets/images/books/night-circus.jpg', '13-09-2011', '387', 'English', 'The circus arrives without warning and is only open at night behind black and white striped tents. Two young illusionists are bound in a magical competition that neither fully understands. Their game plays out within the enchanting world of the mysterious circus.', 'Available'),
(20, 'Becoming', 'Michelle Obama', 'Memoir', '/assets/images/books/becoming.jpg', '13-11-2018', '426', 'English', 'This memoir follows Michelle Obama\'s life from her childhood on the South Side of Chicago to her years in the White House. She describes her achievements and disappointments in both public and private life. The book tells a very personal and inspiring story of self-discovery.', 'Borrowed');

--
-- Indexes for dumped tables
--

--
-- Indexes for table `books`
--
ALTER TABLE `books`
  ADD PRIMARY KEY (`id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `books`
--
ALTER TABLE `books`
  MODIFY `id` int NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=21;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
