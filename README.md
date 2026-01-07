# Weather Station - Elm

A weather station web application built with Elm and Tailwind CSS, providing real-time weather data visualization for Argyle Concepts LLC.

## 🚀 Features

- Real-time weather data display
- Weather snapshots and conditions tracking
- Temperature values and monitoring
- Multiple page views (Home, Projects, Team)
- Responsive design with Tailwind CSS
- Dark mode support
- Client-side routing

## 📋 Prerequisites

Before you begin, ensure you have the following installed:

- [Node.js](https://nodejs.org/) (version 14 or higher)
- [Elm](https://elm-lang.org/) (version 0.19.1) - **Must be pre-installed**
- npm or yarn package manager

## 🛠️ Installation

1. Clone the repository:

```bash
git clone <repository-url>
cd WeatherStation-Elm
```

2. Install dependencies:

```bash
npm install
```

All Elm packages are managed automatically by Vite during the build process. No need to run `elm make` directly.

## 🏃 Running the Application

### Development Mode

Start the development server with hot reloading:

```bash
npm run dev
```

The application will be available at `http://localhost:5173` (or another port shown in the terminal).

### Production Build

Build the application for production:

```bash
npm run build
```

### Preview Production Build

Preview the production build locally:

```bash
npm run preview
```

## 📁 Project Structure

```
WeatherStation-Elm/
├── src/
│   ├── API/                    # API integration modules
│   │   ├── Conditions.elm      # Weather conditions API
│   │   ├── Handler.elm         # API request handlers
│   │   ├── Resolver.elm        # Response resolvers
│   │   ├── Values.elm          # Weather values API
│   │   └── WeatherSnapshot.elm # Weather snapshots API
│   ├── Models/                 # Data models
│   │   ├── Conditions.elm
│   │   └── WeatherSnapshot.elm
│   ├── Page/                   # Page modules
│   │   ├── Home.elm
│   │   ├── Projects.elm
│   │   └── Team.elm
│   ├── Tailwind/               # Tailwind utilities
│   │   ├── Elements.elm
│   │   └── Icons.elm
│   ├── Values/                 # Value types
│   │   └── Temperature.elm
│   ├── Main.elm                # Application entry point
│   ├── Page.elm                # Page management
│   ├── Ports.elm               # JavaScript interop
│   ├── Route.elm               # Routing logic
│   └── styles.css              # Custom styles
├── public/                     # Static assets
│   └── icons/
├── elm.json                    # Elm dependencies
├── package.json                # Node dependencies
├── vite.config.js              # Vite configuration
└── index.html                  # HTML template
```

## 🔧 Technologies Used

- **Elm 0.19.1** - Frontend language
- **Vite** - Build tool and dev server
- **Tailwind CSS 4** - Utility-first CSS framework
- **Tailwind+ Elements** - UI component library
- **RemoteData** - Better handling of remote data states

### Key Elm Packages

- `elm/browser` - Browser navigation and URL handling
- `elm/http` - HTTP requests
- `elm/json` - JSON decoding
- `NoRedInk/elm-json-decode-pipeline` - JSON decoder pipelines
- `krisajenkins/remotedata` - Remote data state management

## 🌐 API Integration

The application integrates with a weather API to fetch:

- Current weather conditions
- Temperature readings
- Weather snapshots
- Historical weather data

API configuration is managed through the application flags and can be customized via the `apiUrl` parameter.

## 🎨 Styling

The project uses Tailwind CSS 4 with:

- Dark mode support
- Responsive design utilities
- Custom Tailwind+ Elements components
- Custom CSS in [src/styles.css](src/styles.css)

## 🔌 Ports

The application uses Elm ports for JavaScript interop, defined in [src/Ports.elm](src/Ports.elm). These handle communication between Elm and JavaScript for features like local storage or external integrations.

## 📄 License

Copyright © Argyle Concepts LLC

## 🤝 Contributing

For questions or contributions, please contact Argyle Concepts LLC.

---

Built with ❤️ using Elm
