<div align="center">

# Agentic OS (हिन्दी)

**आप CEO हैं। आपकी पूरी कंपनी AI है।**

एक repository। एक इंसान। चौदह AI एजेंट्स। छह AI प्रोवाइडर।

[English](README.md) | हिन्दी

</div>

---

## Agentic OS क्या है?

Agentic OS एक **Agentic Operating System** है: आप (इंसान CEO) एक लक्ष्य (goal) बताते हैं, और एक पूरी वर्चुअल कंपनी - जिसका हर कर्मचारी AI एजेंट है - उसे छोटे-छोटे कामों में बाँटकर, डिपार्टमेंट-वाइज़ पूरा करती है और आपको executive report देती है।

प्रेरणा: [OneManCompany](https://github.com/1mancompany/OneManCompany), [auto-company](https://github.com/nicepkg/auto-company), [Autonomous-Company](https://github.com/MaxMiksa/Autonomous-Company) और [paperclip](https://github.com/paperclipai/paperclip) - लेकिन मल्टी-प्रोवाइडर, लोकल मॉडल और वेब डैशबोर्ड के साथ, सब कुछ एक ही रिपो में।

## कंपनी का ढाँचा

CEO: **आप**। 5 डिपार्टमेंट्स में 14 AI एजेंट्स:

| एजेंट | डिपार्टमेंट | ज़िम्मेदारी |
| --- | --- | --- |
| CTO | Engineering | तकनीकी योजना बनाना |
| Software Engineer | Engineering | प्रोडक्शन-क्वालिटी कोड |
| DevOps Engineer | Engineering | CI/CD, Docker, रिलीज़ |
| QA Engineer | Engineering | टेस्ट प्लान और बग रिपोर्ट |
| Product Designer | Product & Design | UX फ्लो, लेआउट, कॉपी |
| CMO | Marketing & Growth | पोज़िशनिंग और लॉन्च प्लान |
| Growth Hacker | Marketing & Growth | कम बजट के ग्रोथ experiments |
| Content Writer | Marketing & Growth | लैंडिंग कॉपी, ब्लॉग, सोशल |
| CFO | Finance & Data | बजट, प्राइसिंग, unit economics |
| Data Analyst | Finance & Data | KPI, queries, डैशबोर्ड |
| Market Researcher | Finance & Data | कॉम्पिटिटर रिसर्च (सोर्स के साथ) |
| Head of People (HR) | Operations | हायरिंग, ऑनबोर्डिंग, कल्चर |
| Legal Advisor | Operations | कॉम्प्लायंस चेकलिस्ट (कानूनी सलाह नहीं) |
| Support Lead | Operations | सपोर्ट प्लेबुक और एस्कलेशन |

पूरा org chart एक फाइल में: [`company.yaml`](company.yaml) - रोल बदलो, एजेंट जोड़ो, अपनी कंपनी खुद डिज़ाइन करो।

## AI प्रोवाइडर्स (ऑटो-फॉलबैक के साथ)

| प्रोवाइडर | Env key | डिफ़ॉल्ट मॉडल |
| --- | --- | --- |
| OpenAI | `OPENAI_API_KEY` | `gpt-4o-mini` |
| Anthropic | `ANTHROPIC_API_KEY` | `claude-sonnet-4-20250514` |
| Google Gemini | `GEMINI_API_KEY` | `gemini-2.0-flash` |
| Groq | `GROQ_API_KEY` | `llama-3.3-70b-versatile` |
| OpenRouter | `OPENROUTER_API_KEY` | `openai/gpt-4o-mini` |
| Ollama (लोकल, फ्री) | कुछ नहीं चाहिए | `llama3.1` |
| कोई भी OpenAI-compatible ऐप | `CUSTOM_BASE_URL` + `CUSTOM_API_KEY` + `CUSTOM_MODEL` | आपकी पसंद |

एक प्रोवाइडर फेल हो तो अगला अपने-आप सँभाल लेता है। बिना API key भी पूरी कंपनी Ollama से लोकल चल सकती है - बिल्कुल फ्री और प्राइवेट।

## शुरुआत (Quickstart)

```bash
git clone https://github.com/9599salman-crypto/agentic-os.git
cd agentic-os
pip install -e .

agentic-os init          # .env + company.yaml + workspace/ बनाता है
# .env में कम से कम एक API key डालें (या Ollama चलाएँ)

agentic-os delegate "मेरे SaaS के लिए लैंडिंग पेज का स्पेक और कॉपी बनाओ"
agentic-os chat          # Ava (AI Chief of Staff) से बात करें
agentic-os serve         # http://localhost:8000 पर API + डैशबोर्ड
```

फुल React डैशबोर्ड (optional):

```bash
cd dashboard && npm install && npm run build && cd ..
agentic-os serve
```

## CLI कमांड्स

| कमांड | काम |
| --- | --- |
| `agentic-os init` | प्रोजेक्ट सेटअप |
| `agentic-os status` | प्रोवाइडर स्टेटस |
| `agentic-os agents` | 14 एजेंट्स की लिस्ट |
| `agentic-os delegate "GOAL"` | पूरी कंपनी से काम कराना |
| `agentic-os chat` | Chief of Staff से चैट |
| `agentic-os standup` | हर एजेंट का आज का फोकस |
| `agentic-os board` | पुराने रन्स |
| `agentic-os serve` | API + डैशबोर्ड सर्वर |

## REST API

| Endpoint | Method | काम |
| --- | --- | --- |
| `/api/status` | GET | कंपनी, एजेंट्स, प्रोवाइडर्स, रन्स |
| `/api/chat` | POST | Ava से चैट |
| `/api/delegate` | POST | नया कंपनी रन शुरू करना |
| `/api/runs/{run_id}` | GET | रन की प्रगति और रिपोर्ट |

## डिस्क्लेमर

AI एजेंट गलतियाँ कर सकते हैं और API से पैसे लगते हैं। प्रोडक्शन में भेजने से पहले आउटपुट ज़रूर जाँचें। Legal/Finance एजेंट टेम्पलेट और सोचने का ढाँचा देते हैं - प्रोफेशनल सलाह नहीं।

## लाइसेंस

[MIT](LICENSE)
