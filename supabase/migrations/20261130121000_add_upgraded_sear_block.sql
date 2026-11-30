-- Add Upgraded Sear Block to the Thompson catalog
insert into public.products (
  id, name, category, price, description, detailed_description, features, compatibility, specifications,
  manufacturer, is_kinetic_crossfire_product, quantity_on_hand, stock_status_label, important_notice,
  contact_only, build_proposal_pdf, sort_order, featured, is_published
)
select
  id, name, category, price, description, detailed_description, features, compatibility, specifications,
  manufacturer, is_kinetic_crossfire_product, quantity_on_hand, stock_status_label, important_notice,
  contact_only, build_proposal_pdf, sort_order, featured, is_published
from jsonb_to_recordset($catalog$
[
  {
    "id": "upgraded-sear-block",
    "name": "Upgraded Sear Block",
    "category": "thompson",
    "price": 62,
    "description": "Heat-treated, USA-made sear block with an increased front ledge length to serve as a drop-in solution for trigger lifter slippage issues.",
    "detailed_description": "An upgraded sear block made in the USA and heat treated to increase durability and longevity. It also features an increased front ledge length to work as a drop in solution for guns that have trigger lifter slippage issues. This sear is compatible with guns in their stock configuration as well as with the forced reset kit.",
    "features": [
      "Heat-treated construction for increased durability and longevity",
      "Increased front ledge length acts as a drop-in solution for trigger lifter slippage",
      "Compatible with stock Thompson configurations and the forced reset kit",
      "Made in the USA"
    ],
    "compatibility": {
      "compatibleWith": [
        "Thompson firearms in stock configuration",
        "Thompson firearms equipped with the forced reset kit"
      ],
      "usageNotes": [
        "Drop-in solution for guns experiencing trigger lifter slippage issues",
        "Confirm proper function check after installation"
      ]
    },
    "specifications": {
      "Platform": "Thompson",
      "Compatibility": "Stock configuration and forced reset kit",
      "Treatment": "Heat treated",
      "Origin": "Made in the USA"
    },
    "manufacturer": "Kinetic Crossfire",
    "is_kinetic_crossfire_product": true,
    "quantity_on_hand": 100,
    "stock_status_label": null,
    "important_notice": null,
    "contact_only": false,
    "build_proposal_pdf": null,
    "sort_order": 35,
    "featured": true,
    "is_published": true
  }
]
$catalog$::jsonb) as x(
  id text,
  name text,
  category text,
  price numeric,
  description text,
  detailed_description text,
  features jsonb,
  compatibility jsonb,
  specifications jsonb,
  manufacturer text,
  is_kinetic_crossfire_product boolean,
  quantity_on_hand integer,
  stock_status_label text,
  important_notice text,
  contact_only boolean,
  build_proposal_pdf text,
  sort_order integer,
  featured boolean,
  is_published boolean
)
on conflict (id) do nothing;

insert into public.product_images (product_id, src, alt, object_position, sort_order)
select product_id, src, alt, object_position, sort_order
from jsonb_to_recordset($images$
[
  {
    "product_id": "upgraded-sear-block",
    "src": "/sear-block/sear-block-1.jpg",
    "alt": "Upgraded Sear Block - Product Packaging",
    "object_position": null,
    "sort_order": 0
  },
  {
    "product_id": "upgraded-sear-block",
    "src": "/sear-block/sear-block-2.jpg",
    "alt": "Upgraded Sear Block - Side Angle View",
    "object_position": null,
    "sort_order": 1
  },
  {
    "product_id": "upgraded-sear-block",
    "src": "/sear-block/sear-block-3.jpg",
    "alt": "Upgraded Sear Block - Front Ledge View",
    "object_position": null,
    "sort_order": 2
  },
  {
    "product_id": "upgraded-sear-block",
    "src": "/sear-block/sear-block-4.jpg",
    "alt": "Upgraded Sear Block - Top Angle View",
    "object_position": null,
    "sort_order": 3
  },
  {
    "product_id": "upgraded-sear-block",
    "src": "/sear-block/sear-block-5.jpg",
    "alt": "Upgraded Sear Block - Profile View",
    "object_position": null,
    "sort_order": 4
  }
]
$images$::jsonb) as x(
  product_id text,
  src text,
  alt text,
  object_position text,
  sort_order integer
)
where not exists (
  select 1 from public.product_images existing
  where existing.product_id = x.product_id and existing.src = x.src
);
