INSERT INTO general_user (username, role, email, password) VALUES 
    ('user1', 'Regular User', 'user1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('user2', 'Regular User', 'user2@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('expert1', 'Expert', 'expert1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('admin1', 'Admin', 'admin1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W');

INSERT INTO users (id, description, wallet, available_balance, blocked, subscribed) VALUES
    (1, 'Regular user.', 100, 50, FALSE, TRUE),
    (2, 'Regular user.', 1000, 800, FALSE, FALSE);

INSERT INTO expert (id, description) VALUES
    (3, 'Expert in electronics auctions.');

INSERT INTO admin (id) VALUES
    (4);

INSERT INTO category (name, attributes) VALUES 
    ('Electronics', '[
                {
                "name": "color",
                "type": "enum",
                "required": false,
                "options": ["red", "blue", "green", "black", "white"]
                },
                {
                "name": "condition",
                "type": "enum",
                "required": true,
                "options": ["old", "very old", "new", "brand new"]
                }]'), 

    ('Furniture', '[
                    {
                    "name": "weight",
                    "type": "Real",
                    "required": false
                    }]'), 
    ('Collectibles', NULL);


INSERT INTO expert_category (expert, category) VALUES 
    (3, 1);

INSERT INTO auction (name, description, location, end_time, minimum_bid, seller_id, category, attribute_values, auction_state) VALUES
    ('Vintage Camera', 'A vintage camera from the 1960s.', 'Lisbon', CURRENT_TIMESTAMP + INTERVAL '10 days', 50, 1, 1, '{"color":"blue", "condition":"new"}', 'Active'),
    ('Antique Table', 'An antique wooden table.', 'Porto', CURRENT_TIMESTAMP + INTERVAL '5 days', 100, 2, 2, '{"weight":"4.15"}','Active');


INSERT INTO report_user (description, reported, reporter) VALUES
    ('User reported for spamming.', 1, 2);

INSERT INTO block (block_message, report, block_admin, blocked_user) VALUES
    ('User blocked for suspicious activity.', 1, 4, 1);

INSERT INTO rate_user (rate, rated_user, rater_user) VALUES
    (5, 1, 2);

INSERT INTO follow_user (followed_user, follower_user) VALUES
    (1, 2);

INSERT INTO follow_auction (follower, auction) VALUES
    (1, 1),
    (2, 2);

INSERT INTO subscription (end_time, cost, user_id) VALUES
    (CURRENT_TIMESTAMP + INTERVAL '1 month', 10, 1);

INSERT INTO auto_bid (max, bidder, auction) VALUES
    (500, 2, 1);

INSERT INTO bid (value, bidder, auction) VALUES
    (60, 2, 1);

INSERT INTO advertisement (end_time, cost, auction) VALUES
    (CURRENT_TIMESTAMP + INTERVAL '1 week', 20, 1);

INSERT INTO message (content, auction, general_user_id) VALUES
    ('What is the condition of this item?', 1, 2);

INSERT INTO notification (description, general_user_id, notification_type, auction) VALUES
    ('New bid placed on your auction.', 1, 'New Bid', 1);

INSERT INTO user_transaction (amount, transaction_type, user_id, advertisement) VALUES
    (20, 'Advertisement', 1, 1);

INSERT INTO image (path, general_user_id) VALUES
    ('/images/item1.jpg', 1);