-- Add The Desert Rat and The GI hats to the apparel catalog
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
    "id": "desert-rat-hat",
    "name": "The Desert Rat",
    "category": "apparel",
    "price": 32,
    "description": "Tan '47 classic clean up ball cap with a black stitched logo. Machine washable with an adjustable brass fitting.",
    "detailed_description": "If you need a new range hat, then become a desert rat. This is a tan, '47 classic clean up style, machine washable cap with an adjustable brass fitting. A black stitched logo means it won't crack, fade or peel like vinyl or ink.",
    "features": [
      "'47 classic clean up adjustable ball cap",
      "Black stitched logo and Kinetic Crossfire back embroidery",
      "Won't crack, fade, or peel like vinyl or ink",
      "Machine washable",
      "Adjustable strap with brass fitting"
    ],
    "compatibility": null,
    "specifications": {
      "Style": "'47 Classic Clean Up",
      "Color": "Tan",
      "Material": "Cotton",
      "Closure": "Adjustable strap with brass fitting",
      "Logo": "Embroidered black stitch"
    },
    "manufacturer": "Kinetic Crossfire",
    "is_kinetic_crossfire_product": true,
    "quantity_on_hand": 100,
    "stock_status_label": null,
    "important_notice": null,
    "contact_only": false,
    "build_proposal_pdf": null,
    "sort_order": 62,
    "featured": false,
    "is_published": true
  },
  {
    "id": "the-gi-hat",
    "name": "The GI",
    "category": "apparel",
    "price": 32,
    "description": "All American, GI themed '47 classic clean up ball cap with a stitched logo. Machine washable with an adjustable brass fitting.",
    "detailed_description": "An all American, GI themed ball cap. With a stitched logo it can be thrown in the wash without cracking, fading or peeling like vinyl or ink. This is a '47 classic clean up and has an adjustable brass fitting.",
    "features": [
      "'47 classic clean up adjustable ball cap",
      "Stitched American flag, Thompson silhouette, and Kinetic Crossfire back embroidery",
      "Won't crack, fade, or peel like vinyl or ink",
      "Machine washable",
      "Adjustable strap with brass fitting"
    ],
    "compatibility": null,
    "specifications": {
      "Style": "'47 Classic Clean Up",
      "Color": "Dark Green",
      "Material": "Cotton",
      "Closure": "Adjustable strap with brass fitting",
      "Logo": "Embroidered stitch"
    },
    "manufacturer": "Kinetic Crossfire",
    "is_kinetic_crossfire_product": true,
    "quantity_on_hand": 100,
    "stock_status_label": null,
    "important_notice": null,
    "contact_only": false,
    "build_proposal_pdf": null,
    "sort_order": 64,
    "featured": false,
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
    "product_id": "desert-rat-hat",
    "src": "/desert-rat-hat/desert-rat-hat-3.jpg",
    "alt": "The Desert Rat - Front View",
    "object_position": null,
    "sort_order": 0
  },
  {
    "product_id": "desert-rat-hat",
    "src": "/desert-rat-hat/desert-rat-hat-2.jpg",
    "alt": "The Desert Rat - Three-Quarter View",
    "object_position": null,
    "sort_order": 1
  },
  {
    "product_id": "desert-rat-hat",
    "src": "/desert-rat-hat/desert-rat-hat-1.jpg",
    "alt": "The Desert Rat - Back View",
    "object_position": null,
    "sort_order": 2
  },
  {
    "product_id": "the-gi-hat",
    "src": "/the-gi-hat/the-gi-hat-3.jpg",
    "alt": "The GI - Front View",
    "object_position": null,
    "sort_order": 0
  },
  {
    "product_id": "the-gi-hat",
    "src": "/the-gi-hat/the-gi-hat-2.jpg",
    "alt": "The GI - Three-Quarter View",
    "object_position": null,
    "sort_order": 1
  },
  {
    "product_id": "the-gi-hat",
    "src": "/the-gi-hat/the-gi-hat-1.jpg",
    "alt": "The GI - Back View",
    "object_position": null,
    "sort_order": 2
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
