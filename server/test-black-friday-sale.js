const assert = require('assert');
const {
  ACTIVE_SALE,
  isSaleActive,
  getSalePrice,
  resolveItemPrice,
  areCouponsAllowed,
} = require('./sale');
const { calculateOrderTotals } = require('./coupons');
const {
  FRT_PRODUCT_ID,
  getDealerUnitPrice,
  calculateDealerOrderTotals,
} = require('./dealerPricing');
const catalog = require('../shared/dealerCatalog.json');

async function run() {
  // 1. Sale is inactive and coupons are re-enabled
  assert.strictEqual(ACTIVE_SALE.active, false);
  assert.strictEqual(isSaleActive(), false);
  assert.strictEqual(areCouponsAllowed(), true);

  // 2. All retail items resolve to regular catalog prices
  assert.strictEqual(resolveItemPrice({ productId: 'thompson-blow-back-trigger', quantity: 1 }), 275);
  assert.strictEqual(resolveItemPrice({ productId: 'thompson-charging-handle', quantity: 1 }), 38);
  assert.strictEqual(resolveItemPrice({ productId: 'thompson-top-charging-handle', quantity: 1 }), 40);
  assert.strictEqual(resolveItemPrice({ productId: 'upgraded-sear-block', quantity: 1 }), 62);
  assert.strictEqual(resolveItemPrice({ productId: 'thompson-gun-mat', quantity: 1 }), 36);
  assert.strictEqual(resolveItemPrice({ productId: 'chicago-typewriter-cap', quantity: 1 }), 32);
  assert.strictEqual(resolveItemPrice({ productId: 'public-enemy-hat', quantity: 1 }), 32);
  assert.strictEqual(resolveItemPrice({ productId: 'desert-rat-hat', quantity: 1 }), 32);
  assert.strictEqual(resolveItemPrice({ productId: 'the-gi-hat', quantity: 1 }), 32);
  assert.strictEqual(getSalePrice(275, 'thompson-blow-back-trigger'), undefined);

  // 3. Regular retail checkout totals (no coupon)
  const regularRetail = await calculateOrderTotals(
    [
      { productId: 'thompson-blow-back-trigger', quantity: 1 },
      { productId: 'public-enemy-hat', quantity: 1 },
    ],
    null,
    catalog.CATALOG_PRICES
  );
  assert.strictEqual(regularRetail.subtotal, 307);
  assert.strictEqual(regularRetail.shipping, 0);
  assert.strictEqual(regularRetail.discount, 0);
  assert.strictEqual(regularRetail.total, 307);

  // 4. Coupons work again when sale is inactive
  const withCoupon = await calculateOrderTotals(
    [{ productId: 'thompson-blow-back-trigger', quantity: 1 }],
    'KXFVETS2026',
    catalog.CATALOG_PRICES
  );
  assert.strictEqual(withCoupon.couponBlocked, undefined);
  assert.strictEqual(withCoupon.subtotal, 275);
  assert.strictEqual(withCoupon.discount, 41.25);
  assert.strictEqual(withCoupon.total, 233.75);

  // 5. Dealer pricing remains unchanged
  assert.strictEqual(getDealerUnitPrice(FRT_PRODUCT_ID, 1), 231);
  assert.strictEqual(getDealerUnitPrice(FRT_PRODUCT_ID, 10), 220);
  assert.strictEqual(getDealerUnitPrice('thompson-gun-mat', 0), 34.2);
  assert.strictEqual(getDealerUnitPrice('thompson-charging-handle', 0), 36.1);

  const dealerOrder = calculateDealerOrderTotals([
    { productId: FRT_PRODUCT_ID, quantity: 2 },
    { productId: 'thompson-gun-mat', quantity: 1 },
    { productId: 'thompson-top-charging-handle', quantity: 1 },
  ]);
  assert.strictEqual(dealerOrder.subtotal, 231 * 2 + 34.2 + 38);
  assert.strictEqual(dealerOrder.shipping, 0);
  assert.strictEqual(dealerOrder.total, 534.2);

  console.log('✅ Regular pricing & inactive sale tests passed');
}

run().catch((err) => {
  console.error('❌ Sale tests failed:', err);
  process.exit(1);
});
