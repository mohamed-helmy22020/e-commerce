import * as productsRepo from "../repositories/products.repo";
export async function getBrands() {
    const brands = await productsRepo.getBrands();
    return brands;
}

export async function getBrand(idOrSlug: string) {
    const brand = await productsRepo.getBrandByIdOrSlug(idOrSlug);
    return brand;
}

export async function getProducts() {
    const products = await productsRepo.getProducts();
    return products;
}

export async function getProduct(idOrSlug: string) {
    const product = await productsRepo.getProductByIdOrSlug(idOrSlug);
    return product;
}

export async function getRelatedProducts(idOrSlug: string) {
    const product = await productsRepo.getProductByIdOrSlug(idOrSlug);

    if (!product) {
        return [];
    }
    const relatedProducts = await productsRepo.getRelatedProducts(product);
    return relatedProducts;
}

export async function getCategories() {
    const categories = await productsRepo.getCategories();
    return categories;
}
