# Papercups Bağımlılık Güncellemeleri

Bu fork, orijinal Papercups projesinin tüm bağımlılıklarını güncel versiyonlara yükseltir.

## Önemli Değişiklikler

### Frontend Güncellemeleri

#### Ana Kütüphaneler
- **React**: 16.13.1 → 18.3.1
- **React DOM**: 16.13.1 → 18.3.1
- **TypeScript**: 3.9.7 → 5.7.2
- **Node.js**: 12.18.3 → 22.13.0

#### UI Framework
- **Ant Design**: 4.3.5 → 5.22.6 (BREAKING CHANGE)

#### Routing
- **React Router DOM**: 5.2.0 → 6.28.0 (BREAKING CHANGE)

#### Diğer Önemli Güncellemeler
- **@sentry/react**: 5.20.1 → 8.43.0
- **@stripe/react-stripe-js**: 1.1.2 → 5.2.0
- **@stripe/stripe-js**: 1.9.0 → 8.1.0
- **@monaco-editor/react**: 4.2.1 → 4.6.0
- **dayjs**: 1.9.1 → 1.11.13
- **lodash**: 4.17.21 (güvenlik güncellemeleri ile)
- **logrocket**: 1.0.10 → 9.0.0
- **posthog-js**: 1.4.4 → 1.187.2
- **query-string**: 6.13.1 → 9.1.1
- **react-markdown**: 4.3.1 → 9.0.1
- **react-syntax-highlighter**: 12.2.1 → 15.6.1
- **recharts**: 1.8.5 → 2.15.0
- **sanitize-html**: 2.4.0 → 2.13.1
- **superagent**: 5.3.1 → 10.2.0
- **rrweb**: 0.9.7 → 2.0.0-alpha.18
- **rrweb-player**: 0.6.2 → 2.0.0-alpha.18

#### Dev Dependencies
- **husky**: 4.2.5 → 9.1.7
- **lint-staged**: 10.2.11 → 15.2.11
- **prettier**: 2.0.5 → 3.4.2
- **react-scripts**: 3.4.1 → 5.0.1

#### TypeScript Konfigürasyonu
- `jsx`: "react" → "react-jsx" (React 18 için)
- `target`: "es5" → "ES2020"
- `moduleResolution`: "node" → "bundler"

### Backend Güncellemeleri (Önerilen)

#### Elixir & Erlang
- **Erlang**: 23.0.3 → 27.1.2
- **Elixir**: 1.11.3 → 1.17.3
- **PostgreSQL**: 12.3 → 17.2

#### Phoenix Framework
- **Phoenix**: 1.5.5 → 1.7.18 (BREAKING CHANGE)
- **Phoenix Ecto**: 4.1 → 4.6
- **Phoenix Live Dashboard**: 0.2.0 → 0.8
- **Phoenix View**: Yeni bağımlılık (Phoenix 1.7+ için gerekli)

#### Database
- **Ecto SQL**: 3.4 → 3.12
- **Postgrex**: 0.x → 0.19
- **Scrivener Ecto**: 2.0 → 2.7
- **Paginator**: 1.0.3 → 1.2

#### Authentication
- **Pow**: 1.0.18 → 1.0.39
- **Joken**: 2.0 → 2.6
- **OAuth2**: 0.9 → 2.1

#### HTTP & API
- **Tesla**: 1.3 → 1.12
- **Hackney**: 1.17 → 1.20
- **Jason**: 1.0 → 1.4
- **Corsica**: 1.0 → 2.1

#### Email
- **Swoosh**: 1.0 → 1.16
- **Gen SMTP**: 0.13 → 1.2
- **Mail**: 0.2 → 0.3

#### AWS Services
- **Ex AWS**: 2.1 → 2.5
- **Ex AWS S3**: 2.0 → 2.5
- **Ex AWS Lambda**: 2.0 → 2.3
- **Ex AWS SES**: 2.0 → 2.5

#### Integrations
- **Stripity Stripe**: 2.0 → 3.2
- **Google API Gmail**: 0.13 → 0.50

#### Background Jobs
- **Oban**: 2.1.0 → 2.18

#### Monitoring
- **Sentry**: 8.0.0 → 10.9
- **AppSignal Phoenix**: 2.0.0 → 2.3
- **Telemetry Metrics**: 0.4 → 1.0
- **Telemetry Poller**: 0.4 → 1.1

#### Utilities
- **Gettext**: 0.11 → 0.26
- **Tzdata**: 1.0.5 → 1.1
- **Floki**: 0.30.0 → 0.36
- **Ex JSON Schema**: 0.5 → 0.10

#### Development Tools
- **Credo**: 1.4 → 1.7
- **Dialyxir**: 1.0 → 1.4
- **Ex Machina**: 2.4 → 2.8
- **Mock**: 0.3.0 → 0.3.8
- **Mix Test Watch**: 1.0 → 1.2

## Breaking Changes ve Gerekli Kod Değişiklikleri

### 1. React 18 Güncellemeleri

#### React DOM Render API
**Eski:**
```javascript
import ReactDOM from 'react-dom';
ReactDOM.render(<App />, document.getElementById('root'));
```

**Yeni:**
```javascript
import { createRoot } from 'react-dom/client';
const root = createRoot(document.getElementById('root'));
root.render(<App />);
```

#### TypeScript JSX
`tsconfig.json` dosyasında `"jsx": "react-jsx"` olarak güncellendi. Artık `import React from 'react'` satırı gerekli değil.

### 2. React Router v6 Değişiklikleri

#### Switch → Routes
**Eski:**
```javascript
import { Switch, Route } from 'react-router-dom';
<Switch>
  <Route path="/home" component={Home} />
</Switch>
```

**Yeni:**
```javascript
import { Routes, Route } from 'react-router-dom';
<Routes>
  <Route path="/home" element={<Home />} />
</Routes>
```

#### useHistory → useNavigate
**Eski:**
```javascript
import { useHistory } from 'react-router-dom';
const history = useHistory();
history.push('/home');
```

**Yeni:**
```javascript
import { useNavigate } from 'react-router-dom';
const navigate = useNavigate();
navigate('/home');
```

#### Redirect → Navigate
**Eski:**
```javascript
import { Redirect } from 'react-router-dom';
<Redirect to="/home" />
```

**Yeni:**
```javascript
import { Navigate } from 'react-router-dom';
<Navigate to="/home" replace />
```

### 3. Ant Design v5 Değişiklikleri

#### Form.create Kaldırıldı
**Eski:**
```javascript
const MyForm = Form.create()(MyComponent);
```

**Yeni:**
```javascript
const [form] = Form.useForm();
<Form form={form}>...</Form>
```

#### Icon Import Değişikliği
**Eski:**
```javascript
import { Icon } from 'antd';
<Icon type="user" />
```

**Yeni:**
```javascript
import { UserOutlined } from '@ant-design/icons';
<UserOutlined />
```

#### moment → dayjs
Ant Design v5, moment.js yerine dayjs kullanır. DatePicker ve ilgili bileşenler artık dayjs nesneleri bekler.

### 4. Phoenix 1.7 Değişiklikleri

#### Phoenix.View Ayrı Paket
Phoenix 1.7'de `Phoenix.View` ayrı bir paket haline geldi:
```elixir
{:phoenix_view, "~> 2.0"}
```

#### Compilers Değişikliği
`mix.exs` dosyasında `:gettext` ve `:phoenix_swagger` compiler'ları kaldırıldı. Phoenix 1.7+ bunları otomatik yönetir.

**Eski:**
```elixir
compilers: [:phoenix, :gettext] ++ Mix.compilers() ++ [:phoenix_swagger]
```

**Yeni:**
```elixir
compilers: [:phoenix] ++ Mix.compilers()
```

#### Router Helpers
Phoenix 1.7'de `*_path` ve `*_url` helper'ları verified routes ile değiştirildi:

**Eski:**
```elixir
Routes.user_path(conn, :show, user)
```

**Yeni:**
```elixir
~p"/users/#{user}"
```

## Kurulum Talimatları

### Frontend

```bash
cd assets
npm install --legacy-peer-deps
npm run build
```

**Not:** `--legacy-peer-deps` bayrağı, Papercups'a özel paketlerin (@papercups-io/*) React 18 ile uyumluluğu için gereklidir.

### Backend

```bash
# Elixir ve Erlang'ı asdf ile yükleyin
asdf install erlang 27.1.2
asdf install elixir 1.17.3-otp-27

# Bağımlılıkları yükleyin
mix deps.get
mix deps.compile

# Veritabanını oluşturun
mix ecto.setup
```

### Docker

Dockerfile güncellenmesi gerekebilir:

```dockerfile
FROM elixir:1.17.3-alpine as builder
# ... rest of the Dockerfile
```

## Test Etme

### Frontend Testleri
```bash
cd assets
npm test
```

### Backend Testleri
```bash
mix test
```

## Bilinen Sorunlar

1. **@papercups-io paketleri**: Bu paketler React 16 için yazılmış. `--legacy-peer-deps` ile yükleniyor ancak runtime'da sorun çıkarabilir. Gerekirse bu paketleri fork edip güncellemek gerekebilir.

2. **Phoenix Swagger**: Phoenix 1.7 ile uyumluluğu test edilmeli. Alternatif olarak OpenAPI Spex kullanılabilir.

3. **Deprecated npm paketleri**: react-scripts 5.0.1 hala bazı eski paketlere bağımlı. Vite veya Next.js'e geçiş düşünülebilir.

## Güvenlik Güncellemeleri

Tüm bilinen güvenlik açıkları olan paketler güncellenmiştir:
- lodash güvenlik yamaları
- minimist güvenlik yamaları
- Diğer transitive dependency'lerdeki güvenlik sorunları

Güncel güvenlik durumunu kontrol etmek için:
```bash
cd assets
npm audit
```

## Performans İyileştirmeleri

- React 18'in concurrent features desteği
- Phoenix 1.7'nin geliştirilmiş WebSocket performansı
- Elixir 1.17'nin JIT derleyici iyileştirmeleri
- PostgreSQL 17'nin query optimizer iyileştirmeleri

## Sonraki Adımlar

1. Tüm kod tabanını React Router v6 API'sine göre güncelleyin
2. Ant Design v5 API'sine göre tüm form ve icon kullanımlarını güncelleyin
3. Phoenix 1.7 verified routes'a geçin
4. Kapsamlı entegrasyon testleri yazın
5. Production ortamında test edin

## Katkıda Bulunma

Bu fork aktif olarak geliştirilmektedir. Katkılarınızı bekliyoruz!

## Lisans

MIT License - Orijinal Papercups projesi ile aynı

