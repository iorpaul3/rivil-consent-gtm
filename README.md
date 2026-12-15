# Rivil Consent for Google Tag Manager

A Google Tag Manager tag template for [Rivil Consent](https://consent.rivil.app), a cookie banner with Google Consent Mode v2.

The tag runs on the **Consent Initialization - All Pages** trigger. It:

1. Sets the default consent state (everything denied, `security_storage` granted) before any other tag.
2. Applies the visitor's saved choice from the `rivil_consent` cookie right away, so returning visitors do not wait for the banner script.
3. Loads the banner script for your site key, which shows the banner and sends later consent updates.

## Setup

1. Create a site in the Rivil Consent admin and add your domain to its domain list.
2. In GTM, go to Templates, Tag Templates, search the gallery for "Rivil Consent" (or import `template.tpl` with the menu, Import).
3. Create a tag from the template and paste your site key (starts with `sk_`).
4. Set the trigger to **Consent Initialization - All Pages**.
5. Remove any Custom HTML tag that loaded the banner before.

## Notes

- Tags that are not from Google need "Additional consent checks" on each tag.
- The default state is fixed by the template. Region rules and other Consent Mode settings from the admin apply only when you install the script directly in the page `<head>`.
- Permissions used: read and write the consent state, read the `rivil_consent` cookie, write `ads_data_redaction` and `url_passthrough` to the data layer, inject scripts from `https://consent.rivil.app/s/*`.

## License

Apache License 2.0.
