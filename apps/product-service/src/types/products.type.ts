export type Brand = {
    id: string;
    name: string;
    slug: string;
    logo_url: string;
    description: string;
    website_url: string;
    is_active: boolean;
    created_at: string;
    updated_at: string;
};

export type Product = {
    id: string;
    name: string;
    slug: string;
    description: string;
    short_desc: string;
    brand_id: string;
    status: "draft" | "published" | "archived";
    created_at: string;
    updated_at: string;
};

export type Category = {
    id: string;
    name: string;
    path: string;
    slug: string;
    depth: number;
};
