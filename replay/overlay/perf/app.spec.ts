import { expect, test } from '@playwright/test';

test('app', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/config.html#/appid=pairrun-01');
    await expect(page.getByText('setting.20').first()).toBeVisible();
  });
});
