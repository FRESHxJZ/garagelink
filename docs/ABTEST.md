# GarageLink A/B test plans

These are proposed experiments. Use Firebase Remote Config and A/B Testing to assign eligible users equally to A or B. Keep each user's assignment stable. Record exposure before measuring outcomes and compare both groups over the same period.

## US1 · Password requirements

Showing the rules before someone types may prevent failed submissions. Include new users who start email registration.

- **A** — Show requirements after a validation error.
- **B** — Display the same requirements below the password field from the start.
- **Measure** — Divide successful registrations by registration starts. Compare validation errors per start as well.

## US2 · Sign-in options

Offering a provider button may shorten sign-in. Include users who reach Login on a supported device.

- **A** — Offer email and password plus a registration link.
- **B** — Keep those controls and add Google and Apple sign-in.
- **Measure** — Compare the share of login visitors who sign in, time to success, method selection, abandoned attempts and new registrations.

## US3 · Optional profile setup

Allowing new users to defer setup may help them reach Home sooner.

- **A** — Require profile setup.
- **B** — Add a **Skip for now** button that opens Home.
- **Measure** — Compare the share of new accounts reaching Home. Prefer B only if more reach Home and the share with completed profiles after seven days does not decline.

## US4 · Filter placement

Visible filters may help buyers refine a search. Use the proposed `filterLayout` parameter for visitors to Home. Keep the available filters identical.

- **A** — Place labeled chips under the search bar. Each opens its options in a bottom sheet.
- **B** — Use a single icon to open a side panel with Apply and Clear controls.
- **Measure** — Divide unique visitors who apply a filter by unique visitors exposed to each layout. Compare time to the first filtered result.

## US4 · Listings on wide screens

A grid may reduce scrolling when buyers compare parts. Include only screens wide enough to show multiple cards legibly.

- **A** — Display one listing per row.
- **B** — Display multiple cards per row with the same details and sort order.
- **Measure** — Compare time to the first listing opened, scrolling time, listings opened per session and return visits.
