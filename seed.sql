USE campus_lost_found;
-- Demo admin: admin@campus.local / ChangeMe123!
INSERT INTO users (name,email,password_hash,role) VALUES
('Campus Administrator','admin@campus.local','scrypt:32768:8:1$2JljfeECd0MXbTcG$b1e26e09c36e9c16945c3c535a43e449e0f9699d642ab49011deb6a1f03d256b429205e8b6c4593cfdb256d5639c153875e02b2fb9e17149e1cec54ce3d512d8','admin')
ON DUPLICATE KEY UPDATE role='admin';

INSERT INTO item_reports (user_id,title,category,description,location,item_date,type,status,is_approved) VALUES
(1,'Blue wireless earbuds','Electronics','Blue earbuds in a small charging case.','Library study area','2026-11-30','found','Open',TRUE),
(1,'Silver laptop charger','Electronics','65W USB-C charger left near a classroom desk.','Science building, room 204','2026-11-29','found','Open',TRUE),
(1,'Student ID card','ID/Cards','Campus ID card found by the east entrance.','East entrance','2026-11-28','found','Under Review',TRUE),
(1,'Red notebook','Books','Hardcover notebook with a plain red cover.','Arts building lounge','2026-11-27','lost','Open',TRUE),
(1,'Calculus textbook','Books','Introductory calculus textbook with handwritten notes.','Math building','2026-11-26','found','Open',TRUE),
(1,'Black backpack','Bags','Black backpack with two main compartments.','Gym lobby','2026-11-25','lost','Open',TRUE),
(1,'Green water bottle','Others','Reusable green bottle with a silver lid.','Student center','2026-11-24','found','Returned',TRUE),
(1,'Key ring with blue tag','Keys','Three keys on a ring with a blue plastic tag.','North parking lot','2026-11-23','found','Open',TRUE),
(1,'USB flash drive','Electronics','Small silver USB drive, 32 GB.','Computer lab 3','2026-11-22','lost','Open',TRUE),
(1,'Library card','ID/Cards','Library card discovered near the return desk.','Main library','2026-11-21','found','Open',TRUE),
(1,'Paperback novel','Books','Paperback novel with a yellow cover.','Cafeteria','2026-11-20','lost','Open',TRUE),
(1,'Canvas tote bag','Bags','Natural canvas tote with a small campus logo.','Lecture hall B','2026-11-19','found','Open',TRUE),
(1,'Single brass key','Keys','One brass key found on the ground.','West courtyard','2026-11-18','found','Open',TRUE),
(1,'Prescription glasses case','Others','Dark blue glasses case, item inside not described.','Health center waiting room','2026-11-17','lost','Open',TRUE),
(1,'Wireless mouse','Electronics','Compact black wireless mouse with USB receiver.','Engineering lab','2026-11-16','found','Open',TRUE);
