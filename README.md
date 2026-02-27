# AI-Powered Research and Idea Generation Assistant

A comprehensive web application designed to help students, researchers, and PhD scholars automatically analyze research papers and generate structured insights using AI.

## 🎯 Overview

This final year project provides an intuitive platform where users can:
- Upload research paper PDFs or enter paper titles
- Get automatic AI-powered analysis without writing prompts
- Receive structured outputs including abstracts, key concepts, research gaps, and future ideas
- Download results as PDF reports
- Maintain a history of all uploads

## ✨ Features

### Core Features
- **📄 PDF Upload**: Upload research papers in PDF format
- **📝 Title-Based Processing**: Enter paper title for analysis
- **🤖 AI Analysis**: Automatic AI-powered content analysis
- **📊 Structured Output**: Get organized results in multiple categories
- **📥 Download PDF**: Export analysis results as PDF files
- **📚 History Management**: Track all uploaded papers and results
- **🎨 Modern Dashboard**: Clean, professional UI with responsive design

### Analysis Categories
1. **Abstract Summary** - Concise overview of the research
2. **Key Concepts** - Main topics and ideas
3. **Problem Statement** - Research problem identification
4. **Research Gaps** - Identified gaps in current research
5. **Future Ideas** - Suggestions for future research directions
6. **Methodology Suggestions** - Recommended methodologies
7. **Keywords** - Relevant search terms and tags

## 🛠️ Technology Stack

### Frontend
- **React.js** - UI library
- **Tailwind CSS** - Styling framework
- **Axios** - HTTP client
- **React Router** - Navigation
- **React Icons** - Icon library

### Backend
- **Python Flask** - Web framework
- **PyPDF2** - PDF text extraction
- **SQLite** - Database
- **SQLAlchemy** - ORM (optional)
- **Flask-CORS** - Cross-origin requests

### Optional AI Integration
- **OpenAI API** - For advanced AI analysis
- Placeholder service ready for real implementation

## 📁 Project Structure

```
ai-research-assistant/
├── frontend/
│   ├── public/
│   │   └── index.html
│   ├── src/
│   │   ├── components/
│   │   │   ├── Navbar.js
│   │   │   ├── Sidebar.js
│   │   │   ├── Card.js
│   │   │   └── LoadingSpinner.js
│   │   ├── pages/
│   │   │   ├── Dashboard.js
│   │   │   ├── Upload.js
│   │   │   ├── Results.js
│   │   │   └── History.js
│   │   ├── services/
│   │   │   └── api.js
│   │   ├── App.js
│   │   └── index.js
│   ├── package.json
│   ├── tailwind.config.js
│   └── .env.example
├── backend/
│   ├── routes/
│   │   ├── upload_routes.py
│   │   ├── analysis_routes.py
│   │   └── history_routes.py
│   ├── services/
│   │   ├── ai_service.py
│   │   └── pdf_service.py
│   ├── models/
│   │   └── __init__.py
│   ├── utils/
│   │   └── pdf_processor.py
│   ├── uploads/
│   ├── app.py
│   ├── requirements.txt
│   └── .env.example
├── README.md
└── .gitignore
```

## 🚀 Getting Started

### Prerequisites
- Node.js (v14+) and npm
- Python 3.8+
- pip (Python package manager)

### Backend Setup

1. **Navigate to backend directory**
```bash
cd backend
```

2. **Create virtual environment**
```bash
python -m venv venv
# On Windows
venv\Scripts\activate
# On macOS/Linux
source venv/bin/activate
```

3. **Install dependencies**
```bash
pip install -r requirements.txt
```

4. **Configure environment variables**
```bash
# Copy example file
cp .env.example .env

# Edit .env file with your settings
# For production, add OPENAI_API_KEY=sk-xxx
```

5. **Initialize database** (automatic on first run)

6. **Run Flask server**
```bash
python app.py
```

The backend will start on `http://localhost:5000`

### Frontend Setup

1. **Navigate to frontend directory**
```bash
cd frontend
```

2. **Install dependencies**
```bash
npm install
```

3. **Configure environment variables**
```bash
# Copy example file
cp .env.example .env

# .env should contain:
REACT_APP_API_URL=http://localhost:5000
```

4. **Start development server**
```bash
npm start
```

The frontend will open on `http://localhost:3000`

## 📖 API Documentation

### Upload Endpoints

#### POST `/api/upload`
Upload and process a PDF file
- **Request**: Multipart form with `file` field
- **Response**: `{ paper_id, title, status }`

**Example:**
```bash
curl -X POST http://localhost:5000/api/upload \
  -F "file=@research_paper.pdf"
```

#### POST `/api/process-title`
Process paper by title
- **Request**: JSON `{ title: "Paper Title" }`
- **Response**: `{ paper_id, status }`

**Example:**
```bash
curl -X POST http://localhost:5000/api/process-title \
  -H "Content-Type: application/json" \
  -d '{"title": "Machine Learning Applications"}'
```

### Results Endpoints

#### GET `/api/results/<paper_id>`
Get analysis results for a paper
- **Response**: Complete analysis with all categories

#### GET `/api/download/<paper_id>`
Download results as PDF/text file
- **Response**: File attachment

#### GET `/api/status/<paper_id>`
Get processing status
- **Response**: `{ paper_id, status, title }`

### History Endpoints

#### GET `/api/history`
Get all uploaded papers
- **Response**: `{ papers: [...], count: number }`

#### DELETE `/api/papers/<paper_id>`
Delete a paper and its analysis
- **Response**: Confirmation message

#### GET `/api/papers/<paper_id>`
Get paper details
- **Response**: Paper information

## 🔌 Integrating Real OpenAI API

### Setup (Optional)

1. **Get OpenAI API Key**
   - Visit https://platform.openai.com/api-keys
   - Create new secret key

2. **Update backend/.env**
```
OPENAI_API_KEY=sk-your-actual-key-here
```

3. **Modify ai_service.py**
   - Uncomment the OpenAI integration code
   - Replace mock functions with actual API calls
   - Test with sample PDFs

## 💾 Database Schema

### Papers Table
```sql
CREATE TABLE papers (
    id TEXT PRIMARY KEY,
    title TEXT NOT NULL,
    author TEXT,
    file_path TEXT,
    upload_type TEXT,
    status TEXT DEFAULT 'processing',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    description TEXT
);
```

### Analysis Results Table
```sql
CREATE TABLE analysis_results (
    id TEXT PRIMARY KEY,
    paper_id TEXT NOT NULL,
    abstract_summary TEXT,
    key_concepts TEXT (JSON),
    problem_statement TEXT,
    research_gaps TEXT (JSON),
    future_ideas TEXT (JSON),
    methodology TEXT,
    keywords TEXT (JSON),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (paper_id) REFERENCES papers(id)
);
```

## 🎨 UI Components Overview

### Pages
- **Dashboard**: Home page with features and workflow overview
- **Upload**: File upload and title entry interface
- **Results**: Display analysis results with all categories
- **History**: View and manage previous uploads

### Components
- **Navbar**: Top navigation with menu toggle
- **Sidebar**: Navigation menu with active state
- **Card**: Reusable container component
- **LoadingSpinner**: Processing animation

## 🔐 Security Features

- File size validation (50MB limit)
- File type validation (PDF only)
- SQL injection protection (parameterized queries)
- CORS enabled for controlled access
- Error handling without exposing sensitive info

## 🧪 Testing the Application

### Sample Workflow

1. **Start both servers**
   - Backend: `python app.py` (port 5000)
   - Frontend: `npm start` (port 3000)

2. **Upload a Sample PDF**
   - Navigate to "Upload Paper"
   - Select any PDF file
   - Click "Upload & Analyze"

3. **Enter a Paper Title**
   - Click "Enter Title" tab
   - Enter a research paper title
   - Click "Analyze Title"

4. **View Results**
   - Automatically redirected to results page
   - View all analysis categories
   - Download results as text file

5. **Check History**
   - Go to "History" page
   - See all uploaded papers
   - Delete papers as needed

## 🚀 Deployment

### Deploying to Production

#### Backend (Heroku Example)

1. **Create Heroku app**
```bash
heroku create your-app-name
```

2. **Add buildpack**
```bash
heroku buildpacks:add heroku/python
```

3. **Set environment variables**
```bash
heroku config:set OPENAI_API_KEY=sk-xxx
```

4. **Create Procfile**
```
web: gunicorn app:app
```

5. **Deploy**
```bash
git push heroku main
```

#### Frontend (Vercel Example)

1. **Connect repository** to Vercel
2. **Set environment variable**: `REACT_APP_API_URL=your-backend-url`
3. **Deploy** (automatic on push)

## 📊 Sample Data & Testing

The application includes mock AI responses for demonstration:
- All analysis fields are populated with placeholder data
- Ready to replace with real OpenAI API calls
- No API key required for testing
- Perfect for final year project demonstration

## 🔄 Workflow Diagram

```
User Upload PDF/Title
    ↓
Backend Validation
    ↓
Text Extraction (PDF)
    ↓
AI Analysis Service
    ↓
Generate Output:
  - Abstract
  - Key Concepts
  - Research Gaps
  - Future Ideas
  - etc.
    ↓
Save to Database
    ↓
Display Results
    ↓
Download PDF/Text
```

## 🐛 Troubleshooting

### Port Already in Use
```bash
# Find and kill process
# Windows
netstat -ano | findstr :5000
taskkill /PID <PID> /F

# macOS/Linux
lsof -i :5000
kill -9 <PID>
```

### PDF Extraction Issues
- Ensure PDF is not corrupted
- Try with different PDF files
- Check file size (max 50MB)
- Verify PDF is text-based (not scanned image)

### CORS Errors
- Ensure backend is running on port 5000
- Check REACT_APP_API_URL in frontend .env
- Verify CORS is enabled in Flask

### Database Issues
- Delete `research_assistant.db` to reset
- Run backend again to reinitialize
- Check file permissions in uploads folder

## 📝 Code Quality

### Best Practices Used
- ✅ Clear function documentation with docstrings
- ✅ Proper error handling and validation
- ✅ Separation of concerns (routes, services, models)
- ✅ Reusable components in React
- ✅ Responsive design with Tailwind CSS
- ✅ Environment variables for configuration
- ✅ Modular code structure
- ✅ Clean code principles

## 🔮 Future Enhancements

### Phase 1 - Enhanced Analysis
- [ ] Real OpenAI API integration
- [ ] Multiple language support
- [ ] PDF page-specific analysis
- [ ] Citation extraction and analysis

### Phase 2 - Advanced Features
- [ ] User authentication and profiles
- [ ] Collaborative analysis sharing
- [ ] Advanced search across history
- [ ] Export to multiple formats (DOCX, PPTX)
- [ ] Email delivery of results

### Phase 3 - Optimization
- [ ] Caching and performance optimization
- [ ] Background job processing (Celery)
- [ ] Real-time progress updates (WebSockets)
- [ ] Advanced PDF processing (image extraction)
- [ ] API rate limiting

### Phase 4 - Analytics
- [ ] Usage analytics dashboard
- [ ] Research trend analysis
- [ ] Citation network visualization
- [ ] Comparative analysis across papers

## 📚 Learning Resources

### Frontend
- [React Documentation](https://react.dev)
- [Tailwind CSS](https://tailwindcss.com)
- [Axios Documentation](https://axios-http.com)

### Backend
- [Flask Documentation](https://flask.palletsprojects.com)
- [PyPDF2 Guide](https://github.com/py-pdf/PyPDF2)
- [SQLite Tutorial](https://www.sqlite.org/docs.html)
- [OpenAI API Guide](https://platform.openai.com/docs)

## 📄 License

This project is licensed under MIT License - see LICENSE file for details.

## 👨‍💼 Author

Created as a Final Year Project for academic purposes.

## 🤝 Contributing

Feel free to fork, modify, and improve this project for your own use.

## 📞 Support

For issues or questions:
1. Check the Troubleshooting section
2. Review code comments and docstrings
3. Check API documentation above
4. Inspect browser console for errors
5. Check Flask logs for backend errors

---

## ✅ Quick Start Checklist

- [ ] Clone/download project
- [ ] Set up backend virtual environment
- [ ] Install Python dependencies
- [ ] Set up frontend Node modules
- [ ] Configure .env files
- [ ] Start backend server
- [ ] Start frontend development server
- [ ] Open http://localhost:3000
- [ ] Upload test PDF or enter title
- [ ] Verify results display correctly
- [ ] Test download functionality
- [ ] Check history page

---

**Version**: 1.0.0  
**Last Updated**: January 2026  
**Status**: Ready for Production/Final Year Submission
