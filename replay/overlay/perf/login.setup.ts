import { expect, test as setup } from '@playwright/test';

// The app's own first user, in a throwaway in-memory database only.
setup('log in', async ({ page }) => {
  await page.goto('/signin');
  await page.locator('input[name="username"]').fill('apollo');
  await page.locator('input[name="password"]').fill('admin');
  await page.locator('#login-submit').click();
  await expect(page.getByText('Pairrun app').first()).toBeVisible();
});
