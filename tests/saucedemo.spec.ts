import { test, expect } from '@playwright/test';

test('Login and add Sauce Labs Bolt T-Shirt to cart', async ({ page }) => {
  await page.goto('https://www.saucedemo.com/');

  await page.fill('#user-name', 'standard_user');
  await page.fill('#password', 'secret_sauce');
  await page.click('#login-button');

  const item = page.locator('.inventory_item_name', { hasText: 'Sauce Labs Bolt T-Shirt' });
  await expect(item).toHaveCount(1);

  await page.click('#add-to-cart-sauce-labs-bolt-t-shirt');
  await expect(page.locator('.shopping_cart_badge')).toHaveText('1');
});
