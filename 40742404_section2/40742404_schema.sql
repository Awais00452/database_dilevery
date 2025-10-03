-- ============================================================================
-- Section 2: Database Schema Maintenance Script  
-- Student: Rana (40742404)
-- Foodie.com Delivery System - Ratings and Reviews Extension
-- ============================================================================

-- Create rating categories table
CREATE TABLE rating_category (
  id int(11) NOT NULL AUTO_INCREMENT,
  name varchar(50) NOT NULL,
  description varchar(100) DEFAULT NULL,
  PRIMARY KEY (id),
  UNIQUE KEY name (name)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Create order rating table with constraints
CREATE TABLE order_rating (
  id int(11) NOT NULL AUTO_INCREMENT,
  order_id int(11) NOT NULL,
  category_id int(11) NOT NULL,
  rating_value decimal(2,1) NOT NULL CHECK (rating_value >= 0 AND rating_value <= 5),
  review_comment text DEFAULT NULL,
  created_at timestamp DEFAULT CURRENT_TIMESTAMP,
  PRIMARY KEY (id),
  UNIQUE KEY unique_order_category (order_id,category_id),
  KEY order_id (order_id),
  KEY category_id (category_id),
  CONSTRAINT order_rating_ibfk_1 FOREIGN KEY (order_id) REFERENCES orders (id) ON DELETE CASCADE,
  CONSTRAINT order_rating_ibfk_2 FOREIGN KEY (category_id) REFERENCES rating_category (id)
) ENGINE=InnoDB DEFAULT CHARSET=latin1;

-- Insert rating categories
INSERT INTO rating_category VALUES (1,'food_quality','Food taste and quality');
INSERT INTO rating_category VALUES (2,'delivery','Delivery speed and service');
INSERT INTO rating_category VALUES (3,'overall_satisfaction','Overall experience');

-- Insert sample data following statistical requirements
-- 28% orders with all three ratings (orders 65, 72)
INSERT INTO order_rating VALUES (1,65,1,4.5,'Food was excellent and fresh, really enjoyed it','2025-08-11 10:00:00');
INSERT INTO order_rating VALUES (2,65,2,4.0,'Quick delivery, rider was polite','2025-08-11 10:00:00');
INSERT INTO order_rating VALUES (3,65,3,4.2,'Great overall experience, will order again','2025-08-11 10:00:00');
INSERT INTO order_rating VALUES (8,72,1,4.7,'Outstanding food quality, perfectly cooked','2025-08-10 18:00:00');
INSERT INTO order_rating VALUES (9,72,2,4.2,NULL,'2025-08-10 18:00:00');
INSERT INTO order_rating VALUES (10,72,3,4.5,'Excellent experience from start to finish','2025-08-10 18:00:00');

-- 30% orders with overall satisfaction only (orders 67, 69, 71)
INSERT INTO order_rating VALUES (6,67,3,3.5,'Average experience, could be better','2025-08-11 12:00:00');
INSERT INTO order_rating VALUES (7,69,3,4.3,'Good service, happy with the order','2025-08-10 15:00:00');
INSERT INTO order_rating VALUES (11,71,3,4.0,NULL,'2025-08-09 14:00:00');

-- Mixed ratings for realistic distribution
INSERT INTO order_rating VALUES (4,66,1,3.8,'Taste was good but food was slightly cold','2025-08-11 11:00:00');
INSERT INTO order_rating VALUES (5,66,3,4.0,'Satisfied with the service overall','2025-08-11 11:00:00');
INSERT INTO order_rating VALUES (12,74,2,4.1,'Fast delivery, food arrived hot','2025-08-09 20:00:00');

-- Verify tables created successfully
SELECT 'Rating categories created:' AS status, COUNT(*) AS count FROM rating_category;
SELECT 'Sample ratings inserted:' AS status, COUNT(*) AS count FROM order_rating;
