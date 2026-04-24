from pydantic import Field, HttpUrl

from app.schemas.common import BaseSchema


class OpenFoodFactsProduct(BaseSchema):
    code: str = Field(min_length=1)
    product_name: str = Field(min_length=1)
    brand_name: str | None = None
    quantity: str | None = None
    serving_size: str | None = None
    serving_quantity_g: float | None = Field(default=None, gt=0)
    packaging: str | None = None
    categories_tags: list[str] = Field(default_factory=list)
    labels_tags: list[str] = Field(default_factory=list)
    nova_group: int | None = Field(default=None, ge=1, le=4)
    image_url: HttpUrl | None = None
    energy_kcal_100g: float | None = None
    sugars_100g: float | None = None
    fibre_100g: float | None = None
    protein_100g: float | None = None
    carbohydrates_100g: float | None = None
    saturated_fat_100g: float | None = None
    salt_100g: float | None = None

    @property
    def display_name(self) -> str:
        if self.brand_name and self.brand_name.lower() not in self.product_name.lower():
            return f"{self.brand_name} {self.product_name}"
        return self.product_name
