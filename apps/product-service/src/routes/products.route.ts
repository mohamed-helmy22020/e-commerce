import { Router } from "express";
import * as productsController from "../controllers/products.controller";
const router = Router();

router.get("/brands", productsController.getBrands);
router.get("/brands/:idOrSlug", productsController.getBrand);
router.get("/", productsController.getProducts);
router.get("/categories", productsController.getCategories);
router.get("/:idOrSlug", productsController.getProduct);
router.get("/:idOrSlug/related", productsController.getRelatedProducts);

export default router;
