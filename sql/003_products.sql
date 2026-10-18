-- ============================================
-- BRANDS
-- ============================================
CREATE TABLE IF NOT EXISTS brands (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        VARCHAR(128) NOT NULL,
  slug        VARCHAR(128) NOT NULL UNIQUE,
  logo_url    TEXT,
  description TEXT,
  website_url TEXT,
  is_active   BOOLEAN NOT NULL DEFAULT TRUE,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================
-- PRODUCTS
-- ============================================
CREATE TABLE IF NOT EXISTS products (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        VARCHAR(255) NOT NULL,
  slug        VARCHAR(255) NOT NULL UNIQUE,
  description TEXT,
  short_desc  VARCHAR(500),
  brand_id    UUID REFERENCES brands(id) ON DELETE SET NULL,
  status      VARCHAR(20) NOT NULL DEFAULT 'draft'
              CHECK (status IN ('draft','published','archived')),
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================
-- PRODUCT VARIANTS
-- ============================================
CREATE TABLE IF NOT EXISTS product_variants (
  id            UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id    UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  sku           VARCHAR(64) NOT NULL UNIQUE,
  barcode       VARCHAR(64),
  price         DECIMAL(10,2) NOT NULL DEFAULT 0,
  compare_price DECIMAL(10,2),
  weight_grams  INT,
  dimensions    JSONB,
  is_default    BOOLEAN NOT NULL DEFAULT FALSE,
  status        VARCHAR(20) NOT NULL DEFAULT 'active'
                CHECK (status IN ('active','discontinued')),
  created_at    TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at    TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_variants_product ON product_variants(product_id);

-- ============================================
-- ATTRIBUTES
-- ============================================
CREATE TABLE IF NOT EXISTS attributes (
  id          UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  name        VARCHAR(64) NOT NULL,
  type        VARCHAR(20) NOT NULL DEFAULT 'text'
              CHECK (type IN ('text','number','select','boolean')),    
  is_variant  BOOLEAN NOT NULL DEFAULT FALSE,
  created_at  TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

-- ============================================
-- VARIANT ATTRIBUTES
-- ============================================
CREATE TABLE IF NOT EXISTS variant_attributes (
  variant_id   UUID NOT NULL REFERENCES product_variants(id) ON DELETE CASCADE,
  attribute_id UUID NOT NULL REFERENCES attributes(id) ON DELETE CASCADE,
  value        VARCHAR(128) NOT NULL,
  PRIMARY KEY (variant_id, attribute_id)
);

-- ============================================
-- CATEGORIES
-- ============================================
CREATE TABLE IF NOT EXISTS categories (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  parent_id  UUID REFERENCES categories(id) ON DELETE RESTRICT,
  name       VARCHAR(128) NOT NULL,
  slug       VARCHAR(128) NOT NULL,
  path       TEXT NOT NULL UNIQUE,
  position   INT NOT NULL DEFAULT 0,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  UNIQUE (parent_id, slug)
);

-- handle NULL parent_id uniqueness (Postgres treats NULLs as distinct)
CREATE UNIQUE INDEX idx_categories_root_slug
  ON categories (slug)
  WHERE parent_id IS NULL;

-- ============================================
-- PRODUCT ↔ CATEGORY
-- ============================================
CREATE TABLE IF NOT EXISTS product_categories (
  product_id  UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  category_id UUID NOT NULL REFERENCES categories(id) ON DELETE CASCADE,
  PRIMARY KEY (product_id, category_id)
);

-- ============================================
-- PRODUCT MEDIA
-- ============================================
CREATE TABLE IF NOT EXISTS product_media (
  id         UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  product_id UUID NOT NULL REFERENCES products(id) ON DELETE CASCADE,
  variant_id UUID REFERENCES product_variants(id) ON DELETE CASCADE,
  url        TEXT NOT NULL,
  alt_text   VARCHAR(255),
  position   INT NOT NULL DEFAULT 0,
  type       VARCHAR(20) NOT NULL DEFAULT 'image'
             CHECK (type IN ('image','video')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE INDEX idx_media_product ON product_media(product_id);