# EAP: Architecture Specification and Prototype

Okshon revolutionizes online auctions by offering an engaging, user-friendly platform for competitive bidding. With intuitive design and secure access, it empowers users to buy, sell, and manage auctions with ease. Special features like expert evaluations and auto-bidding provide an enhanced experience, giving users more control and insights while maintaining simplicity for all. Okshon is designed to elevate the auction process for everyone—from casual bidders to power users.

## A7: Web Resources Specification

This document provides a comprehensive overview of the architecture for the web application under development. It includes a catalog of resources, the properties of each resource, and the structure of JSON responses. The specification follows the OpenAPI standard and is written in YAML format.

Additionally, this artifact details the functionality of Okshon, covering the CRUD (Create, Read, Update, Delete) operations for each resource implemented in the vertical prototype.

### 1. Overview

| Name | Description |
|------|-------------|
| M01: Authentication | Web resources associated with user authentication and individual profile management. Includes the following system features: login/logout, registration, credential recovery. |
| M02: Individual Profile | Web resources for managing individual user profiles, such as viewing, editing personal information, preferences, and account settings. |
| M03: Auctions | Web resources associated with auctions. Includes the following system features: auction creation, viewing active auctions, auction details. |
| M04: Bids | Web resources for placing and tracking bids. Includes the following system features: bid history, placing a new bid, viewing bid status. |
| M05: Report | Web resources for generating and viewing reports. Includes the following system features: user activity reports, auction reports. |
| M06: Rating | Web resources for rating users. Includes the following system features: submitting ratings. |
| M07: Following | Web resources for managing followed auctions or users. Includes the following system features: following/unfollowing auctions and users. |
| M08: Subscribed | Web resources for managing user subscriptions. Includes the following system features: viewing subscription details, renewing subscriptions. |
| M09: Messages | Web resources for chat communication. Includes the following system features: sending/receiving messages, viewing message history from chats. |
| M10: Transactions | Web resources for managing transactions. Includes the following system features: payment history, transaction details. |
| M11: Administrator | Web resources for administrators. Includes the following system features: user management, site settings, system monitoring. |
| M12: Static Pages | Web resources for viewing static pages. Includes the following system features: about, terms of service, privacy policy. |
| M13: Evaluation | Web resources for expert users to evaluate products and the system. Includes the following system features: product evaluations, and performance analysis to help manage and improve the system. |
| M14: Guest  | Web resources for guests. Includes the following system features: view the homepage, browse public content, and explore available system features. |
| M15: Authenticated User  | Web resources for authenticated users. Includes the following system features: browse public/private content, explore all system features. |

### 2. Permissions

| Short | Name | Rest |
|-------|------|------|
| PUB | Public | Users without previleges |
| USR | User | Authenticated User |
| OWN | Owner | Users that own some kind of information |
| ADM | Administrator | System Administrators |
| EXP | Expert | User reponsible for evaluating auctions |
| SUB | Subscribed | Users with access to special features |

### 3. OpenAPI Specification

[A7 OpenAPI](rsc/a7_openapi.yaml)

```yaml

openapi: "3.0.3"

info:
  version: "1.0"
  title: "LBAW Okshon Web API"
  description: "Web Resources Specification (A7) for Okshon"

servers:
  - url: http://lbaw.fe.up.pt
    description: Production server

tags:
  - name: "M01: Authentication"
  - name: "M02: Individual Profile"
  - name: "M03: Auctions"
  - name: "M04: Bids"
  - name: "M05: Report"
  - name: "M06: Rating"
  - name: "M07: Following "
  - name: "M08: Subscribed"
  - name: "M09: Messages"
  - name: "M10: Transactions"
  - name: "M11: Administrator"
  - name: "M12: Static Pages"
  - name: "M13: Evaluation"

paths:
  /sign-in:
    get:
      operationId: R101
      summary: "R101: Sign-in Form"
      description: "Provide Sign-in form. Access: PUB"
      tags:
        - "M01: Authentication"
      responses:
        "200":
          description: "Ok. Show Sign-in UI"

    post:
      operationId: R102
      summary: "R102: Sign-in Action"
      description: "Processes the Sign-in form submission. Access: PUB"
      tags:
        - "M01: Authentication"
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              properties:
                email:
                  type: string
                  format: email
                username:
                  type: string
                password:
                  type: string
                  format: password
              required:
                - password
              oneOf:
                - required: [email]
                - required: [username]
      responses:
        "302":
          description: "Redirect after processing the sign-in credentials."
          headers:
            Location:
              schema:
                type: string
              examples:
                302Success:
                  description: "Successful authentication. Redirect to main page."
                  value: "/main"
                302Error:
                  description: "Failed authentication. Redirect to sign-in form."
                  value: "/sign-in"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

  /sign-out:
    post:
      operationId: R103
      summary: "R103: sign-out Action"
      description: "Logout the current authenticated user. Access: USR, ADM, EXP"
      tags:
        - "M01: Authentication"
      responses:
        "302":
          description: "Redirect after processing sign-out."
          headers:
            Location:
              schema:
                type: string
              examples:
                302Success:
                  description: "Successful sign-out. Redirect to sign-in form."
                  value: "/sign-in"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

  /sign-up:
    get:
      operationId: R104
      summary: "R104: Sign-up Form"
      description: "Provide new user registration form. Access: PUB"
      tags:
        - "M01: Authentication"
      responses:
        "200":
          description: "Ok. Show Sign-up UI"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

    post:
      operationId: R105
      summary: "R105: Sign-up Action"
      description: "Processes the new user registration form submission. Access: PUB"
      tags:
        - "M01: Authentication"
      requestBody:
        required: true
        content:
          application/x-www-form-urlencoded:
            schema:
              type: object
              properties:
                name:
                  type: string
                password:
                  type: string
                username:
                  type: string
                email:
                  type: string
              required:
                - email
                - password
                - username
      responses:
        "302":
          description: "Redirect after processing the new user information."
          headers:
            Location:
              schema:
                type: string
              examples:
                302Success:
                  description: "Successful authentication. Redirect to user sign-in form."
                  value: "/sign-in"
                302Failure:
                  description: "Failed authentication. Redirect to sign-up form."
                  value: "/sign-up"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

  /users/{id}:
    parameters:
      - $ref: "#/components/parameters/pathID"

    get:
      operationId: R201
      summary: "R201: View user profile"
      description: "Show the individual user profile. Access: USR"
      tags:
        - "M02: Individual Profile"
      responses:
        "200":
          description: "Ok. Show User Profile UI"
          $ref: "#/components/responses/UserResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

    patch:
      operationId: R202
      summary: "R202: Edit user profile"
      description: "Update user profile. Access: OWN / ADM"
      tags:
        - "M02: Individual Profile"

      requestBody:
        $ref: "#/components/requestBodies/UserRequest"

      responses:
        "200":
          description: "Ok, updated user profile Successfully. Redirect to user {id} profile."
          $ref: "#/components/responses/UserResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"  
      

  /users/{id}/profile-image:
    parameters:
      - $ref: "#/components/parameters/pathID"

    patch:
      operationId: R203
      summary: "R203: Edit user profile image"
      description: "Update user profile image. Access: OWN / ADM"
      tags:
        - "M02: Individual Profile"

      requestBody:
        required: true
        content:
          multipart/form-data:
            schema:
              type: object
              properties:
                profileImage:
                  type: string
                  format: binary
                  description: "The file to upload"
      responses:
        "200":
          description: "Ok, updated image successfully. Redirect to user {id} profile."
          content:
            application/json:
              schema:
                type: object
                properties:
                  profileImageURL:
                    type: string
                    format: uri
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

  /users/{id}/active-auctions:
    parameters:
      - $ref: "#/components/parameters/pathID"

    get:
      operationId: R204
      summary: "R204: Get user's currently active auctions"
      description: "Get the all the active auctions of the user. Access: USR"
      tags:
        - "M02: Individual Profile"

      responses:
        "200":
          description: "Ok, successfully displayed active-auctions."
          $ref: "#/components/responses/AuctionArrayResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"


  /auctions:
    get:
      operationId: R301
      summary: "R301: See auctions list"
      description: "Show auctions"
      tags:
        - "M03: Auctions"
      responses:
        "200":
          description: "OK, successfully displayed auctions."
          $ref: "#/components/responses/AuctionArrayResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

    post:
      operationId: R302
      summary: "R302: Create auction action"
      description: "Create's an auction with the given information. Access: USR"
      tags:
        - "M03: Auctions"

      requestBody:
        $ref: "#/components/requestBodies/AuctionRequest"

      responses:
        "200":
          description: "OK, created auction successfully. Redirected to newly created auction page."
          $ref: "#/components/responses/AuctionResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"


  /auctions/create:
    get:
      operationId: R303
      summary: "R303: Create auction form"
      description: "Provide auction form. Access: USR"
      tags:
        - "M03: Auctions"
      responses:
        "200":
          description: "Ok. Successfully displayed auction form."
          $ref: "#/components/responses/AuctionResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"


  /auctions/{id}:
    parameters:
      - $ref: "#/components/parameters/pathID"

    get:
      operationId: R304
      summary: "R304: View auction"
      description: "Show all the information about an auction. Access: PUB"
      tags:
        - "M03: Auctions"
      responses:
        "200":
          description: "Ok. Successfully displayed auction."
          $ref: "#/components/responses/AuctionResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

    put:
      operationId: R305
      summary: "R305: Edit auction"
      description: "Update auction information. Access: OWN"
      tags:
        - "M03: Auctions"

      requestBody:
        $ref: "#/components/requestBodies/AuctionRequest"

      responses:
        "200":
          description: "Ok, successfully updated auction. Redirect to newly updated auction page."
          $ref: "#/components/responses/AuctionResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"


  /auctions/{id}/cancel:
    parameters:
      - $ref: "#/components/parameters/pathID"

    put:
      operationId: R306
      summary: "R306: Cancel auction"
      description: "Update auction information. Access: OWN / ADM"
      tags:
        - "M03: Auctions"
        
      responses:
        "200":
          description: "Ok, display 'successfully canceled auction'. Redirect to auctions page."

  /auctions/{id}/edit:
    parameters:
      - $ref: "#/components/parameters/pathID"

    get:
      operationId: R307
      summary: "R307: Edit auction form"
      description: "Provide edit auction form. Access: OWN"
      tags:
        - "M03: Auctions"

      responses:
        "200":
          description: "Ok. Successfully displayed auction form."
          $ref: "#/components/responses/AuctionResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"  


  /auctions/{id}/bids:
    parameters:
      - $ref: "#/components/parameters/pathID"

    get:
      operationId: R308
      summary: "R308: Show auction's bids"
      description: "Show Bid History of an auction. Access: USR / ADM"
      tags:
        - "M03: Auctions"
        - "M04: Bids"    

      responses:
        "200":
          description: "Ok. Successfully displayed Bid History."
          $ref: "#/components/responses/BidArrayResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

    post:
      operationId: R309
      summary: "R309: Place a bid on an auction"
      description: "Place a bid on a specific auction. The bid is associated with the logged-in user"
      tags:
        - "M03: Auctions"
        - "M04: Bids"

      requestBody:
        $ref: "#/components/requestBodies/BidRequest"
            
      responses:
        "200":
          description: "Ok. Successfully placed a bid."
          $ref: "#/components/responses/BidResponse"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

  /api/auctions:
    get:
      operationId: R310
      summary: "R310: Search auctions API"
      description: "Searches for auctions and returns the results as JSON. Access: PUB."

      tags:
        - "M03: Auction"

      parameters:
        - in: query
          name: search
          description: String to use for full-text search
          schema:
            type: string
          required: false
        - in: query
          name: category
          description: Category of the auction
          schema:
            type: string
          required: false
        - in: query
          name: minimumPrice
          description: Lowest current bid value
          schema:
            type: number
            format: float
          required: false
        - in: query
          name: maximumPrice
          description: Highest current bid value
          schema:
            type: number
            format: float
          required: false
        - in: query
          name: timeToEnd
          description: Category of the auction
          schema:
            type: string
            format: date-time
          required: false
        - in: query
          name: attributes
          schema:
            $ref: "#/components/schemas/AuctionAttributes"
          required: false

      responses:
        "200":
          description: "Successfully retreived corresponding values to the search."
          content:
            application/json:
              schema:
                type: object
                properties:
                  auctions:
                    $ref: "#/components/schemas/AuctionArray"
                  totalCount:
                    type: integer
                    description: "Total number of auctions matching the search criteria"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"


  /api/users:
    get:
      operationId: R205
      summary: "R205: Search Users API"
      description: "Searches for users and returns the results as JSON. Access: PUB."

      tags:
        - "M02: Individual Profiles"

      parameters:
        - in: query
          name: search
          description: String to use for full-text search
          schema:
            type: string
          required: false

      responses:
        "200":
          description: "Successfully retreived an User."
          content:
            application/json:
              schema:
                type: object
                properties:
                  auctions:
                    $ref: "#/components/schemas/UserArray"
                  totalCount:
                    type: integer
                    description: "Total number of users matching the search criteria"
        "400":
          $ref: "#/components/responses/InvalidDataSent"
        "401":
          $ref: "#/components/responses/Unauthorized" 
        "403":
          $ref: "#/components/responses/Forbidden"                           
        "404":
          $ref: "#/components/responses/NotFound"
        "4XX":
          $ref: "#/components/responses/ClientError"
        "5XX":
          $ref: "#/components/responses/ServerError"

components:
  parameters:
    pathID:
      in: path
      name: id
      description: "Current path ID"
      schema:
        type: integer
      required: true

  requestBodies:
    UserRequest:
      required: true
      description: "User Details"
      content:
        application/json:
          schema:
            type: object
            properties:
              username:
                type: string
              email:
                type: string
              password:
                type: string
              description:
                type: string

    AuctionRequest:
      required: true
      description: "Auction Details"
      content:
        multipart/form-data:
          schema:
            type: object
            properties:
              auctionImages:
                type: array
                items:
                  type: string
                  format: binary
                description: "The images of the auction"
              title:
                type: string
              description:
                type: string
              minimumBid:
                type: integer
              category:
                type: integer
              attributes:
                $ref: "#/components/schemas/AuctionAttributes"
            required:
              - title
              - description
              - category
              - minimumBid
    BidRequest:
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Bid"
  responses:
    UserResponse:
      description: "User"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/User"

    AuctionResponse:
      description: "Auction"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Auction"

    AuctionArrayResponse:
      description: "Auctions"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/AuctionArray"

    BidResponse:
      description: "Bid"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Bid"

    BidArrayResponse:
      description: "Bids"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/BidsArray"

    InvalidDataSent:
      description: "Invalid Data Sent"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"

    Unauthorized:
      description: "Unauthorized action"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"

    Forbidden:
      description: "Forbidden action"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"  

    NotFound:
      description: "Resource not found"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"

    ClientError:
      description: "Some error on client"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"

    ServerError:
      description: "Some error on server"
      content:
        application/json:
          schema:
            $ref: "#/components/schemas/Error"    

  schemas:
    AuctionAttributes:
      type: array
      items:
        type: object
        properties:
          attributeName:
            type: string
          attributeValue:
            type: string
        description: "List of all the attributes of an item in an auction"

    Auction:  
      type: object
      properties:
        auctionImagesURL:
          type: array
          items:
            type: string
            format: uri
          description: "The url of images of the auction"
        title:
          type: string
        description:
          type: string
        location:
          type: string
        end: 
          type: string
          format: date-time
        minimumBid:
          type: integer
        category:
          type: integer
        attributes:
          $ref: "#/components/schemas/AuctionAttributes"
        state:
          type: string
          enum: ["Draft","Active","Finished","Canceled","Shipped"]
      required:
        - title
        - description
        - category
        - minimumBid

    AuctionArray:
      type: array
      items:
        $ref: "#/components/schemas/Auction"
    
    Bid:
      type: object
      properties:
        amount:
          type: number
          format: float
          description: "The bid amount placed by the user"
        bidderId:
          type: integer
          description: "The ID of the bidder (the user placing the bid)"
    
    BidsArray:
      type: array
      items:
      $ref: "#/components/schemas/Bid"

    User:
      type: object
      properties:
        username:
          type: string
        email:
          type: string
        password:
          type: string
        description:
          type: string
        profileImageURL:
          type: string
          format: uri
          description: URL to the user profile image

    UserArray:
      type: array
      items:
      $ref: "#/components/schemas/User"

    Error:
      type: object
      properties:
        code:
          type: integer
        message:
          type: string
```

---

## A8: Vertical prototype

The Vertical Prototype focuses on implementing the high-priority features identified as essential (marked with an asterisk) in the common and theme requirements documents. This artifact serves both to validate the proposed architecture and to familiarize the development team with the technologies used in the project.

Built on the LARAVEL Framework, the implementation spans all layers of the solution architecture, including the user interface, business logic, and data access. The prototype encompasses functionality for viewing, creating, editing, and deleting information, as well as managing permissions for page access. Additionally, it incorporates the display of error and success messages, ensuring a user-friendly experience.

### 1. Implemented Features

#### 1.1. Implemented User Stories

| User Story reference | Name | Priority | Responsible | Description |
|----------------------|------|----------|-------------|-------------|
| US101 | See home page | high | Bruno | As an User, I want to be able to access the home page so that I can have a look at the overview of the system's main features, such as active auctions, and navigate through them |
| US102 | Search auctions | high | Bruno | As an User, I want to be able to search for a specific product so that I can check whether it is for auction or not |
| US103 | See users profiles | high | Xavier | As an User, I want to be able to see another User's profile, so that I can see their public details(e.g., username, bio) and the items they are currently auctioning |
| US201 | Sign-up | high | Pedro | As an Unauthenticated User, I want to be able to create an account, so that I can register and access the system's features |
| US202 | Sign-in | high | Pedro | As an Unauthenticated User, I want to be able to log in successfully to the system, so that I can access all available features and services it offers |
| US301 | Sign-out | high | Pedro | As an authenticated user, I want to be able to log out of my account, so that I can switch accounts when needed |
| US302 | Create auction | high | Eduardo | As an authenticated user, I want to be able to create an auction for a product, so that I can potentially sell it |
| US303 | Place bid | high | Pedro | As an authenticated user, I want to place bids on ongoing auctions, so that I have the opportunity to win the auction and acquire the desired product |
| US304 | See my profile | high | Xavier | As an authenticated user, I want to be able to access my profile so that I understand what information is being shared publicly |
| US305 | View my auctions | high | Xavier | As an authenticated user, I want to be able to access an easy to understand overview of all my auctions, so that I can manage them efficiently |
| US306 | Auction bid history | high | Pedro | As an authenticated user, I want to view an auction's bid history, so that I can analyze past bids and make informed predictions about future bidding activity |
| US307 | Edit user profile | high | Xavier | As an authenticated user, I want to edit my profile information, so that I can ensure my personal details are accurate and up to date |
| US309 | Follow auction | medium | Pedro | As an authenticated user, I want to be able to follow an auction, so that I can easily access it and receive notifications about updates and changes related to it |
| US311 | Follow user | medium | Xavier | As an authenticated user, I want to be able to follow other users, so that I can stay updated on their new auction creations |
| US313 | User profile image | medium | Xavier | As an authenticated user, I want to be able to upload an image for my profile, so that I can personalize my account and make it easily recognizable |
| US317 | Change password | medium | Xavier | As an authenticated user, I want to be able to change my account password, so that I can enhance the security of my account and protect my personal information |
| US401 | Define minumum bid amount | high | Eduardo | As a seller, I want to be able to define a minimum bid amount when creating an auction, so that I can prevent me from losing money |
| US402 | Edit auction | high | Eduardo | As a seller, I want to be able to edit an auction, so that I can update any information that may have changed since it was created |
| US403 | Cancel auction | high | Pedro | As a seller, I want to be able to cancel an auction, so that I can stop it from being sold if circumstances change or I no longer wish to sell the item |
| US404 | View own active auctions | high | Pedro | As a seller, I want to be able to see my active auctions, so that I can better manage them |
| US601 | Search User Accounts | high | Bruno | As an administrator, I want to be able to search for user accounts, so that I can quickly locate specific users for management. |
| US602 | View User Accounts | high | Xavier | As an administrator, I want to be able to view user account details, so that I can review their information before taking action. |
| US603 | Edit User Accounts | high | Xavier | As an administrator, I want to be able to edit user account details, so that I can modify user information when needed. |
| US604 | Create User Accounts | high | Xavier | As an administrator, I want to be able to create new user accounts, so that I can add new users to the platform. |
| US605 | Create Administrator Accounts | medium | Xavier | As an administrator, I want to be able to create new administrator accounts, so that I can add administrators to help manage the platform. |
| US606 | Edit Administrator Accounts | medium | Xavier | As an administrator, I want to be able to edit administrator account details, so that I can update their information or permissions as needed. |
| US616 | Create Evaluator Accounts | low | Xavier | As an administrator, I want to be able to create evaluator accounts, so that I can add evaluators to help assess platform data or content. |
| US617 | Edit Evaluator Accounts | low | Xavier | As an administrator, I want to be able to edit evaluator account details, so that I can update their information or roles as required. |

#### 1.2. Implemented Web Resources

**Module M01: Authentication**

| Web Resource Reference | URL |
|------------------------|-----|
| R101: Sign-in Form | GET /sign-in |
| R102: Sign-in Action | POST /sign-in |
| R103: Sign-out Action | GET /sign-out |
| R104: Sign-up Form | GET /sign-up |
| R105: Sign-in Action | POST /sign-up |

**Module M02: Authentication**

| Web Resource Reference | URL |
|------------------------|-----|
| R201: View user profile | GET /users/{id} |
| R202: Edit user profile | PATCH /users/{id} |
| R203: Edit user profile image | PATCH /users/{id}/profile-image |
| R204: Get user's currently active auctions | GET /users/{id}/active-auctions |
| R205: Search Users API | GET /api/users |

**Module M03: Authentication**

| Web Resource Reference | URL |
|------------------------|-----|
| R301: See auctions list | GET /auctions |
| R302: Create auction action | POST /auctions |
| R303: Create auction form | GET /auctions/create |
| R304: View auction | GET /auctions/{id} |
| R305: Edit auction | PUT /auctions/{id} |
| R306: Cancel auction | PUT /auctions/{id}/cancel |
| R307: Edit auction form | GET /auctions/{id}/edit |
| R308: Show auction's bids | GET /auctions/{id}/bids |
| R309: Place a bid on an auction | POST /auctions/{id}/bids |
| R310: Search auctions API | GET /api/auctions |

### 2. Prototype

[Source Code](https://gitlab.up.pt/lbaw/lbaw2425/lbaw24022)

#### Docker Image

docker pull docker run -d --name lbaw2425 -p 8001:80 gitlab.up.pt:5050/lbaw/lbaw2425/lbaw24022

#### User credentials 

Email: guest3@site.com
Password:1234

Email: admin1@example.com
Password: 1234

## Revision history

Changes made to the first submission:

1. Item 1
2. ..

---

GROUP2422, 28/11/2024

- Eduardo Castro Portugal Ferreira | up202206628@edu.fe.up.pt (Editor)
- Bruno Miguel Gonçalves Ferreira | up202207863@edu.fe.up.pt
- Pedro Miguel Silva Roleira Marinho | up202206854@edu.fe.up.pt
- Xavier Santos Portugal Martins | up202206632@edu.fe.up.pt