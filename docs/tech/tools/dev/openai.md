---
date: 2023-12-22
modified: 2023-12-22
description: Check OpenAI API authentication and make an optional Responses API text request.
tags:
- Tech
- Tools
---

# OpenAI

Use an API key from the intended OpenAI project, provided as `OPENAI_API_KEY` in your environment or secret manager. Do not paste it into source files, command history, screenshots, or verbose request logs. A ChatGPT subscription does not by itself provide API billing or credits.

The examples use **Bash** and a recent curl with `--fail-with-body` (7.76+). On Windows, use Bash for these quoting examples; PowerShell's `curl` can be an alias rather than the native executable.

First check authentication without generating tokens:

```sh
: "${OPENAI_API_KEY:?Set OPENAI_API_KEY in your environment}"
curl --fail-with-body --show-error https://api.openai.com/v1/models \
  -H "Authorization: Bearer ${OPENAI_API_KEY}"
```

A successful response is a JSON model list (`data`). This checks access to that endpoint, not generation permissions, available quota, or support for a particular API/model combination.

For an **optional, billable** text-generation test, replace `YOUR_AVAILABLE_MODEL` with a current model available to your project that supports the [Responses API](https://developers.openai.com/api/docs/guides/text):

```sh
: "${OPENAI_API_KEY:?Set OPENAI_API_KEY in your environment}"
curl --fail-with-body --show-error https://api.openai.com/v1/responses \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer ${OPENAI_API_KEY}" \
  -d '{"model":"YOUR_AVAILABLE_MODEL","input":"Say hello in one sentence.","max_output_tokens":1024,"store":false}'
```

Inspect `status` and the `output` array for message content of type `output_text`. Do not assume `output[0]` is always a message; it may contain reasoning or tool items. Some SDKs provide an `output_text` convenience property that is not a top-level REST response field. An `incomplete` response can mean the output budget was exhausted, including reasoning tokens.

The old `text-davinci-003` example is retired; simply substituting a modern model into `/v1/completions` is not a migration. Check [current models](https://developers.openai.com/api/docs/models) and [deprecations](https://developers.openai.com/api/docs/deprecations).

For failures, inspect the returned JSON error: `401` commonly indicates an invalid/missing key, `403` an access restriction, `404` an unavailable model/resource, and `429` a rate limit or exhausted quota. Do not repeatedly retry exhausted billing quota. `store:false` disables storage for later API retrieval; it is not a guarantee of zero retention under every data policy.
