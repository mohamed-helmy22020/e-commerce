import { Request, Response } from "express";
import { AppError, successResponse } from "shared";
import * as productsService from "../services/products.service";

export async function getBrands(req: Request, res: Response) {
    const brands = await productsService.getBrands();
    return successResponse(res, { brands });
}

export async function getBrand(req: Request, res: Response) {
    const idOrSlug = req.params.idOrSlug;
    if (typeof idOrSlug !== "string") {
        throw new AppError("Invalid id or slug", 400);
    }
    const brand = await productsService.getBrand(idOrSlug);
    if (!brand) {
        throw new AppError("Brand not found", 404);
    }
    return successResponse(res, { brand });
}

export async function getProducts(req: Request, res: Response) {
    const products = await productsService.getProducts();
    return successResponse(res, { products });
}

export async function getProduct(req: Request, res: Response) {
    const idOrSlug = req.params.idOrSlug;
    if (typeof idOrSlug !== "string") {
        throw new AppError("Invalid id or slug", 400);
    }
    const product = await productsService.getProduct(idOrSlug);
    if (!product) {
        throw new AppError("Product not found", 404);
    }
    return successResponse(res, { product });
}

export async function getRelatedProducts(req: Request, res: Response) {
    const idOrSlug = req.params.idOrSlug;
    if (typeof idOrSlug !== "string") {
        throw new AppError("Invalid id or slug", 400);
    }
    const products = await productsService.getRelatedProducts(idOrSlug);
    return successResponse(res, { products });
}

export async function getCategories(req: Request, res: Response) {
    const categories = await productsService.getCategories();
    return successResponse(res, { categories });
}
