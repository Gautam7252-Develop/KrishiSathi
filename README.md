# KrishiSathi - Smart Farming Assistant 🌾

KrishiSathi is an AI-powered platform designed to help Indian farmers make data-driven decisions about crop selection, yield prediction, and sustainable farming practices.

## Features

- **🌱 Crop Prediction**: Uses machine learning to predict the best crops based on soil and weather parameters
- **📊 Yield Forecasting**: Estimates crop yield with detailed analysis and improvement recommendations
- **💬 AI Chatbot**: Interactive farming assistant powered by Gemini AI for real-time guidance
- **📈 Data-Driven Insights**: Market trends, soil analysis, and sustainable practices
- **🌍 India-Focused**: Solutions tailored specifically for Indian farming conditions

## Project Structure

```
KrishiSathi/
├── backend/
│   ├── ML_Backend/          # Python Flask ML services
│   │   ├── app.py           # Main ML prediction API
│   │   ├── genAI.py         # Gemini AI integration
│   │   ├── Crop_recommendation.csv
│   │   └── crop_yield.csv
│   ├── Model/               # MongoDB models
│   ├── app.js               # Node.js Express server
│   ├── CloudinaryConfig.js  # Image storage config
│   └── package.json
├── frontend/
│   └── ui-ux/
│       └── src/
│           ├── Pages/       # React components
│           ├── context/     # Auth context
│           └── App.jsx
└── README.md
```

## Tech Stack

### Backend
- **Node.js + Express** - REST API server
- **Python + Flask** - ML/AI backend
- **MongoDB** - Database
- **Google Generative AI (Gemini)** - AI chatbot
- **Scikit-learn** - Machine learning models

### Frontend
- **React** - UI framework
- **Tailwind CSS** - Styling
- **Framer Motion** - Animations
- **React Router** - Navigation

## Getting Started

### Prerequisites
- Node.js (v14+)
- Python (v3.8+)
- MongoDB
- Git

### Installation

1. **Clone the repository**
```bash
git clone https://github.com/yourusername/KrishiSathi.git
cd KrishiSathi
```

2. **Backend Setup**

```bash
cd backend
npm install
```

Set up environment variables in `.env`:
```
MONGO_URL=your_mongodb_uri
CLOUDINARY_CLOUD_NAME=your_cloudinary_name
CLOUDINARY_API_KEY=your_api_key
CLOUDINARY_API_SECRET=your_api_secret
```

3. **ML Backend Setup**

```bash
cd backend/ML_Backend
pip install -r requirements.txt
```

Set up environment variables:
```
GEMINI_KEY=your_gemini_api_key
MONGO_URL=your_mongodb_uri
```

4. **Frontend Setup**

```bash
cd frontend/ui-ux
npm install
```

### Running the Application

1. **Start ML Backend** (Port 5000)
```bash
cd backend/ML_Backend
python app.py
```

2. **Start Express Backend** (Port 3000)
```bash
cd backend
npm start
```

3. **Start Frontend** (Port 5173)
```bash
cd frontend/ui-ux
npm run dev
```

## API Endpoints

### ML Backend (Flask)
- `GET /` - Health check
- `POST /predict` - Crop prediction
- `POST /predict_yield` - Yield prediction
- `POST /chat` - Chatbot response

### AI Backend (Flask)
- `POST /chat` - Get AI response
- `POST /yield-insights` - Detailed yield analysis
- `POST /suggest-crop` - Crop information
- `POST /similar-crops` - Crop recommendations

## Environment Variables

Create `.env` files in respective directories:

**Backend:**
```
MONGO_URL=
CLOUDINARY_CLOUD_NAME=
CLOUDINARY_API_KEY=
CLOUDINARY_API_SECRET=
```

**ML Backend:**
```
GEMINI_KEY=
MONGO_URL=
```

**Frontend:**
```
VITE_API_URL=http://localhost:3000
VITE_ML_API_URL=http://localhost:5000
```

## Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support, email support@krishisathi.com or open an issue on GitHub.

## Acknowledgments

- Google Gemini API for AI capabilities
- Scikit-learn for ML models
- MongoDB for data storage
- React ecosystem for frontend

---

**Made with ❤️ for Indian Farmers** 🌾
