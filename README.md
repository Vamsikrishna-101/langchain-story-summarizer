# 📚 AI Story Summarizer

![Python](https://img.shields.io/badge/Python-3.x-blue) ![FastAPI](https://img.shields.io/badge/FastAPI-backend-009688) ![LangChain](https://img.shields.io/badge/LangChain-Gemini-green) ![React](https://img.shields.io/badge/React-Vite-61DAFB)

Paste a long story or article and get a title, a summary and the key points.

## Features
- Short, Medium and Detailed summaries
- Input up to 50,000 characters, validated with Pydantic
- Prompt that tells the model not to invent facts
- React frontend with a FastAPI backend

## How it works
```mermaid
flowchart LR
  A[React app] -->|POST /summarize| B[FastAPI] --> C[LangChain prompt] --> D[Gemini] --> B --> A
```

## Run it
```bash
git clone https://github.com/Vamsikrishna-101/langchain-story-summarizer.git
cd langchain-story-summarizer
pip install -r requirements.txt
```
Create a `.env` file containing `GOOGLE_API_KEY=your_gemini_key`, then start the backend:
```bash
uvicorn main:app --reload
```
In a second terminal:
```bash
cd frontend
npm install
npm run dev
```
Open the address shown in the terminal.

## Quick start on Windows
Double-click `run.bat`.
