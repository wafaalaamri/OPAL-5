create database HelpDesk

use HelpDesk

CREATE TABLE ROLE (
 role_id INT PRIMARY KEY IDENTITY(1,1),
 role_name VARCHAR(50) NOT NULL,
 description VARCHAR(255) NOT NULL,
 reated_at TIMESTAMP,

 CONSTRAINT uq_ROLE_role_id UNIQUE (role_name),
);

CREATE TABLE DEPARTMENT (
 department_id INT PRIMARY KEY IDENTITY(1,1),
 department_name VARCHAR(100) NOT NULL,
 location VARCHAR(255) NOT NULL,
 created_at TIMESTAMP,

 CONSTRAINT uq_DEPARTMENT_department_name UNIQUE (department_name),
);

CREATE TABLE USERS (
    user_id INT PRIMARY KEY IDENTITY(1,1),
    role_id INT NOT NULL,
    department_id INT NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    phone VARCHAR(20),
    is_active BIT NOT NULL DEFAULT 1,
    created_at TIMESTAMP,

    CONSTRAINT uq_USERS_email UNIQUE (email),

    CONSTRAINT fk_USERS_ROLE FOREIGN KEY (role_id) REFERENCES ROLE(role_id),

    CONSTRAINT fk_USERS_DEPARTMENT FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);


CREATE TABLE TEAM (
   team_id INT PRIMARY KEY IDENTITY(1,1),
   department_id INT NOT NULL,
   team_name VARCHAR(100) NOT NULL,
   description VARCHAR(255),
   created_at TIMESTAMP,

   CONSTRAINT uq_TEAM_team_name UNIQUE (team_name),

   CONSTRAINT fk_TEAM_DEPARTMENT FOREIGN KEY (department_id) REFERENCES DEPARTMENT(department_id)
);


CREATE TABLE TEAM_MEMBER (
    team_member_id INT PRIMARY KEY IDENTITY(1,1),
    team_id INT NOT NULL,
    user_id INT NOT NULL,
    team_role VARCHAR(50),
    joined_at DATE,
    is_active BIT NOT NULL DEFAULT 1,

    CONSTRAINT fk_TEAM_MEMBER_TEAM FOREIGN KEY (team_id) REFERENCES TEAM(team_id),
    CONSTRAINT fk_TEAM_MEMBER_USERS FOREIGN KEY (user_id) REFERENCES USERS(user_id),

    CONSTRAINT uq_TEAM_MEMBER_pair UNIQUE (team_id, user_id)
);


CREATE TABLE ASSET (
    asset_id INT PRIMARY KEY IDENTITY(1,1),
    asset_tag VARCHAR(50) NOT NULL,
    asset_type VARCHAR(50) NOT NULL,
    serial_number VARCHAR(100),
    model VARCHAR(100),
    status VARCHAR(30) NOT NULL,
    assigned_to INT NULL,
    purchased_at DATE,

    CONSTRAINT uq_ASSET_asset_tag UNIQUE (asset_tag),

    CONSTRAINT fk_ASSET_USERS FOREIGN KEY (assigned_to) REFERENCES USERS(user_id)
);


CREATE TABLE TICKET (
    ticket_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_number VARCHAR(30) NOT NULL,
    requester_id INT NOT NULL,
    team_id INT NOT NULL,
    asset_id INT NULL,
    title VARCHAR(255) NOT NULL,
    description VARCHAR(MAX) NOT NULL,
    category VARCHAR(50) NOT NULL,
    priority VARCHAR(30) NOT NULL,
    status VARCHAR(30) NOT NULL,
    created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    updated_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
    closed_at DATETIME2 NULL,

    CONSTRAINT uq_TICKET_ticket_number UNIQUE (ticket_number),

    CONSTRAINT fk_TICKET_USERS FOREIGN KEY (requester_id) REFERENCES USERS(user_id),

    CONSTRAINT fk_TICKET_TEAM FOREIGN KEY (team_id) REFERENCES TEAM(team_id),

    CONSTRAINT fk_TICKET_ASSET FOREIGN KEY (asset_id) REFERENCES ASSET(asset_id)
);


CREATE TABLE TICKET_SLA (
    sla_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_id INT NOT NULL,
    target_response_min INT NOT NULL,
    target_resolution_min INT NOT NULL,
    first_response_at DATETIME2 NULL,
    resolved_at DATETIME2 NULL,
    breached BIT NOT NULL DEFAULT 0,

    CONSTRAINT fk_TICKET_SLA_TICKET FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),

    CONSTRAINT uq_TICKET_SLA_ticket_id UNIQUE (ticket_id)
);


CREATE TABLE TICKET_ASSIGNMENT (
    assignment_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_id INT NOT NULL,
    technician_id INT NOT NULL,
    assigned_by INT NOT NULL,
    assigned_at DATETIME2 DEFAULT SYSDATETIME(),
    responsibility VARCHAR(50),
    status VARCHAR(50) NOT NULL,

    CONSTRAINT fk_ASSIGNMENT_TICKET FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),

    CONSTRAINT fk_ASSIGNMENT_TECHNICIAN FOREIGN KEY (technician_id) REFERENCES USERS(user_id),

    CONSTRAINT fk_ASSIGNMENT_ASSIGNED_BY FOREIGN KEY (assigned_by) REFERENCES USERS(user_id),

    CONSTRAINT uq_ASSIGNMENT_pair UNIQUE (ticket_id, technician_id)
);


CREATE TABLE TICKET_COMMENT (
    comment_id INT PRIMARY KEY IDENTITY(1,1),
    ticket_id INT NOT NULL,
    user_id INT NOT NULL,
    content TEXT NOT NULL,
    is_internal BIT NOT NULL DEFAULT 0,
    created_at DATETIME2 DEFAULT SYSDATETIME(),
    updated_at DATETIME2 DEFAULT SYSDATETIME(),

    CONSTRAINT fk_COMMENT_TICKET FOREIGN KEY (ticket_id) REFERENCES TICKET(ticket_id),

    CONSTRAINT fk_COMMENT_USERS FOREIGN KEY (user_id) REFERENCES USERS(user_id)
);

