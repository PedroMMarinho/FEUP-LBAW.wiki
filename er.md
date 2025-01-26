SEARCH FOR **IMPROVE** IN PLACES THAT NEED IMPROVE
SEARCH FOR **REVIEW** IN PLACES THAT NEED TO BE REVIEWED
SEARCH FOR **_TODO_** IN PLACES WITH THINGS TO DO

SEARCH FOR PEOPLE + PRODUCTS

# ER: Requirements Specification Component

> Project vision.

## A1: Okshon **IMPROVE : _TODO_ --> Add new actors**

Okshon is being developed by a group of innovative young web developers that are inspired by the art of bidding. In a world already filled with applications and online business, they have worked hard to create a new auction platform that integrates the best aspects of all the ones already in the market, learning from their mistakes and innovating where necessary!

The main goal for this project is to capacitate users to sell and buy goods in an auction-style web-based environment, as well as to bring competitive bidding to another whole new level!  
The efforts to make this system design intuitive and eye delishing,while simplistic,comes with the objective of turning it into a powerful, easy to use, tool so that anyone can swiftly place their bids, especially the bidding titans.

This platform is a secure place for either buying and selling, having an authentication system, where only registered users are allowed to interact with the various auctions, and administrators that supervise the system ensuring that it runs smoothly. As a result, every user, even guests (non-registed users), can search or filter auctions and see other user profiles. Other functionalities, such as creating or following auctions, placing bids, setting notifications and editing their profile are exclusive for those registered on the system.
The administrators are part of a special group of users that have access to advanced functionalities for managing the system, among them, the possibility to block, unblock and delete user accounts, manage and cancel auctions.

Some of our features are inspired in other systems' components that have caught our eye. Primarily, [Auction Masters](https://www.auctionmasters.com/), utilizes an embeded youtube video in their sellers tab to introduce the team and also give insights on what they sell and their working methods. Moreover, [Sales-room](https://www.the-saleroom.com/en-gb) has an auto-bidding method where an user sets a max bid for a certain item and the system will manage the bidding until its threshold.

---

## A2: Actors and User stories

> Brief presentation of the artifact goals.

This artifact contains the specification of the actors and their user stories, serving as agile documentation of the project’s requirements.

### 1. Actors (**_TODO_ ADD NEW ACTORS**)

![Actors](./rsc/actors.png)

<p align="center">Figure 1: Okshon Actors.</p>

| Identifier       | Description                                                                                                                          |
| ---------------- | ------------------------------------------------------------------------------------------------------------------------------------ |
| User             | Generic user that can only search for auctions or see other's profile                                                                |
| Unauthenticated  | User known as guest with limited access to all the system functionalities. Can sign-up (register) or sign-in to the system           |
| Authenticated    | User already registered and with an account that can create auctions and place bids                                                  |
| Seller           | User that owns a product that is on auction and can change some information about it, even cancel the auction if no bids placed      |
| Subscribed User  | **_TODO_**                                                                                                                           |
| Administrator    | User that is responsible for the management of users without privileges and For certain targeted oversight and moderation activities |
| Expert Evaluator | **_TODO_**                                                                                                                           |

### 2. User Stories

> User stories organized by actor.  
> For each actor, a table containing a line for each user story, and for each user story: an identifier, a name, a priority, and a description (following the recommended pattern).

#### 2.1. User

- [x] See home page
- [x] About US(rodape)
- [x] Main Feature (rodape)
- [x] Contacts (rodape)
- [x] Consult FAQ (**optional**)
- [x] Filter auctions ( by price, type etc...)
- [x] Search auctions
- [x] Order results by (...)
- [x] See users profiles
- [x] Search sellers (**IS THIS A GOOD FEATURE ??? SHOULD IT BE ALLOWED ONLY TO AUTH USERS ???? - OPTIONAL**)

| Identifier | Name               | Priority            | Description                                                                                                                                                                               |
| ---------- | ------------------ | ------------------- | ----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US101      | See home page      | high                | As a User, I want to be able to access the home page so that I can have a look at the overview of the system's main features and navigate through them                                    |
| US102      | About US           | low                 | As a User, I want to be able to view the About US section so that I can scan in detail the team's people and objectives                                                                   |
| US103      | Main Feature       | high                | As a User, I want to be able to (**_TODO_** **IMPROVE**)                                                                                                                                  |
| US104      | Contacts           | low                 | As a user, I want to be able to access the Contacts section so that I can easily find information to get in touch with support or service representatives regarding the system            |
| US105      | Consult FAQ        | optional **REVIEW** | As a User, I want to be able to consult the FAQ's section so that I can check the most common questions made by users regarding the service and the system                                |
| US106      | Filter auctions    | medium              | As a User, I want to be able to have a way to filter auctions so that I can have an easier time targeting what I'm looking for                                                            |
| US107      | Search auctions    | high                | As a User, I want to be able to search any product so that I can check whether it is for auction or not                                                                                   |
| US108      | Order results by   | medium              | As a User, I want to be able to sort search results in various ways (e.g., by price or bid amount), so that I can easily find the products that meet my needs                             |
| US109      | See users profiles | low                 | As a User, I want to be able to see another User's profile, so that I can see their public details(e.g., username, bio) and the items they are currently auctioning                       |
| US110      | Search Sellers     | optional **REVIEW** | As a User, I want to be able to search for specific sellers, so that I can view their auctions and profile information, helping me to evaluate their reliability and offerings **REVIEW** |

#### 2.2. Unauthenticated User

- [x] sign-in
- [x] sign-up
- [x] API google Sign-up (**optional**)
- [x] API google Sign-In (**optional**)

| Identifier | Name               | Priority | Description                                                                                                                                                                      |
| ---------- | ------------------ | -------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US201      | Sign-in            | high     | As an Unauthenticated User, I want to be able to log in successfully to the system, so that I can access all available features and services it offers                           |
| US202      | Sign-up            | high     | As an Unauthenticated User, I want to be able to create an account, so that I can register and access the system's features                                                      |
| US203      | API google Sign-up | optional | As an Unauthenticated User, I want to be able to create a new account linked to my Google account, so that I can easily access the system without having to create a new account |
| US204      | API google Sign-in | optional | As an Unauthenticated User, I want to be able to log in using my Google account, so that I can quickly access the system without entering additional credentials                 |

#### 2.3. Authenticated User

- [x] Create Auction
- [x] Follow Auction
- [x] View followed auction
- [x] Follow user ( get notifications when sells somethings)

- [x] Place bid
- [x] See auction bid history
- [x] See its own bid history
- [x] See statistics (sold/bought products)

- [x] Edit profile
- [x] Support profile picture
- [x] Delete account
- [x] Change password
- [x] Appeal for unblock

- [x] Toggle on/off notifications per auction
- [x] Toggle on/off notigication general
- [x] View personal notifications

- [x] Add credit to account
- [x] Rate sellers ( probably already interacted with it)
- [x] Report auction ( **optional** )
- [x] Report seller ( **optional OPTIONAL** )

- [x] Add credit to account via PayPal (**optional**)
- [x] Become a Subscribed User (**optional**)
- [x] Auction Chat (**optional SHOULD IT BE A AUTHENTICATED USER FEATURE OR A SUBSCRIBED USER FEATURE**)
- [x] Auction winner - Seller Chat (**optional**)
- [x] See my chats (**optional**)
- [x] Maps API - See where seller/item is located (**optional**)
- [x] Know when bought item is shipped (Receive Shipping Notification) (**optional**)

- [x] recover password

| Identifier | Name                                      | Priority       | Description                                                                                                                                                                                                                                |
| ---------- | ----------------------------------------- | -------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| US301      | Create auction                            | high           | As an authenticated user, I want to create an auction for a product, so that I can potentially sell it                                                                                                                                     |
| US302      | Follow auction                            | high           | As an authenticated user, I want to follow an auction, so that I can easily access it and receive notifications about updates and changes related to it                                                                                    |
| US303      | View follow auctions                      | high           | AAs an authenticated user, I want to view all the auctions I am following, so that I can easily manage and keep track of them in one convenient location                                                                                   |
| US304      | Follow user                               | medium         | As an authenticated user, I want to follow other users, so that I can stay updated on their new auction creations                                                                                                                          |
| US305      | Place bid                                 | high           | As an authenticated user, I want to place bids on ongoing auctions, so that I have the opportunity to win the auction and acquire the desired product                                                                                      |
| US306      | Auction bid history                       | medium         | As an authenticated user, I want to view an auction's bid history, so that I can analyze past bids and make informed predictions about future bidding activity                                                                             |
| US307      | User bid history                          | low            | As an authenticated user, I want to see my own bid history, so that I can keep track of the bids I have made and reflect on my participation in various auctions                                                                           |
| US308      | User statistics                           | low            | As an authenticated user, I want to view a summary of the products I have sold and bought, so that I can track my activity on the platform **IMPROVE**                                                                                     |
| US309      | Edit user profile                         | high           | As an authenticated user, I want to edit my profile information, so that I can ensure my personal details are accurate and up to date                                                                                                      |
| US310      | User profile image                        | high           | As an authenticated user, I want to be able to upload an image for my profile, so that I can personalize my account and make it easily recognizable                                                                                        |
| US311      | Delete acount                             | high           | As an authenticated user, I want to be able to delete my acount, so that I can remove all my data from the platform and discontinue using it                                                                                               |
| US312      | Change password                           | high           | As an authenticated user, I want to be able to change my account password, so that I can enhance the security of my account and protect my personal information                                                                            |
| US313      | Appeal for unblock                        | low            | As an authenticated user, I want to be able to appeal an unblock of the account, so that I can request a reevaluation of the decision and maybe get it active again                                                                        |
| US314      | Toggle On/Off notifications per auction   | low **REVIEW** | As an authenticated user, I want to be able to toggle notifications on or off for each auction, so that I can choose which events I want to be alerted about and manage my notification preferences effectively **REVIEW**                 |
| US315      | Toggle On/Off all notifications           | low **REVIEW** | As an authenticated user, I want to be able to toggle all notifications on or off, so that I can control the overall frequency of alerts I receive from the platform, ensuring I am only notified about what matters most to me **REVIEW** |
| US316      | View personal notifications               | low **REVIEW** | As an authenticated user, I want to view my personal notifications in one consolidated section, so that I can easily keep track of important updates and messages related to my account and activities on the platform **REVIEW**          |
| US317      | Add credit                                | high           | As an authenticated user, I want to be able to add credit to my account, so that I'm allowed to make bids in auctions **IMPROVE**                                                                                                          |
| US318      | Rate seller                               | medium         | As an authenticated user, I want to be able to rate the sellers I have interacted with, so that I can share my experience and help other users make informed decisions                                                                     |
| US319      | Report auction                            | optional       | As an authenticated user, I want to be able to report auctions that seem suspicious, so that I can help maintain the integrity of the platform by alerting the admins to potentially harmful content                                       |
| US320      | Report seller                             | optional       | As an authenticated user, I want to be able to I want to report sellers who engage in suspicious behavior, so that I can contribute to the safety of the platform and assist in identifying problematic user **IMPROVE REVIEW**            |
| US321      | Add credit via PayPal                     | optional       | As an authenticated user, I want to be able to add credit to my account using PayPal so that I can quickly and securely fund my account for bidding without entering card details **REVIEW**                                               |
| US322      | Subscribe                                 | optional       | As an authenticated user, I want to be able to become a subscribed user **REVIEW**                                                                                                                                                         |
| US323      | Auction Chat                              | optional       | As an authenticated user, I want to be able to chat with the seller and other participants during an auction, allowing me to ask questions or discuss the product before placing bids **REVIEW**                                           |
| US324      | Auction winner - Seller Chat              | optional       | As an authenticated user, I want to be able to chat with the seller after winning an auction so that I can arrange delivery details and exchange other details **REVIEW**                                                                  |
| US325      | View my chats                             | optional       | As an authenticated user, I want to be able to view all my private chats in one section so that I can manage conversations with sellers, buyers, or auction participants in a streamlined manner **REVIEW IMPROVE**                        |
| US326      | See where seller/item is located          | optional       | As an authenticated user, I want to be able to see the seller/item’s location in a map so that I can assess the distance and plan logistics before participating in an auction **REVIEW**                                                  |
| US327      | Receive Shipping Notification **IMPROVE** | optional       | As an authenticated user, I want to receive a notification when the item I purchased has been shipped, so that I can track its progress and know when to expect its arrival **REVIEW IMPROVE**                                             |
| US328      | Recover password                          | medium         | As an Unauthenticated User, I want to be able to retrieve my forgotten password, so that I can regain access to my account in the system                                                                                                   |

#### 2.4. Seller

- [x] Edit auction
- [x] Cancel auctions
- [x] Manage auctions status
- [x] See followers count/list

- [x] Advertise auction (**optional**)
- [x] Auction Chat (**optional DO I NEED THIS USER STORY HERE ??? --> THERE'S ONE ALREADY IN THE AUTH USER**)
- [x] Auction winner - Seller Chat (**optional DO I NEED THIS USER STORY HERE ??? --> THERE'S ONE ALREADY IN THE AUTH USER**)
- [x] Print Shipping Forms for sold items (**optional**)

- [ ] See my currently advertised auctions (**optional ???????? NOT SURE ABOUT THIS ONE BECAUSE IN AUTH USER THERE'S THE STATS PAGE ?????????**)

| Identifier | Name                                | Priority | Description                                                                                                                                                                                                                           |
| ---------- | ----------------------------------- | -------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US401      | Edit auction                        | high     | As a seller, I want to edit an auction, so that I can update any information that may have changed since it was created                                                                                                               |
| US402      | Cancel auction                      | high     | As a seller, I want to cancel an auction, so that I can stop it from being sold if circumstances change or I no longer wish to sell the item                                                                                          |
| US403      | Manage auction status               | high     | As a seller, I want to manage the status of my auction, so that I can mark it as active, paused, or completed based on its current state **IMPROVE ???? DIDN'T UNDERSTAND THIS ONE**                                                  |
| US404      | See auction followers               | high     | As a seller, I want to be able to see my auction's follower list, so that I can better understand the attraction it is getting                                                                                                        |
| US405      | Advertise Auction                   | optional | As a seller, I want to be able to advertise my auction so that it is highlighted on the platform, increasing visibility and attracting more potential buyers **REVIEW**                                                               |
| US406      | Auction Chat                        | optional | As a seller, I want to be able to chat with potential bidders during the auction so that I can answer questions, provide additional details, and build trust before they place bids **REVIEW REMOVE??? AUTH USER HAVE A SIMILAR ONE** |
| US407      | Auction winner - Seller Chat        | optional | As a seller, I want to be able to chat with the auction winner so that I can arrange delivery details and exchange other details **REVIEW REMOVE??? AUTH USER HAVE A SIMILAR ONE**                                                    |
| US408      | Print Shipping Forms for sold items | optional | As a seller, I want to be able to print shipping forms for the items I’ve sold, so that I can efficiently manage the shipping process and provide accurate delivery details to buyers**REVIEW**                                       |

#### 2.5. Subscribed User (**_TODO_ SHOULD WE SEPARATE THIS IN SUBSCRIBED USER/SELLER ???????**)

- [x] See price estimates (**optional**)
- [x] Ask for price estimates (**optional**)
- [x] Ask for price estimates before creating an auction (**optional**)
- [x] Auto-bid (**optional**)
- [x] Cheaper auction advertisements (**optional MAKE THIS A USER STORY FOR A SEPARATE SUBSCRIBED SELLER ????**)

| Identifier | Name                                               | Priority | Description                                                                                                                                                                                                                                        |
| ---------- | -------------------------------------------------- | -------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US501      | See price estimates                                | optional | As a subscribed user, I want to be able to see price estimates on items I’m interested in, so that I can make more informed bids and avoid overpaying **REVIEW**                                                                                   |
| US502      | Ask for price estimates                            | optional | As a subscribed user, I want to be able to ask experts for price estimates on auctions before bidding, so that I can be confident about the item's market value **REVIEW**                                                                         |
| US502      | Ask for price estimates before creating an auction | optional | As a subscribed user, I want to be able to request price estimates for my items before listing them, so that I can set appropriate starting bids or reserve prices **REVIEW**                                                                      |
| US503      | Auto-Bid                                           | optional | As a subscribed user, I want to be able to set a maximum bid and have the system automatically place bids for me, so I can stay competitive in auctions without having to monitor them constantly **REVIEW**                                       |
| US504      | Cheaper Advertisements                             | optional | As a subscribed user, I want to be able to benefit from cheaper advertisement options for my auctions, so that I can promote my items at a lower cost than regular sellers **REVIEW MAKE THIS A USER STORY FOR A SEPARATE SUBSCRIBED SELLER ????** |

#### 2.6. Administrator

- [x] Manage auctions
- [x] Cancel auction
- [x] Administrator Accounts
- [x] Administer User Accounts (search, view, edit, create)
- [x] Block and Unblock User Accounts
- [x] Delete User Account
- [x] Manage Auction Reports (**optional**)
- [x] Manage Categories (**optional**)
- [x] Admin Changes History (**optional**)

- [x] Evaluators Accounts (**optional**)
- [x] Auction Chat (**optional**)
- [x] Be able to privately talk with any user (Open a Chat) (**optional**)

| Identifier | Name                     | Priority        | Description                                                                                                                                                                                  |
| ---------- | ------------------------ | --------------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US601      | Manage Auctions          | high **REVIEW** | As an administrator, I want to manage auctions, so that I can oversee and maintain the integrity of the auction process on the platform **REVIEW**                                           |
| US602      | Cancel Auction           | high **REVIEW** | As an administrator, I want to be able to cancel any auction, so that I can intervene in cases of suspicious activity or violations of platform rules **REVIEW**                             |
| US603      | Administrator Accounts   | high **REVIEW** | As an administrator, I want to manage administrator accounts, so that I can create, edit, or deactivate admin accounts as needed for effective platform management **REVIEW**                |
| US604      | Administer User Accounts | high **REVIEW** | As an administrator, I want to search, view, edit, and create user accounts, so that I can effectively manage user information and access on the platform **REVIEW**                         |
| US605      | Delete User account      | high            | As an administrator, I want to delete user accounts permanently, so that I can remove all associated data and prevent further access to the platform                                         |
| US606      | Unblock user account     | low             | As an administrator, I want to unblock user accounts, so that I can restore their access to the platform and its features when appropriate                                                   |
| US607      | Delete User account      | high            | As an administrator, I want to delete user accounts permanently, so that I can remove all associated data and prevent further access to the platform                                         |
| US608      | Manage Auction Reports   | optional        | As an administrator, I want to manage auction reports, so that I can review and address any issues reported by users regarding auctions **REVIEW**                                           |
| US609      | Manage Categories        | optional        | As an administrator, I want to manage categories, so that I can organize auctions effectively and improve user navigation within the platform **REVIEW**                                     |
| US610      | Admin Changes History    | optional        | As an administrator, I want to access the history of changes made by admins, so that I can monitor actions taken on the platform for accountability and transparency **REVIEW**              |
| US611      | Evaluator Accounts       | optional        | As an administrator, I want to manage evaluator accounts, so that I can create, edit, or deactivate evaluator accounts as needed for effective platform management **REVIEW**                |
| US612      | Auction Chat             | optional        | As an administrator, I want to be able to monitor and manage auction chats, so that I can ensure respectful communication and address disputes or inappropriate behavior **REVIEW**          |
| US613      | Open a Chat              | optional        | As an administrator, I want to be able o open a private chat with any user, so that I can directly communicate with them regarding issues, disputes, or to clarify platform rules **REVIEW** |

#### 2.7. Expert Evaluator (**optional SET THIS USER TO OPTIONAL or SET EACH INDIVIDUAL USER STORY TO OPTIONAL ???????**)

- [x] See Requested Price Estimates (**optional**)
- [x] Make/change estimates (**optional**)
- [x] Manage auctions (**optional**)
- [x] Auction Chat (**optional**)

| Identifier | Name                          | Priority | Description                                                                                                                                                                                                          |
| ---------- | ----------------------------- | -------- | -------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| US701      | See Requested Price Estimates | optional | As an expert evaluator, I want to be able to view auctions where users have requested price estimates, and see how many requests are pending, so that I can prioritize my evaluations **REVIEW**                     |
| US702      | Make/change estimates         | optional | As an expert evaluator, I want to be able to provide or modify price estimates for auction items, so that users can get professional valuations during an auction or before deciding to create an auction **REVIEW** |
| US703      | Manage auctions               | optional | As an expert evaluator, I want to be able to manage auctions, so that I can oversee and maintain the integrity of the auction process on the platform **REVIEW**                                                     |
| US704      | Auction Chat                  | optional | As an expert evaluator, I want to be able to participate in auction-related chats, so that I can provide insights, clarify evaluations, or answer questions from users and sellers **REVIEW**                        |

### 3. Supplementary Requirements

> Section including business rules, technical requirements, and restrictions.  
> For each subsection, a table containing identifiers, names, and descriptions for each requirement.

This section contains business rules, technical requirements and other non-functional requirements on the project.

#### 3.1. Business rules ( **_TODO IMPROVE_** )

| Identifier | Name           | Description                                                                                                     |
| ---------- | -------------- | --------------------------------------------------------------------------------------------------------------- |
| BR01       | Admin Account  | Administrator accounts are independent of the user accounts, i.e. they cannot create or participate in auctions |
| BR02       | Cancel Auction | An auction can only be canceled if there are no bids.                                                           |
| BR03       | Bid            | A user cannot bid if his bid is the current highest.                                                            |
| BR04       | Last Call Bids | When a bid is made in the last 15 minutes of the auction, the auction deadline is extended by 30 minutes.       |

**_TODO_ "optional"**
**_TODO_ Think if there are any missing bussiness requirements**

- [x] Seller only receives auction money after shipping item
- [x] Buyer cannot remove money from account after winning an auction (only the amount needed to buy item is "frozen")
- [x] Buyer cannot bid if he does not have enough credits
- [x] Buyer has X amout of time (e.g days, months) to ship item after auction ends ???? (after which buyer is refunded)

| Identifier | Name                          | Description                                                                                                                                                                              |
| ---------- | ----------------------------- | ---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| BR05       | Auction Funds Release         | A seller will only receive auction funds after the item has been shipped to the buyer, ensuring delivery accountability **REVIEW**                                                       |
| BR06       | Frozen Auction Funds          | Upon winning an auction, the buyer's funds are "frozen" for the amount necessary to purchase the item until the transaction is completed, preventing unauthorized withdrawals **REVIEW** |
| BR07       | Sufficient Credit Requirement | A buyer must have sufficient credit in their account to place a bid; insufficient funds will result in an inability to bid **REVIEW**                                                    |
| BR08       | Shipping Timeframe            | After an auction concludes, the seller has a specified timeframe (e.g., days or weeks) to ship the item; failure to do so may result in the buyer receiving a refund **REVIEW**          |

#### 3.2. Technical requirements ( **_TODO IMPROVE_** )

| Identifier | Name          | Description                                                                                                                                 |
| ---------- | ------------- | ------------------------------------------------------------------------------------------------------------------------------------------- |
| TR01       | Performance   | The system should have response times shorter than 2s to ensure the user's attention                                                        |
| TR02       | Robustness    | The system must be prepared to handle and continue operating when runtime errors occur                                                      |
| TR03       | Scalability   | The system must be prepared to deal with the growth in the number of users and their actions                                                |
| TR04       | Accessibility | The system must ensure that everyone can access the pages, regardless of whether they have any handicap or not, or the Web browser they use |

**_TODO_ "optional"**
**_TODO_ Think if there are any missing technical requirements**

- [x] Security
- [x] Database Management
- [x] Integration
- [x] Real-time bids - should it be a new requirement??? or is it part of Performance (TR01) requirement ????
- [x] Real-time chats - should it be a new requirement??? or is it part of Performance (TR01) requirement ????

| Identifier | Name                | Description                                                                                                                                                                    |
| ---------- | ------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| TR05       | Security            | The system must implement strong security measures, including data encryption, secure authentication, and protection against common vulnerabilities (e.g., SQL injection, XSS) |
| TR06       | Database Management | The system must ensure efficient data storage and retrieval, supporting high volumes of transactions and user data without performance degradation                             |
| TR07       | Integration         | The system must support integration with third-party services, such as payment processors and notification services, to enhance functionality and user experience              |
| TR09       | Real-time Bidding   | The system must support real-time bidding, allowing users to see current bid updates and notifications immediately after a bid is placed                                       |
| TR10       | Real-time Chat      | The system must provide real-time chat functionality between users during the auction process and in the private chats                                                         |

#### 3.3. Restrictions (**_TODO_**)

**_TODO_ Think missing restrictions**

| Identifier | Name                                                                                    | Description                                                                                                                                                   |
| ---------- | --------------------------------------------------------------------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| R01        | Age Restriction                                                                         | Users must be at least 18 years old to create an account or participate in auctions to comply with legal requirements for online transactions                 |
| R03        | Credit Limit                                                                            | Users may only bid if they have a minimum credit balance in their account, preventing over-bidding or financial strain                                        |
| R04        | Auction Duration                                                                        | Auctions can only be active for a maximum duration (e.g., 30 days) to ensure timely transactions and reduce the backlog of inactive auctions                  |
| R05        | Bid Increment                                                                           | Bids must increase by a predefined minimum increment to ensure fair bidding practices and prevent users from making negligible bids                           |
| R06        | User Account Verification **REVIEW - IS IT IMPLEMENTABLE? MAYBE EXTERNAL EMAIL API ??** | Users must verify their email address and provide valid identification before participating in auctions to enhance security and prevent fraudulent activities |
| R07        | One Auction at a Time **REVIEW - SHOULD WE KEEP THIS ONE ????????????**                 | Users can only have one active auction at a time to avoid confusion and encourage thoughtful listings                                                         |
| R08        | No Retracting Bids                                                                      | Once a bid is placed, it cannot be retracted or canceled, ensuring commitment and seriousness in the bidding process                                          |
| R09        | Restricted Items                                                                        | Certain categories of items (e.g., illegal goods, hazardous materials) are not allowed for auction to comply with legal and safety regulations                |
| R10        | User Reporting Restrictions                                                             | Users may not report auctions or sellers frivolously. Repeated abuse of the reporting feature may result in account suspension                                |

## A3: Information Architecture

> Brief presentation of the artifact goals.

This artifact presents a brief overview of the information architecture of the Okshon system to be developed. It has the following goals:

- Help to identify and describe user requirements, and raise new ones.
- Preview and empirically test the user interface of the product to be developed.
- Enable quick and multiple iterations on the design of the user interface.

This artifact includes two elements:

- A sitemap, defining how the information is organized in pages.
- A set of wireframes, defining the functionality and content for each page. Wireframes are designed for at least two of the most important pages.

### 1. Sitemap

> Sitemap presenting the overall structure of the web application.  
> Each page must be identified in the sitemap.  
> Multiple instances of the same page (e.g. student profile in SIGARRA) are presented as page stacks.

The Okshon system is organized into four main areas: **_TODO_ IMPROVE**

1. **Static Pages**: These pages provide general information about the system, accessible to all users.
2. **Auction Pages**: These pages are where users manage their profiles, dashboards, and account settings.
3. **User Pages**: Individual user management and interaction (View Profile, Edit Profile, User Dashboard).
4. **Seller Pages**: These are specific to users with seller privileges, allowing them to manage their auctions.
5. **Administration Pages**: These pages are used by administrators to manage auctions, users, and categories.
6. **Expert Evaluator Pages**: These **optional** pages allow expert evaluators to manage price estimates and auction requests.
7. **Authentication Pages**: These are the basic pages for user sign-up, sign-in, and password recovery.

**_TODO_ REVIEW SITEMAP - THERE'S A MISSING LINE BETWEEN HOME PAGE AND SELLER DASHBOARD**

![Sitemap](./rsc/sitemap.png)

<p align="center">Figure 2: Okshon Sitemap.</p>

### 2. Wireframes

> Wireframes for, at least, two main pages of the web application.
> Do not include trivial use cases (e.g. about page, contacts).

For the Okshon system, the wireframes for the homepage (UI01) and the auction page (UI21) are presented below.

#### UI01: Home Page

![Homepage](./rsc/homepage.png)

<p align="center">Figure 3: Okshon Homepage.</p>

#### UI21: Auction Page

![Auction page](./rsc/auction.png)

<p align="center">Figure 4: Okshon Auction page.</p>

## Revision history

Changes made to the first submission:

1. Item 1
1. ...

---

GROUPYYgg, DD/MM/20YY

- Group member 1 name, email (Editor)
- Group member 2 name, email
- ...
