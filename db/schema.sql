create extension if not exists pgcrypto;

create table if not exists users (
    id uuid primary key,
    email varchar(255) not null unique,
    password_hash text not null,
    name varchar(128) not null,
    created_at timestamp not null default (now() at time zone 'utc')
);

create table if not exists refresh_tokens (
    id uuid primary key,
    user_id uuid not null references users(id) on delete cascade,
    token text not null unique,
    expires_at timestamp not null,
    revoked_at timestamp null,
    created_at timestamp not null default (now() at time zone 'utc')
);

create table if not exists characters (
    id uuid primary key,
    user_id uuid not null unique references users(id) on delete cascade,
    name varchar(128) not null,
    title varchar(128) not null,
    avatar_url text null,
    level int not null default 1,
    xp_current int not null default 0,
    xp_required int not null default 100,
    stat_strength int not null default 1,
    stat_intelligence int not null default 1,
    stat_endurance int not null default 1,
    stat_charisma int not null default 1,
    stat_focus int not null default 1,
    total_skills int not null default 0,
    completed_quests int not null default 0,
    created_at timestamp not null default (now() at time zone 'utc')
);

create table if not exists skill_nodes (
    id varchar(64) primary key,
    title varchar(255) not null,
    description text null,
    icon varchar(32) not null,
    type varchar(32) not null,
    level int not null,
    rewards_xp int not null default 100,
    sort_order int not null default 0,
    created_at timestamp not null default (now() at time zone 'utc')
);

create table if not exists skill_node_parents (
    id varchar(128) primary key,
    child_id varchar(64) not null references skill_nodes(id) on delete cascade,
    parent_id varchar(64) not null references skill_nodes(id) on delete cascade,
    is_primary boolean not null default true,
    unique(child_id, parent_id)
);

create table if not exists node_materials (
    id uuid primary key,
    node_id varchar(64) not null references skill_nodes(id) on delete cascade,
    type varchar(16) not null,
    title varchar(255) not null,
    content_text text null,
    content_url text null,
    position int not null default 0,
    created_at timestamp not null default (now() at time zone 'utc')
);

create index if not exists ix_node_materials_node_id on node_materials(node_id);

create table if not exists user_skills (
    user_id uuid not null references users(id) on delete cascade,
    node_id varchar(64) not null references skill_nodes(id) on delete cascade,
    status varchar(16) not null,
    skill_level int not null default 0,
    max_level int not null default 1,
    unlocked_at timestamp null,
    mastered_at timestamp null,
    primary key(user_id, node_id)
);

create table if not exists user_material_progress (
    user_id uuid not null references users(id) on delete cascade,
    material_id uuid not null references node_materials(id) on delete cascade,
    audio_position numeric(10,2) null,
    is_completed boolean not null default false,
    completed_at timestamp null,
    updated_at timestamp not null default (now() at time zone 'utc'),
    primary key(user_id, material_id)
);

create table if not exists quests (
    id uuid primary key,
    user_id uuid null references users(id) on delete cascade,
    title varchar(255) not null,
    description text null,
    status varchar(16) not null,
    difficulty varchar(16) not null,
    reward_xp int not null default 0,
    reward_stat_bonus varchar(64) null,
    progress int not null default 0,
    total int not null default 1,
    due_date date null,
    linked_node_id varchar(64) null references skill_nodes(id) on delete set null,
    is_system boolean not null default false,
    created_at timestamp not null default (now() at time zone 'utc')
);

create index if not exists ix_quests_user_id on quests(user_id);
create index if not exists ix_quests_status on quests(status);

create table if not exists habits (
    id uuid primary key,
    user_id uuid not null references users(id) on delete cascade,
    name varchar(255) not null,
    icon varchar(16) not null,
    category varchar(32) not null,
    streak int not null default 0,
    created_at timestamp not null default (now() at time zone 'utc')
);

create table if not exists habit_completions (
    id uuid primary key,
    habit_id uuid not null references habits(id) on delete cascade,
    completed_date date not null,
    unique(habit_id, completed_date)
);

create table if not exists achievements (
    id uuid primary key,
    title varchar(255) not null,
    description text not null,
    icon varchar(16) not null,
    rarity varchar(16) not null,
    xp_reward int not null default 0,
    condition_type varchar(32) not null,
    condition_value jsonb not null
);

create table if not exists user_achievements (
    user_id uuid not null references users(id) on delete cascade,
    achievement_id uuid not null references achievements(id) on delete cascade,
    unlocked_at timestamp not null default (now() at time zone 'utc'),
    primary key(user_id, achievement_id)
);
