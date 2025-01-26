# PA: Product and Presentation


## A9: Product

Okshon is a groundbreaking platform that revolutionizes online auctions by combining simplicity, security, and innovation. Designed with a user-friendly interface, Okshon empowers users to effortlessly buy, sell, and manage auctions while offering tools to advertise their listings and reach a wider audience. For those who take bidding seriously, Okshon offers a subscription plan that unlocks exclusive features such as expert evaluations for professional insights, auto-bidding to stay competitive, and real-time chat for interactive auction experiences. This ensures that both casual bidders and dedicated auction enthusiasts can enjoy a tailored and seamless experience.

### 1. Installation


Run the following commands to **pull** and then **run** the **image**:

```bash
$ docker pull lbaw2425
$ docker run -p 8001:80 gitlab.up.pt:5050/lbaw/lbaw2425/lbaw24022
```
[SourceCodeLink](https://gitlab.up.pt/lbaw/lbaw2425/lbaw24022)


### 2. Usage

#### 2.1. Administration Credentials

| Email | Password |
|----------|----------|
| admin1@example.com | 1234 |

#### 2.2. User Credentials

| Type | Email | Password |
|------|----------|----------|
| Basic Account | white@example.com | 1234 |
| Blocked Account | dehero@example.com | 1234 |
| Expert Account | expert2@example.com | 1234 |


### Paypal

**email**: generalpaypal@personal.example.com

**password**: 12345678

### Cards

**Number:** 5232104431967230

**Expiry:** 12/2031

**CVC:** any 3 digits



### 3. Application Help

On our homepage, we feature placeholders to guide users in searching for auctions and users. These placeholders help users quickly identify where to enter their search terms, making it easier to navigate the platform and find relevant auctions or users efficiently.

![auction search](rsc/auction_search.png)

On our header, we display key information to keep users informed at a glance. This includes the available balance of money they have in their account, as well as a notification count that tells them how many new notifications are waiting, ensuring they are always up to date with important updates and alerts.

![auction header](rsc/auction_header.png)

On our "Create Auction" page, we provide helpful placeholders and suggestions to guide users on what to input. These prompts ensure that users know exactly what information is required for creating their auction, making the process smooth and intuitive while helping them fill out all the necessary details.

![auction create](rsc/auction_create.png)

On a user's profile page, within the statistics section, we’ve added interactive elements to enhance the user experience. By hovering over a box, the user can view additional information about what that particular statistic represents, providing a more detailed understanding without cluttering the page.

![alt text](rsc/statistic.png)

![alt text](rsc/hover_statistic.png)

On the wallet page, we’ve included helpful placeholders for both withdrawing and depositing money. These placeholders guide the user on what information is required, making it clear what fields need to be filled out and ensuring a smooth and straightforward process for managing their funds.

![alt text](rsc/deposit.png)

![alt text](rsc/withdraw.png)

On our auction page, we have a placeholder indicating the amount of money the user can input for their bid. Additionally, the page displays the status of auto-bidding and informs the user that they must subscribe in order to request an evaluation or access the auction chat, ensuring that all features are clearly communicated and easy to navigate.

![alt text](rsc/bid-description.png)
![alt text](rsc/chat-box.png)

For most of the actions made by the user on the platform, a pop-up will appear to notify them of the success or failure of that action. This ensures that users are immediately informed about the outcome, providing a clear and responsive experience throughout their interactions.

![alt text](rsc/error_popup.png)
![alt text](rsc/success_popup.png)

### 4. Input Validation

For most of actions the user takes on the client side, a pop-up will notify them whether the action was successful or not. This immediate feedback ensures the user knows the outcome of their actions right away. On the server side, we have implemented checks for every input made by the user. These server-side validations ensure that all submitted data is accurate, complete, and secure before being processed, providing an additional layer of protection against invalid or malicious inputs.

For example, when placing a bid, if the user does not have sufficient funds in their wallet, a warning will appear, notifying them that they need to add more funds before proceeding with the bid. This client-side feedback ensures the user is immediately aware of the issue. Additionally, on the server side, a check is performed to verify the user's balance before processing the bid, ensuring that no invalid or incomplete bids are submitted.

![insufficent_funds](rsc/insufficent_funds.png)

![checkFunds](rsc/checkFunds.png)

Additionally, when a user is the owner of the auction, we check on both the client and server sides to ensure that they cannot place a bid on their own auction. If they attempt to do so, a warning will appear, informing them that they cannot bid on their own auction. This validation prevents any conflicts of interest and ensures fair participation for all users.

![alt text](rsc/bid-own-auction.png)

![check-own-auction](rsc/check-own-auction.png)

We also have policies in place to manage user behavior based on their current status, such as whether they are blocked or not. For users with restricted access, we display a different interface with limitations with a message informing them of their status. Having this type of status, will limit their inputs and actions inside the website.

![blocked](rsc/blocked.png)


### 5. Check Accessibility and Usability

Accessibility: [Accessibility test](<rsc/Checklist de Acessibilidade - SAPO UX.pdf>)

Usability: [Usability test](<rsc/Checklist de Usabilidade - SAPO UX.pdf>)

### 6. HTML & CSS Validation

HTML: [auction_page](rsc/auction_page.pdf) [buyer_dashboard_page](rsc/buyer_dashboard_page.pdf) [create_auction_page](rsc/create_auction_page.pdf) [edit_profile_page](rsc/edit_profile_page.pdf) [home_page](rsc/home_page.pdf) [login_page](rsc/login_page.pdf) [profile_page](rsc/profile_page.pdf) [register_page](rsc/register_page.pdf) [seller_dashboard_page](rsc/seller_dashboard_page.pdf) [subscription_page](rsc/subscription_page.pdf) [wallet_page](rsc/wallet_page.pdf)

CSS: [css validated](rsc/css_validated.pdf)

### 7. Revisions to the Project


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
13. Fixed trigger bugs
14. Altered categories and attributes logic, altering the associated triggers
15. Create **id** column for tables **follow_user**, **follow_auction** and **rate_user**
16. Added column **role** in **general_user** and associated *enum*
17. Created triggers for follow and unfollow notifications adding those types into **notification_type_enum**
18. Added **follower_id** column to table **notification**
19. In tables **auction** and **user_transaction** changed column **seller** to **seller_id** because of laravel conflict
20. Slightly altered database population to reflect the above mentioned changes


### 8. Implementation Details

#### 8.1. Libraries Used

This section includes all the libraries and frameworks utilized in the product, with a description of their use and links to specific examples where they are implemented.

1. FontAwesome

- Description: Provides a comprehensive library of vector icons for enhancing user interface design.
- Usage: Icons were used for navigation, action buttons, and improving accessibility throughout the platform.
- Example: Auction page follow and report button.
- Reference: [FontAwesome Official Website](https://fontawesome.com/)

2. npm (Node Package Manager)

- Description: Manages JavaScript dependencies and assists in building front-end assets.
- Usage: Used to install and manage dependencies like Tailwind CSS, Swiper.js, and Chart.js.
- Example: Configuration of tailwind.config.js and building assets with npm run dev.
- Reference: [npm Official Website](https://www.npmjs.com/)

3. Pusher (with Laravel Echo)

- Description: Enables real-time WebSocket communication for broadcasting events.
- Usage: Implements the real-time chat system in auctions. Laravel Echo was used as the broadcaster to simplify event handling.
- Example: Real-time bid updates and real time auction chat.
- Reference: [Pusher Official Website](https://pusher.com/)

4. Tailwind CSS

- Description: A utility-first CSS framework that allows for rapid styling with predefined classes.
- Usage: Styled all pages, including responsive layouts and consistent design components.
- Example: Styling the many pages with Tailwind utility classes.
- Reference: [Tailwind CSS Official Documentation](https://tailwindcss.com/)

5. PayPal

- Description: Secure online payment platform used for processing transactions.
- Usage: Enabled users to make payments for their auction winnings.
- Example: Integration in the money deposit process.
- Reference: [PayPal Developer Documentation](https://developer.paypal.com/home/)

6. Chart.js

- Description: JavaScript library for creating interactive charts.
- Usage: Visualizes auction analytics, such as bid trends and user activity.
- Example: Dashboard analytics in the user page showing the current statistics.
- Reference: [Chart.js Official Website](https://www.chartjs.org/)

7. Laravel Socialite

- Description: Simplifies OAuth authentication for third-party providers.
- Usage: Enabled login and registration using platforms like Google.
- Example: Social login and register using Google Auth.
- Reference: [Laravel Socialite Documentation](https://laravel.com/docs/socialite)

8. Swiper.js

- Description: A JavaScript library for creating touch-enabled sliders.
- Usage: Showcased featured auctions and image carousels.
- Example: Featured auction carousel in the auction page.
- Reference: [Swiper.js Official Website](https://swiperjs.com/)



#### 8.2 User Stories


| US Identifier | Name | Module | Priority | Team Members | State |
|---------------|------|--------|----------|--------------|-------|
| US101 | See home page | Module Guest | high | **Bruno** | 100% |
| US102 | Search auctions | Module Guest |high | **Bruno** | 100% |
| US103 | See users profiles | Module Authenticated User | high | **Xavier** | 100% |
| US201 | Sign-up | Module Authentication |high | **Pedro** | 100% |
| US202 | Sign-in | Module Authentication |high | **Pedro** | 100% |
| US301 | Sign-out | Module Authentication |high | **Pedro** | 100% |
| US302 | Create auction | Module Auctions |high | **Eduardo** | 100% |
| US303 | Place bid | Module Bids |high | **Pedro** | 100% |
| US304 | See my profile | Module Individual Profile |high | **Xavier** | 100% |
| US305 | View my auctions | Module Individual Profile |high | **Xavier** | 100% |
| US306 | Auction bid history | Module Bids |high | **Pedro** | 100% |
| US307 | Edit user profile | Module Individual Profile |high | **Xavier** | 100% |
| US401 | Define minimum bid amount | Module Auctions |high | **Eduardo** | 100% |
| US402 | Edit auction | Module Auctions |high | **Eduardo** | 100% |
| US403 | Cancel auction | Module Auctions |high | **Pedro** | 100% |
| US404 | View own active auctions | Module Individual Profile |high | **Pedro** | 100% |
| US601 | Search User Accounts | Module Administrator |high | **Bruno** | 100% |
| US602 | View User Accounts | Module Administrator |high | **Xavier** | 100% |
| US603 | Edit User Accounts | Module Administrator |high | **Xavier** | 100% |
| US604 | Create User Accounts | Module Administrator |high | **Xavier** | 100% |
| US309 | Follow auction | Module Following |medium | **Pedro** | 100% |
| US311 | Follow user | Module Following |medium | **Xavier** | 100% |
| US313 | User profile image | Module Individual Profile |medium | **Xavier** | 100% |
| US317 | Change password | Module Individual Profile |medium | **Xavier** | 100% |
| US605 | Create Administrator Accounts | Module Administrator |medium | **Xavier** | 100% |
| US606 | Edit Administrator Accounts | Module Administrator |medium | **Xavier** | 100% |
| US104      | Search Users       | Module Authenticated User |medium   | **Bruno**       | 100%     |
| US105 | Filter auctions    | Module Authenticated User |medium   | **Bruno**     | 100%                                                   |
| US106 | About US           | Module Static Pages |medium   | **Bruno**       | 100%                                                    |
| US107 | Main Feature       | Module Authenticated User |medium   | **Pedro**      | 100%                                          |
| US108 | Contacts           | Module Static Pages |medium   | **Bruno**       | 100%  |
| US203 | Recover password   | Module Individual Profile |medium   | **Bruno**     | 100%         |
| US308      | Add credit              | Module Transactions                          | medium   | **Eduardo**       | 100%                                                                                                  |
| US310      | View followed auctions             | Module Individual Profile               | medium   | **Bruno**       | 100%                                                              |
| US312      | Subscribe                             | Module Subscribed            | medium   | **Eduardo**       | 100%                                                                            |
| US314      | Delete acount                        | Module Authenticated User             | medium   | **Xavier**       | 100%                                                                                    |
| US315      | Receive notifications of important auction events | Module Individual Profile | medium   | **Pedro**      | 100%                                                                         |
| US316      | Withdraw credit                 | Module Transactions                  | medium   | **Eduardo**       | 100%                                                                                                          |
| US318      | View personal notifications          | Module Individual Profile             | medium   | **Pedro**     | 100%          |
| US319      | Rate seller                       | Module Rating                | medium   | **Xavier**      | 100%                                                          |
| US321      | View auction Chat                   | Module Messages              | medium   | **Pedro**       | 100%       |
| US323      | Add delivery location to won auctions   | Module Auctions          | medium   | **Bruno**      | 100%                                                                                           |
| US324      | Receive Shipping Notification          | Module Authenticated User           | medium   | **Pedro**       | 100%                                                               |
| US325      | User bid history                     | Module Individual Profile             | medium   | **Eduardo**     | 100%                                                                |
| US326      | User statistics                      | Module Individual Profile             | medium   | **Eduardo**       | 100%                                             |
| US405      | Manage auction status       | Module Auctions        | medium   | **Bruno**      | 100%                                                                           |
| US406      | Filter active auctions        | Module Auctions      | medium   | **Bruno**       | 100%                   |
| US407      | Confirm product shipping      | Module Auctions      | medium   | **Bruno**     | 100%                                        |
| US408      | Advertise Auction             | Module Auctions      | medium   | **Eduardo**       | 100%                               |
| US409      | See auction followers        | Module Individual Profile       | medium   | **Eduardo**      | 100%                                                       |
| US501      | Auto-Bid                     | Module Bids       | medium   | **Pedro**       | 100% |
| US502      | Communicate in auction chat   | Module Messages      | medium   | **Pedro**     | 100%                                                                      |
| US503      | Special Advertisement prices | Module Subscribed       | medium   | **Eduardo**       | 100%                              |
| US607 | Deactivate Administrator Accounts | Module Administrator | medium | **Xavier** | 100% |
| US608      | Manage Auctions           | Module Administrator    | medium   | **Eduardo**     | 100%                                           |
| US609      | Cancel Auction           | Module Administrator     | medium   | **Pedro**      | 100%                                        |
| US610      | Delete User account     | Module Administrator      | medium   | **Xavier**    | 100%                              |
| US611      | Block User account        | Module Administrator    | medium   | **Xavier**     | 100%                                                       |
| US612      | Unblock user account      | Module Administrator    | medium   | **Xavier**     | 100%                                           |
| US613      | See Reported Users        | Module Administrator    | medium   | **Xavier**      | 100%                             |
| US616 | Create Evaluator Accounts | Module Administrator | low | **Xavier** | 100% |
| US617 | Edit Evaluator Accounts | Module Administrator | low | **Xavier** | 100% |
| US204      | API google Sign-up | Module Authentication | low   | **Bruno**       | 100%                   |
| US205      | API google Sign-in | Module Authentication | low   | **Bruno**      | 100% |
| US320      | Report user           | Module Report                            | low   | **Xavier**       | 100%                                        |
| US322      | Toggle On/Off all notifications     | Module Individual Profile              | low   | **Xavier**     | 100% |
| US327      | Report auction                 | Module Report                   | low      | **Eduardo**       | 100%                            |
| US328      | Appeal for unblock              | Module Authenticated User                  | low      | **Xavier**       | 100%                                                             |
| US504      | See price estimates            | Module Evaluation     | low      | **Xavier**       | 100%                                                  |
| US505      | Ask for price estimates (as seller) | Module Evaluation | low      | **Xavier**     | 100%                                     |
| US506      | Ask for price estimates (as buyer) | Module Evaluation  | low      | **Xavier**      | 100%                                        |
| US507      | See advanced statistic      | Module Subscribed        | low      | **Eduardo**      | 100%                                |
| US614      | Manage Categories       | Module Administrator      | low      | **Bruno**      | 100% |
| US615      | Manage Auction Reports   | Module Administrator     | low      | **Xavier**    | 100%|
| US616 | Create Evaluator Accounts | Module Administrator | low | **Xavier** | 100% |
| US617 | Edit Evaluator Accounts | Module Administrator | low | **Xavier** | 100% |
| US618 | Deactivate Evaluator Accounts | Module Administrator | low | **Xavier** | 100% |
| US619      | Auction Chat              | Module Administrator    | low      | **Pedro**     | 100% |
| US620      | Admin Changes History      | Module Administrator   | low      | **Xavier**    | 100%              |
| US701      | See Requested Price Estimates | Module Evaluation  | low      | **Xavier**      | 100%           |
| US702      | Make estimates           | Module Evaluation     | low      | **Xavier**       | 100% |
| US703      | Auction Chat              | Module Messages    | low      | **Pedro**      | 100%              |
| US330      | Use paypal to make money transfers   | Module Transactions             | low      | **Eduardo**      | 100% |

---

## A10: Presentation

### 1. Product presentation

Okshon is an innovative online platform designed to revolutionize how you buy and sell items through a feature-rich and seamless experience. With live **auction chat** and **real-time bidding updates**, users stay connected and informed throughout the auction process. The platform supports **auto-bidding**, ensuring that users can stay competitive even when they’re offline, while shipping forms simplify logistics for sellers. Integrated with the **Google Auth API**, Okshon ensures quick and secure account access, while **PayPal API** support facilitates hassle-free deposits and payments.

Okshon also offers a subscription plan that unlocks premium features like auto-bidding, live chat, expert product evaluations, and advanced statistics on your profile page. 
To increase your odds of selling your products, you can advertise your own auctions, increasing visibility to attract more buyers. Notifications keep users informed with updates on surpassed bids, auction endings, and more. Whether you're buying, selling, or simply exploring, Okshon offers a reliable and engaging auction experience tailored for modern users.


### 2. Video presentation

[Lbaw presentation video](rsc/lbaw24022.mp4)

![Screenshot Pa video](rsc/videoPA.png)

---

## Revision history

Changes made to the first submission:

1. Item 1
2. ..

---

GROUP2422, 20/12/2024

* Pedro Miguel Silva Roleira Marinho | up202206854@edu.fe.up.pt ( Editor )
* Bruno Miguel Gonçalves Ferreira | up202207863@edu.fe.up.pt
* Eduardo Castro Portugal Ferreira | up202206628@edu.fe.up.pt
* Xavier Santos Portugal Martins | up202206632@edu.fe.up.pt 
