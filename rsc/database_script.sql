DROP INDEX IF EXISTS idx_follow_user_followed;
DROP INDEX IF EXISTS idx_auction_state;
DROP INDEX IF EXISTS idx_auction_category;
DROP INDEX IF EXISTS idx_follow_auction_auction;
DROP INDEX IF EXISTS idx_bid_auction;
DROP INDEX IF EXISTS idx_auto_bid_auction;
DROP INDEX IF EXISTS idx_message_auction;
DROP INDEX IF EXISTS idx_image_auction;
DROP INDEX IF EXISTS idx_notification_user;

DROP TABLE IF EXISTS auction CASCADE;
DROP TABLE IF EXISTS notification CASCADE;
DROP TABLE IF EXISTS message CASCADE;
DROP TABLE IF EXISTS image CASCADE;
DROP TABLE IF EXISTS category CASCADE;
DROP TABLE IF EXISTS auto_bid CASCADE;
DROP TABLE IF EXISTS bid CASCADE;
DROP TABLE IF EXISTS follow_auction CASCADE;
DROP TABLE IF EXISTS report_auction CASCADE;
DROP TABLE IF EXISTS report_user CASCADE;
DROP TABLE IF EXISTS block CASCADE;
DROP TABLE IF EXISTS rate_user CASCADE;
DROP TABLE IF EXISTS follow_user CASCADE;
DROP TABLE IF EXISTS subscription CASCADE;
DROP TABLE IF EXISTS expert_category CASCADE;
DROP TABLE IF EXISTS admin_change CASCADE;
DROP TABLE IF EXISTS expert CASCADE;
DROP TABLE IF EXISTS admin CASCADE;
DROP TABLE IF EXISTS users CASCADE;
DROP TABLE IF EXISTS general_user CASCADE;
DROP TABLE IF EXISTS user_transaction CASCADE;
DROP TABLE IF EXISTS site_config CASCADE;
DROP TABLE IF EXISTS advertisement CASCADE;

DROP TYPE IF EXISTS auction_state_enum CASCADE;
DROP TYPE IF EXISTS notification_type_enum CASCADE;
DROP TYPE IF EXISTS transaction_type_enum CASCADE;
DROP TYPE IF EXISTS attribute_type_enum CASCADE;
DROP TYPE IF EXISTS user_role_enum CASCADE;

CREATE TYPE transaction_type_enum AS ENUM ('Auction', 'Advertisement', 'Subscription', 'Wallet');
CREATE TYPE attribute_type_enum AS ENUM ('Default', 'Enum', 'Real', 'Int');
CREATE TYPE notification_type_enum AS ENUM ('New Bid', 'New Message', 'New Auction', 'Evaluation', 'Auction Closed', 'Auction Canceled', 'Auction Ending', 'Auction Reported', 'User Reported', 'Rating', 'Shipping', 'Blocked', 'Unblocked', 'Subscription End', 'Advertisement End', 'Auto Bid', 'User Follow', 'User Unfollow', 'Auction Follow', 'Auction Unfollow');
CREATE TYPE auction_state_enum AS ENUM ('Draft', 'Active', 'Canceled', 'Finished', 'Shipped', 'Finished without bids');
CREATE TYPE user_role_enum AS ENUM ('Regular User', 'Admin', 'Expert');


CREATE TABLE general_user (
    id SERIAL PRIMARY KEY,
    username VARCHAR NOT NULL UNIQUE,
    role user_role_enum NOT NULL,
    email VARCHAR NOT NULL UNIQUE,
    password VARCHAR NOT NULL,
    email_verified_at TIMESTAMP DEFAULT NULL,
    remember_token VARCHAR,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE users (
    id INTEGER PRIMARY KEY REFERENCES general_user(id),
    description TEXT,
    wallet NUMERIC DEFAULT 0,
    available_balance NUMERIC DEFAULT 0 CHECK (available_balance <= wallet),
    blocked BOOLEAN NOT NULL DEFAULT FALSE,
    subscribed BOOLEAN NOT NULL DEFAULT FALSE,

  
    following_auction_new_bid_notifications BOOLEAN NOT NULL DEFAULT TRUE, 
    selling_auction_new_bid_notifications BOOLEAN NOT NULL DEFAULT TRUE,   
    new_message_notifications BOOLEAN NOT NULL DEFAULT TRUE,               
    new_auction_notifications BOOLEAN NOT NULL DEFAULT TRUE,               
    following_auction_closed_notifications BOOLEAN NOT NULL DEFAULT TRUE,   
    following_auction_canceled_notifications BOOLEAN NOT NULL DEFAULT TRUE, 
    following_auction_ending_notifications BOOLEAN NOT NULL DEFAULT TRUE,
    seller_auction_ending_notifications BOOLEAN NOT NULL DEFAULT TRUE,    
    bidder_auction_ending_notifications BOOLEAN NOT NULL DEFAULT TRUE,
    rating_notifications BOOLEAN NOT NULL DEFAULT TRUE                  
);


CREATE TABLE expert (
    id INTEGER PRIMARY KEY REFERENCES general_user(id),
    description TEXT
);


CREATE TABLE admin (
    id INTEGER PRIMARY KEY REFERENCES general_user(id)
);


CREATE TABLE admin_change (
    id SERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    admin INTEGER REFERENCES admin(id)
);


CREATE TABLE report_user (
    id SERIAL PRIMARY KEY,
    description TEXT,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reported INTEGER REFERENCES users(id),
    reporter INTEGER REFERENCES users(id)
);


CREATE TABLE block (
    id SERIAL PRIMARY KEY,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP DEFAULT '2999-12-31 23:59:59' CHECK (end_time > start_time) NOT NULL,
    block_message TEXT NOT NULL,
    appeal_message TEXT DEFAULT NULL,
    appeal_accepted BOOLEAN DEFAULT NULL,
    report INTEGER REFERENCES report_user(id),
    block_admin INTEGER REFERENCES admin(id),
    blocked_user INTEGER REFERENCES users(id),
    appeal_admin INTEGER REFERENCES admin(id)
);


CREATE TABLE rate_user (
    id SERIAL PRIMARY KEY,
    rate INTEGER CHECK (rate >= 1 AND rate <= 5),
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    rated_user INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    rater_user INTEGER NOT NULL REFERENCES users(id) ON DELETE CASCADE
);


CREATE TABLE follow_user (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    followed_user INTEGER REFERENCES users(id),
    follower_user INTEGER REFERENCES users(id)
);


CREATE TABLE subscription (
    id SERIAL PRIMARY KEY,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NOT NULL CHECK (end_time > start_time),
    cost NUMERIC NOT NULL CHECK (cost > 0),
    user_id INTEGER REFERENCES users(id)
);


CREATE TABLE category (
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL UNIQUE,
    attributes JSON DEFAULT NULL
);


CREATE TABLE expert_category (
    id SERIAL PRIMARY KEY,
    expert INTEGER REFERENCES expert(id),
    category INTEGER REFERENCES category(id) ON DELETE CASCADE
);


CREATE TABLE auction (
    id SERIAL PRIMARY KEY,
    name VARCHAR NOT NULL,
    description TEXT NOT NULL,
    location VARCHAR NOT NULL,
    creation TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NOT NULL CHECK (end_time > creation + INTERVAL '2 hours' AND end_time < creation + INTERVAL '30 days'),
    minimum_bid NUMERIC NOT NULL DEFAULT 1 CHECK (minimum_bid > 0),    
    delivery_location TEXT DEFAULT NULL,
    advertised BOOLEAN NOT NULL DEFAULT FALSE,
    evaluation_requested BOOLEAN NOT NULL DEFAULT FALSE,
    visitors INTEGER DEFAULT 0 CHECK (visitors >= 0),
    auction_state auction_state_enum DEFAULT 'Draft',
    seller_id INTEGER NOT NULL REFERENCES users(id),
    category INTEGER NOT NULL REFERENCES category(id),
    attribute_values JSON NOT NULL,
    evaluation NUMERIC DEFAULT NULL CHECK (evaluation IS NULL OR evaluation > 0),
    expert INTEGER REFERENCES expert(id)
);




CREATE TABLE report_auction (
    id SERIAL PRIMARY KEY,
    description TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    reporter INTEGER REFERENCES users(id),
    auction INTEGER REFERENCES auction(id)
);


CREATE TABLE follow_auction (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    follower INTEGER REFERENCES users(id),
    auction INTEGER REFERENCES auction(id)
);


CREATE TABLE auto_bid (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    active BOOLEAN DEFAULT TRUE,
    max NUMERIC CHECK (max > 0),
    bidder INTEGER REFERENCES users(id),
    auction INTEGER REFERENCES auction(id)
);


CREATE TABLE bid (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    value NUMERIC CHECK (value > 0),
    bidder INTEGER REFERENCES users(id),
    auction INTEGER REFERENCES auction(id)
);


CREATE TABLE advertisement (
    id SERIAL PRIMARY KEY,
    start_time TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    end_time TIMESTAMP NOT NULL CHECK (end_time > start_time),
    cost NUMERIC NOT NULL CHECK (cost > 0),
    auction INTEGER REFERENCES auction(id)
);


CREATE TABLE message (
    id SERIAL PRIMARY KEY,
    content TEXT NOT NULL,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    auction INTEGER REFERENCES auction(id),
    general_user_id INTEGER REFERENCES general_user(id)
);


CREATE TABLE notification (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    viewed BOOLEAN NOT NULL DEFAULT FALSE,
    description TEXT NOT NULL,
    general_user_id INTEGER REFERENCES general_user(id),
    notification_type notification_type_enum,
    follower_id INTEGER REFERENCES users(id),
    auction INTEGER REFERENCES auction(id),
    bid INTEGER REFERENCES bid(id),
    report INTEGER REFERENCES report_user(id),
    block INTEGER REFERENCES block(id),
    rate_user INTEGER REFERENCES rate_user(id),
    report_auction INTEGER REFERENCES report_auction(id)
);

CREATE TABLE user_transaction (
    id SERIAL PRIMARY KEY,
    timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    amount NUMERIC NOT NULL,
    transaction_type transaction_type_enum NOT NULL,
    winner_bid INTEGER REFERENCES bid(id),
    seller_id INTEGER REFERENCES users(id),
    user_id INTEGER REFERENCES users(id),
    advertisement INTEGER REFERENCES advertisement(id),
    subscription INTEGER REFERENCES subscription(id)
);

CREATE TABLE site_config(
    id SERIAL PRIMARY KEY,
    subscribe_price NUMERIC NOT NULL DEFAULT 10,
    ad_price NUMERIC NOT NULL DEFAULT 2,
    minimal_bid_interval NUMERIC NOT NULL DEFAULT 1
);

CREATE TABLE image (
    id SERIAL PRIMARY KEY,
    path VARCHAR UNIQUE,
    general_user_id INTEGER REFERENCES general_user(id),
    auction INTEGER REFERENCES auction(id)
);



CREATE INDEX idx_follow_user_followed ON follow_user USING HASH (followed_user);

CREATE INDEX idx_auction_state ON auction USING BTREE (auction_state);

CREATE INDEX idx_auction_category ON auction USING HASH (category_id);

CREATE INDEX idx_follow_auction_auction ON follow_auction USING HASH (auction);

CREATE INDEX idx_bid_auction ON bid USING HASH (auction);

CREATE INDEX idx_auto_bid_auction ON auto_bid USING HASH (auction);


CREATE INDEX idx_message_auction ON message USING HASH (auction);

CREATE INDEX idx_image_auction ON image USING HASH (auction);

CREATE INDEX idx_notification_user ON notification USING HASH (general_user_id);




CREATE OR REPLACE FUNCTION finish_auction(auction_id INTEGER)
    RETURNS BOOLEAN
    LANGUAGE plpgsql
AS
$$
DECLARE
    winning_bid RECORD;
    auction_finished BOOLEAN := FALSE;  
    auction_seller INTEGER;
    notification_message TEXT;
    follower_id INTEGER;
BEGIN

    
    IF EXISTS (SELECT 1 FROM auction WHERE id = auction_id AND end_time <= CURRENT_TIMESTAMP AND auction_state = 'Active') THEN

		SELECT seller INTO auction_seller
        FROM auction
        WHERE id = auction_id;
		
        
        SELECT id, value, bidder
        INTO winning_bid
        FROM bid
        WHERE auction = auction_id
        ORDER BY value DESC
        LIMIT 1;

        
        IF FOUND THEN
			
            
            UPDATE auction
            SET auction_state = 'Finished'
            WHERE id = auction_id;

            auction_finished := TRUE;  

			INSERT INTO notification (description, general_user_id,notification_type, auction)
            VALUES ('The auction ended, you Won!', winning_bid.bidder,'Auction Closed'::notification_type_enum, auction_id);
			
        ELSE
            
            UPDATE auction
            SET auction_state = 'Finished without bids'
            WHERE id = auction_id;

            auction_finished := TRUE;  
        END IF;

        
        FOR follower_id IN
            SELECT f.follower
            FROM follow_auction f
            JOIN users u ON u.id = f.follower
            WHERE (f.auction = auction_id
            AND u.following_auction_closed_notifications = TRUE)
        LOOP           
            INSERT INTO notification (description, general_user_id,notification_type, auction)
            VALUES ('An auction you were following just ended', follower_id,'Auction Closed'::notification_type_enum, auction_id);

        END LOOP;

        
        INSERT INTO notification (description, general_user_id,notification_type, auction)
        VALUES ( 'One of your auctions just ended...', auction_seller,'Auction Closed'::notification_type_enum, auction_id);

	
	ELSIF EXISTS (SELECT 1 FROM auction WHERE id = auction_id AND (auction_state = 'Finished' OR auction_state = 'Finished without bids')) THEN
		auction_finished := TRUE;
		
	END IF;
	
    RETURN auction_finished;  
END;
$$;







CREATE OR REPLACE FUNCTION sendRatingNotification()
RETURNS TRIGGER
LANGUAGE plpgsql
AS $$
DECLARE
    ratingNotification BOOLEAN;
    msg TEXT;
    newRate BOOLEAN;
BEGIN
    newRate := TG_ARGV[0]::BOOLEAN;

    SELECT rating_notifications INTO ratingNotification
    FROM users
    WHERE id = NEW.rated_user;

    IF ratingNotification THEN
        IF newRate THEN
            msg := 'You have been rated ' || NEW.rate || ' stars!';
        ELSE
			IF OLD.rate IS NOT DISTINCT FROM NEW.rate THEN
				RAISE NOTICE 'User already rated with % stars!', NEW.rate;
				RETURN NULL;
			END IF;
            msg := 'A rate changed from ' || OLD.rate || ' to ' || NEW.rate || ' stars!';
        END IF;

        INSERT INTO notification (description, general_user_id, notification_type, rate_user)
        VALUES (msg, NEW.rated_user, 'Rating'::notification_type_enum, NEW.rater_user);
    END IF;

    RETURN NEW;
END;
$$;












CREATE OR REPLACE FUNCTION set_user_blocked()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    
    UPDATE users
    SET blocked = TRUE
    WHERE id = NEW.blocked_user;

    
    INSERT INTO notification (description, general_user_id, notification_type, block)
    VALUES ('You have been blocked', NEW.blocked_user, 'Blocked'::notification_type_enum, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_block_insert_trigger
AFTER INSERT ON block
FOR EACH ROW
EXECUTE FUNCTION set_user_blocked();


CREATE OR REPLACE FUNCTION update_user_blocked()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    IF NEW.appeal_accepted = TRUE AND NEW.end_time > CURRENT_TIMESTAMP THEN
        UPDATE users
        SET blocked = FALSE
        WHERE id = NEW.blocked_user;

        INSERT INTO notification (description, general_user_id,notification_type, block)
        VALUES ( 'Your appeal has been accepted!', NEW.blocked_user, 'Unblocked'::notification_type_enum, NEW.id);

    END IF;

    
    IF NEW.appeal_accepted = FALSE AND NEW.end_time > CURRENT_TIMESTAMP THEN
        INSERT INTO notification (description, general_user_id,notification_type, block)
        VALUES ( 'Your appeal has been rejected!', NEW.blocked_user, 'Blocked'::notification_type_enum, NEW.id);
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_block_update_trigger
AFTER UPDATE OF appeal_accepted ON block
FOR EACH ROW
EXECUTE FUNCTION update_user_blocked();


CREATE OR REPLACE FUNCTION update_user_wallet()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    IF NEW.transaction_type = 'Auction' THEN
        
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

        UPDATE users
        SET wallet = wallet + NEW.amount,
			available_balance = available_balance + NEW.amount
        WHERE id = NEW.seller_id;

    ELSIF NEW.transaction_type = 'Advertisement' THEN
        
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

    ELSIF NEW.transaction_type = 'Subscription' THEN
        
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

    ELSIF NEW.transaction_type = 'Wallet' THEN
        
        UPDATE users
        SET wallet = wallet + NEW.amount,
            available_balance = available_balance + NEW.amount
        WHERE id = NEW.user_id;
    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_transaction_insert_trigger
AFTER INSERT ON user_transaction
FOR EACH ROW
EXECUTE FUNCTION update_user_wallet();


CREATE OR REPLACE FUNCTION check_user_wallet_before_wallet_transaction_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    available_balance_r NUMERIC;
BEGIN
    
    SELECT available_balance INTO available_balance_r
    FROM users
    WHERE id = NEW.user_id;

    
    IF available_balance_r >= (- NEW.amount) THEN
        RETURN NEW; 
    ELSE
        
        RAISE EXCEPTION 'Insufficient funds for user ID %: Attempted to withdraw from wallet %.2f, but available balance is %.2f',
            NEW.user_id, NEW.amount, available_balance_r;
    END IF;
END;
$$;

CREATE TRIGGER before_wallet_transaction_insert_trigger
BEFORE INSERT ON user_transaction
FOR EACH ROW
WHEN (NEW.transaction_type = 'Wallet')
EXECUTE FUNCTION check_user_wallet_before_wallet_transaction_insert();


CREATE OR REPLACE FUNCTION handle_before_advertisement_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    user_id INTEGER;
    available_balance_r NUMERIC;

    auction_finished BOOLEAN;
BEGIN
	
    
    auction_finished := finish_auction(NEW.auction);


    
    IF NOT auction_finished THEN

        
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot advertise auction unless the auction is active.';
			RETURN NULL;
        END IF;

        

        
        SELECT auction.seller_id INTO user_id
        FROM auction
        WHERE id = NEW.auction;

        
        SELECT available_balance INTO available_balance_r
        FROM users
        WHERE id = user_id;

        
        IF available_balance_r >= NEW.cost THEN
            
            UPDATE users
            SET available_balance = available_balance - NEW.cost
            WHERE id = user_id;

            RETURN NEW; 
        ELSE
            
            RAISE NOTICE 'Insufficient funds for user ID %: Attempted to create advertisement costing %.2f, but available balance is %.2f',
                user_id, NEW.cost, available_balance_r;
			RETURN NULL;
        END IF;
	ELSE
		RAISE NOTICE 'Auction ID % has already finished.',
        NEW.auction;
		RETURN NULL;
	END IF;
END;
$$;

CREATE TRIGGER before_advertisement_insert_trigger
BEFORE INSERT ON advertisement
FOR EACH ROW
EXECUTE FUNCTION handle_before_advertisement_insert();


CREATE OR REPLACE FUNCTION handle_after_advertisement_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    user_id INTEGER;
BEGIN
    
    UPDATE auction
    SET advertised = TRUE
    WHERE id = NEW.auction;

    
    SELECT auction.seller_id INTO user_id
    FROM auction
    WHERE id = NEW.auction;

    
    INSERT INTO user_transaction (amount, transaction_type, user_id, advertisement)
    VALUES (NEW.cost, 'Advertisement'::transaction_type_enum, user_id, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_advertisement_insert_trigger
AFTER INSERT ON advertisement
FOR EACH ROW
EXECUTE FUNCTION handle_after_advertisement_insert();


CREATE OR REPLACE FUNCTION check_user_wallet_before_subscription_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    available_balance_r NUMERIC;
	is_subscribed Bool;
BEGIN
	SELECT subscribed INTO is_subscribed
	FROM users
	WHERE id = NEW.user_id;

	
	SELECT available_balance INTO available_balance_r
	FROM users
	WHERE id = NEW.user_id;
	
	IF is_subscribed THEN
	    RAISE EXCEPTION 'User is already subscribed!';
    
    ELSIF available_balance_r >= NEW.cost THEN
        
        UPDATE users
        SET available_balance = available_balance - NEW.cost
        WHERE id = NEW.user_id;

        RETURN NEW; 
    ELSE
        
        RAISE EXCEPTION 'Insufficient funds for user ID %: Attempted to create subscription costing %, but available balance is %',
            NEW.user_id, NEW.cost, available_balance_r;
    END IF;
END;
$$;

CREATE TRIGGER before_subscription_insert_trigger
BEFORE INSERT ON subscription
FOR EACH ROW
EXECUTE FUNCTION check_user_wallet_before_subscription_insert();


CREATE OR REPLACE FUNCTION handle_after_subscription_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    UPDATE users
    SET subscribed = TRUE
    WHERE id = NEW.user_id;

    
    INSERT INTO user_transaction (amount, transaction_type, user_id, subscription)
    VALUES (NEW.cost, 'Subscription'::transaction_type_enum, NEW.user_id, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_subscription_insert_trigger
AFTER INSERT ON subscription
FOR EACH ROW
EXECUTE FUNCTION handle_after_subscription_insert();



CREATE OR REPLACE FUNCTION handle_bid_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    available_balance_r NUMERIC;
    current_highest_bid RECORD;
    state auction_state_enum;
    min_bid NUMERIC;
    bid_interval NUMERIC;
    auction_finished BOOLEAN;
BEGIN
    
    auction_finished := finish_auction(NEW.auction);

    
    IF NOT auction_finished THEN
        
        PERFORM pg_advisory_xact_lock(NEW.auction);

        
        SELECT auction_state, minimum_bid INTO state, min_bid
        FROM auction
        WHERE id = NEW.auction;

        IF FOUND AND state = 'Active' THEN
		
            SELECT minimal_bid_interval INTO bid_interval
            FROM site_config
            WHERE id = 1;
			
			
            SELECT id, value, bidder
            INTO current_highest_bid
            FROM bid
            WHERE auction = NEW.auction
            ORDER BY value DESC
            LIMIT 1
            FOR UPDATE;

            
            IF FOUND AND (NEW.value <= current_highest_bid.value + bid_interval) THEN
                RAISE NOTICE 'Invalid bid made by user ID %: Attempted to bid %.2f, but bid need to be at least %.2f',
                    NEW.bidder, NEW.value, current_highest_bid.value + bid_interval;
				RETURN NULL;
            END IF;

            
            SELECT available_balance INTO available_balance_r
            FROM users
            WHERE id = NEW.bidder;

            
            IF available_balance_r < NEW.value THEN
                RAISE NOTICE 'Insufficient funds for user ID %: Attempted to bid %.2f, but available balance is %.2f',
                    NEW.bidder, NEW.value, available_balance_r;
				RETURN NULL;
            END IF;

            
            IF min_bid > NEW.value THEN
                RAISE NOTICE 'Invalid bid made by user ID %: Attempted to bid %.2f, but minimum acceptable bid is %.2f',
                    NEW.bidder, NEW.value, min_bid;
				RETURN NULL;
            END IF;

            
            UPDATE users
            SET available_balance = available_balance - NEW.value
            WHERE id = NEW.bidder;

            
            IF current_highest_bid IS NOT NULL THEN
                UPDATE users
                SET available_balance = available_balance + current_highest_bid.value
                WHERE id = current_highest_bid.bidder;
            END IF;

            RETURN NEW;
        ELSE
            RAISE NOTICE 'Auction is not active ID %: User ID % Attempted to bid %.2f.',
                NEW.auction, NEW.bidder, NEW.value;
			RETURN NULL;
        END IF;
    ELSE
        RAISE NOTICE 'Auction ID % has already finished. User ID % attempted to bid %.2f.',
            NEW.auction, NEW.bidder, NEW.value;
		RETURN NULL;
    END IF;
END;
$$;

CREATE TRIGGER before_bid_insert_trigger
BEFORE INSERT ON bid
FOR EACH ROW
EXECUTE FUNCTION handle_bid_insert();


CREATE OR REPLACE FUNCTION after_bid_insert_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INT;
	old_max_bidder INT;
    seller_id INT;
    end_time_r TIMESTAMP;
BEGIN

    SELECT auction.end_time INTO end_time_r
    FROM auction
    WHERE id = NEW.auction;


    IF end_time_r > CURRENT_TIMESTAMP - INTERVAL '15 minutes' THEN
        UPDATE auction
        SET end_time = end_time_r + INTERVAL '30 minutes'
        WHERE id = NEW.auction;
    END IF;


    
    FOR follower_id IN
        SELECT f.follower
        FROM follow_auction f
        JOIN users u ON u.id = f.follower
        WHERE f.auction = NEW.auction
        AND u.following_auction_new_bid_notifications = TRUE AND u.id <> NEW.bidder
    LOOP
        
        INSERT INTO notification (description, general_user_id, notification_type, auction, bid)
            VALUES ('A new bid was made in a auction you follow', follower_id, 'New Bid'::notification_type_enum, New.auction, New.id);
    END LOOP;
	
	SELECT bidder
	INTO old_max_bidder
	FROM bid
	WHERE auction = NEW.auction
	ORDER BY value DESC
	OFFSET 1
	LIMIT 1
	FOR UPDATE;

	IF FOUND THEN
    
	    INSERT INTO notification (description, general_user_id, notification_type, auction, bid)
	    VALUES ('A bid was made higher than yours!', old_max_bidder, 'New Bid'::notification_type_enum, New.auction, New.id);
	END IF;
	
    
    SELECT seller INTO seller_id
    FROM auction a
    JOIN users u ON u.id = a.seller_id
    WHERE a.id = New.auction
    AND u.seller_auction_ending_notifications = TRUE;

    IF FOUND THEN
        INSERT INTO notification (description, general_user_id, notification_type, auction, bid)
            VALUES ('New bid in one of your auctions!', seller_id, 'New Bid'::notification_type_enum, New.auction, New.id);
    END IF;


    RETURN NEW;
END;
$$;

CREATE TRIGGER after_bid_insert_notification_trigger
AFTER INSERT ON bid
FOR EACH ROW
EXECUTE FUNCTION after_bid_insert_notification();


CREATE OR REPLACE FUNCTION handle_auto_bid()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auto_bid_record RECORD;
    current_highest_bid RECORD;
	top_two_auto_bids RECORD;
    
    first_auto_bid RECORD;
    second_auto_bid RECORD;

	found_first_bidder BOOLEAN = False;

    bid_interval NUMERIC;
    new_bid_value NUMERIC;
BEGIN

    SELECT minimal_bid_interval INTO bid_interval
    FROM site_config
    WHERE id = 1;

  

	FOR top_two_auto_bids IN 
        SELECT * 
        FROM auto_bid
        WHERE auction = NEW.auction
          AND active = TRUE
        ORDER BY max DESC, timestamp ASC
        LIMIT 2
    LOOP
	    IF top_two_auto_bids IS NOT NULL THEN
			IF found_first_bidder THEN
				second_auto_bid := top_two_auto_bids;
			ELSE 
				first_auto_bid := top_two_auto_bids;
				found_first_bidder = True;
			END IF;
		ELSE 
			EXIT;
		END IF;
	END LOOP;
	IF second_auto_bid IS NOT NULL THEN
			
		IF second_auto_bid.max = first_auto_bid.max THEN
	    	new_bid_value := second_auto_bid.max;
		ELSE
			new_bid_value := second_auto_bid.max + bid_interval;
		END IF;
	
		
		UPDATE auto_bid
		SET active = FALSE
		WHERE id = second_auto_bid.id;
	    
		
		INSERT INTO notification (description, general_user_id, notification_type, auction)
		VALUES ('Your auto-bid of maximum ' || second_auto_bid.max || '€ just got surpassed', second_auto_bid.bidder, 'Auto Bid'::notification_type_enum, NEW.auction);
	ELSE
		new_bid_value := NEW.value + bid_interval;
	END IF;

	IF (first_auto_bid.max < NEW.value + bid_interval) AND (second_auto_bid IS NOT NULL)  THEN

	
		UPDATE auto_bid
		SET active = FALSE
		WHERE id = first_auto_bid.id;
		
		INSERT INTO notification (description, general_user_id, notification_type, auction)
                VALUES ('Your auto-bid of maximum ' || first_auto_bid.max || '€ just got surpassed', first_auto_bid.bidder, 'Auto Bid'::notification_type_enum, NEW.auction);
    ELSE
		
		IF (first_auto_bid.bidder <> NEW.bidder) THEN
			INSERT INTO bid (value, bidder, auction)
				VALUES (new_bid_value, first_auto_bid.bidder, NEW.auction);
		END IF;
	END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_bid_insert_trigger
AFTER INSERT ON bid
FOR EACH ROW
EXECUTE FUNCTION handle_auto_bid();



CREATE OR REPLACE FUNCTION verify_auto_bid()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    user_id INTEGER;
    available_balance_r NUMERIC;

    auction_finished BOOLEAN;

    highest_bid_value INTEGER;

    bid_interval NUMERIC;
BEGIN

    
    auction_finished := finish_auction(NEW.auction);

    
    IF NOT auction_finished THEN

        
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot create autoBidder unless the auction is active.';
        	RETURN NULL;
		END IF;

        
        SELECT value
        INTO highest_bid_value
        FROM bid
        WHERE auction = NEW.auction
        ORDER BY value DESC
        LIMIT 1;

        
        SELECT minimal_bid_interval INTO bid_interval
        FROM site_config
        WHERE id = 1;

        
        SELECT available_balance INTO available_balance_r
        FROM users
        WHERE id = NEW.bidder;

        
        IF NEW.max < highest_bid_value + bid_interval THEN
            RAISE NOTICE 'Max value of auction is too low, it needs to be at least %.2f', (highest_bid_value + bid_interval);
        	RETURN NULL;
		END IF;

        
        IF available_balance_r >= NEW.max THEN
            
            UPDATE users
            SET available_balance = available_balance - NEW.max
            WHERE id = NEW.bidder;

            RETURN NEW; 
        ELSE
            
            RAISE NOTICE 'Insufficient funds for user ID %: Attempted to create auto-bid with max %.2f, but available balance is %.2f',
                NEW.bidder, NEW.max, available_balance_r;
        	RETURN NULL;
		END IF;

    ELSE
        RAISE NOTICE 'Auction ID % has already finished.', NEW.auction;
		RETURN NULL;
    END IF;

END;
$$;

CREATE TRIGGER before_auto_bid_insert_trigger
BEFORE INSERT ON auto_bid
FOR EACH ROW
EXECUTE FUNCTION verify_auto_bid();




CREATE OR REPLACE FUNCTION create_auto_bid_first_bid()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    highest_bid_value NUMERIC;
    bid_interval NUMERIC;
BEGIN

    
    SELECT value
    INTO highest_bid_value
    FROM bid
    WHERE auction = NEW.auction
    ORDER BY value DESC
    LIMIT 1;

    
    SELECT minimal_bid_interval INTO bid_interval
    FROM site_config
    WHERE id = 1;

    
    INSERT INTO bid (value, bidder, auction)
    VALUES (highest_bid_value + bid_interval, NEW.bidder, NEW.auction);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_auto_bid_insert_trigger
AFTER INSERT ON auto_bid
FOR EACH ROW
EXECUTE FUNCTION create_auto_bid_first_bid();



CREATE OR REPLACE FUNCTION handle_rate_user_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    IF EXISTS (
        SELECT 1
        FROM rate_user
        WHERE rated_user = NEW.rated_user AND rater_user = NEW.rater_user
    ) THEN
        
        UPDATE rate_user
        SET rate = NEW.rate,
            timestamp = CURRENT_TIMESTAMP
        WHERE rated_user = NEW.rated_user AND rater_user = NEW.rater_user;

        
        RETURN NULL;
    ELSE
        
        RETURN NEW;
    END IF;
END;
$$;

CREATE TRIGGER before_rate_user_insert
BEFORE INSERT ON rate_user
FOR EACH ROW
EXECUTE FUNCTION handle_rate_user_insert();






CREATE TRIGGER after_rated_user_insert_trigger
AFTER INSERT ON rate_user
FOR EACH ROW
EXECUTE FUNCTION sendRatingNotification('true');



CREATE OR REPLACE FUNCTION sendNewAuctionNotifications()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INTEGER;
    sellerName TEXT;
BEGIN
    IF NEW.auction_state = 'Active' THEN
        
        SELECT username INTO sellerName
        FROM general_user
        WHERE id = NEW.seller_id;

        
        FOR follower_id IN
                SELECT follower_user
                FROM follow_user f
                JOIN users u ON u.id = f.follower_user
                WHERE followed_user = NEW.seller_id
                AND u.new_auction_notifications = TRUE
            LOOP
                INSERT INTO notification (description, general_user_id, notification_type, auction)
                VALUES (sellerName || ' just created a new auction!', follower_id, 'New Auction'::notification_type_enum, NEW.id);
            END LOOP;
    END IF;
    RETURN NEW;
END;
$$;

CREATE TRIGGER after_auction_insert_trigger
AFTER INSERT ON auction
FOR EACH ROW
EXECUTE FUNCTION sendNewAuctionNotifications();



CREATE OR REPLACE FUNCTION free_bid_money(highest_bidder_id INTEGER, highest_bid_value NUMERIC)
    RETURNS VOID
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    IF highest_bidder_id IS NOT NULL THEN
        UPDATE users
        SET available_balance = available_balance + highest_bid_value
        WHERE id = highest_bidder_id;
    END IF;
END;
$$;


CREATE OR REPLACE FUNCTION check_auction_state()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    highest_bidder_id INTEGER;
    highest_bid_value NUMERIC;
	winning_bid_id INTEGER;
	auction_seller INTEGER;
    follower_id INT;
    sellerName TEXT;
BEGIN

	
    
    SELECT bidder, value, id
    INTO highest_bidder_id, highest_bid_value, winning_bid_id
    FROM bid
    WHERE auction = OLD.id
    ORDER BY value DESC
    LIMIT 1;

	SELECT seller_id
	INTO auction_seller
	FROM auction
	WHERE id = NEW.id;

    
    IF NEW.auction_state = 'Shipped' THEN
        
        IF OLD.auction_state <> 'Finished' OR OLD.delivery_location IS NULL THEN
            RAISE NOTICE 'Cannot set auction state to "Shipped" unless it is "Finished" and delivery_location is not null.';
			RETURN NULL;
        ELSE

			
            INSERT INTO user_transaction (amount, transaction_type, winner_bid, seller, user_id)
            VALUES (highest_bid_value, 'Auction', winning_bid_id, auction_seller, highest_bidder_id);

			
            
            INSERT INTO notification (description, general_user_id, notification_type, auction)
            VALUES ('A new item has been shipped', highest_bidder_id, 'Shipping'::notification_type_enum, NEW.id);
			
        END IF;

    ELSIF NEW.auction_state = 'Canceled' THEN
        PERFORM free_bid_money(highest_bidder_id, highest_bid_value);

        FOR follower_id IN
            SELECT f.follower
            FROM follow_auction f
            JOIN users u ON u.id = f.follower
            WHERE f.auction = NEW.id
            AND u.following_auction_canceled_notifications = TRUE
        LOOP
            INSERT INTO notification (description, general_user_id, notification_type, auction)
            VALUES ('An auction that you follow has been canceled', follower_id, 'Auction Canceled'::notification_type_enum, NEW.id);
        END LOOP;

		IF highest_bidder_id IS NOT NULL THEN
        	
        	INSERT INTO notification (description, general_user_id, notification_type, auction)
        	VALUES ('An auction that you were the highest bidder has been canceled', highest_bidder_id, 'Auction Canceled'::notification_type_enum, NEW.id);
		END IF;
        
        INSERT INTO notification (description, general_user_id, notification_type, auction)
        VALUES ('An auction of yours has been canceled', NEW.seller_id, 'Auction Canceled'::notification_type_enum, NEW.id);

    ELSIF NEW.auction_state = 'Active' THEN
        
        SELECT username INTO sellerName
        FROM general_user
        WHERE id = NEW.seller_id;

        FOR follower_id IN
            SELECT f.follower_user
            FROM follow_user f
            JOIN users u ON u.id = f.follower_user
            WHERE f.followed_user = NEW.seller
            AND u.new_auction_notifications = TRUE
        LOOP
            INSERT INTO notification (description, general_user_id, notification_type, auction)
            VALUES (sellerName || ' just created a new auction!', follower_id, 'New Auction'::notification_type_enum, NEW.id);
        END LOOP;

    END IF;

    RETURN NEW;
END;
$$;

CREATE TRIGGER auction_state_check_trigger
BEFORE UPDATE OF auction_state ON auction
FOR EACH ROW
EXECUTE FUNCTION check_auction_state();


CREATE OR REPLACE FUNCTION handle_auction_evaluation_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    
    auction_finished := finish_auction(NEW.id);

    
    IF NOT auction_finished THEN
        
        IF NOT (OLD.auction_state = 'Draft' OR OLD.auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot evaluate auction unless the auction is active.';
			RETURN NULL;
        ELSIF (OLD.evaluation IS NOT NULL) THEN
            RAISE NOTICE 'Cannot evaluate auction already evaluated.';
			RETURN NULL;
        END IF;
        RETURN NEW;
    ELSE
        RAISE NOTICE 'Auction ID % has already finished. User ID % attempted to make an evaluation.',
            NEW.id, NEW.expert;
		RETURN NULL;
    END IF;
END;
$$;

CREATE TRIGGER before_auction_evaluation_insert_trigger
BEFORE UPDATE OF evaluation ON auction
FOR EACH ROW
EXECUTE FUNCTION handle_auction_evaluation_insert();



CREATE OR REPLACE FUNCTION after_auction_evaluation_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    INSERT INTO notification (description, general_user_id, notification_type, auction)
    VALUES ('Your auction has been evaluated', NEW.seller, 'Evaluation'::notification_type_enum, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_auction_evaluation_insert_trigger
AFTER UPDATE OF evaluation ON auction
FOR EACH ROW
EXECUTE FUNCTION after_auction_evaluation_insert();



CREATE OR REPLACE FUNCTION handle_category_attributes_change()
	RETURNS TRIGGER
    LANGUAGE plpgsql
AS $$
DECLARE
    auctionInfo RECORD;
    attr_key TEXT;
    attr_value TEXT;
    attr_type TEXT;
    enum_options JSON;
BEGIN
    
    FOR auctionInfo IN 
        SELECT id, attribute_values
        FROM auction
        WHERE category = OLD.id  
    LOOP

        
        FOR attr_key, attr_value IN 
            SELECT key, value
            FROM json_each_text(auctionInfo.attribute_values::json) 
        LOOP
            
            attr_type := (
                SELECT category_attr->>'type' 
                FROM json_array_elements(NEW.attributes_list::json) AS category_attr
                WHERE category_attr->>'name' = attr_key  
                LIMIT 1
            );

            
            IF attr_type IS NOT NULL THEN
                
                IF attr_type = 'enum' THEN
                    
                    enum_options := (
                        SELECT category_attr->'options'
                        FROM json_array_elements(NEW.attributes_list::json) AS category_attr
                        WHERE category_attr->>'name' = attr_key
                        LIMIT 1
                    );

                    
                    IF NOT EXISTS (
                        SELECT 1
                        FROM json_array_elements_text(enum_options) AS option
                        WHERE option = attr_value
                    ) THEN
                        
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key 
                        WHERE id = auctionInfo.id;
                    END IF;

                
                ELSIF attr_type = 'string' THEN
                    
                    IF attr_value IS NULL OR attr_value = '' THEN
                        
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key 
                        WHERE id = auctionInfo.id;
                    END IF;

                
                ELSIF attr_type = 'integer' THEN
                    
                    IF NOT attr_value ~ '^\d+$' THEN
                        
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key 
                        WHERE id = auctionInfo.id;
                    END IF;

                
                ELSIF attr_type = 'float' THEN
                    
                    IF NOT attr_value ~ '^\d+(\.\d+)?$' THEN
                        
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key 
                        WHERE id = auctionInfo.id;
                    END IF;
                END IF;

			
            END IF;

            
            IF NOT EXISTS (
                SELECT 1 
                FROM json_array_elements(NEW.attributes_list::json) AS category_attr
                WHERE category_attr->>'name' = attr_key
            ) THEN
                
                UPDATE auction
                SET attribute_values = attribute_values::jsonb - attr_key 
                WHERE id = auctionInfo.id;
            END IF;
        END LOOP;
    END LOOP;

    RETURN NEW;
END;
$$;


CREATE TRIGGER after_category_update
BEFORE UPDATE OF attributes_list ON category
FOR EACH ROW
EXECUTE FUNCTION handle_category_attributes_change();



CREATE OR REPLACE FUNCTION handle_message_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    
    auction_finished := finish_auction(NEW.auction);

    
    IF NOT auction_finished THEN
        
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot send a message unless the auction is active.';
			RETURN NULL;
        END IF;

        RETURN NEW;
    ELSE
        RAISE NOTICE 'Auction ID % has already finished. User ID % attempted to send message.',
            NEW.auction, NEW.general_user_id;
		RETURN NULL;
    END IF;
END;
$$;

CREATE TRIGGER before_message_insert_trigger
BEFORE INSERT ON message
FOR EACH ROW
EXECUTE FUNCTION handle_message_insert();




CREATE OR REPLACE FUNCTION after_message_insert_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INT;
    sellerID INT;
BEGIN
    
    FOR follower_id IN
        SELECT f.follower
        FROM follow_auction f
        JOIN users u ON u.id = f.follower
        WHERE f.auction = NEW.auction
          AND u.new_message_notifications = TRUE AND u.id <> NEW.general_user_id
    LOOP
        
        INSERT INTO notification (description, general_user_id, notification_type, auction)
        VALUES ('New message posted in an auction you follow', follower_id, 'New Message'::notification_type_enum, NEW.auction);
    END LOOP;

    
    SELECT seller INTO sellerID
    FROM auction
    WHERE id = NEW.auction;

    INSERT INTO notification (description, general_user_id, notification_type, auction)
    VALUES ('An auction of yours has received a new message', sellerID, 'New Message'::notification_type_enum, NEW.auction);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_message_insert_notification_trigger
AFTER INSERT ON message
FOR EACH ROW
EXECUTE FUNCTION after_message_insert_notification();



CREATE OR REPLACE FUNCTION handle_report_auction_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    
    auction_finished := finish_auction(NEW.auction);

    
    IF NOT auction_finished THEN
        
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot report auction unless the auction is active.';
			RETURN NULL;
        END IF;

        IF EXISTS (SELECT 1 FROM report_auction WHERE auction = NEW.auction AND reporter = NEW.reporter) THEN
            RAISE NOTICE 'Auction already reported.';
			RETURN NULL;
        END IF;

        RETURN NEW;
    ELSE
        RAISE NOTICE 'Auction ID % has already finished. User ID % attempted to report.',
            NEW.auction, NEW.reporter;
		RETURN NULL;
    END IF;
END;
$$;

CREATE TRIGGER before_report_auction_insert_trigger
BEFORE INSERT ON report_auction
FOR EACH ROW
EXECUTE FUNCTION handle_report_auction_insert();



CREATE OR REPLACE FUNCTION after_auction_reported_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INT;
	sellerID INT;
BEGIN
    
    FOR follower_id IN
        SELECT f.follower
        FROM follow_auction f
        JOIN users u ON u.id = f.follower
        WHERE f.auction = NEW.auction
    LOOP
		INSERT INTO notification (description, general_user_id, notification_type, auction, report_auction)
    	VALUES ('Auction ' || NEW.auction || ' has been reported', follower_id, 'Auction Reported'::notification_type_enum, NEW.auction, NEW.id);
    END LOOP;

	SELECT seller INTO sellerID
    FROM auction
    WHERE id = NEW.auction;

	INSERT INTO notification (description, general_user_id, notification_type, auction, report_auction)
    VALUES ('One of your auctions has been reported', sellerID, 'Auction Reported'::notification_type_enum, NEW.auction, NEW.id);
   
    RETURN NEW;
END;
$$;

CREATE TRIGGER after_auction_reported_notification_trigger
AFTER INSERT ON report_auction
FOR EACH ROW
EXECUTE FUNCTION after_auction_reported_notification();


CREATE OR REPLACE FUNCTION sendReportNotification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    INSERT INTO notification (description, general_user_id, notification_type, report)
    VALUES ('You have been reported, behave well.', NEW.reported, 'User Reported'::notification_type_enum, NEW.id);

    RETURN NEW;

END;
$$;

CREATE TRIGGER after_report_user_insert_trigger
AFTER INSERT ON report_user
FOR EACH ROW
EXECUTE FUNCTION sendReportNotification();




CREATE OR REPLACE FUNCTION handle_category_delete()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    
    UPDATE auction
    SET category = 0  
		attribute_values = '{}'
    WHERE category = OLD.id;

    RETURN OLD; 
END;
$$;

CREATE TRIGGER before_category_delete_trigger
BEFORE DELETE ON category
FOR EACH ROW
EXECUTE FUNCTION handle_category_delete();



CREATE OR REPLACE FUNCTION send_follow_user_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    
    INSERT INTO notification (description, general_user_id, notification_type, follower_id)
    VALUES ('You have a new follower!', NEW.followed_user, 'User Follow'::notification_type_enum, NEW.follower_user);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_follow_user_trigger
AFTER INSERT ON follow_user
FOR EACH ROW
EXECUTE FUNCTION send_follow_user_notification();



CREATE OR REPLACE FUNCTION send_unfollow_user_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    
    INSERT INTO notification (description, general_user_id, notification_type, follower_id)
    VALUES ('You lost a follower!', OLD.followed_user, 'User Follow'::notification_type_enum, OLD.follower_user);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_unfollow_user_trigger
AFTER DELETE ON follow_user
FOR EACH ROW
EXECUTE FUNCTION send_unfollow_user_notification();





CREATE TRIGGER after_rated_user_update_trigger
AFTER UPDATE OF rate ON rate_user
FOR EACH ROW
EXECUTE FUNCTION sendRatingNotification('false');






CREATE OR REPLACE FUNCTION unblock_user(user_id_r INTEGER)
    RETURNS VOID
    LANGUAGE plpgsql
AS
$$
DECLARE
    rows_updated INTEGER;
BEGIN
    
    UPDATE users
    SET blocked = FALSE
    WHERE id = user_id_r
      AND blocked = TRUE
      AND NOT EXISTS (   
          SELECT 1
          FROM block
          WHERE blocked_user = user_id_r
            AND end_time > CURRENT_TIMESTAMP
      );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    
    IF rows_updated > 0 THEN
        
        INSERT INTO notification (description, general_user_id, notification_type)
        VALUES ('The time has passed, you have been unblocked!', user_id_r, 'Unblocked'::notification_type_enum);
    END IF;

END;
$$;

CREATE OR REPLACE FUNCTION unsubscribe_user(user_id_r INTEGER)
RETURNS VOID
LANGUAGE plpgsql
AS
$$
DECLARE
    rows_updated INTEGER;
BEGIN
    
    UPDATE users
    SET subscribed = FALSE
    WHERE id = user_id_r
    AND subscribed = TRUE
    AND NOT EXISTS (   
        SELECT 1
        FROM subscription
        WHERE subscription.user_id = user_id_r
        AND end_time > CURRENT_TIMESTAMP
    );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    
    IF rows_updated > 0 THEN
        
        INSERT INTO notification (description, general_user_id, notification_type)
        VALUES ('Subscription end reached!', user_id_r, 'Subscription End'::notification_type_enum);
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION unadvertise_auction(auction_id INTEGER)
RETURNS VOID
LANGUAGE plpgsql
AS
$$
DECLARE
    rows_updated INTEGER;
    user_id INTEGER;
BEGIN

    
    UPDATE auction
    SET advertised = FALSE
    WHERE id = auction_id
    AND advertised = TRUE
    AND NOT EXISTS (   
        SELECT 1
        FROM advertisement
        WHERE advertisement.auction = auction_id
        AND end_time > CURRENT_TIMESTAMP
    );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    
    IF rows_updated > 0 THEN
        SELECT auction.seller_id INTO user_id
        FROM auction
        WHERE id = auction_id;

        
        INSERT INTO notification (description, general_user_id, notification_type, auction)
        VALUES ('Advertisement end reached!', user_id, 'Advertisement End'::notification_type_enum, auction_id);
    END IF;
END;
$$;

CREATE OR REPLACE FUNCTION dailyChecks()
RETURNS void
LANGUAGE plpgsql
AS
$$
DECLARE
    users RECORD;
    auction RECORD;
BEGIN
    
    FOR users IN
        SELECT id
        FROM users
        WHERE blocked = TRUE
    LOOP
        PERFORM unblock_user(users.id);
    END LOOP;

    
    FOR users IN
        SELECT id
        FROM users
        WHERE subscribed = TRUE
    LOOP
        PERFORM unsubscribe_user(users.id);
    END LOOP;

    
    FOR auction IN
        SELECT id
        FROM auction
        WHERE advertised = TRUE
    LOOP
        PERFORM unadvertise_auction(auction.id);
    END LOOP;

END;
$$;


SELECT cron.schedule('daily_midnight_task', '0 0 * * *', $$ SELECT dailyChecks(); $$);




INSERT INTO general_user (username, role, email, password) VALUES 
    ('user1', 'Regular User', 'user1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('user2', 'Regular User', 'user2@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('expert1', 'Expert', 'expert1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('admin1', 'Admin', 'admin1@example.com', '$2y$10$HfzIhGCCaxqyaIdGgjARSuOKAcm1Uy82YfLuNaajn6JrjLWy9Sj/W'),
    ('DeGoat', 'Regular User', 'postgres@lbaw.com', '$2y$12$tXUIBJcuZbN2UDfao6E3w.VcxQ/SQG2bhgpTW2yQshQr4bQP2yvA2'),
    ('user3', 'Regular User', 'user3@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ('expert2', 'Expert', 'expert2@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'admin2', 'Admin', 'admin2@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'guest1', 'Regular User', 'guest1@site.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'guest2', 'Regular User', 'guest2@site.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'moderator1', 'Admin', 'moderator1@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'user4', 'Regular User', 'user4@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'expert3', 'Expert', 'expert3@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'admin3', 'Admin', 'admin3@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'user5', 'Regular User', 'user5@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'user6', 'Regular User', 'user6@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'expert4', 'Expert', 'expert4@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'guest3', 'Regular User', 'guest3@site.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'moderator2', 'Admin', 'moderator2@example.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345'),
    ( 'DeHero', 'Regular User', 'dehero@lbaw.com', '$2y$10$abcdef12345abcdef12345abcdef12345abcdef12345abcdef12345');
-- Password is 1234. Generated using Hash::make('1234')

-- Sample data for users
INSERT INTO users (id, wallet, available_balance, blocked, subscribed) VALUES
    (1, 100, 50, FALSE, TRUE),
    (2, 1000, 800, FALSE, FALSE),
    (3, 500, 250, TRUE, FALSE),
    (4, 2000, 1500, FALSE, TRUE),
    (5, 300, 150, FALSE, TRUE),
    (6, 750, 600, FALSE, FALSE),
    (7, 0, 0, TRUE, FALSE),
    (8, 5000, 4500, FALSE, TRUE),
    (9, 100, 100, FALSE, FALSE),
    (10, 1200, 1000, TRUE, TRUE),
    (11, 800, 700, FALSE, FALSE),
    (12, 50, 30, FALSE, TRUE),
    (13, 400, 200, TRUE, FALSE),
    (14, 1000, 500, FALSE, TRUE),
    (15, 250, 100, TRUE, FALSE),
    (16, 600, 300, FALSE, FALSE),
    (17, 0, 0, TRUE, FALSE),
    (18, 7000, 6500, FALSE, TRUE),
    (19, 900, 850, FALSE, TRUE),
    (20, 150, 75, TRUE, FALSE);

-- Sample data for expert
INSERT INTO expert (id) VALUES
    (3),
    (6),
    (8),
    (12),
    (15);

-- Sample data for admin
INSERT INTO admin (id) VALUES
    (4), 
    (7), 
    (9), 
    (11); 

-- Sample data for category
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
        }
    ]'), 

    ('Furniture', '[
        {
            "name": "weight",
            "type": "real",
            "required": false
        }
    ]'), 

    ('Clothing', '[
        {
            "name": "size",
            "type": "enum",
            "required": true,
            "options": ["XS", "S", "M", "L", "XL", "XXL"]
        },
        {
            "name": "material",
            "type": "string",
            "required": false
        }
    ]'),

    ('Books', '[
        {
            "name": "author",
            "type": "string",
            "required": true
        },
        {
            "name": "publication_year",
            "type": "integer",
            "required": false
        }
    ]'),('Vehicles', '[
        {
            "name": "make",
            "type": "string",
            "required": true
        },
        {
            "name": "model",
            "type": "string",
            "required": true
        },
        {
            "name": "year",
            "type": "integer",
            "required": true
        },
        {
            "name": "mileage",
            "type": "real",
            "required": false
        }
    ]'), ('Toys', '[
        {
            "name": "age_group",
            "type": "enum",
            "required": true,
            "options": ["0-3", "4-7", "8-12", "13+"]
        },
        {
            "name": "material",
            "type": "string",
            "required": false
        }
    ]'),('Jewelry', '[
        {
            "name": "material",
            "type": "string",
            "required": true
        },
        {
            "name": "weight",
            "type": "real",
            "required": false
        },
        {
            "name": "gemstone",
            "type": "string",
            "required": false
        }
    ]'),('Sports Equipment', '[
        {
            "name": "type",
            "type": "string",
            "required": true
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        },
        {
            "name": "weight",
            "type": "real",
            "required": false
        }
    ]'),('Pet Supplies', '[
        {
            "name": "pet_type",
            "type": "enum",
            "required": true,
            "options": ["dog", "cat", "bird", "fish", "other"]
        },
        {
            "name": "size",
            "type": "string",
            "required": false
        }
    ]'),('Art', '[
        {
            "name": "medium",
            "type": "enum",
            "required": true,
            "options": ["painting", "sculpture", "digital", "print"]
        },
        {
            "name": "artist",
            "type": "string",
            "required": true
        },
        {
            "name": "year",
            "type": "integer",
            "required": false
        }
    ]'),('Beauty & Personal Care', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["makeup", "skincare", "haircare", "perfume"]
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        },
        {
            "name": "size",
            "type": "real",
            "required": false
        }
    ]'),('Office Supplies', '[
        {
            "name": "type",
            "type": "string",
            "required": true
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        },
        {
            "name": "quantity",
            "type": "integer",
            "required": false
        }
    ]'), ('Garden & Outdoors', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["tools", "plants", "decor", "furniture"]
        },
        {
            "name": "material",
            "type": "string",
            "required": false
        },
        {
            "name": "weather_resistant",
            "type": "boolean",
            "required": false
        }
    ]'), ('Musical Instruments', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["string", "percussion", "wind", "electronic"]
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        },
        {
            "name": "year",
            "type": "integer",
            "required": false
        }
    ]'), ('Home Appliances', '[
        {
            "name": "type",
            "type": "string",
            "required": true
        },
        {
            "name": "energy_rating",
            "type": "string",
            "required": false
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        }
    ]'),('Health', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["medicine", "supplements", "devices"]
        },
        {
            "name": "expiration_date",
            "type": "date",
            "required": true
        },
        {
            "name": "brand",
            "type": "string",
            "required": false
        }
    ]'),('Real Estate', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["house", "apartment", "land", "commercial"]
        },
        {
            "name": "area",
            "type": "real",
            "required": true
        },
        {
            "name": "bedrooms",
            "type": "integer",
            "required": false
        },
        {
            "name": "bathrooms",
            "type": "integer",
            "required": false
        }
    ]'),

    ('Food & Beverages', '[
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["snack", "beverage", "ingredient"]
        },
        {
            "name": "expiration_date",
            "type": "date",
            "required": true
        },
        {
            "name": "weight",
            "type": "real",
            "required": false
        }
    ]'),

    ('Games & Entertainment', '[
        {
            "name": "platform",
            "type": "string",
            "required": true
        },
        {
            "name": "type",
            "type": "enum",
            "required": true,
            "options": ["board game", "video game", "puzzle", "toy"]
        },
        {
            "name": "multiplayer",
            "type": "boolean",
            "required": false
        }
    ]');



-- Sample data for expert_category
INSERT INTO expert_category (expert, category) VALUES 
    (3, 1),  -- expert1 (ID 3) is specialized in Electronics (category ID 1)
    (3, 2),  -- expert1 (ID 3) is specialized in Furniture (category ID 2)
    (3, 3);  -- expert1 (ID 3) is specialized in Collectibles (category ID 3)

INSERT INTO auction (name, description, location, end_time, minimum_bid, seller_id, category, attribute_values, auction_state) VALUES
    ('Vintage Camera', 'A vintage camera from the 1960s.', 'Lisbon', CURRENT_TIMESTAMP + INTERVAL '10 days', 50, 1, 1, '{"color":"blue", "condition":"new"}', 'Active'),
    ('Antique Table', 'An antique wooden table.', 'Porto', CURRENT_TIMESTAMP + INTERVAL '5 days', 100, 2, 2, '{"weight":"4.15"}', 'Active'),
    ('Rare Coin Collection', 'A rare collection of ancient coins.', 'Coimbra', CURRENT_TIMESTAMP + INTERVAL '15 days', 500, 3, 3, '{"weight":"40.5"}', 'Draft'),
    ('Smartphone', 'A barely used smartphone in mint condition.', 'Braga', CURRENT_TIMESTAMP + INTERVAL '7 days', 300, 1, 1, '{"color":"black", "condition":"brand new"}', 'Active'),
    ('Designer Chair', 'A stylish and modern chair.', 'Aveiro', CURRENT_TIMESTAMP + INTERVAL '12 days', 200, 2, 2, '{"weight":"8.75"}', 'Draft'),
    ('Classic Painting', 'A classic 18th-century oil painting.', 'Faro', CURRENT_TIMESTAMP + INTERVAL '20 days', 1000, 3, 3, '{"weight":"40.5"}', 'Active'),
    ('Retro Television', 'A fully functional retro TV from the 1980s.', 'Lisbon', CURRENT_TIMESTAMP + INTERVAL '8 days', 150, 2, 1, '{"color":"red", "condition":"old"}', 'Active'),
    ('Oak Dining Table', 'A handcrafted oak dining table.', 'Porto', CURRENT_TIMESTAMP + INTERVAL '14 days', 400, 3, 2, '{"weight":"25.0"}', 'Draft'),
    ('Vintage Comic Book', 'First edition superhero comic.', 'Braga', CURRENT_TIMESTAMP + INTERVAL '20 days', 250, 1, 3, '{"weight":"40.5"}', 'Active'),
    ('Gaming Laptop', 'High-performance gaming laptop with 16GB RAM.', 'Lisbon', CURRENT_TIMESTAMP + INTERVAL '10 days', 1000, 2, 1, '{"color":"black", "condition":"new"}', 'Active'),
    ('Antique Lamp', 'A 19th-century decorative lamp.', 'Faro', CURRENT_TIMESTAMP + INTERVAL '6 days', 120, 1, 2, '{"weight":"3.2"}', 'Active'),
    ('Classic Vinyl Records', 'A collection of jazz vinyl records.', 'Coimbra', CURRENT_TIMESTAMP + INTERVAL '12 days', 90, 3, 3, '{"weight":"40.5"}', 'Finished without bids'),
    ('Smart Watch', 'Latest model smartwatch with fitness tracking.', 'Lisbon', CURRENT_TIMESTAMP + INTERVAL '5 days', 250, 2, 1, '{"color":"green", "condition":"brand new"}', 'Shipped'),
    ('Luxury Sofa', 'Modern luxury leather sofa.', 'Porto', CURRENT_TIMESTAMP + INTERVAL '18 days', 800, 3, 2, '{"weight":"40.5"}', 'Active'),
    ('Gold Necklace', '24k gold necklace with a unique design.', 'Faro', CURRENT_TIMESTAMP + INTERVAL '25 days', 5000, 1, 3, '{"weight":"40.5"}', 'Active'),
    ('Drone', 'Quadcopter with HD camera and long battery life.', 'Aveiro', CURRENT_TIMESTAMP + INTERVAL '15 days', 350, 2, 1, '{"color":"white", "condition":"new"}', 'Draft'),
    ('Antique Mirror', 'A beautifully carved antique mirror.', 'Braga', CURRENT_TIMESTAMP + INTERVAL '7 days', 300, 3, 2, '{"weight":"12.0"}', 'Active');

-- Sample data for report_user
INSERT INTO report_user (description, reported, reporter) VALUES
    ('User reported for spamming.', 1, 2),
    ('User reported for inappropriate behavior.', 2, 3),
    ('User reported for fraudulent activity.', 3, 1),
    ('User reported for harassment.', 1, 4),
    ('User reported for posting misleading information.', 2, 1),
    ('User reported for violating platform rules.', 4, 3),
    ('User reported for abusive language.', 3, 2),
    ('User reported for creating fake accounts.', 1, 3),
    ('User reported for sharing unauthorized content.', 2, 4),
    ('User reported for selling prohibited items.', 4, 1);

-- Sample data for block
INSERT INTO block (block_message, report, block_admin, blocked_user) VALUES
    ('User blocked for suspicious activity.', 1, 4, 1),
    ('User blocked for harassment.', 2, 4, 3),
    ('User blocked for fraudulent activity.', 3, 4, 7),
    ('User blocked for multiple policy violations.', 4, 4, 10),
    ('User blocked for inappropriate content.', 5, 4, 13),
    ('User blocked for spamming.', 6, 4, 15),
    ('User blocked for repeated warnings.', 7, 4, 17),
    ('User blocked for suspicious transactions.', 8, 4, 20);

-- Sample data for rate_user
INSERT INTO rate_user (rate, rated_user, rater_user) VALUES
    (5, 1, 2),
    (4, 2, 3),
    (3, 3, 1),
    (2, 4, 5),
    (1, 5, 6),
    (5, 6, 7),
    (4, 7, 8),
    (3, 8, 9),
    (2, 9, 10),
    (1, 10, 11),
    (5, 11, 12),
    (4, 12, 13),
    (3, 13, 14),
    (2, 14, 15),
    (1, 15, 16),
    (5, 16, 17),
    (4, 17, 18),
    (3, 18, 19),
    (2, 19, 20),
    (1, 20, 1);


-- Sample data for follow_user
INSERT INTO follow_user (followed_user, follower_user) VALUES
    (1, 2),
    (2, 3),
    (3, 1),
    (4, 2),
    (5, 3),
    (6, 4),
    (7, 5),
    (8, 6),
    (9, 7),
    (10, 8),
    (1, 9),
    (2, 10),
    (3, 11),
    (4, 12),
    (5, 13),
    (6, 14),
    (7, 15),
    (8, 16),
    (9, 17),
    (10, 18),
    (1, 19),
    (2, 20),
    (20, 1);

-- Sample data for follow_user
INSERT INTO follow_auction (follower, auction) VALUES
    (2, 1), -- Auction 1 is created by seller_id 1, so 2 follows it
    (3, 1),
    (1, 2), -- Auction 2 is created by seller_id 2, so 1 follows it
    (4, 2),
    (5, 3), -- Auction 3 is created by seller_id 3, so 5 follows it
    (6, 3),
    (7, 4), -- Auction 4 is created by seller_id 4, so 7 follows it
    (8, 4),
    (9, 5), -- Auction 5 is created by seller_id 5, so 9 follows it
    (10, 5),
    (11, 6), -- Auction 6 is created by seller_id 6, so 11 follows it
    (12, 6),
    (13, 7), -- Auction 7 is created by seller_id 7, so 13 follows it
    (14, 7),
    (15, 8), -- Auction 8 is created by seller_id 8, so 15 follows it
    (16, 8),
    (17, 9), -- Auction 9 is created by seller_id 9, so 17 follows it
    (18, 9),
    (19, 10), -- Auction 10 is created by seller_id 10, so 19 follows it
    (20, 10);

-- Sample data for subscription
INSERT INTO subscription (end_time, cost, user_id) VALUES
    (CURRENT_TIMESTAMP + INTERVAL '1 month', 10, 1),  
    (CURRENT_TIMESTAMP + INTERVAL '2 months', 15, 2), 
    (CURRENT_TIMESTAMP + INTERVAL '3 months', 20, 3),  
    (CURRENT_TIMESTAMP + INTERVAL '1 month', 10, 4),  
    (CURRENT_TIMESTAMP + INTERVAL '6 months', 50, 5);  

-- Sample data for auto_bid
INSERT INTO auto_bid (max, bidder, auction) VALUES
    (500, 2, 1);

-- Sample data for bid
INSERT INTO bid (value, bidder, auction) VALUES
    (60, 2, 1),
    (80, 3, 2),
    (150, 4, 3),
    (200, 2, 4),
    (100, 5, 5),
    (300, 6, 6),
    (75, 7, 7),
    (500, 8, 8),
    (150, 9, 9),
    (1000, 10, 10),
    (120, 11, 11),
    (200, 12, 12),
    (300, 13, 13),
    (500, 14, 14),
    (200, 15, 15),
    (300, 16, 16),
    (50, 17, 17);

-- Sample data for advertisement
INSERT INTO advertisement (start_time,end_time, cost, auction) VALUES
    (CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL '1 week', 20, 1),
    (CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL '2 weeks', 30, 2),
    (CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL '3 days', 15, 3),
    (CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL '10 days', 25, 4),
    (CURRENT_TIMESTAMP,CURRENT_TIMESTAMP + INTERVAL '5 days', 20, 5);

-- Sample data for message
INSERT INTO message (content, auction, general_user_id) VALUES
    ('What is the condition of this item?', 1, 2);

-- Sample data for notification
INSERT INTO notification (description, general_user_id, notification_type, auction) VALUES
    ('New bid placed on your auction.', 1, 'New Bid', 1);

-- Sample data for user_transaction
INSERT INTO user_transaction (amount, transaction_type, user_id, advertisement) VALUES
    (20, 'Advertisement', 1, 1);

-- Sample data for image
INSERT INTO image (path, general_user_id) VALUES
    ('\images\okshon_logo.png',1);

-- Site config

INSERT INTO site_config (id,subscribe_price,ad_price,minimal_bid_interval) VALUES
(1,20,12,50);

