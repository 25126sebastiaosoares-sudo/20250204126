-- ============================================================
--  db_portfolio  |  Website Portofóliu Pessoál (Django + MySQL)
--  Tabela 8 husi modelu Django (naran tabela: portfolio_<modelu>)
--  Versaun ne'e hanesan ho migrasaun 0003 (konstrainte no indeks foun).
--
--  NOTA: Django mós presiza tabela sistema (auth_user, sessions, ...)
--  ba login painel. Entaun dalan di'ak liu mak run:
--      python manage.py migrate
--  Ficheiru ne'e hodi HAREE struktura (ba ERD / relatóriu) ka
--  import manuál iha phpMyAdmin. Se import manuál, depois
--  run "python manage.py migrate --fake-initial" (la tau "migrate" de'it).
--  (Konstrainte CHECK presiza MySQL 8.0.16+ ka MariaDB 10.2+)
-- ============================================================

CREATE DATABASE IF NOT EXISTS db_portfolio
  CHARACTER SET utf8mb4
  COLLATE utf8mb4_unicode_ci;
USE db_portfolio;

-- 1. Profile (perfil pessoál; uza perfil primeiru de'it)
CREATE TABLE IF NOT EXISTS portfolio_profile (
  id            BIGINT AUTO_INCREMENT PRIMARY KEY,
  full_name     VARCHAR(150) NOT NULL,              -- Naran kompletu
  title         VARCHAR(150) NOT NULL,              -- Profisaun / títulu
  short_intro   VARCHAR(300) NOT NULL,              -- Introdusaun badak
  biography     LONGTEXT     NOT NULL,              -- Biografia
  photo         VARCHAR(100) NULL,                  -- Fotografia perfil (dalan ficheiru)
  birth_date    DATE         NULL,                  -- Data moris
  birth_place   VARCHAR(120) NOT NULL DEFAULT '',   -- Fatin moris
  email         VARCHAR(254) NOT NULL,
  phone         VARCHAR(30)  NOT NULL,
  address       VARCHAR(200) NOT NULL,              -- Hela fatin
  roles         VARCHAR(200) NOT NULL DEFAULT '',   -- Profisaun sira (efeitu hakerek)
  available     TINYINT(1)   NOT NULL DEFAULT 1,    -- Disponível ba servisu
  cv_file       VARCHAR(100) NULL,                  -- Ficheiru CV (PDF)
  whatsapp      VARCHAR(30)  NOT NULL DEFAULT '',
  github_url    VARCHAR(200) NOT NULL DEFAULT '',
  linkedin_url  VARCHAR(200) NOT NULL DEFAULT '',
  facebook_url  VARCHAR(200) NOT NULL DEFAULT '',
  instagram_url VARCHAR(200) NOT NULL DEFAULT '',
  created_at    DATETIME(6)  NOT NULL,
  updated_at    DATETIME(6)  NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 2. Education
CREATE TABLE IF NOT EXISTS portfolio_education (
  id             BIGINT AUTO_INCREMENT PRIMARY KEY,
  institution    VARCHAR(150) NOT NULL,             -- Naran instituisaun
  level          VARCHAR(80)  NOT NULL,             -- Nivel edukasaun
  field_of_study VARCHAR(150) NOT NULL,             -- Departamentu / área estudu
  start_year     SMALLINT UNSIGNED NOT NULL,        -- Tinan hahú
  end_year       SMALLINT UNSIGNED NULL,            -- Tinan remata (NULL = agora)
  description    LONGTEXT NOT NULL,
  CONSTRAINT edukasaun_tinan_loos
    CHECK (end_year IS NULL OR end_year >= start_year)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 3. Skill
CREATE TABLE IF NOT EXISTS portfolio_skill (
  id        BIGINT AUTO_INCREMENT PRIMARY KEY,
  name      VARCHAR(80) NOT NULL,                              -- Naran abilidade
  category  VARCHAR(20) NOT NULL DEFAULT 'web',                -- programasaun | web | database | ferramenta | seluk
  icon      VARCHAR(60) NOT NULL DEFAULT 'bi-code-slash',      -- Bootstrap Icons
  level     SMALLINT UNSIGNED NOT NULL DEFAULT 50,             -- 0 to 100
  `order`   SMALLINT UNSIGNED NOT NULL DEFAULT 0,              -- Orden
  CONSTRAINT abilidade_nivel_max_100 CHECK (level <= 100),
  INDEX abilidade_kategoria_idx (category)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 4. Project
CREATE TABLE IF NOT EXISTS portfolio_project (
  id           BIGINT AUTO_INCREMENT PRIMARY KEY,
  name         VARCHAR(150) NOT NULL,               -- Naran projetu
  description  LONGTEXT     NOT NULL,               -- Deskrisaun projetu
  image        VARCHAR(100) NULL,                   -- Fotografia projetu
  technologies VARCHAR(200) NOT NULL,               -- Python, Django, MySQL
  github_url   VARCHAR(200) NOT NULL DEFAULT '',
  website_url  VARCHAR(200) NOT NULL DEFAULT '',
  is_featured  TINYINT(1)   NOT NULL DEFAULT 0,     -- Projetu destake (hatudu uluk)
  `order`      SMALLINT UNSIGNED NOT NULL DEFAULT 0,
  created_at   DATETIME(6)  NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 5. Experience
CREATE TABLE IF NOT EXISTS portfolio_experience (
  id          BIGINT AUTO_INCREMENT PRIMARY KEY,
  institution VARCHAR(150) NOT NULL,                -- Instituisaun / empresa
  position    VARCHAR(120) NOT NULL,                -- Kargu servisu
  start_date  DATE NOT NULL,
  end_date    DATE NULL,                            -- NULL = agora
  description LONGTEXT NOT NULL,
  CONSTRAINT esperiensia_data_loos
    CHECK (end_date IS NULL OR end_date >= start_date)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 6. ContactMessage (mensajen husi visitante)
CREATE TABLE IF NOT EXISTS portfolio_contactmessage (
  id            BIGINT AUTO_INCREMENT PRIMARY KEY,
  visitor_name  VARCHAR(120) NOT NULL,              -- Naran visitante
  visitor_email VARCHAR(254) NOT NULL,              -- Email visitante
  subject       VARCHAR(150) NOT NULL,              -- Assuntu
  message       LONGTEXT     NOT NULL,              -- Mensajen
  is_read       TINYINT(1)   NOT NULL DEFAULT 0,    -- Ona lee
  sent_at       DATETIME(6)  NOT NULL,              -- Data haruka
  INDEX mensajen_lee_data_idx (is_read, sent_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 7. Service (servisu ne'ebé oferese)
CREATE TABLE IF NOT EXISTS portfolio_service (
  id          BIGINT AUTO_INCREMENT PRIMARY KEY,
  icon        VARCHAR(60)  NOT NULL DEFAULT 'bi-code-slash',
  title       VARCHAR(100) NOT NULL,                -- Naran servisu
  description LONGTEXT     NOT NULL,                -- Deskrisaun servisu
  `order`     SMALLINT UNSIGNED NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- 8. Certificate (sertifikadu)
CREATE TABLE IF NOT EXISTS portfolio_certificate (
  id     BIGINT AUTO_INCREMENT PRIMARY KEY,
  title  VARCHAR(150) NOT NULL,                     -- Naran sertifikadu
  issuer VARCHAR(150) NOT NULL,                     -- Instituisaun ne'ebé fó
  year   SMALLINT UNSIGNED NOT NULL,                -- Tinan
  image  VARCHAR(100) NULL,                         -- Fotografia sertifikadu
  url    VARCHAR(200) NOT NULL DEFAULT ''           -- Link verifikasaun
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;
