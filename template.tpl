___TERMS_OF_SERVICE___

By creating or modifying this file you agree to Google Tag Manager's Community
Template Gallery Developer Terms of Service available at
https://developers.google.com/tag-manager/gallery-tos (or such other URL as
Google may provide), as modified from time to time.


___INFO___

{
  "type": "TAG",
  "id": "cvt_temp_public_id",
  "version": 1,
  "securityGroups": [],
  "displayName": "Rivil Consent",
  "categories": [
    "PRIVACY",
    "TAG_MANAGEMENT"
  ],
  "brand": {
    "id": "brand_dummy",
    "displayName": "Rivil"
  },
  "description": "Cookie banner with Google Consent Mode v2. Sets the default consent state (denied) before any other tag and loads the Rivil Consent banner for your site key.",
  "containerContexts": [
    "WEB"
  ]
}


___TEMPLATE_PARAMETERS___

[
  {
    "type": "TEXT",
    "name": "siteKey",
    "displayName": "Site key",
    "simpleValueType": true,
    "valueValidators": [
      {
        "type": "NON_EMPTY"
      },
      {
        "type": "REGEX",
        "args": [
          "^[A-Za-z0-9_-]{6,80}$"
        ],
        "errorMessage": "Paste the site key from the Rivil Consent admin, without the address or .js"
      }
    ],
    "help": "The key of your site in the Rivil Consent admin (starts with sk_). The site domain must be in the domain list there."
  },
  {
    "type": "TEXT",
    "name": "waitForUpdate",
    "displayName": "wait_for_update (ms)",
    "simpleValueType": true,
    "defaultValue": "500",
    "valueValidators": [
      {
        "type": "NON_NEGATIVE_NUMBER"
      }
    ],
    "help": "How long Google tags wait for the visitor's saved choice before firing. 500 is the usual value."
  },
  {
    "type": "CHECKBOX",
    "name": "adsDataRedaction",
    "checkboxText": "Redact ads data while ad_storage is denied (ads_data_redaction)",
    "simpleValueType": true,
    "defaultValue": true
  },
  {
    "type": "CHECKBOX",
    "name": "urlPassthrough",
    "checkboxText": "Pass ad click information in URLs (url_passthrough)",
    "simpleValueType": true,
    "defaultValue": false
  }
]


___SANDBOXED_JS_FOR_WEB_TEMPLATE___

const setDefaultConsentState = require('setDefaultConsentState');
const gtagSet = require('gtagSet');
const injectScript = require('injectScript');
const encodeUriComponent = require('encodeUriComponent');
const makeInteger = require('makeInteger');
const updateConsentState = require('updateConsentState');
const getCookieValues = require('getCookieValues');
const decodeUriComponent = require('decodeUriComponent');
const getType = require('getType');
const JSON = require('JSON');

const wait = makeInteger(data.waitForUpdate);

// Starea implicită trebuie scrisă aici, la Consent Initialization, înaintea oricărei alte etichete.
setDefaultConsentState({
  ad_storage: 'denied',
  ad_user_data: 'denied',
  ad_personalization: 'denied',
  analytics_storage: 'denied',
  functionality_storage: 'denied',
  personalization_storage: 'denied',
  security_storage: 'granted',
  wait_for_update: wait >= 0 ? wait : 500
});

if (data.adsDataRedaction) gtagSet({ads_data_redaction: true});
if (data.urlPassthrough) gtagSet({url_passthrough: true});

// Alegerea salvată se aplică imediat, înainte de GTM, ca etichetele din Initialization să o vadă.
// Scriptul o verifică apoi (revizie, expirare) și o corectează dacă nu mai e valabilă.
const raw = getCookieValues('rivil_consent')[0];
const saved = raw ? JSON.parse(decodeUriComponent(raw)) : undefined;
if (saved && getType(saved.c) === 'array') {
  const has = function (k) { return saved.c.indexOf(k) !== -1 ? 'granted' : 'denied'; };
  updateConsentState({
    ad_storage: has('marketing'),
    ad_user_data: has('marketing'),
    ad_personalization: has('marketing'),
    analytics_storage: has('analytics'),
    functionality_storage: has('preferences'),
    personalization_storage: has('preferences')
  });
}

// Bannerul, alegerea salvată și actualizările vin din script; `implementation=gtm` îi spune că default-ul e deja scris.
const url = 'https://consent.rivil.app/s/' + encodeUriComponent(data.siteKey) + '.js?implementation=gtm';
injectScript(url, data.gtmOnSuccess, data.gtmOnFailure, 'rivilConsent');


___WEB_PERMISSIONS___

[
  {
    "instance": {
      "key": {
        "publicId": "access_consent",
        "versionId": "1"
      },
      "param": [
        {
          "key": "consentTypes",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_storage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_user_data"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "ad_personalization"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "analytics_storage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "functionality_storage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "personalization_storage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              },
              {
                "type": 3,
                "mapKey": [
                  {
                    "type": 1,
                    "string": "consentType"
                  },
                  {
                    "type": 1,
                    "string": "read"
                  },
                  {
                    "type": 1,
                    "string": "write"
                  }
                ],
                "mapValue": [
                  {
                    "type": 1,
                    "string": "security_storage"
                  },
                  {
                    "type": 8,
                    "boolean": false
                  },
                  {
                    "type": 8,
                    "boolean": true
                  }
                ]
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "get_cookies",
        "versionId": "1"
      },
      "param": [
        {
          "key": "cookieAccess",
          "value": {
            "type": 1,
            "string": "specific"
          }
        },
        {
          "key": "cookieNames",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "rivil_consent"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "write_data_layer",
        "versionId": "1"
      },
      "param": [
        {
          "key": "keyPatterns",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "ads_data_redaction"
              },
              {
                "type": 1,
                "string": "url_passthrough"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  },
  {
    "instance": {
      "key": {
        "publicId": "inject_script",
        "versionId": "1"
      },
      "param": [
        {
          "key": "urls",
          "value": {
            "type": 2,
            "listItem": [
              {
                "type": 1,
                "string": "https://consent.rivil.app/s/*"
              }
            ]
          }
        }
      ]
    },
    "clientAnnotations": {
      "isEditedByUser": true
    },
    "isRequired": true
  }
]


___TESTS___

scenarios:
- name: Sets the default state and loads the script
  code: |-
    const mockData = {siteKey: 'sk_test1234', waitForUpdate: '500', adsDataRedaction: true, urlPassthrough: false};

    let defaultState;
    mock('setDefaultConsentState', (s) => { defaultState = s; });
    mock('gtagSet', () => {});
    let loaded;
    mock('injectScript', (u, ok) => { loaded = u; ok(); });
    mock('getCookieValues', () => ['%7B%22c%22%3A%5B%22necessary%22%2C%22analytics%22%5D%7D']);
    let updated;
    mock('updateConsentState', (s) => { updated = s; });

    runCode(mockData);

    assertThat(updated.analytics_storage).isEqualTo('granted');
    assertThat(updated.ad_storage).isEqualTo('denied');

    assertThat(defaultState.ad_storage).isEqualTo('denied');
    assertThat(defaultState.security_storage).isEqualTo('granted');
    assertThat(defaultState.wait_for_update).isEqualTo(500);
    assertThat(loaded).isEqualTo('https://consent.rivil.app/s/sk_test1234.js?implementation=gtm');
    assertApi('gtmOnSuccess').wasCalled();


___NOTES___

Created for Rivil Consent. Use with the trigger "Consent Initialization - All Pages".
