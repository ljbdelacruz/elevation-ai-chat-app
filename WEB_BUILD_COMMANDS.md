# Web Build & Run Commands

## Quick Start - Run in Development Mode

```bash
cd example
flutter run -d chrome
```

Or run on any available web browser:
```bash
cd example
flutter run -d web-server
```

## Build for Production

### 1. Build Web App
```bash
cd example
flutter build web
```

The build output will be in `example/build/web/`

### 2. Build with Custom Base URL
```bash
cd example
flutter build web --dart-define=BASE_URL=https://your-api-domain.com
```

### 3. Build for Release (Optimized)
```bash
cd example
flutter build web --release
```

## Serve Built Web App Locally

After building, you can serve the web app locally:

### Using Python 3
```bash
cd example/build/web
python3 -m http.server 8000
```

Then open: `http://localhost:8000`

### Using Node.js (http-server)
```bash
# Install http-server globally (one time)
npm install -g http-server

# Serve the app
cd example/build/web
http-server -p 8000
```

Then open: `http://localhost:8000`

### Using Flutter's Web Server
```bash
cd example
flutter run -d web-server --web-port=8080
```

Then open: `http://localhost:8080`

## Run with URL Parameters

When running in development:
```bash
cd example
flutter run -d chrome --web-browser-flag="--disable-web-security"
```

Then navigate to:
```
http://localhost:PORT/?integrationKey=1234&partnerCustomerId=1ee
```

## Deploy to Production

### Deploy to Firebase Hosting
```bash
# Install Firebase CLI
npm install -g firebase-tools

# Login
firebase login

# Initialize
cd example
firebase init hosting

# Build and deploy
flutter build web --release
firebase deploy
```

### Deploy to Netlify
```bash
cd example
flutter build web --release

# Drag and drop the build/web folder to Netlify
# Or use Netlify CLI
netlify deploy --prod --dir=build/web
```

### Deploy to GitHub Pages
```bash
cd example
flutter build web --release --base-href="/your-repo-name/"

# Copy build/web contents to your gh-pages branch
```

## Environment Variables for Web

### Option 1: Using .env file
Make sure `.env` is in `example/` directory:
```env
BASE_URL=http://localhost:3000
```

### Option 2: Using URL parameters
```
http://localhost:8080/?integrationKey=1234&partnerCustomerId=1ee&baseUrl=http://localhost:3000
```

### Option 3: Build-time configuration
```bash
flutter build web --dart-define=BASE_URL=https://api.example.com
```

## Troubleshooting

### Issue: CORS errors
**Solution**: Your backend API needs to allow CORS from your web app domain

Add to your backend:
```javascript
// Express.js example
app.use(cors({
  origin: 'http://localhost:8080'
}));
```

### Issue: .env not loading
**Solution**: Ensure `.env` is in the assets in `pubspec.yaml`:
```yaml
flutter:
  assets:
    - .env
```

### Issue: Hot reload not working
**Solution**: Use hot restart instead:
```bash
# Press 'R' in the terminal or
flutter run -d chrome --hot
```

## Development Workflow

1. **Start your backend API**:
   ```bash
   # Make sure your API is running at http://localhost:3000
   ```

2. **Run the Flutter web app**:
   ```bash
   cd example
   flutter run -d chrome
   ```

3. **Test with URL parameters**:
   Navigate to: `http://localhost:PORT/?integrationKey=1234&partnerCustomerId=1ee`

4. **Make changes and hot reload**:
   Press `r` for hot reload or `R` for hot restart

## Production Checklist

- [ ] Update `.env` with production API URL
- [ ] Build with `--release` flag
- [ ] Test CORS configuration
- [ ] Verify HTTPS endpoints
- [ ] Test URL parameter parsing
- [ ] Check responsive design on different screen sizes
- [ ] Test on multiple browsers (Chrome, Firefox, Safari, Edge)
- [ ] Optimize assets and images
- [ ] Configure proper error handling
- [ ] Set up analytics (optional)
