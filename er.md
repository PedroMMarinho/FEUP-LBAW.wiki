# ER: Requirements Specification Component

Okshon revolutionizes online auctions by offering an engaging, user-friendly platform for competitive bidding. With intuitive design and secure access, it empowers users to buy, sell, and manage auctions with ease. Special features like expert evaluations and auto-bidding provide an enhanced experience, giving users more control and insights while maintaining simplicity for all. Okshon is designed to elevate the auction process for everyone—from casual bidders to power users.

## A1: Okshon

Okshon is being developed by a group of innovative young web developers that are inspired by the art of bidding. In a world already filled with applications and online business, they have worked hard to create a new auction platform that integrates the best aspects of all the ones already in the market, learning from their mistakes and innovating where necessary!

The main goal for this project is to capacitate users to sell and buy goods in an auction-style web-based environment, as well as to bring competitive bidding to another whole new level!  
The efforts to make this system design intuitive and eye delishing,while simplistic,comes with the objective of turning it into a powerful, easy to use, tool so that anyone can swiftly place their bids, especially the bidding titans.

This platform is a secure place for either buying and selling, having an authentication system, where only registered users are allowed to interact with the various auctions, and administrators that supervise the system ensuring that it runs smoothly. As a result, every user, even guests (non-registed users), can search or filter auctions and see other user profiles. Other functionalities, such as creating or following auctions, placing bids, setting notifications and editing their profile are exclusive for those registered on the system.
The administrators are part of a special group of users that have access to advanced functionalities for managing the system, among them, the possibility to block, unblock and delete user accounts, manage and cancel auctions. Furthermore, to set up new auctions, the Sellers, are able to costumize their auction however they want, having the ability to show of their product and, if by accident, they mistakenly put an item for sale they can cancel the auction, only if no bids were made.
Another set of Users are the subscribers. This group has access to exclusive features and privileges in exchange for a small monthly fee, providing them with valuable benefits over regular Users. Lastly, Expert Evaluators are specialized users whose sole responsibility is to review and estimate the value of requested products. The evaluations they provide are exclusively available to subscribers, giving them insights that regular users cannot access.

Some of our features are inspired in other systems' components that have caught our eye. Primarily, [Auction Masters](https://www.auctionmasters.com/), utilizes an embeded youtube video in their sellers tab to introduce the team and also give insights on what they sell and their working methods. Moreover, [Sales-room](https://www.the-saleroom.com/en-gb) has an auto-bidding method where an user sets a max bid for a certain item and the system will manage the bidding until its threshold.

---

## A2: Actors and User stories

This artifact contains the specification of the actors and their user stories, serving as agile documentation of the project’s requirements.

### 1. Actors

Actors represent the users or external systems that interact with the system being developed. They define the roles and responsibilities of different entities, helping to clarify who initiates actions and how the system responds to those inputs. Identifying actors ensures that the system meets the needs of all relevant stakeholders.

![Actors](./rsc/actors.png)

<p align="center">Figure 1: Okshon Actors.</p>

| Identifier       | Description                                                                                                                                                                      |
| ---------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| User             | Generic user that can only search for auctions or see other's profile                                                                                                            |
| Unauthenticated  | User known as guest with limited access to all the system functionalities. Can sign-up (register) or sign-in to the system                                                       |
| Authenticated    | User already registered and with an account that can create auctions and place bids                                                                                              |
| Seller           | User that owns a product that is on auction and can change some information about it, even cancel the auction if no bids placed                                                  |
| Subscribed User  | A user who, by subscribing, for a small monthly fee, gains additional privileges such as automated bidding, discounted auction advertisements, and many other exclusive features |
| Administrator    | User that is responsible for the management of users without privileges and For certain targeted oversight and moderation activities                                             |
| Expert Evaluator | Especialized users whose responsibility is to review and estimate the market value of requested products as well as assuring the truthfulness of the information.                |
| OAuth API        | An external OAuth API that facilitates user registration or authentication within the system                                                                                     |
| Google Maps API  | An external mapping API that enables location-based features within the system, such as displaying the location of a product's selling point                                     |
| Paypal API       | An external payment API that enables the transaction of money from bank account to app account                                                                                   |

### 2. User Stories

User stories are concise, user-centered descriptions of a system's functionality that focus on the needs and goals of the end-users. They serve as a tool to capture requirements in a simple and understandable format, typically following the structure: "As a [user role], I want [functionality] so that [benefit]."

The primary purpose of user stories is to ensure that the development process remains aligned with user expectations. By clearly defining the desired outcomes and benefits from the user's perspective, they help guide the design and implementation phases of the project. Additionally, user stories promote collaboration between stakeholders and the development team, allowing for a more agile and iterative approach to meeting the users' needs.


For this system, consider the user stories that are presented in the following sections.

#### 2.1. User

| Identifier | Name               | Priority | Responsible | Description                                                                                                                                                                       |
| ---------- | ------------------ | -------- | ----------- | --------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US101      | See home page      | high     | Bruno       | As an User, I want to be able to access the home page so that I can have a look at the overview of the system's main features, such as active auctions, and navigate through them |
| US102      | Search auctions    | high     | Xavier      | As an User, I want to be able to search for a specific product so that I can check whether it is for auction or not                                                               |
| US103      | See users profiles | high     | Eduardo     | As an User, I want to be able to see another User's profile, so that I can see their public details(e.g., username, bio) and the items they are currently auctioning              |
| US104      | Search Users       | medium   | Bruno       | As an User, I want to be able to search for specific Users, so that I can view their auctions and profile information, helping me to evaluate their reliability and offerings     |
| US105      | Filter auctions    | medium   | Eduardo     | As an User, I want to be able to have a way to filter auctions so that I can have an easier time targeting what I'm looking for                                                   |
| US106      | About US           | medium   | Pedro       | As an User, I want to be able to view the About US section so that I can better know the development team and their objectives                                                    |
| US107      | Main Feature       | medium   | Xavier      | As an User, I want to be able to understand what the site's main features are, so that I can judge whether it has what I am looking for.                                          |
| US108      | Contacts           | medium   | Bruno       | As an User, I want to be able to access the Contacts section so that I can easily find information to get in touch with support or service representatives regarding the system   |
| US109      | Order results by   | low      | Eduardo     | As an User, I want to be able to sort search results in various ways (e.g., by price or bid amount), so that I can easily find the products that meet my needs                    |
| US110      | Consult FAQ        | low      | Xavier      | As an User, I want to be able to consult the FAQ's section so that I can check the most common questions made by users regarding the service and the system                       |

#### 2.2. Unauthenticated User

| Identifier | Name               | Priority | Responsible | Description                                                                                                                                                      |
| ---------- | ------------------ | -------- | ----------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US201      | Sign-up            | high     | Pedro       | As an Unauthenticated User, I want to be able to create an account, so that I can register and access the system's features                                      |
| US202      | Sign-in            | high     | Bruno       | As an Unauthenticated User, I want to be able to log in successfully to the system, so that I can access all available features and services it offers           |
| US203      | Recover password   | medium   | Eduardo     | As an Unauthenticated User with an account, I want to be able to retrieve my forgotten password, so that I can regain access to my account in the system         |
| US204      | API google Sign-up | low   | Pedro       | As an Unauthenticated User, I want to be able to create a new account linked to my Google account, so that I can easily register to the system                   |
| US205      | API google Sign-in | low   | Xavier      | As an Unauthenticated User, I want to be able to log in using my Google account, so that I can quickly access the system without entering additional credentials |

#### 2.3. Authenticated User

| Identifier | Name                                              | Priority | Responsible | Description                                                                                                                                                                                                                     |
| ---------- | ------------------------------------------------- | -------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US301      | Sign-out                                          | high     | Xavier      | As an authenticated user, I want to be able to log out of my account, so that I can switch accounts when needed                                                                                                                 |
| US302      | Create auction                                    | high     | Eduardo     | As an authenticated user, I want to be able to create an auction for a product, so that I can potentially sell it                                                                                                               |
| US303      | Place bid                                         | high     | Pedro       | As an authenticated user, I want to place bids on ongoing auctions, so that I have the opportunity to win the auction and acquire the desired product                                                                           |
| US304      | See my profile                                    | high     | Bruno       | As an authenticated user, I want to be able to access my profile so that I understand what information is being shared publicly                                                                                                 |
| US305      | View my auctions                                  | high     | Xavier      | As an authenticated user, I want to be able to access an easy to understand overview of all my auctions, so that I can manage them efficiently                                                                                  |
| US306      | Auction bid history                               | high     | Eduardo     | As an authenticated user, I want to view an auction's bid history, so that I can analyze past bids and make informed predictions about future bidding activity                                                                  |
| US307      | Edit user profile                                 | high     | Pedro       | As an authenticated user, I want to edit my profile information, so that I can ensure my personal details are accurate and up to date                                                                                           |
| US308      | Add credit                                        | medium   | Bruno       | As an authenticated user, I want to be able to add credit to my account, so that I'm allowed to place bids in various auctions                                                                                                  |
| US309      | Follow auction                                    | medium   | Eduardo     | As an authenticated user, I want to be able to follow an auction, so that I can easily access it and receive notifications about updates and changes related to it                                                              |
| US310      | View followed auctions                            | medium   | Pedro       | As an authenticated user, I want to be able to view all the auctions I am following, so that I can easily manage and keep track of them in one convenient location                                                              |
| US311      | Follow user                                       | medium   | Xavier      | As an authenticated user, I want to be able to follow other users, so that I can stay updated on their new auction creations                                                                                                    |
| US312      | Subscribe                                         | medium   | Bruno       | As an authenticated user, I want to be able to become a subscribed user, so that I can access the premium functionalities and improve my experience                                                                             |
| US313      | User profile image                                | medium   | Eduardo     | As an authenticated user, I want to be able to upload an image for my profile, so that I can personalize my account and make it easily recognizable                                                                             |
| US314      | Delete acount                                     | medium   | Pedro       | As an authenticated user, I want to be able to delete my acount, so that I can remove all my data from the platform and discontinue using it                                                                                    |
| US315      | Receive notifications of important auction events | medium   | Xavier      | As an authenticated user, I want to be able to receive notifications of important auction events, such as auction ending, auction ended, new bid etc...                                                                         |
| US316      | Withdraw credit                                   | medium   | Bruno       | As an authenticated user, I want to be able to withdraw money from my account, so that I can use it for something else                                                                                                          |
| US317      | Change password                                   | medium   | Pedro       | As an authenticated user, I want to be able to change my account password, so that I can enhance the security of my account and protect my personal information                                                                 |
| US318      | View personal notifications                       | medium   | Eduardo     | As an authenticated user, I want to view my personal notifications in one consolidated section, so that I can easily keep track of important updates and messages related to my account and activities on the platform          |
| US319      | Rate seller                                       | medium   | Xavier      | As an authenticated user, I want to be able to rate the sellers I have interacted with, so that I can share my experience and help other users make informed decisions                                                          |
| US320      | Report user                                       | low   | Bruno       | As an authenticated user, I want to be able to report use who exhibit suspicious behavior, so that I can contribute to the platform's safety and assist in identifying problematic users                                        |
| US321      | View auction Chat                                 | medium   | Pedro       | As an authenticated user, I want to be able to view the chat with the seller and other subscribed participants during an auction, allowing me to see the discussion about the product the product before placing any bids       |
| US322      | Toggle On/Off all notifications                   | low   | Eduardo     | As an authenticated user, I want to be able to toggle all notifications on or off, so that I can control the overall frequency of alerts I receive from the platform, ensuring I am only notified about what matters most to me |
| US323      | Add delivery location to won auctions             | medium   | Xavier      | As an authenticated user, I want to be able to add a delivery location to my won auctions, so that I can receive them wherever I want                                                                                           |
| US324      | Receive Shipping Notification                     | medium   | Bruno       | As an authenticated user, I want to receive notifications when my purchased items are shipped, so that I can track their progress and estimate their arrival date                                                               |
| US325      | User bid history                                  | medium   | Eduardo     | As an authenticated user, I want to see my own bid history, so that I can keep track of the bids I have made and reflect on my participation in various auctions                                                                |
| US326      | User statistics                                   | medium   | Pedro       | As an authenticated user, I want to be able to see my current statistics (e.g bought and sold products,number of bids,etc.), so that I can easily track my activity on the platform                                             |
| US327      | Report auction                                    | low      | Pedro       | As an authenticated user, I want to be able to report auctions that seem suspicious, so that I can help maintain the integrity of the platform by alerting the admins to potentially harmful content                            |
| US328      | Appeal for unblock                                | low      | Bruno       | As an authenticated user, I want to be able to appeal an unblock of the account, so that I can request a reevaluation of the decision and maybe get it active again                                                             |
| US329      | Toggle On/Off notifications per auction           | low      | Eduardo     | As an authenticated user, I want to be able to toggle notifications on or off for each auction, so that I can choose which events I want to be alerted about and manage my notification preferences effectively                 |
| US330      | Use paypal to make money transfers                | low      | Xavier      | As an authenticated user, I want to be able to add credit or withdraw money from my account using paypal, so that I can easily change the amount of currency available |
| US331      | Autocomplete in location specification            | low      | Pedro       | As an authenticated user, I want to be able to use auto-complete when specifying a location so that I can define it faster and without errors |

#### 2.4. Seller

| Identifier | Name                                | Priority | Responsible | Description                                                                                                                                                                           |
| ---------- | ----------------------------------- | -------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US401      | Define minumum bid amount           | high     | Bruno       | As a seller, I want to be able to define a minimum bid amount when creating an auction, so that I can prevent me from losing money                                                    |
| US402      | Edit auction                        | high     | Xavier      | As a seller, I want to be able to edit an auction, so that I can update any information that may have changed since it was created                                                    |
| US403      | Cancel auction                      | high     | Eduardo     | As a seller, I want to be able to cancel an auction, so that I can stop it from being sold if circumstances change or I no longer wish to sell the item                               |
| US404      | View own active auctions            | high     | Pedro       | As a seller, I want to be able to see my active auctions, so that I can better manage them                                                                                            |
| US405      | Manage auction status               | medium   | Xavier      | As a seller, I want to be able to manage the status of my auction, so that I can change its state as needed                                                                           |
| US406      | Filter active auctions              | medium   | Bruno       | As a seller, I want to be able to filter my active auctions based on different aspects (advertised or not, type ...), so that searching for an auctions gets easier                   |
| US407      | Confirm product shipping            | medium   | Eduardo     | As a seller, I want to be able to confirm that I shipped the product, so that the buyer can be notified and the money transfered to my account                                        |
| US408      | Advertise Auction                   | medium   | Pedro       | As a seller, I want to be able to advertise my auction so that it is highlighted on the platform, increasing visibility and attracting potential buyers                               |
| US409      | See auction followers               | medium   | Xavier      | As a seller, I want to be able to see my auction's follower list, so that I can better understand the attraction it is getting                                                        |
| US410      | Print Shipping Forms for Sold Items | low      | Xavier      | As a seller, I want to be able to print shipping forms for the items I've sold, so that I can efficiently manage the shipping process and provide accurate delivery details to buyers |

#### 2.5. Subscribed User

| Identifier | Name                                | Priority | Responsible | Description                                                                                                                                                                                            |
| ---------- | ----------------------------------- | -------- | ----------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| US501      | Auto-Bid                            | medium   | Bruno       | As a subscribed user, I want to be able to set a maximum bid and have the system automatically place bids for me, so that I can stay competitive in auctions without having to monitor them constantly |
| US502      | Communicate in auction chat         | medium   | Eduardo     | As a subscribed user, I want to be able to communicate and ask questions in the chat, so that I can better understand the product                                                                      |
| US503      | Special Advertisement prices        | medium   | Pedro       | As a subscribed user, I want to be able to benefit from special advertisement prices for my auctions, so that I can promote my items at a lower cost than regular sellers                              |
| US504      | See price estimates                 | low      | Pedro       | As a subscribed user, I want to be able to see price estimates on items I'm interested in, so that I can make more informed bids and avoid overpaying                                                  |
| US505      | Ask for price estimates (as seller) | low      | Eduardo     | As a subscribed user, I want to be able to request price estimates for my items before listing them, so that I can set appropriate starting bids or reserve prices                                     |
| US506      | Ask for price estimates (as buyer)  | low      | Xavier      | As a subscribed user, I want to be able to ask experts for price estimates on auctions before bidding, so that I can be confident about the item's market value                                        |
| US507      | See advanced statistic              | low      | Xavier      | As a subscribed user, I want to be able to see advanced statitics about my auctions (number of visitors, number of bids per user ...), so that I can better manage them                                |

#### 2.6. Administrator

| Identifier | Name                          | Priority | Reponsible | Description                                                                                                                                                                                  |
| ---------- | ----------------------------- | -------- | ---------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US601 | Search User Accounts | high | Bruno | As an administrator, I want to be able to search for user accounts, so that I can quickly locate specific users for management. |
| US602 | View User Accounts | high | Eduardo | As an administrator, I want to be able to view user account details, so that I can review their information before taking action. |
| US603 | Edit User Accounts | high | Pedro | As an administrator, I want to be able to edit user account details, so that I can modify user information when needed. |
| US604 | Create User Accounts | high | Xavier | As an administrator, I want to be able to create new user accounts, so that I can add new users to the platform. |
| US605 | Create Administrator Accounts | medium | Bruno | As an administrator, I want to be able to create new administrator accounts, so that I can add administrators to help manage the platform. |
| US606 | Edit Administrator Accounts | medium | Eduardo | As an administrator, I want to be able to edit administrator account details, so that I can update their information or permissions as needed. |
| US607 | Deactivate Administrator Accounts | medium | Pedro | As an administrator, I want to be able to deactivate administrator accounts, so that I can remove or disable inactive or unauthorized admins. |
| US608      | Manage Auctions               | medium   | Xavier     | As an administrator, I want to be able to manage auctions, so that I can oversee and maintain the integrity of the auction process on the platform                                           |
| US609      | Cancel Auction                | medium   | Bruno      | As an administrator, I want to be able to cancel any auction, so that I can intervene in cases of suspicious activity or violations of platform rules                                        |
| US610      | Delete User account           | medium   | Eduardo    | As an administrator, I want to be able to delete user accounts permanently, so that I can remove all associated data and prevent further access to the platform                              |
| US611      | Block User account            | medium   | Pedro      | As an administrator, I want to be able to indefinitely disable user acounts, so that I can disable them from interacting with auctions                                                       |
| US612      | Unblock user account          | medium   | Xavier     | As an administrator, I want to be able to unblock user accounts, so that I can restore their access to the full platform features when appropriate                                           |
| US613      | See Reported Users            | medium   | Bruno      | As an administrator, I want to be able to see the reported users, so that I can check if those users are missbehaving and, if necessary, punish them accordingly                             |
| US614      | Manage Categories             | low      | Bruno      | As an administrator, I want to be able to manage categories, so that I can add or remove them to help the effective organization of auctions and improve user navigation within the platform |
| US615      | Manage Auction Reports        | low      | Eduardo    | As an administrator, I want to be able to manage auction reports, so that I can review and address any issues reported by users regarding auctions|
| US616 | Create Evaluator Accounts | low | Pedro | As an administrator, I want to be able to create evaluator accounts, so that I can add evaluators to help assess platform data or content. |
| US617 | Edit Evaluator Accounts | low | Xavier | As an administrator, I want to be able to edit evaluator account details, so that I can update their information or roles as required. |
| US618 | Deactivate Evaluator Accounts | low | Bruno | As an administrator, I want to be able to deactivate evaluator accounts, so that I can remove or disable accounts no longer needed. |
| US619      | Auction Chat                  | low      | Xavier     | As an administrator, I want to be able to monitor and manage auction chats, so that I can ensure respectful communication and address disputes or inappropriate behavior |
| US620      | Admin Changes History         | low      | Eduardo    | As an administrator, I want to be able to access the history of changes made by admins, so that I can monitor actions taken on the platform for accountability and transparency              |

#### 2.7. Expert Evaluator

| Identifier | Name                          | Priority | Responsible | Description                                                                                                                                                                                     |
| ---------- | ----------------------------- | -------- | ----------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US701      | See Requested Price Estimates | low      | Bruno       | As an expert evaluator, I want to be able to view auctions where users have requested price estimates, and see how many requests are pending, so that I can prioritize my evaluations           |
| US702      | Make estimates                | low      | Pedro       | As an expert evaluator, I want to be able to provide price estimates for auction items, so that users can get professional valuations during an auction or before deciding to create an auction |
| US703      | Auction Chat                  | low      | Xavier      | As an expert evaluator, I want to be able to participate in auction-related chats, so that I can provide insights, clarify evaluations, or answer questions from users and sellers              |
| US704      | Manage auctions               | low      | Pedro       | As an expert evaluator, I want to be able to manage auctions, so that I can oversee and maintain the integrity of the auction process on the platform                                           |

### 3. Supplementary Requirements

This section contains business rules, technical requirements and other non-functional requirements on the project.

#### 3.1. Business rules

Business rules are specific guidelines or constraints that define how a system must operate within the context of an organization’s policies, procedures, and objectives. These rules ensure consistency, compliance, and accuracy in the system’s functionality, governing how data is managed, processed, and validated.

Business rules help establish clear expectations for system behavior and provide a foundation for decision-making, ensuring that all processes align with the organization's goals. By documenting these rules, the development team can ensure that the system adheres to legal, regulatory, and operational standards, minimizing risks and enhancing reliability.


| Identifier | Name                          | Description                                                                                                                                                                                  |
| ---------- | ----------------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR01       | Admin Account                 | Administrator accounts are independent of the user accounts, i.e. they cannot create or participate in auctions                                                                              |
| BR02       | Expert Account                | Expert accounts are independent of the user accounts, i.e. they cannot create or participate in auctions                                                                                     |
| BR03       | Cancel Auction                | An auction can only be canceled if there are no bids except if admin.                                                                                                                        |
| BR04       | Bid while winning             | A user cannot bid if his bid is the current highest.                                                                                                                                         |
| BR05       | Bid value                     | A new bid has to be at least 1 euro higher than the current highest                                                                                                                          |
| BR06       | First Bid                     | The first bid has a minimal value defined by the seller on that specific auction                                                                                                             |
| BR07       | Last Call Bids                | When a bid is made in the last 15 minutes of the auction, the auction deadline is extended by 30 minutes.                                                                                    |
| BR08       | Edit auction                  | Users can only edit auction details if there are no bids                                                                                                                                      |
| BR09       | Bid Own Auction               | User cannot bid on its own auctions                                                                                                                                                          |
| BR10       | User delete account           | User cannot delete its account if it has active auctions/bids, products to ship, is waiting for a ship or still has balance                                                                  |
| BR11       | Admin delete account          | Accounts deleted by admins automatically close associated auctions, remove bids, cancel deals (winner gets refund) and all the account balance gets transfered back to the user (via paypal) |
| BR12       | Auction bid removed           | After the highest bid of an auction is removed (by the deletion/block of the bidder account), the second highest becomes the current highest                                                 |
| BR13       | Admin blocks user             | Accounts blocked by admin automatically close associated auctions, remove bids, cancel deals (winner gets refund)                                                                            |
| BR14       | Blocked accounts              | Blocked accounts neither can create auctions nor bids                                                                                                                                        |
| BR15       | Auction end date              | The auction's end date must be set in the future relative to its creation date with a maximum interval of 30 days and a minimal of 2hours                                                    |
| BR16       | Bid automatic close           | When the auction's end date is reached, if there are bids, the highest wins                                                                                                                  |
| BR17       | Auction information           | Every auction needs to have a title, images, description and a minimal price                                                                                                                 |
| BR18       | No Retracting Bids            | Once a bid is placed, it cannot be retracted or canceled, ensuring commitment and seriousness in the bidding process                                                                         |
| BR19       | Restricted Items              | Certain categories of items (e.g., illegal goods, hazardous materials) are not allowed for auction to comply with legal and safety regulations                                               |
| BR20       | User Account Verification     | Users must verify their email address and provide valid identification before participating in auctions to enhance security and prevent fraudulent activities                                |
| BR21       | Auction Funds Release         | A seller will only receive auction funds after the item has been shipped to the buyer, ensuring delivery accountability                                                                      |
| BR22       | Frozen bid money              | Upon placing a bid, the amount of funds bidded are "frozen" until another bid is placed (by another user) or the auction ends and the transation is complete                                 |
| BR23       | Sufficient Credit Requirement | A buyer must have sufficient credit in their account to place a bid, insufficient funds will result in an inability to bid                                                                   |
| BR24       | Shipping Timeframe            | After an auction concludes, the seller has a specified timeframe (e.g., days or weeks) to ship the item, failure to do so may result in the buyer receiving a refund                         |
| BR25       | Account Deletion              | Upon account deletion, shared user data (comments, reviews ...) is kept but is made anonymous                                                                                                |

#### 3.2. Technical requirements

Technical requirements define the system’s operational and technical constraints. These specifications ensure that the system is built to meet both functional demands and technical standards, guiding the development team in delivering a robust and efficient solution.



| Identifier | Name                | Description                                                                                                                                                                                                                                                                                                                                              |
| ---------- | ------------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| TR01       | Performance         | <b>The system must ensure quick response times to maintain user satisfaction, especially in a fast-paced environment like real-time bidding.<br><br>The system should have response times shorter than 2 seconds to retain the user's attention. Quick responses are crucial for user satisfaction and smooth auction experiences.<b>                    |
| TR05       | Security            | <b>Robust security measures are critical for protecting user data and maintaining trust in the platform.<br><br> The system must implement strong security practices, including data encryption, secure authentication, and protection against common vulnerabilities (e.g., SQL injection, XSS), to ensure the safety of user data and transactions.<b> |
| TR03       | Scalability         | <b>As user demand grows, the system must remain reliable and responsive.<br><br> The system must maintain smooth operation without errors or crashes, even with a significant increase in the number of users. It should be capable of handling exponential growth, ensuring the platform is always available. <b>                                       |
| TR02       | Robustness          | The system must be prepared to handle and continue operating when runtime errors occur                                                                                                                                                                                                                                                                   |
| TR04       | Accessibility       | The system must ensure that everyone can access the pages, regardless of whether they have any handicap or not, or the Web browser they use                                                                                                                                                                                                              |
| TR06       | Database Management | The system must ensure efficient data storage and retrieval, supporting high volumes of transactions and user data without performance degradation                                                                                                                                                                                                       |
| TR07       | Integration         | The system must support integration with third-party services, such as payment processors and notification services, to enhance functionality and user experience                                                                                                                                                                                        |
| TR09       | Real-time Bidding   | The system must support real-time bidding, allowing users to see current bid updates and notifications immediately after a bid is placed                                                                                                                                                                                                                 |

#### 3.3. Restrictions

Restrictions outline the specific limitations or constraints that the system or project must adhere to, such as legal, technical, or operational boundaries. These constraints help ensure that the solution operates within predefined limits, preventing risks and ensuring compliance with external factors.


| Identifier | Name     | Description                                                                   |
| ---------- | -------- | ----------------------------------------------------------------------------- |
| R01        | Deadline | The system should be ready to be used by the end of the semester for grading. |

## A3: Information Architecture

This artifact presents a brief overview of the information architecture of the Okshon system to be developed. It has the following goals:

- Help to identify and describe user requirements, and raise new ones.
- Preview and empirically test the user interface of the product to be developed.
- Enable quick and multiple iterations on the design of the user interface.

This artifact includes two elements:

- A sitemap, defining how the information is organized in pages.
- A set of wireframes, defining the functionality and content for each page. Wireframes are designed for at least two of the most important pages.

### 1. Sitemap

A sitemap is a visual blueprint that outlines the structure and relationships between the various pages of a website. It gives a top-down view of how the information is organized and how the different sections of the site are interconnected.

In this layout, each box symbolizes a distinct page, and only the primary navigation routes are shown as connections—this means not every possible link or path is depicted. Pages that serve similar purposes are often grouped together to represent related areas. Additionally, stacked boxes might be used to illustrate a collection of pages that serve the same function.


The Okshon system is organized into four main areas:

1. **Static Pages**: These pages provide general information about the system, accessible to all users.
2. **Auction Pages**: These pages are where users manage their profiles, dashboards, and account settings.
3. **User Pages**: Individual user management and interaction (View Profile, Edit Profile, User Dashboard).
4. **Seller Pages**: These are specific to users with seller privileges, allowing them to manage their auctions.
5. **Administration Pages**: These pages are used by administrators to manage auctions, users, and categories.
6. **Expert Evaluator Pages**: These **optional** pages allow expert evaluators to manage price estimates and auction requests.
7. **Authentication Pages**: These are the basic pages for user sign-up, sign-in, and password recovery.

![Sitemap](./rsc/sitemap.png)

<p align="center">Figure 2: Okshon Sitemap.</p>

### 2. Wireframes

Wireframes are simplified visual representations of a user interface, outlining the layout and structure of key elements without focusing on design details. They serve as a blueprint for the system’s user experience, helping to communicate functionality, navigation, and content placement to stakeholders and the development team.


For the Okshon system, the wireframes for the homepage (UI01) and the auction page (UI21) are presented below.

#### UI01: Home Page

![Homepage](./rsc/home_page.png)

<p align="center">Figure 3: Okshon Homepage.</p>

#### UI21: Auction Page

![Auction page](./rsc/auction_page.png)

<p align="center">Figure 4: Okshon Auction page.</p>

---

## Revision history

Changes made to the first submission:

1. Actors arrows changed to inheritance 
2. Added `US330` to authenticated user regarding the use of Paypal
3. Added `US331` to authenticated user regarding the use of GoogleMaps
4. Set the priority of `US204`, `US205`, `US320` and `US322` to low
5. Decomposed `US Administer User Accounts` into 4 separate User stories.
6. Decomposed `US Administer Admin Accounts` into 3 separate User stories.
7. Decomposed `US Administer Expert Accounts` into 3 separate User stories.
8. Changed `BR08` so that all changes can only occur before first bid
9. Removed `TR10` (Real time chat) as it was not a technical requirement 
10. Moved `Recover Password(UI11)` to authentication pages in sitemap.
11. Added new page `Edit Auction(UI34)` to sitemap
12. Added new page `Change Password(UI35)` to sitemap



GROUP2422, 10/10/2024

* Xavier Santos Portugal Martins | up202206632@edu.fe.up.pt ( Editor )
* Bruno Miguel Gonçalves Ferreira | up202207863@edu.fe.up.pt
* Eduardo Castro Portugal Ferreira | up202206628@edu.fe.up.pt
* Pedro Miguel Silva Roleira Marinho | up202206854@edu.fe.up.pt
