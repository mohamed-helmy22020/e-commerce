import { getPool } from "shared";
import { Brand, Category, Product } from "../types/products.type";

export async function getBrands() {
    const result = await getPool().query<Brand>(
        `SELECT * FROM brands WHERE is_active=true ORDER BY name ASC`,
    );
    return result.rows;
}

export async function getBrandByIdOrSlug(idOrSlug: string) {
    const result = await getPool().query<Brand>(
        `
        SELECT * FROM brands
        WHERE is_active=true AND (id = $1::uuid OR slug = $1)
        `,
        [idOrSlug],
    );
    return result.rows[0] ?? null;
}

export async function getProducts() {
    const result = await getPool().query<Product>(
        `SELECT * FROM products WHERE status='published' ORDER BY name ASC`,
    );
    return result.rows;
}

export async function getProductByIdOrSlug(idOrSlug: string) {
    const result = await getPool().query<Product>(
        `
        SELECT * FROM products
        WHERE status='published' AND (id = $1::uuid OR slug = $1)
        `,
        [idOrSlug],
    );
    return result.rows[0] ?? null;
}

export async function getRelatedProducts(product: Product) {
    const result = await getPool().query<Product>(
        `SELECT * FROM products WHERE brand_id = $1 AND id <> $2 AND status = 'published' ORDER BY name ASC`,
        [product.brand_id, product.id],
    );
    return result.rows;
}

export async function getCategories() {
    const result = await getPool().query<Category>(
        `
        WITH RECURSIVE tree AS (
        SELECT id, name, parent_id, position, path, slug, 1 AS depth,
                ARRAY[position] AS sort_path
        FROM categories
        WHERE parent_id IS NULL

        UNION ALL

        SELECT c.id, c.name, c.parent_id, c.position,c.path, c.slug, t.depth + 1,
                t.sort_path || c.position
        FROM categories c
        JOIN tree t ON c.parent_id = t.id
        )
        SELECT id, name,path, slug, depth
        FROM tree
        ORDER BY sort_path;`,
    );
    return result.rows;
}
