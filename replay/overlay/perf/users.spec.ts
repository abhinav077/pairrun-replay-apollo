import { expect, test } from '@playwright/test';

test('users', async ({ page }) => {
  await test.step('open', async () => {
    await page.goto('/user-manage.html');
    await expect(page.getByText('pairrun-user-20').first()).toBeVisible();
  });
});
