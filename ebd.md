# EBD: Database Specification Component

Okshon revolutionizes online auctions by offering an engaging, user-friendly platform for competitive bidding. With intuitive design and secure access, it empowers users to buy, sell, and manage auctions with ease. Special features like expert evaluations and auto-bidding provide an enhanced experience, giving users more control and insights while maintaining simplicity for all. Okshon is designed to elevate the auction process for everyone—from casual bidders to power users.

## A4: Conceptual Data Model

The Conceptual Data Model (CDM) defines the main entities, relationships, and rules essential to our system’s structure. It aims to provide a clear foundation for database design, aligning data requirements with the project’s objectives.

### 1. Class diagram

The UML diagram in Figure 1 illustrates the key organizational entities, their interrelationships, attributes, domains, and the multiplicity of relationships for the Okshon platform.

![Actors](./rsc/uml.png)

<p align="center">Figure 1: Class diagram.</p>

### 2. Additional Business Rules

- **BR01** A user cannot bid if his bid is the current highest.
- **BR02** The first bid has a minimal value defined by the seller on that specific auction.
- **BR03** When a bid is made in the last 15 minutes of the auction, the auction deadline is extended by 30 minutes.
- **BR04** Users can only edit auction details if there are no bids.
- **BR05** User cannot delete its account if it has active auctions/bids, products to ship, is waiting for a ship or still has balance.
- **BR06** Accounts deleted by admins automatically close associated auctions, remove bids, cancel deals (winner gets refund) and all the account balance gets transfered back to the user (via paypal).
- **BR07** After the highest bid of an auction is removed (by the deletion/block of the bidder account), the second highest becomes the current highest.
- **BR08** Accounts blocked by admin automatically close associated auctions, remove bids, cancel deals (winner gets refund)
- **BR09** The auction's end date must be set in the future relative to its creation date with a maximum interval of 30 days and a minimal of 2hours.
- **BR10** Certain categories of items (e.g., illegal goods, hazardous materials) are not allowed for auction to comply with legal and safety regulations.
- **BR11** Users must verify their email address and provide valid identification before participating in auctions to enhance security and prevent fraudulent activities.
- **BR12** After an auction concludes, the seller has a specified timeframe (e.g., days or weeks) to ship the item, failure to do so may result in the buyer receiving a refund.
- **BR13** Upon account deletion, shared user data (comments, reviews ...) is kept but is made anonymous.
- **BR14** If two auto-bidders are active and have the same value, the first to be created is the one that wins.

---

## A5: Relational Schema, validation and schema refinement

The goal of this artifact is to validate and optimize the relational schema to ensure data consistency and adherence to integrity rules. By refining the schema, we aim to enhance performance, minimize redundancy, and ensure efficient query processing.

### 1. Relational Schema

This artifact presents the Relational Schema derived from the Conceptual Data Model. It includes the schema for each relation, along with attributes, domains, primary keys, foreign keys, and additional integrity constraints such as UNIQUE, DEFAULT, NOT NULL, and CHECK.

Relation schemas are specified in the compact notation:

| Relation reference | Relation Compact Notation                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| ------------------ | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| R01                | user_transaction(<ins>id</ins>, timestamp **DF** Now, amount, type **IN** transaction_type, winnner_bid -> bid, seller_id -> user, user -> user, advertisement -> advertisement, subscription -> subscription)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| R02                | advertisement(<ins>id</ins>, start **DF** Now, end **CK** end > start, cost **NN** **CK** cost > 0, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| R03                | general_user(<ins>id</ins>, role **IN** user_role **NN**, username **NN** **UK**, email **NN** **UK**, password **NN**)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| R04                | user(<ins>id</ins> -> general_user, description, wallet **DF** 0, available_balance **DF** 0 **CK** available_balance <= wallet, blocked **NN** **DF** False, subscribed **NN** **DF** False, following_auction_new_bid_notifications BOOLEAN **NN** **DF** TRUE,selling_auction_new_bid_notifications BOOLEAN **NN** **DF** TRUE,new_message_notifications BOOLEAN **NN** **DF** TRUE,new_auction_notifications BOOLEAN **NN** **DF** TRUE,following_auction_closed_notifications BOOLEAN **NN** **DF** TRUE,following_auction_canceled_notifications BOOLEAN **NN** **DF** TRUE,following_auction_ending_notifications BOOLEAN **NN** **DF** TRUE,seller_auction_ending_notifications BOOLEAN **NN** **DF** TRUE,bidder_auction_ending_notifications BOOLEAN **NN** **DF** TRUE,rating_notifications BOOLEAN **NN** **DF** TRUE) |
| R05                | expert(<ins>id</ins> -> general_user, description)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| R06                | admin(<ins>id</ins> -> general_user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| R07                | expert_category(<ins>id</ins>, expert -> expert, category -> category)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| R08                | admin_change(<ins>id</ins>, description **NN**, timestamp **DF** Now, admin->admin)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |
| R09                | report_user(<ins>id</ins>, description, timestamp **DF** Now, reported -> user, reporter -> user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| R10                | block(<ins>id</ins>, start **DF** Now, end **DF** Null **CK** end > start, block_message **NN**, appeal_message **DF** Null, appeal_accepted **DF** Null, report->report, block_admin->admin, user->user, appeal_admin->admin)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| R11                | rate_user(<ins>id</ins> id, rate **CK** rate >= 1 AND rate <= 5, timestamp **DF** Now, rated_user -> user, rater_user -> user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| R12                | follow_user(<ins>id</ins>, timestamp **DF** Now, followed_user -> user, follower_user -> user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                              |
| R13                | subscription(<ins>id</ins>, start **DF** Now, end **NN** **CK** end > start, cost **NN** **CK** cost > 0, user -> user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| R14                | auction(<ins>id</ins>, name **NN**, description **NN**, location **NN**, creation **NN** **DF** Now, end **CK** end > creation + '2 hours' AND end < creation + '30 days', minimum_bid **NN** **DF** 1 **CK** minimum_bid > 0, delivery_location **DF** Null, advertised **NN** **DF** False, evaluation_requested **NN** **DF** False, visitors **DF** 0 **CK** visitors >= 0, state **IN** auction_state **DF** draft, seller_id -> user **NN** , category -> category **NN**, evaluation **CK** evaluation > 0, expert -> expert)                                                                                                                                                                                                                                                                                                  |
| R15                | report_auction(<ins>id</ins>, description **NN**, timestamp **DF** Now, reporter -> user, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |
| R16                | follow_auction(<ins>id</ins>, timestamp **DF** Now, follower -> user, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| R17                | bid(<ins>id</ins>, timestamp **DF** Now, value **CK** value > 0, bidder -> user, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| R18                | auto_bid(<ins>id</ins>, timestamp **DF** Now, active **DF** True, max **CK** max > 0, bidder -> user, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| R19                | category(<ins>id</ins>, name **NN** **UK**)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| R20                | attribute(<ins>id</ins>, name **NN**, type **NN** **IN** attribute_type **DF** 'default', category -> category)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                    |
| R21                | attribute_value(<ins>id</ins>, value **NN**, attribute -> attribute)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| R22                | auction_attribute(<ins>auction</ins> -> auction, <ins>attribute</ins> -> attribute, value)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |
| R23                | message(<ins>id</ins>, content **NN**, timestamp **DF** Now, auction -> auction, user -> general_user)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| R24                | image(<ins>id</ins>, path **UK**, user->general_user, auction -> auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                          |
| R25                | notification(<ins>id</ins>, timestamp **DF** Now, viewed **NN** **DF** False, description **NN**, user->generalUser, type **IN** notification_type, auction -> auction, bid -> bid, report -> report_user, block -> block, rater->rate_user, report_auction -> report_auction)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |
| R26                | site_config(<ins>id</ins>, subscribe_price **NN** **DF** 10, ad_price **NN** **DF** 2, minimum_bid_interval **NN** **DF** 1)                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |

#### Legend:

- UK = UNIQUE KEY
- NN = NOT NULL
- DF = DEFAULT
- CK = CHECK

#### Generalizations

- **Transaction**: We opted for an **USE NULLS** approach, since there were a reduced number of subclasses with repeated attributes.
- **General_User**: We opted for an **E/R** approach, since it reduces redundancy by aggregating common attributes from the 3 entities.
- **Notification**: We opted for an **USE NULLS** approach, because it generalizes common attributes in a parent entity, simplifying the process of managing the information, all notifications are condensed into one single table.

---

### 2. Domains

Definition of additional domains:

| Domain Name       | Domain Specification                                                                                                                                                                                                                                         |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| Now               | TIMESTAMP DEFAULT CURRENT_TIMESTAMP                                                                                                                                                                                                                          |
| transaction_type  | ENUM {'Auction', 'Advertisement', 'Subscription', 'Wallet'}                                                                                                                                                                                                  |
| attribute_type    | ENUM {'Default', 'Enum', 'Real', 'Int'}                                                                                                                                                                                                                      |
| notification_type | ENUM {'New Bid', 'New Message', 'New Auction', 'Evaluation', 'Auction Closed', 'Auction Canceled', 'Auction Ending', 'Auction Reported', 'User Reported', 'Rating', 'Shipping', 'Blocked', 'Unblocked', 'Subscription End', 'Advertisement End', 'Auto Bid', 'User Follow', 'User Unfollow', 'Auction Follow', 'Auction Unfollow'} |
| auction_state     | ENUM {'Draft', 'Active', 'Finished', 'Canceled', 'Shipped'}                                                                                                                                                                                                  |
| user_role     | ENUM {'Regular User', 'Admin', 'Expert'}

---

### 3. Schema validation

To validate the Relational Schema derived from the Conceptual Data Model, all functional dependencies are identified and the relation schemas are normalized.

| **TABLE R01**                | user_transaction                                                                             |
| ---------------------------- | --------------------------------------------------------------------------------------- |
| **Keys**                     | { id }                                                                                  |
| **Functional Dependencies:** |                                                                                         |
| FD0101                       | id → { timestamp, amount, type, winner_bid, seller_id, user, advertisement, subscription } |
| **NORMAL FORM**              | BCNF                                                                                    |

| **TABLE R02**                | advertisement                      |
| ---------------------------- | ---------------------------------- |
| **Keys**                     | { id }                             |
| **Functional Dependencies:** |                                    |
| FD0201                       | id → { start, end, cost, auction } |
| **NORMAL FORM**              | BCNF                               |

| **TABLE R03**                | general_user                      |
| ---------------------------- | --------------------------------- |
| **Keys**                     | { id }, { username }, { email }   |
| **Functional Dependencies:** |                                   |
| FD0301                       | id → { username, email, password} |
| FD0302                       | username → { id, email, password} |
| FD0303                       | email → { id, username, password} |
| **NORMAL FORM**              | BCNF                              |

| **TABLE R04**                | user                                                                                                                                                                                                                                                                                                                                               |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Keys**                     | { id }                                                                                                                                                                                                                                                                                                                                             |
| **Functional Dependencies:** |                                                                                                                                                                                                                                                                                                                                                    |
| FD0401                       | id → { description, wallet, available_balance , subscribed, blocked, new_bid_notifications, new_message_notifications, new_auction_notifications, evaluation_notifications, auction_closed_notifications, auction_ended_notifications, reported_auction_notifications, reported_user_notifications, rating_notifications, shipping_notifications } |
| **NORMAL FORM**              | BCNF                                                                                                                                                                                                                                                                                                                                               |

| **TABLE R05**                | expert               |
| ---------------------------- | -------------------- |
| **Keys**                     | { id }               |
| **Functional Dependencies:** |                      |
| FD0501                       | id → { description } |
| **NORMAL FORM**              | BCNF                 |

| **TABLE R06**                | admin  |
| ---------------------------- | ------ |
| **Keys**                     | { id } |
| **Functional Dependencies:** | _none_ |
| **NORMAL FORM**              | BCNF   |

| **TABLE R07**                | expert_category           |
| ---------------------------- | ------------------------- |
| **Keys**                     | { id }                    |
| **Functional Dependencies:** |                           |
| FD0701                       | id → { expert, category } |
| **NORMAL FORM**              | BCNF                      |

| **TABLE R08**                | admin_change                           |
| ---------------------------- | -------------------------------------- |
| **Keys**                     | { id }                                 |
| **Functional Dependencies:** |                                        |
| FD0801                       | id → { description, timestamp, admin } |
| **NORMAL FORM**              | BCNF                                   |

| **TABLE R09**                | report_user                                         |
| ---------------------------- | --------------------------------------------------- |
| **Keys**                     | { id }                                              |
| **Functional Dependencies:** |                                                     |
| FD0901                       | id → { description, timestamp, reported, reporter } |
| **NORMAL FORM**              | BCNF                                                |

| **TABLE R10**                | block                                                                                                                |
| ---------------------------- | -------------------------------------------------------------------------------------------------------------------- |
| **Keys**                     | { id }                                                                                                               |
| **Functional Dependencies:** |                                                                                                                      |
| FD1001                       | id → { start, end, block_message, appeal_message, appeal_accepted, report, block_admin, blocked_user, appeal_admin } |
| **NORMAL FORM**              | BCNF                                                                                                                 |

| **TABLE R11**                | rate_user                                        |
| ---------------------------- | ------------------------------------------------ |
| **Keys**                     | { id }, {rated_user, rater_user}                                           |
| **Functional Dependencies:** |                                                  |
| FD1101                       | { id } → { rate, timestamp, rated_user, rater_user}     |
| FD1102                       | { rated_user, rater_user } → { rate, timestamp, id} |
| **NORMAL FORM**              | BCNF                                             |

| **TABLE R12**                | follow_user                                      |
| ---------------------------- | ------------------------------------------------ |
| **Keys**                     | {id}, { followed_user, follower_user }                 |
| **Functional Dependencies:** |                                                  |
| FD1201                       | { id} → { timestamp, followed_user, follower_user} |
| FD1202                       | { followed_user, follower_user } → { timestamp, id} |
| **NORMAL FORM**              | BCNF                                             |

| **TABLE R13**                | subscription                    |
| ---------------------------- | ------------------------------- |
| **Keys**                     | { id }                          |
| **Functional Dependencies:** |                                 |
| FD1301                       | id → { start, end, cost, user } |
| **NORMAL FORM**              | BCNF                            |

| **TABLE R14**                | auction                                                                                                                                                                      |
| ---------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Keys**                     | { id }                                                                                                                                                                       |
| **Functional Dependencies:** |                                                                                                                                                                              |
| FD1401                       | id → { name, description, location, creation, end, minimum_bid, delivery_location, advertised, state ,evaluation_requested, visitors, seller_id, category, evaluation, expert } |
| **NORMAL FORM**              | BCNF                                                                                                                                                                         |

| **TABLE R15**                | report_auction                                     |
| ---------------------------- | -------------------------------------------------- |
| **Keys**                     | { id }                                             |
| **Functional Dependencies:** |                                                    |
| FD1501                       | id → { description, timestamp, reporter, auction } |
| **NORMAL FORM**              | BCNF                                               |

| **TABLE R16**                | follow_auction                        |
| ---------------------------- | ------------------------------------- |
| **Keys**                     | {id}, { follower, auction }                 |
| **Functional Dependencies:** |                                       |
| FD1602                       | {id} → { timestamp, follower, auction} |
| FD1601                       | { follower, auction } → { timestamp, id} |
| **NORMAL FORM**              | BCNF                                  |

| **TABLE R17**                | bid                                        |
| ---------------------------- | ------------------------------------------ |
| **Keys**                     | { id }                                     |
| **Functional Dependencies:** |                                            |
| FD1701                       | id → { timestamp, value, bidder, auction } |
| **NORMAL FORM**              | BCNF                                       |

| **TABLE R18**                | auto_bid                              |
| ---------------------------- | ------------------------------------- |
| **Keys**                     | { id }                                |
| **Functional Dependencies:** |                                       |
| FD1801                       | id → { active, max, bidder, auction } |
| **NORMAL FORM**              | BCNF                                  |

| **TABLE R19**                | category          |
| ---------------------------- | ----------------- |
| **Keys**                     | { id, name }      |
| **Functional Dependencies:** |                   |
| FD1901                       | { id } → { name } |
| FD1902                       | { name } → { id } |
| **NORMAL FORM**              | BCNF              |

| **TABLE R20**                | attribute                     |
| ---------------------------- | ----------------------------- |
| **Keys**                     | { id }                        |
| **Functional Dependencies:** |                               |
| FD2001                       | id → { name, type, category } |
| **NORMAL FORM**              | BCNF                          |

| **TABLE R21**                | attribute_value           |
| ---------------------------- | ------------------------- |
| **Keys**                     | { id }                    |
| **Functional Dependencies:** |                           |
| FD2101                       | id → { value, attribute } |
| **NORMAL FORM**              | BCNF                      |

| **TABLE R22**                | auction_attribute                  |
| ---------------------------- | ---------------------------------- |
| **Keys**                     | { auction, attribute }             |
| **Functional Dependencies:** |                                    |
| FD2201                       | { auction, attribute } → { value } |
| **NORMAL FORM**              | BCNF                               |

| **TABLE R23**                | message                                    |
| ---------------------------- | ------------------------------------------ |
| **Keys**                     | { id }                                     |
| **Functional Dependencies:** |                                            |
| FD2301                       | id → { content, timestamp, auction, user } |
| **NORMAL FORM**              | BCNF                                       |

| **TABLE R24**                | image                       |
| ---------------------------- | --------------------------- |
| **Keys**                     | { id }                      |
| **Functional Dependencies:** |                             |
| FD2401                       | id → { path, user, auction} |
| **NORMAL FORM**              | BCNF                        |

| **TABLE R25**                | notification                                                                                     |
| ---------------------------- | ------------------------------------------------------------------------------------------------ |
| **Keys**                     | { id }                                                                                           |
| **Functional Dependencies:** |                                                                                                  |
| FD2501                       | id → { timestamp, viewed, description, user, type, auction, bid, report, block, report_auction } |
| **NORMAL FORM**              | BCNF                                                                                             |

| **TABLE R26**                | site_config                        |
| ---------------------------- | ---------------------------------- |
| **Keys**                     | { id }                             |
| **Functional Dependencies:** |                                    |
| FD2501                       | id → { subscribe_price, ad_price } |
| **NORMAL FORM**              | BCNF                               |

Because all relations are in the Boyce–Codd Normal Form (BCNF), the relational schema is also in the BCNF and, therefore, the schema does not need to be further normalized.

---

## A6: Indexes, triggers, transactions and database population

This artifact aims to improve database efficiency and functionality by implementing indexes for faster query performance, triggers for automated responses to data changes, and transaction mechanisms to ensure data consistency. Additionally, it includes the initial population of the database to support testing and validation of all defined processes.

### 1. Database Workload

Understanding the application’s workload and performance goals is crucial for effective database design. This includes estimating the number of tuples per relation and their expected growth.

| **Relation Reference** | **Relation Name** | **Order of Magnitude** | **Estimated Growth**                                                                                                        |
| ---------------------- | ----------------- | ---------------------- | --------------------------------------------------------------------------------------------------------------------------- |
| R01                    | user_transaction       | Thousands              | Steady growth based on auction activity, with each transaction potentially involving a bid, advertisement, or subscription. |
| R02                    | advertisement     | Hundreds               | Moderate growth as advertisements are linked to auctions and grow with user activity.                                       |
| R03                    | general_user      | Thousands              | Steady growth with new users registering regularly, especially as platform popularity increases.                            |
| R04                    | user              | Thousands              | Growth tied directly to general_user, with additional data (e.g., wallet, notifications) managed at this level.             |
| R05                    | expert            | Dozens                 | Slow growth as the number of expert users is expected to be small and selective.                                            |
| R06                    | admin             | Dozens                 | Minimal growth since the number of administrators will remain limited.                                                      |
| R07                    | expert_category   | Dozens                 | Expected to grow as more categories are defined for expert evaluations.                                                     |
| R08                    | admin_change      | Hundreds               | Grows steadily based on changes and actions logged by administrators.                                                       |
| R09                    | report_user       | Hundreds               | Steady growth as reports are filed by users for violations or other concerns.                                               |
| R10                    | block             | Dozens                 | Slow growth tied to the number of users blocked by administrators.                                                          |
| R11                    | rate_user         | Thousands              | Fast growth based on the user interactions and ratings exchanged between bidders and sellers.                               |
| R12                    | follow_user       | Thousands              | Expected to grow quickly with increasing user engagement as users follow others.                                            |
| R13                    | subscription      | Hundreds               | Steady growth based on user subscriptions for premium features.                                                             |
| R14                    | auction           | Thousands              | Steady growth, tied to new auctions being created by sellers.                                                               |
| R15                    | report_auction    | Hundreds               | Expected to grow steadily as users report auctions for violations.                                                          |
| R16                    | follow_auction    | Thousands              | Fast growth as users follow auctions for bidding notifications.                                                             |
| R17                    | bid               | Tens of thousands      | Very high growth due to frequent bidding activity on auctions.                                                              |
| R18                    | auto_bid          | Hundreds               | Steady growth with users setting up automated bids on auctions.                                                             |
| R28                    | category          | Dozens                 | Slow growth as categories for auctions are updated occasionally.                                                            |
| R20                    | attribute         | Hundreds               | Expected to grow steadily with the creation of new auction attributes.                                                      |
| R21                    | attribute_value   | Thousands              | High growth as attributes are assigned values in various auctions.                                                          |
| R22                    | auction_attribute | Thousands              | Grows proportionally with auctions and the attributes applied to them.                                                      |
| R23                    | message           | Tens of thousands      | High growth due to user interactions in auctions and bid-related communication.                                             |
| R24                    | image             | Thousands              | Steady growth proportional to the number of images uploaded for auctions.                                                   |
| R25                    | notification      | Tens of thousands      | High growth based on user actions triggering notifications for bids, messages, reports, and other events.                   |
| R26                    | site_config       | Units                  | No growth, static value                                                                                                     |

### 2. Proposed Indices

#### 2.1. Performance Indices

> Indices proposed to improve performance of the identified queries.

| **Index**         | IDX01                                                                              |
| ----------------- | ---------------------------------------------------------------------------------- |
| **Relation**      | follow_user                                                                        |
| **Attribute**     | followed_user                                                                      |
| **Type**          | Hash                                                                               |
| **Cardinality**   | High                                                                               |
| **Clustering**    | No                                                                                 |
| **Justification** | Quick lookups for users by followed ID.                                            |
| **SQL code**      | `CREATE INDEX idx_follow_user_followed ON follow_user USING HASH (followed_user);` |

| **Index**         | IDX02                                                                    |
| ----------------- | ------------------------------------------------------------------------ |
| **Relation**      | auction                                                                  |
| **Attribute**     | auction_state                                                            |
| **Type**          | B-tree                                                                   |
| **Cardinality**   | Low                                                                      |
| **Clustering**    | No                                                                       |
| **Justification** | Efficient filtering by auction state, where values are limited           |
| **SQL code**      | `CREATE INDEX idx_auction_state ON auction USING BTREE (auction_state);` |

| **Index**         | IDX03                                                                                           |
| ----------------- | ----------------------------------------------------------------------------------------------- |
| **Relation**      | auction                                                                                         |
| **Attribute**     | category                                                                                        |
| **Type**          | Hash                                                                                            |
| **Cardinality**   | Medium                                                                                          |
| **Clustering**    | No                                                                                              |
| **Justification** | Quick lookups by category for efficient retrieval, where a moderate number of categories exist. |
| **SQL code**      | `CREATE INDEX idx_auction_category ON auction USING HASH (category);`                           |

| **Index**         | IDX04                                                                             |
| ----------------- | --------------------------------------------------------------------------------- |
| **Relation**      | follow_auction                                                                    |
| **Attribute**     | auction                                                                           |
| **Type**          | Hash                                                                              |
| **Cardinality**   | High                                                                              |
| **Clustering**    | No                                                                                |
| **Justification** | Fast lookups by auction ID to identify followers for each auction.                |
| **SQL code**      | `CREATE INDEX idx_follow_auction_auction ON follow_auction USING HASH (auction);` |

| **Index**         | IDX05                                                       |
| ----------------- | ----------------------------------------------------------- |
| **Relation**      | bid                                                         |
| **Attribute**     | auction                                                     |
| **Type**          | Hash                                                        |
| **Cardinality**   | High                                                        |
| **Clustering**    | No                                                          |
| **Justification** | Optimized for quick access to bids by auction ID.           |
| **SQL code**      | `CREATE INDEX idx_bid_auction ON bid USING HASH (auction);` |

| **Index**         | IDX06                                                                 |
| ----------------- | --------------------------------------------------------------------- |
| **Relation**      | auto_bid                                                              |
| **Attribute**     | auction                                                               |
| **Type**          | Hash                                                                  |
| **Cardinality**   | High                                                                  |
| **Clustering**    | No                                                                    |
| **Justification** | Efficient lookup of auto-bids by auction ID.                          |
| **SQL code**      | `CREATE INDEX idx_auto_bid_auction ON auto_bid USING HASH (auction);` |


| **Index**         | IDX07                                                               |
| ----------------- | ------------------------------------------------------------------- |
| **Relation**      | message                                                             |
| **Attribute**     | auction                                                             |
| **Type**          | Hash                                                                |
| **Cardinality**   | High                                                                |
| **Clustering**    | No                                                                  |
| **Justification** | Efficient access to messages by auction ID.                         |
| **SQL code**      | `CREATE INDEX idx_message_auction ON message USING HASH (auction);` |

| **Index**         | IDX08                                                           |
| ----------------- | --------------------------------------------------------------- |
| **Relation**      | image                                                           |
| **Attribute**     | auction                                                         |
| **Type**          | Hash                                                            |
| **Cardinality**   | High                                                            |
| **Clustering**    | No                                                              |
| **Justification** | Quick lookup of images related to each auction.                 |
| **SQL code**      | `CREATE INDEX idx_image_auction ON image USING HASH (auction);` |

| **Index**         | IDX09                                                                              |
| ----------------- | ---------------------------------------------------------------------------------- |
| **Relation**      | notification                                                                       |
| **Attribute**     | general_user_id                                                                    |
| **Type**          | Hash                                                                               |
| **Cardinality**   | High                                                                               |
| **Clustering**    | No                                                                                 |
| **Justification** | Fast retrieval of notifications by user ID.                                        |
| **SQL code**      | `CREATE INDEX idx_notification_user ON notification USING HASH (general_user_id);` |

#### 2.2. Full-text Search Indices

| **Index**         | IDX01                                                                 |
| ----------------- | --------------------------------------------------------------------- |
| **Relation**      | auction                                                               |
| **Attribute**     | title, description, location, category                                |
| **Type**          | GIN                                                                   |
| **Clustering**    | No                                                                    |
| **Justification** | Allows efficient full-text search across multiple auction attributes. |
| **SQL code**      |                                                                       |

```sql
CREATE INDEX idx_auction_fulltext ON auction USING GIN (
    to_tsvector('english', title) * 'A' ||
    to_tsvector('english', description) * 'B' ||
    to_tsvector('english', location) * 'D' ||
    to_tsvector('english', category) * 'C' ||
    to_tsvector('english', 
        (
            SELECT string_agg(value::text, ' ') 
            FROM json_each_text(auction.attributes)
        )
    ) * 'B'
);
```

| **Index**         | IDX02                                                                     |
| ----------------- | ------------------------------------------------------------------------- |
| **Relation**      | general_user                                                              |
| **Attribute**     | username                                                                  |
| **Type**          | GIN                                                                       |
| **Clustering**    | No                                                                        |
| **Justification** | Enables efficient full-text search across both email and username fields. |
| **SQL code**      |                                                                           |

```sql
CREATE INDEX idx_general_user_fulltext ON general_user USING GIN (
    to_tsvector('english', username) * 'A'
);
```

### 3. Triggers

| **Trigger Name**  | TRIGGER01                                                                                                                                           |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sets a user's blocked status to `TRUE` and sends a notification when a block is inserted.                                                           |
| **Justification** | This trigger ensures that when a user is blocked, the status is updated in the `users` table and a notification is sent to inform the blocked user. |
| `SQL code`        |                                                                                                                                                     |

```sql
CREATE OR REPLACE FUNCTION set_user_blocked()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    -- Set the blocked status of the user to true
    UPDATE users
    SET blocked = TRUE
    WHERE id = NEW.blocked_user;

    -- Send notification
    INSERT INTO notification (description, general_user_id, notification_type, block)
    VALUES ('You have been blocked', NEW.blocked_user, 'Blocked'::notification_type_enum, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_block_insert_trigger
AFTER INSERT ON block
FOR EACH ROW
EXECUTE FUNCTION set_user_blocked();
```

| **Trigger Name**  | TRIGGER02                                                                                                                                                          |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Description**   | Unblocks a user and sends a notification if their appeal is accepted or rejected during an active block.                                                           |
| **Justification** | This trigger handles the process of unblocking users based on the outcome of their appeal, ensuring notifications are sent for both accepted and rejected appeals. |
| `SQL code`        |                                                                                                                                                                    |

```sql
CREATE OR REPLACE FUNCTION update_user_blocked()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- Unblock if appeal accepted for current active block
    IF NEW.appeal_accepted = TRUE AND NEW.end_time > CURRENT_TIMESTAMP THEN
        UPDATE users
        SET blocked = FALSE
        WHERE id = NEW.blocked_user;

        INSERT INTO notification (description, general_user_id,notification_type, block)
        VALUES ( 'Your appeal has been accepted!', NEW.blocked_user, 'Unblocked'::notification_type_enum, NEW.id);

    END IF;

    -- send notification in case of rejected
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
```

| **Trigger Name**  | TRIGGER03                                                                                                                                                |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Updates user wallets based on different transaction types such as Auction, Advertisement, Subscription, and Wallet.                                      |
| **Justification** | This trigger ensures that user wallets are updated correctly based on the type of transaction (auction, advertisement, subscription, or wallet deposit). |
| `SQL code`        |                                                                                                                                                          |

```sql
CREATE OR REPLACE FUNCTION update_user_wallet()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- Check the transaction type and perform actions accordingly
    IF NEW.transaction_type = 'Auction' THEN
        -- Logic for Auction transactions
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

        UPDATE users
        SET wallet = wallet + NEW.amount,
			available_balance = available_balance + NEW.amount
        WHERE id = NEW.seller;

    ELSIF NEW.transaction_type = 'Advertisement' THEN
        -- Logic for Advertisement transactions
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

    ELSIF NEW.transaction_type = 'Subscription' THEN
        -- Logic for Subscription transactions
        UPDATE users
        SET wallet = wallet - NEW.amount
        WHERE id = NEW.user_id;

    ELSIF NEW.transaction_type = 'Wallet' THEN
        -- Logic for Wallet transactions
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
```

| **Trigger Name**  | TRIGGER04                                                                                                                         |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Checks if a user has sufficient available balance before processing a wallet transaction.                                         |
| **Justification** | This trigger ensures that wallet transactions only proceed if the user has enough available balance, preventing overdraft issues. |
| `SQL code`        |                                                                                                                                   |

```sql
CREATE OR REPLACE FUNCTION check_user_wallet_before_wallet_transaction_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    available_balance_r NUMERIC;
BEGIN
    -- Check the user's available balance
    SELECT available_balance INTO available_balance_r
    FROM users
    WHERE id = NEW.user_id;

    -- Ensure there's enough available balance
    IF available_balance_r >= (- NEW.amount) THEN
        RETURN NEW; -- Allow the insert to proceed
    ELSE
        -- Raise an exception with detailed information about the operation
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
```

| **Trigger Name**  | TRIGGER05                                                                                                                                                                                        |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Description**   | Validates if an advertisement can be created, ensuring the associated auction is active and the user has enough available balance.                                                               |
| **Justification** | This trigger ensures that advertisements are only created for active auctions and the user has sufficient funds to pay for the advertisement, preventing invalid or unpaid advertising attempts. |
| `SQL code`        |                                                                                                                                                                                                  |

```sql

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
	
    -- Get/Update finish state of auction
    auction_finished := finish_auction(NEW.auction);


    -- Check if the auction has finished
    IF NOT auction_finished THEN

        -- Check if the auction is not active
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot advertise auction unless the auction is active.';
			RETURN NULL;
        END IF;

        -- Check balance

        -- Get the seller id from the auction associated with the advertisement
        SELECT auction.seller INTO user_id
        FROM auction
        WHERE id = NEW.auction;

        -- Check the user's available balance
        SELECT available_balance INTO available_balance_r
        FROM users
        WHERE id = user_id;

        -- Ensure there's enough available balance
        IF available_balance_r >= NEW.cost THEN
            -- Update the available balance of the user
            UPDATE users
            SET available_balance = available_balance - NEW.cost
            WHERE id = user_id;

            RETURN NEW; -- Allow the insert to proceed
        ELSE
            -- Raise an exception with detailed information about the operation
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

```

| **Trigger Name**  | TRIGGER06                                                                                                                                       |
| ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Updates the auction's advertised status and creates a user transaction after an advertisement is inserted.                                      |
| **Justification** | This trigger ensures that the auction's advertised status is updated and a corresponding user transaction is logged for the advertisement cost. |
| `SQL code`        |                                                                                                                                                 |

```sql
CREATE OR REPLACE FUNCTION handle_after_advertisement_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    user_id INTEGER;
BEGIN
    -- Set the advertised status of the auction to true
    UPDATE auction
    SET advertised = TRUE
    WHERE id = NEW.auction;

    -- Get the seller id from the auction associated with the advertisement
    SELECT auction.seller INTO user_id
    FROM auction
    WHERE id = NEW.auction;

    -- Insert a new user transaction
    INSERT INTO user_transaction (amount, transaction_type, user_id, advertisement)
    VALUES (NEW.cost, 'Advertisement'::transaction_type_enum, user_id, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_advertisement_insert_trigger
AFTER INSERT ON advertisement
FOR EACH ROW
EXECUTE FUNCTION handle_after_advertisement_insert();
```

| **Trigger Name**  | TRIGGER07                                                                                                                                                         |
| ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Checks if the user has enough available balance before processing a subscription insert.                                                                          |
| **Justification** | This trigger ensures that users cannot subscribe unless they have sufficient funds in their wallet, preventing subscription failures due to insufficient balance. |
| `SQL code`        |                                                                                                                                                                   |

```sql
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

	-- Check the user's wallet balance
	SELECT available_balance INTO available_balance_r
	FROM users
	WHERE id = NEW.user_id;
	
	IF is_subscribed THEN
	    RAISE EXCEPTION 'User is already subscribed!';
    -- Ensure there's enough available balance
    ELSIF available_balance_r >= NEW.cost THEN
        -- Update the available balance of the user
        UPDATE users
        SET available_balance = available_balance - NEW.cost
        WHERE id = NEW.user_id;

        RETURN NEW; -- Allow the insert to proceed
    ELSE
        -- Raise an exception with detailed information about the operation
        RAISE EXCEPTION 'Insufficient funds for user ID %: Attempted to create subscription costing %, but available balance is %',
            NEW.user_id, NEW.cost, available_balance_r;
    END IF;
END;
$$;

CREATE TRIGGER before_subscription_insert_trigger
BEFORE INSERT ON subscription
FOR EACH ROW
EXECUTE FUNCTION check_user_wallet_before_subscription_insert();
```

| **Trigger Name**  | TRIGGER08                                                                                                                                       |
| ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Updates the user's subscribed status and creates a user transaction after a subscription is inserted.                                           |
| **Justification** | This trigger ensures that the user's subscription status is updated and a corresponding user transaction is recorded for the subscription cost. |
| `SQL code`        |                                                                                                                                                 |

```sql
CREATE OR REPLACE FUNCTION handle_after_subscription_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- Set the subscribed status of the user to true
    UPDATE users
    SET subscribed = TRUE
    WHERE id = NEW.user_id;

    -- Insert a new user transaction
    INSERT INTO user_transaction (amount, transaction_type, user_id, subscription)
    VALUES (NEW.cost, 'Subscription'::transaction_type_enum, NEW.user_id, NEW.id);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_subscription_insert_trigger
AFTER INSERT ON subscription
FOR EACH ROW
EXECUTE FUNCTION handle_after_subscription_insert();
```

| **Trigger Name**  | TRIGGER09                                                                                                                                                                                                  |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Handles bid insertions, ensuring bids are valid, the user has sufficient funds, and the auction is active.                                                                                                 |
| **Justification** | This trigger ensures that bids are valid based on auction state, available balance, minimum bid, and bid interval. It also updates the user balances accordingly and notifies the previous highest bidder. |
| `SQL code`        |                                                                                                                                                                                                            |

```sql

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
    -- Call handle_finished_auction and capture the return value
    auction_finished := finish_auction(NEW.auction);

    -- Check if the auction has finished
    IF NOT auction_finished THEN
        -- Acquire an advisory lock for the auction
        PERFORM pg_advisory_xact_lock(NEW.auction);

        -- Check the auction state for the current bid
        SELECT auction_state, minimum_bid INTO state, min_bid
        FROM auction
        WHERE id = NEW.auction;

        IF FOUND AND state = 'Active' THEN
		
            SELECT minimal_bid_interval INTO bid_interval
            FROM site_config
            WHERE id = 1;
			
			-- Find the current highest bid for the auction
            SELECT id, value, bidder
            INTO current_highest_bid
            FROM bid
            WHERE auction = NEW.auction
            ORDER BY value DESC
            LIMIT 1
            FOR UPDATE;

            -- Validate the new bid against the current highest bid (if it exists)
            IF FOUND AND (NEW.value <= current_highest_bid.value + bid_interval) THEN
                RAISE NOTICE 'Invalid bid made by user ID %: Attempted to bid %.2f, but bid need to be at least %.2f',
                    NEW.bidder, NEW.value, current_highest_bid.value + bid_interval;
				RETURN NULL;
            END IF;

            -- Check the user's available balance
            SELECT available_balance INTO available_balance_r
            FROM users
            WHERE id = NEW.bidder;

            -- Ensure the wallet has enough funds
            IF available_balance_r < NEW.value THEN
                RAISE NOTICE 'Insufficient funds for user ID %: Attempted to bid %.2f, but available balance is %.2f',
                    NEW.bidder, NEW.value, available_balance_r;
				RETURN NULL;
            END IF;

            -- Ensure the new bid is greater than the minimum acceptable bid
            IF min_bid > NEW.value THEN
                RAISE NOTICE 'Invalid bid made by user ID %: Attempted to bid %.2f, but minimum acceptable bid is %.2f',
                    NEW.bidder, NEW.value, min_bid;
				RETURN NULL;
            END IF;

            -- Update the available balance of the bidder
            UPDATE users
            SET available_balance = available_balance - NEW.value
            WHERE id = NEW.bidder;

            -- If there was a current highest bid, update that user's balance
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
```

| **Trigger Name**  | TRIGGER10                                                                                                                                                                                               |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notifications to users following an auction and the auction seller when a new bid is placed.                                                                                                      |
| **Justification** | This trigger ensures that relevant users (followers and sellers) are notified when a new bid is placed in an auction they are following or managing. It helps keep users engaged with auction activity. |
| `SQL code`        |                                                                                                                                                                                                         |

```sql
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


    -- Loop through all users who are following the auction and have following_auction_new_bid_notifications enabled
    FOR follower_id IN
        SELECT f.follower
        FROM follow_auction f
        JOIN users u ON u.id = f.follower
        WHERE f.auction = NEW.auction
        AND u.following_auction_new_bid_notifications = TRUE AND u.id <> NEW.bidder
    LOOP
        -- Insert a notification for the user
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
    -- send notification to previous top bidder
	    INSERT INTO notification (description, general_user_id, notification_type, auction, bid)
	    VALUES ('A bid was made higher than yours!', old_max_bidder, 'New Bid'::notification_type_enum, New.auction, New.id);
	END IF;
	
    -- notify seller
    SELECT seller INTO seller_id
    FROM auction a
    JOIN users u ON u.id = a.seller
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
```

| **Trigger Name**  | TRIGGER11                                                                                                                                                                                                          |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Description**   | Handles the logic for auto-bidding when a new bid is placed, including deactivating and notifying users when their auto-bids are surpassed.                                                                        |
| **Justification** | This trigger ensures that auto-bidding functionality is maintained when a new bid is placed. It deactivates the previous highest auto-bid and handles notifications for users whose auto-bids have been surpassed. |
| `SQL code`        |                                                                                                                                                                                                                    |

```sql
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
	
		-- Make second inactive
		UPDATE auto_bid
		SET active = FALSE
		WHERE id = second_auto_bid.id;
	    
		-- Send notification about it
		INSERT INTO notification (description, general_user_id, notification_type, auction)
		VALUES ('Your auto-bid of maximum ' || second_auto_bid.max || '€ just got surpassed', second_auto_bid.bidder, 'Auto Bid'::notification_type_enum, NEW.auction);
	ELSE
		new_bid_value := NEW.value + bid_interval;
	END IF;

	IF (first_auto_bid.max < NEW.value + bid_interval) AND (second_auto_bid IS NOT NULL)  THEN

	-- deactivate first
		UPDATE auto_bid
		SET active = FALSE
		WHERE id = first_auto_bid.id;
		
		INSERT INTO notification (description, general_user_id, notification_type, auction)
                VALUES ('Your auto-bid of maximum ' || first_auto_bid.max || '€ just got surpassed', first_auto_bid.bidder, 'Auto Bid'::notification_type_enum, NEW.auction);
    ELSE
		-- IF it is create new bid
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
```

| **Trigger Name**  | TRIGGER12                                                                                                                                                                                        |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| **Description**   | Verifies the conditions for creating an auto-bid, including ensuring the auction is active, checking the user's available balance, and ensuring the auto-bid max value is valid.                 |
| **Justification** | This trigger ensures that auto-bids are created only under valid conditions, preventing users from placing invalid or unaffordable auto-bids and ensuring fair participation in active auctions. |
| `SQL code`        |                                                                                                                                                                                                  |

```sql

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

    -- Get/Update finish state of auction
    auction_finished := finish_auction(NEW.auction);

    -- Check if the auction has finished
    IF NOT auction_finished THEN

        -- Check if the auction is not active
        IF NOT EXISTS (SELECT 1 FROM auction WHERE id = NEW.auction AND auction_state = 'Active') THEN
            RAISE NOTICE 'Cannot create autoBidder unless the auction is active.';
        	RETURN NULL;
		END IF;

        -- Get highest_bid_value
        SELECT value
        INTO highest_bid_value
        FROM bid
        WHERE auction = NEW.auction
        ORDER BY value DESC
        LIMIT 1;

        -- Get minimal bid interval
        SELECT minimal_bid_interval INTO bid_interval
        FROM site_config
        WHERE id = 1;

        -- Check the user's available balance
        SELECT available_balance INTO available_balance_r
        FROM users
        WHERE id = NEW.bidder;

        -- Check if bid has max
        IF NEW.max < highest_bid_value + bid_interval THEN
            RAISE NOTICE 'Max value of auction is too low, it needs to be at least %.2f', (highest_bid_value + bid_interval);
        	RETURN NULL;
		END IF;

        -- Ensure there's enough available balance
        IF available_balance_r >= NEW.max THEN
            -- Update the available balance of the user
            UPDATE users
            SET available_balance = available_balance - NEW.max
            WHERE id = NEW.bidder;

            RETURN NEW; -- Allow the insert to proceed
        ELSE
            -- Raise an exception with detailed information about the operation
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
```

| **Trigger Name**  | TRIGGER13                                                                                                                                                                                |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Creates an initial bid when a user sets up an auto-bid for an auction, ensuring the first bid is automatically placed with a valid amount based on the highest bid and the bid interval. |
| **Justification** | This trigger ensures that auto-bids are properly initialized by placing the first bid according to the configured bidding interval, allowing for a seamless and valid bidding process.   |
| `SQL code`        |                                                                                                                                                                                          |

```sql
CREATE OR REPLACE FUNCTION create_auto_bid_first_bid()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    highest_bid_value NUMERIC;
    bid_interval NUMERIC;
BEGIN

    -- Get highest_bid_value
    SELECT value
    INTO highest_bid_value
    FROM bid
    WHERE auction = NEW.auction
    ORDER BY value DESC
    LIMIT 1;

    -- Get minimal bid interval
    SELECT minimal_bid_interval INTO bid_interval
    FROM site_config
    WHERE id = 1;

    -- Insert the first bid based on the highest bid and the bid interval
    INSERT INTO bid (value, bidder, auction)
    VALUES (highest_bid_value + bid_interval, NEW.bidder, NEW.auction);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_auto_bid_insert_trigger
AFTER INSERT ON auto_bid
FOR EACH ROW
EXECUTE FUNCTION create_auto_bid_first_bid();
```

| **Trigger Name**  | TRIGGER14                                                                                                                                                                               |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Handles user ratings by ensuring that only one rating per user exists. If a user has already rated another user, the rating is updated instead of inserting a new record.               |
| **Justification** | This trigger prevents duplicate ratings by ensuring that if a user has rated another user before, the rating is simply updated rather than adding a new entry, ensuring data integrity. |
| `SQL code`        |                                                                                                                                                                                         |

```sql
CREATE OR REPLACE FUNCTION handle_rate_user_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- Check if a rating already exists for the rated_user by the rater_user
    IF EXISTS (
        SELECT 1
        FROM rate_user
        WHERE rated_user = NEW.rated_user AND rater_user = NEW.rater_user
    ) THEN
        -- Update the existing rating
        UPDATE rate_user
        SET rate = NEW.rate,
            timestamp = CURRENT_TIMESTAMP
        WHERE rated_user = NEW.rated_user AND rater_user = NEW.rater_user;

        -- Prevent the insert
        RETURN NULL;
    ELSE
        -- Allow the insert if no existing rating is found
        RETURN NEW;
    END IF;
END;
$$;

CREATE TRIGGER before_rate_user_insert
BEFORE INSERT ON rate_user
FOR EACH ROW
EXECUTE FUNCTION handle_rate_user_insert();
```

| **Trigger Name**  | TRIGGER15                                                                                                                                      |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends a notification to the rated user when they receive a rating, provided that the user has enabled rating notifications.                    |
| **Justification** | This trigger ensures users are notified when they are rated, improving user engagement, but only if they have opted-in for such notifications. |
| `SQL code`        |                                                                                                                                                |

```sql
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


CREATE TRIGGER after_rated_user_insert_trigger
AFTER INSERT ON rate_user
FOR EACH ROW
EXECUTE FUNCTION sendRatingNotification('true');
```

| **Trigger Name**  | TRIGGER16                                                                                                                                                       |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notifications to followers of a seller when a new auction is created and marked as 'Active'.                                                              |
| **Justification** | This trigger ensures that users who follow a seller are informed when a new auction is created, thus increasing user engagement and visibility for the auction. |
| `SQL code`        |                                                                                                                                                                 |

```sql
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
        -- Get seller name
        SELECT username INTO sellerName
        FROM general_user
        WHERE id = NEW.seller;

        -- Get followers
        FOR follower_id IN
                SELECT follower_user
                FROM follow_user f
                JOIN users u ON u.id = f.follower_user
                WHERE followed_user = NEW.seller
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
```

| **Trigger Name**  | TRIGGER17                                                                                                                                                                                                                                                            |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | This trigger ensures that auction state transitions are valid, preventing incorrect state changes. It also sends notifications to relevant users (e.g., highest bidder, followers, and seller) when the auction state changes to 'Shipped', 'Canceled', or 'Active'. |
| **Justification** | This trigger enforces business logic by preventing invalid state transitions and improving user engagement by notifying relevant users about important auction events such as shipping, cancellation, or the creation of a new auction.                              |
| `SQL code`        |                                                                                                                                                                                                                                                                      |

```sql
CREATE OR REPLACE FUNCTION free_bid_money(highest_bidder_id INTEGER, highest_bid_value NUMERIC)
    RETURNS VOID
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- If there is a highest bidder, update their wallet to refund them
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

	
    -- Get highest bidder and bid
    SELECT bidder, value, id
    INTO highest_bidder_id, highest_bid_value, winning_bid_id
    FROM bid
    WHERE auction = OLD.id
    ORDER BY value DESC
    LIMIT 1;

	SELECT seller
	INTO auction_seller
	FROM auction
	WHERE id = NEW.id;

    -- Check if the new state is 'Shipped'
    IF NEW.auction_state = 'Shipped' THEN
        -- Ensure the current state is 'Finished' and delivery_location is not null
        IF OLD.auction_state <> 'Finished' OR OLD.delivery_location IS NULL THEN
            RAISE NOTICE 'Cannot set auction state to "Shipped" unless it is "Finished" and delivery_location is not null.';
			RETURN NULL;
        ELSE

			-- Create transaction (send money to seller and take money from buyer)
            INSERT INTO user_transaction (amount, transaction_type, winner_bid, seller, user_id)
            VALUES (highest_bid_value, 'Auction', winning_bid_id, auction_seller, highest_bidder_id);

			
            -- Send notification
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
        	-- send notification to highest bidder
        	INSERT INTO notification (description, general_user_id, notification_type, auction)
        	VALUES ('An auction that you were the highest bidder has been canceled', highest_bidder_id, 'Auction Canceled'::notification_type_enum, NEW.id);
		END IF;
        -- send notification to seller
        INSERT INTO notification (description, general_user_id, notification_type, auction)
        VALUES ('An auction of yours has been canceled', NEW.seller, 'Auction Canceled'::notification_type_enum, NEW.id);

    ELSIF NEW.auction_state = 'Active' THEN
        -- Get seller name
        SELECT username INTO sellerName
        FROM general_user
        WHERE id = NEW.seller;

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
```

| **Trigger Name**  | TRIGGER18                                                                                                                                                                                                                   |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | This trigger ensures that an auction can only be evaluated when it's in an 'Active' state and hasn't been evaluated previously. If the auction is finished, an exception is raised to prevent any evaluation.               |
| **Justification** | This trigger enforces the business rule that an auction can only be evaluated while it's still active and has not been evaluated before. This prevents erroneous or late evaluations from being added to finished auctions. |
| `SQL code`        |                                                                                                                                                                                                                             |

```sql
CREATE OR REPLACE FUNCTION handle_auction_evaluation_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    -- Call handle_finished_auction and capture the return value
    auction_finished := finish_auction(NEW.id);

    -- Check if the auction has finished
    IF NOT auction_finished THEN
        -- Check if the auction is not active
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
```

| **Trigger Name**  | TRIGGER19                                                                                                                                                 |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends a notification to the auction seller after their auction has been evaluated.                                                                        |
| **Justification** | This trigger ensures that the seller is notified when an expert evaluates their auction, enhancing communication and transparency throughout the process. |
| `SQL code`        |                                                                                                                                                           |

```sql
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
```

| **Trigger Name**  | TRIGGER20                                                                                                                                                                 |
| ----------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Handles updates to the auction category, ensuring that all auction attributes are updated to reflect the new category.                                                    |
| **Justification** | This trigger maintains data integrity by ensuring that the auction's attributes are correctly aligned with the new category after any update, preventing inconsistencies. |
| `SQL code`        |                                                                                                                                                                           |

```sql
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
    -- Loop through each auction that belongs to the updated category
    FOR auctionInfo IN 
        SELECT id, attribute_values
        FROM auction
        WHERE category = OLD.id  
    LOOP

        -- Loop through each attribute in the auction's attribute_values JSON
        FOR attr_key, attr_value IN 
            SELECT key, value
            FROM json_each_text(auctionInfo.attribute_values::json) 
        LOOP
            -- Retrieve the attribute type and options from the updated category attributes
            attr_type := (
                SELECT category_attr->>'type' 
                FROM json_array_elements(NEW.attributes::json) AS category_attr
                WHERE category_attr->>'name' = attr_key  
                LIMIT 1
            );

            -- Handle different attribute types (enum, string, integer, float)
            IF attr_type IS NOT NULL THEN
                -- "enum" type 
                IF attr_type = 'enum' THEN
                    -- Get the allowed options for this attribute from the category
                    enum_options := (
                        SELECT category_attr->'options'
                        FROM json_array_elements(NEW.attributes::json) AS category_attr
                        WHERE category_attr->>'name' = attr_key
                        LIMIT 1
                    );

                    -- Check if the attribute value matches one of the allowed options
                    IF NOT EXISTS (
                        SELECT 1
                        FROM json_array_elements_text(enum_options) AS option
                        WHERE option = attr_value
                    ) THEN
                        -- If if doesn't, remove the attribute from the auction
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key -- Cast json to jsonb, then use `-`
                        WHERE id = auctionInfo.id;
                    END IF;

                -- Handle "string" 
                ELSIF attr_type = 'string' THEN
                    -- Validate that the value is a valid string (not empty or NULL)
                    IF attr_value IS NULL OR attr_value = '' THEN
                        -- Remove the attribute from the auction if it's invalid
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key -- Cast json to jsonb, then use `-`
                        WHERE id = auctionInfo.id;
                    END IF;

                -- Handle "integer"
                ELSIF attr_type = 'integer' THEN
                    -- Check if the value is a valid integer
                    IF NOT attr_value ~ '^\d+$' THEN
                        -- If it's not a valid integer, remove the attribute from the auction
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key -- Cast json to jsonb, then use `-`
                        WHERE id = auctionInfo.id;
                    END IF;

                -- Handle "float" type attributes
                ELSIF attr_type = 'float' THEN
                    -- Validate that the value is a valid float
                    IF NOT attr_value ~ '^\d+(\.\d+)?$' THEN
                        -- If it's not a valid float, remove the attribute from the auction
                        UPDATE auction
                        SET attribute_values = attribute_values::jsonb - attr_key -- Cast json to jsonb, then use `-`
                        WHERE id = auctionInfo.id;
                    END IF;
                END IF;

			
            END IF;

            -- If the attribute is removed from the category, remove it from the auction
            IF NOT EXISTS (
                SELECT 1 
                FROM json_array_elements(NEW.attributes::json) AS category_attr
                WHERE category_attr->>'name' = attr_key
            ) THEN
                -- If the attribute no longer exists in the category, remove it from the auction
                UPDATE auction
                SET attribute_values = attribute_values::jsonb - attr_key -- Cast json to jsonb, then use `-`
                WHERE id = auctionInfo.id;
            END IF;
        END LOOP;
    END LOOP;

    RETURN NEW;
END;
$$;


CREATE TRIGGER after_category_update
BEFORE UPDATE OF attributes ON category
FOR EACH ROW
EXECUTE FUNCTION handle_category_attributes_change();
```

| **Trigger Name**  | TRIGGER21                                                                                                                                                                                            |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Ensures that a message can only be sent if the auction is still active and has not finished.                                                                                                         |
| **Justification** | This trigger maintains logical consistency by preventing messages from being sent in auctions that have already finished, ensuring that communication is only possible while the auction is ongoing. |
| `SQL code`        |                                                                                                                                                                                                      |

```sql
CREATE OR REPLACE FUNCTION handle_message_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    -- Call handle_finished_auction and capture the return value
    auction_finished := finish_auction(NEW.auction);

    -- Check if the auction has finished
    IF NOT auction_finished THEN
        -- Check if the auction is not active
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
```

| **Trigger Name**  | TRIGGER22                                                                                                                                                                  |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notifications to auction followers and the seller when a new message is posted in an auction, provided they have enabled message notifications.                      |
| **Justification** | This trigger improves user engagement by notifying users about new messages in auctions they follow, and ensures the seller is aware of activity related to their auction. |
| `SQL code`        |                                                                                                                                                                            |

```sql
CREATE OR REPLACE FUNCTION after_message_insert_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INT;
    sellerID INT;
BEGIN
    -- Loop through all users who are following the auction and have new_message_notifications enabled
    FOR follower_id IN
        SELECT f.follower
        FROM follow_auction f
        JOIN users u ON u.id = f.follower
        WHERE f.auction = NEW.auction
          AND u.new_message_notifications = TRUE AND u.id <> NEW.general_user_id
    LOOP
        -- Insert a notification for the user
        INSERT INTO notification (description, general_user_id, notification_type, auction)
        VALUES ('New message posted in an auction you follow', follower_id, 'New Message'::notification_type_enum, NEW.auction);
    END LOOP;

    -- Insert a notification for the seller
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
```

| **Trigger Name**  | TRIGGER23                                                                                                                                             |
| ----------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Ensures that an auction can only be reported if it is active and hasn't finished. Prevents users from reporting a completed auction.                  |
| **Justification** | This trigger ensures that reports are only made on active auctions, thus preventing irrelevant or unnecessary reports once the auction has concluded. |
| `SQL code`        |                                                                                                                                                       |

```sql

CREATE OR REPLACE FUNCTION handle_report_auction_insert()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    auction_finished BOOLEAN;
BEGIN
    -- Call handle_finished_auction and capture the return value
    auction_finished := finish_auction(NEW.auction);

    -- Check if the auction has finished
    IF NOT auction_finished THEN
        -- Check if the auction is not active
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
```

| **Trigger Name**  | TRIGGER24                                                                                                                                           |
| ----------------- | --------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notifications to users following an auction when it is reported, provided they have opted-in for reported auction notifications.              |
| **Justification** | This trigger keeps users informed about reported auctions they are following, enhancing user engagement and keeping them updated on auction status. |
| `SQL code`        |                                                                                                                                                     |

```sql
CREATE OR REPLACE FUNCTION after_auction_reported_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
    follower_id INT;
	sellerID INT;
BEGIN
    -- Loop through all users who are following the auction and have reported_auction_notifications enabled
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
```

| **Trigger Name**  | TRIGGER25                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends a notification to the reported user when a report is made against them.                                                      |
| **Justification** | This trigger ensures that users are notified when they are reported, helping them stay informed of any issues raised against them. |
| `SQL code`        |                                                                                                                                    |

```sql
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
```

| **Trigger Name**  | TRIGGER26                                                                                                                                    |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Updates all auctions belonging to a category being deleted by setting their category to a default value and cleaning it's attributes to an empty JSON object.                                     |
| **Justification** | This trigger ensures that when a category is deleted, all related auctions are reassigned to a default category, maintaining data integrity. |
| `SQL code`        |                                                                                                                                              |

```sql
CREATE OR REPLACE FUNCTION handle_category_delete()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN
    -- Update all auctions that belong to the category being deleted
    UPDATE auction
    SET category = 0  -- Set to default category
		attribute_values = '{}'
    WHERE category = OLD.id;

    RETURN OLD; -- Return the deleted row
END;
$$;

CREATE TRIGGER before_category_delete_trigger
BEFORE DELETE ON category
FOR EACH ROW
EXECUTE FUNCTION handle_category_delete();
```

| **Trigger Name**  | TRIGGER27                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notification to an user after its followed by another one                                                      |
| **Justification** | This trigger ensures that users are notified when they are followed, helping them stay informed of how interested other users are in their auctions |
| `SQL code`        |                                                                                                                                    |

```sql

CREATE OR REPLACE FUNCTION send_follow_user_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    -- Send notification
    INSERT INTO notification (description, general_user_id, notification_type, follower_id)
    VALUES ('You have a new follower!', NEW.followed_user, 'User Follow'::notification_type_enum, NEW.follower_user);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_follow_user_trigger
AFTER INSERT ON follow_user
FOR EACH ROW
EXECUTE FUNCTION send_follow_user_notification();

```

| **Trigger Name**  | TRIGGER28                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notification to an user after its unfollowed by another  |
| **Justification** | This trigger ensures that users are notified when they are unfollowed, helping them stay informed of how interested or not other users are in their auctions |
| `SQL code`        |                                                                                                                                    |

```sql
CREATE OR REPLACE FUNCTION send_unfollow_user_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
BEGIN

    -- Send notification
    INSERT INTO notification (description, general_user_id, notification_type, follower_id)
    VALUES ('You lost a follower!', OLD.followed_user, 'User Follow'::notification_type_enum, OLD.follower_user);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_unfollow_user_trigger
AFTER DELETE ON follow_user
FOR EACH ROW
EXECUTE FUNCTION send_unfollow_user_notification();

```

| **Trigger Name**  | TRIGGER29                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notification to an user after one of its auction gets a follow                                                      |
| **Justification** | This trigger ensures that users are notified when their auctions get followers, helping them stay informed of how interested other users are in that specific product|
| `SQL code`        |                                                                                                                                    |

```sql
CREATE OR REPLACE FUNCTION send_follow_auction_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
	seller INTEGER;
BEGIN

	SELECT seller_id INTO seller
	FROM auction
	WHERE id = New.auction;

    -- Send notification
    INSERT INTO notification (description, general_user_id, notification_type, follower_id, auction)
    VALUES ('Your auction has a new follower!', seller, 'Auction Follow'::notification_type_enum, NEW.follower, NEW.auction);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_follow_auction_trigger
AFTER INSERT ON follow_auction
FOR EACH ROW
EXECUTE FUNCTION send_follow_auction_notification();

```

| **Trigger Name**  | TRIGGER30                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notification to an user after one of its auction gets a unfollow                                                      |
| **Justification** | This trigger ensures that users are notified when their auctions loses followers, helping them stay informed of how interested or not other users are in that specific product|
| `SQL code`        |                                                                                                                                    |

```sql
CREATE OR REPLACE FUNCTION send_unfollow_auction_notification()
    RETURNS TRIGGER
    LANGUAGE plpgsql
AS
$$
DECLARE
	seller INTEGER;
BEGIN

	SELECT seller_id INTO seller
	FROM auction
	WHERE id = OLD.auction;

    -- Send notification
    INSERT INTO notification (description, general_user_id, notification_type, follower_id, auction)
    VALUES ('Your auction just lost a follower!', seller, 'Auction Unfollow'::notification_type_enum, OLD.follower, OLD.auction);

    RETURN NEW;
END;
$$;

CREATE TRIGGER after_unfollow_auction_trigger
AFTER DELETE ON follow_auction
FOR EACH ROW
EXECUTE FUNCTION send_unfollow_auction_notification();

```

| **Trigger Name**  | TRIGGER31                                                                                                                          |
| ----------------- | ---------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Sends notification to an user after its rating changes                                                       |
| **Justification** | This trigger ensures that users are notified when their auctions loses followers, helping them stay informed of how interested or not other users are in that specific product|
| `SQL code`        |                                                                                                                                    |

```sql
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


CREATE TRIGGER after_rated_user_update_trigger
AFTER UPDATE OF rate ON rate_user
FOR EACH ROW
EXECUTE FUNCTION sendRatingNotification('false');

```


| **Trigger Name**  | TRIGGER32                                                                                                                                                                                                                                                |
| ----------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| **Description**   | Automatically performs daily checks to unblock users, unsubscribe users, and unadvertise auctions based on specific conditions.                                                                                                                          |
| **Justification** | This trigger ensures that users who have been blocked, subscribed, or had their auction advertised are correctly updated, and notifications are sent when actions occur, maintaining system consistency and preventing expired statuses from persisting. |
| `SQL code`        |                                                                                                                                                                                                                                                          |

```sql
CREATE OR REPLACE FUNCTION unblock_user(user_id_r INTEGER)
    RETURNS VOID
    LANGUAGE plpgsql
AS
$$
DECLARE
    rows_updated INTEGER;
BEGIN
    -- Attempt to update the user to unblock them, if they meet the conditions
    UPDATE users
    SET blocked = FALSE
    WHERE id = user_id_r
      AND blocked = TRUE
      AND NOT EXISTS (   -- Ensure there are no active blocks for this user
          SELECT 1
          FROM block
          WHERE blocked_user = user_id_r
            AND end_time > CURRENT_TIMESTAMP
      );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    -- Check if the update was successful
    IF rows_updated > 0 THEN
        -- send notification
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
    -- Attempt to update the auction to unadvertise them, if they meet the conditions
    UPDATE users
    SET subscribed = FALSE
    WHERE id = user_id_r
    AND subscribed = TRUE
    AND NOT EXISTS (   -- Ensure there are no active subscriptions for this user
        SELECT 1
        FROM subscription
        WHERE subscription.user_id = user_id_r
        AND end_time > CURRENT_TIMESTAMP
    );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    -- Check if the update was successful
    IF rows_updated > 0 THEN
        -- send notification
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

    -- Attempt to update the auction to unadvertise them, if they meet the conditions
    UPDATE auction
    SET advertised = FALSE
    WHERE id = auction_id
    AND advertised = TRUE
    AND NOT EXISTS (   -- Ensure there are no active advertisements for this auction
        SELECT 1
        FROM advertisement
        WHERE advertisement.auction = auction_id
        AND end_time > CURRENT_TIMESTAMP
    );

    GET DIAGNOSTICS rows_updated = ROW_COUNT;

    -- Check if the update was successful
    IF rows_updated > 0 THEN
        SELECT auction.seller INTO user_id
        FROM auction
        WHERE id = auction_id;

        -- send notification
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
    -- Unblock users
    FOR users IN
        SELECT id
        FROM users
        WHERE blocked = TRUE
    LOOP
        PERFORM unblock_user(users.id);
    END LOOP;

    -- Unsubscribe users
    FOR users IN
        SELECT id
        FROM users
        WHERE subscribed = TRUE
    LOOP
        PERFORM unsubscribe_user(users.id);
    END LOOP;

    -- Unadvertise auctions
    FOR auction IN
        SELECT id
        FROM auction
        WHERE advertised = TRUE
    LOOP
        PERFORM unadvertise_auction(auction.id);
    END LOOP;

END;
$$;

-- Schedule the function to run at midnight every day
SELECT cron.schedule('daily_midnight_task', '0 0 * * *', $$ SELECT dailyChecks(); $$);
```

### 4. Transactions

| Transaction     | TRAN01_NewAdvertisement                                                                                                                                                                                                                                                                                                                                                                                                                                                                             |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of an advertisement is automatically linked, through triggers, to the creation of transactions. These transactions involve verifying the available balance in the user's account to ensure that the required amount is available, followed by updating the balance accordingly. To maintain data integrity and consistency, serialization is necessary to prevent any changes to these values during the process. This ensures the correctness of the data throughout the transaction. |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |
| `SQL code`      |                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

INSERT INTO advertisement (start, end, cost, auction)
VALUES ($start, $end, $cost, $auction);

COMMIT;
```

---

| Transaction     | TRAN02_NewSubscription                                                                                                                                                                                                                                                                                                                                                                                                  |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | Subscribing is automatically associated, via triggers, with the creation of transactions that envolve the check of the amount of money available in the user account, in order to verify if the required amount is available, and its modification afterwards. This way, serialization is necessary to ensure that those values are not changed in the middle of the process and maintain data correction and integrety |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                                                                                            |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

INSERT INTO subscription (start, end, cost, user)
VALUES ($start, $end, $cost, $user);

COMMIT;
```

---

| Transaction     | TRAN03_TranferMoney                                                                                                                                                                                                                                                                                                                                                                                                                                                                                               |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | Transferring money in and out of the account (depositing and withdrawing) is managed through the creation of a transaction of type Wallet. The verification of available funds and the actual transfer are handled via triggers. To ensure data consistency and prevent conflicts during concurrent operations, serialization is essential. This guarantees that the balance is not modified by other processes while the transaction is in progress, maintaining the integrity and accuracy of the account data. |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

INSERT INTO user_transaction (timestamp, amount, transaction_type, winner_bid, seller, user_id, advertisement, subscription)
VALUES ($timestamp, $amount, $transaction_type, $$winner_bid, $seller, $user_id, $advertisement, $subscription);

COMMIT;
```

---

| Transaction     | TRAN04_CreateUser                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                 |
| --------------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of a new user involves inserting data into the general_user and user tables. Since this process only involves inserting new records and does not require reading or modifying existing data, it is not susceptible to phantom reads. In this context, the Read Committed isolation level is adequate. This level ensures that all data read during the transaction is committed, and no dirty reads occur. If an error occurs at any point during the transaction, a rollback can be performed to undo any partial changes, ensuring data consistency and integrity. |
| Isolation level | Read Commited                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                     |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN;

INSERT INTO general_user(username, email, password)
VALUES ($username, $email, $password);
RETURNING id INTO new_user_id;

INSERT INTO user (id, description, wallet, available_balance, blocked, subscribed)
VALUES (new_user_id, $description, $wallet, $available_balance, $blocked, $subscribed);

COMMIT;
```

---

| Transaction     | TRAN05_CreateAdmin                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                  |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of a new admin involves inserting data into the general_user and admin tables. Since this process only involves inserting new records and does not require reading or modifying existing data, it is not susceptible to phantom reads. In this context, the Read Committed isolation level is adequate. This level ensures that all data read during the transaction is committed, and no dirty reads occur. If an error occurs at any point during the transaction, a rollback can be performed to undo any partial changes, ensuring data consistency and integrity. |
| Isolation level | Read Commited                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                       |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN;

INSERT INTO general_user(username, email, password)
VALUES ($username, $email, $password);
RETURNING id INTO new_user_id;

INSERT INTO admin (id)
VALUES (new_user_id);

COMMIT;
```

---

| Transaction     | TRAN06_CreateExpert                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| --------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of a new expert involves inserting data into the general_user and expert tables. Since this process only involves inserting new records and does not require reading or modifying existing data, it is not susceptible to phantom reads. In this context, the Read Committed isolation level is adequate. This level ensures that all data read during the transaction is committed, and no dirty reads occur. If an error occurs at any point during the transaction, a rollback can be performed to undo any partial changes, ensuring data consistency and integrity. |
| Isolation level | Read Committed                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                        |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN;

INSERT INTO general_user(username, email, password)
VALUES ($username, $email, $password);
RETURNING id INTO new_user_id;

INSERT INTO expert (id, description)
VALUES (new_user_id, $description);

COMMIT;
```

---

| Transaction     | TRAN07_CreateAuction                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| --------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of a new auction involves inserting records into the auction, image, and auction_attribute tables. Since these are simple insertions without reading or updating existing data, Read Committed isolation is sufficient. It ensures that no dirty reads occur and avoids issues like phantom reads or non-repeatable reads because no intermediate data is being read. If an error occurs, a rollback ensures no partial data is committed, maintaining data integrity. As the operations don't rely on existing data being modified, Read Committed provides the necessary isolation level for this task. |
| Isolation level | Read Committed                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                         |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL READ COMMITTED;

BEGIN;

INSERT INTO auction (name, description, location, creation, end, minimum_bid, seller, category, state)
VALUES ($name, $description, $location, $creation, $end, $minimum_bid, $seller, $category, $state)

INSERT INTO image (path, user, auction)
VALUES ($path, $user, $auction);

INSERT INTO auction_attribute (auction, attribute, value)
VALUES ($auction, $attribute, $value);

COMMIT;
```

---

| Transaction     | TRAN08_CreateBid                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                            |
| --------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | The creation of a bid is, due to the triggers in place, associated with a variety of processes and checks. When a new bid is placed, several validations are performed, including checking the auction's state, processing auto-bids, and updating the relevant user balances. These operations must be executed in a consistent and isolated manner to prevent race conditions or conflicts caused by concurrent transactions. For these reasons, to ensure data integrity and consistency, this process needs to be encapsulated in a Serializable transaction. This isolation level guarantees that the entire bidding process, along with the associated checks and updates, is executed atomically, with no interference from other concurrent transactions, preserving the correctness of the system. |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

INSERT INTO bid (timestamp, value, bidder, auction)
VALUES ($timestamp, $value, $bidder, $auction);

COMMIT;
```

---

| Transaction     | TRAN09_CreateAutoBid                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                   |
| --------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | Similar to the creation of bids, the process of creating an auto-bid needs to be within a serializable transaction. Because of the associated triggers, creating an auto-bids creates a bid as well, which would trigger all the processes and checks refered in the previous explanationSimilar to the creation of bids, the process of creating an auto-bid must occur within a serializable transaction to ensure consistency and data integrity. Due to the associated triggers, creating an auto-bid automatically generates a bid as well. This, in turn, triggers all the processes and checks referenced in the previous explanation, such as validation, eligibility verification, and any other necessary business logic. By handling the auto-bid creation within a transaction, we can ensure that all related actions are completed successfully or rolled back together in case of an error, preventing data inconsistencies or unintended side effects. |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                           |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

INSERT INTO auto_bid (active, max, bidder, auction)
VALUES ($active, $max, $bidder, $auction);

COMMIT;
```

| Transaction     | TRAN10_DeleteUser                                                                                                                                                                                                                                                                                                                                  |
| --------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Justification   | Deleting a user requires removing or anonymizing related data across several tables. The user's associated data, such as comments, messages, bids, and reports, must be handled according to the business rules (e.g., anonymizing or deleting). Ensuring the integrity of this data requires a serialized transaction to prevent inconsistencies. |
| Isolation level | Serializable                                                                                                                                                                                                                                                                                                                                       |

**Complete SQL Code:**

```sql
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

BEGIN;

UPDATE message SET general_user_id = NULL WHERE general_user_id = $user_id;
DELETE FROM notification WHERE general_user_id = $user_id;
DELETE FROM report_user WHERE reported = $user_id OR reporter = $user_id;
DELETE FROM block WHERE blocked_user = $user_id;
DELETE FROM rate_user WHERE rated_user = $user_id;

UPDATE rate_user SET rater_user = NULL WHERE rater_user = $user_id;
DELETE FROM follow_user WHERE followed_user = $user_id OR follower_user = $user_id;
DELETE FROM follow_auction WHERE follower = $user_id;

DELETE FROM auto_bid WHERE bidder = $user_id;
DELETE FROM bid WHERE bidder = $user_id;

UPDATE user_transaction SET user_id = NULL WHERE user_id = $user_id;
UPDATE user_transaction SET seller = NULL WHERE seller = $user_id;

DELETE FROM users WHERE id = $user_id;
DELETE FROM general_user WHERE id = $user_id;

COMMIT;

```

## Annex A. SQL Code

### A.1. Database schema

[DataBase Script](rsc/database_script.sql)

```sql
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

CREATE INDEX idx_auction_category ON auction USING HASH (category);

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
        WHERE id = NEW.seller;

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

        

        
        SELECT auction.seller INTO user_id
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

    
    SELECT auction.seller INTO user_id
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
    JOIN users u ON u.id = a.seller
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
        WHERE id = NEW.seller;

        
        FOR follower_id IN
                SELECT follower_user
                FROM follow_user f
                JOIN users u ON u.id = f.follower_user
                WHERE followed_user = NEW.seller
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

	SELECT seller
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
        VALUES ('An auction of yours has been canceled', NEW.seller, 'Auction Canceled'::notification_type_enum, NEW.id);

    ELSIF NEW.auction_state = 'Active' THEN
        
        SELECT username INTO sellerName
        FROM general_user
        WHERE id = NEW.seller;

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
                FROM json_array_elements(NEW.attributes::json) AS category_attr
                WHERE category_attr->>'name' = attr_key  
                LIMIT 1
            );

            
            IF attr_type IS NOT NULL THEN
                
                IF attr_type = 'enum' THEN
                    
                    enum_options := (
                        SELECT category_attr->'options'
                        FROM json_array_elements(NEW.attributes::json) AS category_attr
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
                FROM json_array_elements(NEW.attributes::json) AS category_attr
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
BEFORE UPDATE OF attributes ON category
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
        SELECT auction.seller INTO user_id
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

```

### A.2. Database population

[Population Script](rsc/populate.sql)

```sql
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

```

---

## Revision history

Changes made to the first submission:

1. Fixed trigger bugs
2. Altered categories and attributes logic, altering the associated triggers
3. Create **id** column for tables **follow_user**, **follow_auction** and **rate_user**
4. Added column **role** in **general_user** and associated *enum*
5. Created triggers for follow and unfollow notifications adding those types into **notification_type_enum**
6. Added **follower_id** column to table **notification**
7. In tables **auction** and **user_transaction** changed column **seller** to **seller_id** because of laravel conflict
8. Slightly altered database population to reflect the above mentioned changes

---

GROUP2422, 22/10/2024

- Bruno Miguel Gonçalves Ferreira | up202207863@edu.fe.up.pt ( Editor )
- Eduardo Castro Portugal Ferreira | up202206628@edu.fe.up.pt
- Pedro Miguel Silva Roleira Marinho | up202206854@edu.fe.up.pt
- Xavier Santos Portugal Martins | up202206632@edu.fe.up.pt
