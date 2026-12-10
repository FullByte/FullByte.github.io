---
date: 2023-12-22
modified: 2023-12-22
description: Redeem Microsoft partner cloud benefits and assign Microsoft 365 licenses to users or groups.
tags:
- Tech
- Cloud
---

# Licensing

## Redeem Partner Cloud Benefits

The **Microsoft Partner Network (MPN)** is now the **Microsoft AI Cloud Partner Program**. The redemption flow depends on the benefit and when the parent offer was purchased.

### Modernized Redemption

1. Sign in to [Partner Center](https://partner.microsoft.com/dashboard) with the **Microsoft AI Cloud Partner Program partner admin** role.
2. Open **Benefits > Cloud services** and select the benefit.
3. Confirm the eligible billing profile and select **Redeem**. This places a no-cost order within Partner Center; no product key is required.
4. Check **Billing > Your products** in the [Microsoft 365 admin center](https://admin.microsoft.com).

These benefits are tied to the partner's purchase MCA billing account and eligible associated tenants. Their expiry aligns with the membership offer end date, not a fresh 12 months from redemption.

### Legacy Key-Based Redemption

Benefits from older offers can still display **Get Keys**. In that case, retrieve the key in Partner Center and follow the benefit's activation instructions. The [Microsoft key registration service](https://signup.microsoft.com/productkeystart) remains relevant to the legacy flow: use the intended tenant's authorized administrator account and choose whether to add licenses or extend an eligible subscription.

Azure credits and on-premises software benefits have their own redemption procedures; the cloud-license steps above do not apply to every partner benefit.

## Assign Licenses

Use the **Microsoft 365 admin center**, rather than the old Azure AD portal assignment screens. A **License Administrator** or **User Administrator** can assign user licenses.

For a user, open **Users > Active users**, select the user, and use **Licenses and apps**. Alternatively, open **Billing > Licenses**, select the product, and choose **Assign licenses** for users or groups.

Set each user's usage location and check available seats and service-plan compatibility. Group-based licensing processes direct members, not nested groups; review **Errors & issues** on the product page if assignment fails.

Sources: [partner cloud benefits](https://learn.microsoft.com/en-us/partner-center/benefits/cloud-services), [user licensing](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/assign-licenses-to-users), and [group licensing](https://learn.microsoft.com/en-us/microsoft-365/admin/manage/manage-group-licenses).
