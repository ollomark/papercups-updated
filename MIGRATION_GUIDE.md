# React Router v6 Migration Guide

Bu dosya, Papercups projesinde React Router v5'ten v6'ya geçiş için yapılması gereken değişiklikleri içerir.

## Otomatik Değişiklikler

Aşağıdaki değişiklikler zaten uygulanmıştır:

### 1. Ana App.tsx
- `Switch` → `Routes`
- `Route component={Component}` → `Route element={<Component />}`
- `Redirect` → `Navigate`
- `RouteComponentProps` kaldırıldı

### 2. EditCustomerDetailsModal.tsx
- `useHistory` → `useNavigate`
- `history.push()` → `navigate()`

## Manuel Değişiklikler Gerekli

Aşağıdaki dosyalarda manuel değişiklik yapılması gerekebilir:

### useHistory Kullanımları

Tüm `useHistory` kullanımlarını `useNavigate` ile değiştirin:

```bash
# Tüm useHistory kullanımlarını bulun
grep -r "useHistory" assets/src/ --include="*.tsx" --include="*.ts"
```

**Eski:**
```typescript
import { useHistory } from 'react-router-dom';
const history = useHistory();
history.push('/path');
history.replace('/path');
history.goBack();
```

**Yeni:**
```typescript
import { useNavigate } from 'react-router-dom';
const navigate = useNavigate();
navigate('/path');
navigate('/path', { replace: true });
navigate(-1);
```

### withRouter HOC

`withRouter` artık mevcut değil. Bunun yerine hooks kullanın:

**Eski:**
```typescript
import { withRouter, RouteComponentProps } from 'react-router-dom';

interface Props extends RouteComponentProps {
  // ...
}

class MyComponent extends React.Component<Props> {
  // ...
}

export default withRouter(MyComponent);
```

**Yeni:**
```typescript
import { useNavigate, useLocation, useParams } from 'react-router-dom';

const MyComponent = (props) => {
  const navigate = useNavigate();
  const location = useLocation();
  const params = useParams();
  
  // ...
};

export default MyComponent;
```

### Route Props

Route artık otomatik olarak `match`, `location`, `history` prop'larını geçmiyor.

**Eski:**
```typescript
<Route path="/user/:id" component={UserProfile} />

// UserProfile component
const UserProfile = ({ match, location, history }) => {
  const { id } = match.params;
  // ...
};
```

**Yeni:**
```typescript
<Route path="/user/:id" element={<UserProfile />} />

// UserProfile component
import { useParams, useLocation, useNavigate } from 'react-router-dom';

const UserProfile = () => {
  const { id } = useParams();
  const location = useLocation();
  const navigate = useNavigate();
  // ...
};
```

### Nested Routes

React Router v6'da nested route'lar farklı çalışır:

**Eski:**
```typescript
<Route path="/dashboard">
  <Dashboard>
    <Route path="/dashboard/users" component={Users} />
    <Route path="/dashboard/settings" component={Settings} />
  </Dashboard>
</Route>
```

**Yeni:**
```typescript
<Route path="/dashboard/*" element={<Dashboard />} />

// Dashboard component içinde
import { Routes, Route } from 'react-router-dom';

const Dashboard = () => (
  <div>
    <Routes>
      <Route path="users" element={<Users />} />
      <Route path="settings" element={<Settings />} />
    </Routes>
  </div>
);
```

### useRouteMatch

`useRouteMatch` artık mevcut değil. `useMatch` kullanın:

**Eski:**
```typescript
import { useRouteMatch } from 'react-router-dom';
const match = useRouteMatch('/users/:id');
```

**Yeni:**
```typescript
import { useMatch } from 'react-router-dom';
const match = useMatch('/users/:id');
```

### Prompt Component

`<Prompt>` component'i kaldırıldı. Alternatif çözüm:

```typescript
import { useEffect } from 'react';
import { useBeforeUnload, useBlocker } from 'react-router-dom';

const MyForm = () => {
  const [hasUnsavedChanges, setHasUnsavedChanges] = useState(false);
  
  // Browser'ın beforeunload event'i için
  useBeforeUnload(
    useCallback((event) => {
      if (hasUnsavedChanges) {
        event.preventDefault();
        event.returnValue = '';
      }
    }, [hasUnsavedChanges])
  );
  
  // React Router navigation blocker
  const blocker = useBlocker(
    ({ currentLocation, nextLocation }) =>
      hasUnsavedChanges &&
      currentLocation.pathname !== nextLocation.pathname
  );
  
  // ...
};
```

## Toplu Değişiklik Scriptleri

### 1. useHistory → useNavigate

```bash
# Tüm .tsx ve .ts dosyalarında değişiklik yapın
find assets/src -type f \( -name "*.tsx" -o -name "*.ts" \) -exec sed -i '' \
  -e 's/import {useHistory}/import {useNavigate}/g' \
  -e 's/from '\''react-router'\''/from '\''react-router-dom'\''/g' \
  -e 's/const history = useHistory()/const navigate = useNavigate()/g' \
  -e 's/history\.push(/navigate(/g' \
  -e 's/history\.replace(\([^)]*\))/navigate(\1, { replace: true })/g' \
  -e 's/history\.goBack()/navigate(-1)/g' \
  -e 's/history\.goForward()/navigate(1)/g' \
  {} +
```

**Not:** macOS'ta `sed -i ''` kullanın, Linux'ta `sed -i` yeterli.

### 2. Switch → Routes

```bash
find assets/src -type f \( -name "*.tsx" -o -name "*.ts" \) -exec sed -i '' \
  -e 's/<Switch>/<Routes>/g' \
  -e 's/<\/Switch>/<\/Routes>/g' \
  {} +
```

### 3. Redirect → Navigate

```bash
find assets/src -type f \( -name "*.tsx" -o -name "*.ts" \) -exec sed -i '' \
  -e 's/<Redirect to=/<Navigate to=/g' \
  -e 's/<Redirect from=/<Navigate from=/g' \
  -e 's/\/>/\/>/' \
  {} +
```

## Test Etme

Her değişiklikten sonra projeyi build edin:

```bash
cd assets
npm run build
```

TypeScript hatalarını kontrol edin:

```bash
npx tsc --noEmit
```

## Bilinen Sorunlar

1. **Dashboard Component**: Dashboard component'i nested route'lar kullanıyor olabilir. Bu durumda özel dikkat gerekir.

2. **Type Definitions**: `RouteComponentProps` artık mevcut değil. Bu tip kullanımlarını kaldırın.

3. **Exact Prop**: React Router v6'da tüm route'lar varsayılan olarak exact'tır. `exact` prop'unu kaldırın.

## Yardımcı Komutlar

### Tüm useHistory kullanımlarını listele
```bash
grep -rn "useHistory" assets/src/ --include="*.tsx" --include="*.ts"
```

### Tüm withRouter kullanımlarını listele
```bash
grep -rn "withRouter" assets/src/ --include="*.tsx" --include="*.ts"
```

### Tüm RouteComponentProps kullanımlarını listele
```bash
grep -rn "RouteComponentProps" assets/src/ --include="*.tsx" --include="*.ts"
```

### Tüm Switch kullanımlarını listele
```bash
grep -rn "<Switch>" assets/src/ --include="*.tsx" --include="*.ts"
```

### Tüm Redirect kullanımlarını listele
```bash
grep -rn "<Redirect" assets/src/ --include="*.tsx" --include="*.ts"
```

## Referanslar

- [React Router v6 Migration Guide](https://reactrouter.com/en/main/upgrading/v5)
- [React Router v6 API Reference](https://reactrouter.com/en/main/start/overview)

