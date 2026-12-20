# 11 — On the Mac App Store (release 1.0.0)

2026-12-20. App Review approved the App Store edition, 1.0 with build 1.0.0 (148), after the resubmission of 2026-11-30 (report 10). App Store Connect then listed four notices on the version page. This report covers what each meant, what was changed in App Store Connect, and what is left. No code changed.

## The timeline

From **General** → **History**:

| When (+07) | Status | Set by |
|---|---|---|
| 2026-11-30 14:13 | Waiting for Review | the developer |
| 2026-12-20 03:07 | In Review | Apple |
| 2026-12-20 04:29 | Pending Developer Release: approved, with Oriel Pro | Apple |
| 2026-12-20 18:53 | Processing for Distribution, then **Ready for Distribution**: released | the developer |

## The four notices

| Notice | What it meant | What was done |
|---|---|---|
| "This app was removed from sale from the App Store. Go to Pricing and Availability to add it back to the App Store." | **App Availability** had never been set up. The price schedule covered 175 countries or regions, but availability is a separate setting, so the released version was on sale nowhere | Set up on 2026-12-20, after the release: **Specific Countries or Regions**, all 174 but China mainland, and future countries automatically. Each read **Processing to Available**, and China mainland **Not Available**; Apple says the App Store shows the change within 24 hours. Oriel Pro's own availability is "All countries or regions selected", which follows the app's. The notice is gone |
| "Update Your Age Ratings Responses: Location Sharing and Dating" | Apple added two questions: **Shared Location** (step 1, Features) and **Dating and Relationships** (step 2, Mature Themes). Answers "aren’t required until Jan 15, 2027, unless you are submitting a new app or updating other answers in that section" | Nothing yet. The questionnaire opens read-only (**View**) while the only version is released, and a new version is the user's choice. The answers, **No** and **No**, go in with the next version (`docs/APP_STORE_CONNECT.md` step 5) |
| "Security Assessment Required for China Mainland Distribution" | Under **App Compliance**, China mainland needs proof of a Security Assessment by the National Internet Security Management Service Platform for apps that distribute AI-generated content or offer end-to-end encrypted messaging | China mainland was left out of availability, so it does not apply. Apple's help page says the declarations are for apps available in China mainland, and that such an app is released everywhere else in the meantime. The row stays **Missing Info**; nothing was declared |
| "AIGC Services Declaration Required for China Mainland Distribution" | The same page asks whether the app offers AI-generated or synthetic content services in China mainland. If so, it needs the CAC filing number of each model or algorithm, and an authorization from each provider | The same: left unanswered, and not applicable outside China mainland |

**Why China mainland is left out:**
- Oriel's translation can use OpenAI, Anthropic, Google, DeepL, a local model or Apple's models, all of which generate text, so the honest answer to both questions is Yes.
- None of those providers has the CAC filings China requires, and an individual developer outside China cannot obtain them.
- Apple's help page offers one other way: answer **No** when the features "are disabled or geoblocked in China mainland". That means turning the AI providers off for China mainland, and China has other rules for apps besides.

Both ways are in `docs/APP_STORE_CONNECT.md` step 6, should China mainland be wanted later.

## Also found

- **EU Digital Services Act:** **App Compliance** records the developer as a **non-trader** for this app.
  - Selling Oriel Pro may make the developer a trader under the Act. Apple would then show the trader's contact details on the product page in the EU.
  - This is the developer's decision, made under **Business** → **Compliance**; nothing was changed.
- **The version page** still shows the age rating notice and the two China notices. They change nothing outside China mainland, and the age rating answers are due with the next version.

## What remains

1. **Within 24 hours:** Pricing and Availability → **App Availability** should read **Available** for the 174 countries or regions, and <https://apps.apple.com/app/id6829796484> should open Oriel's page.
2. **With the next version** (by 2027-01-15 if one is submitted): answer **Shared Location: No** and **Dating and Relationships: No**.
3. **The Digital Services Act:** decide whether to declare trader status.
4. **China mainland:** only if wanted, as above.
