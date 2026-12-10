---
date: 2023-12-22
modified: 2025-01-10
description: Create a network-restricted Translator resource, call its text translation API, and transcribe WAV audio with the Speech SDK.
tags:
- Tech
- Cloud
---

# Cognitive Services

## Text Translation

Create a `TextTranslation` resource in public Azure. Sign in and select the subscription first as described in [Azure PowerShell](../scripts/az-powershell.md). Change the globally unique account/subdomain name and replace `YOUR_PUBLIC_EGRESS_IP` with the public outbound IP of the machine making translation requests.

``` ps1
Import-Module Az.CognitiveServices
$resourceGroup = "rg-Translate"
$AccountName = "youruniquetranslatorname"
$clientIp = "YOUR_PUBLIC_EGRESS_IP"

New-AzResourceGroup -Name $resourceGroup -Location westeurope -ErrorAction Stop
New-AzCognitiveServicesAccount -ResourceGroupName $resourceGroup -Name $AccountName `
    -Type TextTranslation -SkuName F0 -Location westeurope -CustomSubdomainName $AccountName `
    -NetworkRuleSet @{DefaultAction='Deny'} -ErrorAction Stop
Add-AzCognitiveServicesAccountNetworkRule -ResourceGroupName $resourceGroup -Name $AccountName `
    -IpAddressOrRange $clientIp -ErrorAction Stop

$account = Get-AzCognitiveServicesAccount -ResourceGroupName $resourceGroup -Name $AccountName -ErrorAction Stop
$env:TRANSLATOR_KEY = (Get-AzCognitiveServicesAccountKey -ResourceGroupName $resourceGroup -Name $AccountName -ErrorAction Stop).Key1
$env:TRANSLATOR_REGION = $account.Location
$env:TRANSLATOR_ENDPOINT = "https://$AccountName.cognitiveservices.azure.com/translator/text/v3.0"
```

`DefaultAction='Deny'` makes the allowlist effective; adding an IP rule alone does not restrict a resource whose default action is Allow. Selected networks require the **custom endpoint**, not `https://api.cognitive.microsofttranslator.com`. The F0 free tier is subject to availability and account limits.

Install `requests` with `python -m pip install requests`. Run the following script from the same PowerShell session, or set the three environment variables in the shell where Python runs. This example deliberately uses the supported **3.0** request format; newer API versions have a different body/query contract.

``` py
import os
import uuid

import requests


def translate(text: str) -> dict[str, str]:
    trace_id = str(uuid.uuid4())
    params = {
        "api-version": "3.0",
        "from": "en",
        "to": [
            "de", "ru", "yue", "tlh-Latn", "ko", "ku", "mn-Cyrl",
            "mn-Mong", "ne", "th", "yua", "ja", "el",
        ],
    }
    headers = {
        "Ocp-Apim-Subscription-Key": os.environ["TRANSLATOR_KEY"],
        "Ocp-Apim-Subscription-Region": os.environ["TRANSLATOR_REGION"],
        "Content-Type": "application/json",
        "X-ClientTraceId": trace_id,
    }
    url = os.environ["TRANSLATOR_ENDPOINT"].rstrip("/") + "/translate"
    response = requests.post(
        url, params=params, headers=headers, json=[{"Text": text}], timeout=30
    )
    response.raise_for_status()
    translations = response.json()[0]["translations"]
    result = {item["to"]: item["text"] for item in translations}

    print(f"ClientTraceId: {trace_id}")
    print(f"Input characters: {len(text)}")
    print(f"Input: {text}")
    for language, translated_text in result.items():
        print(f"{language}\t{translated_text}")
    return result


if __name__ == "__main__":
    translate("This is a test azure translation test!")
```

The return value maps language codes to translated strings. HTTP errors are raised before indexing the response, and the printed trace ID is the one sent with the request.

### Postman

Import the [Translator collection](_texttranslate-postman.json). Set `TRANSLATOR_ENDPOINT` to the same custom endpoint base used above, `TRANSLATOR_REGION` to the resource's region, and `TRANSLATOR_KEY` in your Postman environment. The exported collection contains no key.

The request uses POST with `api-version=3.0`, `from=en`, and repeated `to` query parameters. Set **Content-Type** to `application/json`, plus **Ocp-Apim-Subscription-Key** and **Ocp-Apim-Subscription-Region**. Its raw JSON body is:

``` json
[{"Text": "Hello, what is your name?"}]
```

Double quotes are required in JSON; Python-style single-quoted dictionaries are not a valid request body. A successful call returns HTTP `200` with a `translations` array.

References: [Translate 3.0](https://learn.microsoft.com/en-us/azure/ai-services/translator/text-translation/reference/v3/translate), [Translator firewalls](https://learn.microsoft.com/en-us/azure/ai-services/translator/how-to/use-firewalls), and [supported languages](https://learn.microsoft.com/en-us/azure/ai-services/translator/language-support).

## Speech Service

Azure offers a service to convert text to speech and speech to text. Here are some examples on how this works.

I followed this guide: <https://learn.microsoft.com/en-us/azure/ai-services/speech-service/get-started-speech-to-text>.

Here are the steps i took to make it work.

**Convert input to wav**

Use a WAV file containing 16-bit PCM, mono audio at 16 kHz. FFMPEG can convert an audio or video input:

```sh
ffmpeg -i input.mp4 -vn -acodec pcm_s16le -ar 16000 -ac 1 output.wav
```

For more options view my [FFMPEG notes](../../../tools/cli/ffmpeg.md) or visit <https://ffmpeg.org/documentation.html>

**Create a new C# project**

Install a supported [.NET SDK](https://dotnet.microsoft.com/download). VS Code and its C# extension are optional; Chocolatey and PowerShell `Install-Package` are not required. Add the Speech NuGet package **after** creating the project:

```ps1
dotnet new console -o SpeechTest
Set-Location SpeechTest
dotnet add package Microsoft.CognitiveServices.Speech
```

**Create new azure speech service resource**

I created this manually as I was too lazy to script this: <https://portal.azure.com/#create/Microsoft.CognitiveServicesAllInOne>.

Use a Speech-capable Azure AI services resource, or a dedicated Speech resource. Use its key and region, not the Translator resource's key. In the shell where you run the project:

```ps1
$env:SPEECH_KEY = "YOUR_SPEECH_KEY"
$env:SPEECH_REGION = "westeurope"
```

**Code of Program.cs**

The program is kept simple and based on Microsoft's example. Place `output.wav` in the project directory and replace `Program.cs`. It appends final recognized sentences to `Output.txt` and finishes automatically at end-of-file or cancellation.

```csharp
using System;
using System.IO;
using System.Threading.Tasks;
using Microsoft.CognitiveServices.Speech;
using Microsoft.CognitiveServices.Speech.Audio;

namespace SpeechTest
{
    class Program
    {
        static async Task Main(string[] args)
        {
            var key = Environment.GetEnvironmentVariable("SPEECH_KEY")
                ?? throw new InvalidOperationException("SPEECH_KEY is not set.");
            var region = Environment.GetEnvironmentVariable("SPEECH_REGION")
                ?? throw new InvalidOperationException("SPEECH_REGION is not set.");
            var speechConfig = SpeechConfig.FromSubscription(key, region);
            speechConfig.SpeechRecognitionLanguage = "de-DE";
            using var audioConfig = AudioConfig.FromWavFileInput("output.wav");
            using var recognizer = new SpeechRecognizer(speechConfig, audioConfig);
            var completed = new TaskCompletionSource<bool>(
                TaskCreationOptions.RunContinuationsAsynchronously);

            recognizer.Recognizing += (s, e) =>
                Console.WriteLine($"RECOGNIZING: Text={e.Result.Text}");
            recognizer.Recognized += (s, e) =>
            {
                if (e.Result.Reason == ResultReason.RecognizedSpeech)
                {
                    Console.WriteLine($"Final result: {e.Result.Text}");
                    try
                    {
                        File.AppendAllText("Output.txt", e.Result.Text + Environment.NewLine);
                    }
                    catch (Exception error) when (error is IOException or UnauthorizedAccessException)
                    {
                        completed.TrySetException(error);
                    }
                }
                else if (e.Result.Reason == ResultReason.NoMatch)
                {
                    Console.WriteLine("NOMATCH: Speech could not be recognized.");
                }
            };
            recognizer.Canceled += (s, e) =>
            {
                Console.Error.WriteLine($"CANCELED: {e.Reason}, {e.ErrorCode}, {e.ErrorDetails}");
                if (e.Reason == CancellationReason.Error)
                {
                    completed.TrySetException(new InvalidOperationException(
                        $"Speech recognition failed: {e.ErrorCode}: {e.ErrorDetails}"));
                }
                else
                {
                    completed.TrySetResult(true);
                }
            };
            recognizer.SessionStopped += (s, e) => completed.TrySetResult(true);

            await recognizer.StartContinuousRecognitionAsync().ConfigureAwait(false);
            try
            {
                await completed.Task.ConfigureAwait(false);
            }
            finally
            {
                await recognizer.StopContinuousRecognitionAsync().ConfigureAwait(false);
            }
        }
    }
}
```

Run the code with:

```ps1
dotnet run
```

`Recognizing` reports partial hypotheses, which can change as more audio arrives. `Recognized` reports final results. The historical screenshot shows a German Nils Holgersson story:

![speechtotext](_speechtotext.webp)
