import express from "express";
import { AppError, errorHandler, httpLogger, successResponse } from "shared";
import productsRouter from "./routes/products.route";

const app = express();

app.use(httpLogger);

app.use(express.json());
app.get("/health", (_req, res) => {
    return successResponse(res, { service: "product-service" });
});

app.use("/products", productsRouter);

app.use((_req, res, next) => {
    next(new AppError("[PRODUCT SERVICE] Route not found", 404));
});

app.use(errorHandler);

export default app;
