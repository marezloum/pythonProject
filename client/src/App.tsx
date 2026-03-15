// src/App.tsx
import "./App.scss";
import "./css/Tests.css";
import { BrowserRouter as Router, Route, Routes } from "react-router-dom";
import Home from "./pages/Home";
import Landing from "./pages/Landing";
import Login from "./pages/Login";
import { Provider } from "react-redux";
import store from "./store/store";
import { AuthModalProvider } from "./context/AuthModalContext";
import AuthModal from "./components/AuthModal";
import Header from "./components/Header";
import Footer from "./components/Footer";
import VisualWord from "./pages/VisualWord";
import Category from "./pages/Category";
import InteractiveDictionaryPage from "./pages/InteractiveDictionary";
import AddWord from "./pages/Addword";
import ClickableVisualDictionary from "./pages/ClickableVisualDictionary";
import ProfilePage from "./pages/ProfilePage";
import Ask from "./pages/Ask";
import VerticalMenu from "./components/VerticalMenu";
import NotFoundPage from "./pages/NotFoundPage";
import ThematicDictionaries from "./pages/ThematicDictionaries";
import AerospaceDictionary from "./pages/AerospaceDictionary";
import HistoricalDictionary from "./pages/HistoricalDictionary";
import HistoricalTermDetail from "./pages/HistoricalTermDetail";
import Games from "./pages/Games";
import Tests from "./pages/Tests";
import GrammarTest from "./pages/GrammarTest";
import ReadingTest from "./pages/ReadingTest";
import VocabularyTest from "./pages/VocabularyTest";
import HangmanGame from "./pages/HangmanGame";
import MatchGame from "./pages/MatchGame";
import InteractiveFable from "./pages/InteractiveFable";
import Articles from "./pages/Articles";
import Article from "./pages/Article";

function App() {
  return (
    <Provider store={store}>
      <AuthModalProvider>
        <Router>
          <Header />
          <AuthModal />
        <VerticalMenu />
        <Routes>
          <Route path="/" element={<Landing />} />
          <Route path="/home" element={<Home />} />
          <Route path="/login" element={<Login />} />
          <Route path="/word" element={<VisualWord />} />
          <Route
            path="/interactivedictionary"
            element={<InteractiveDictionaryPage />}
          />
          <Route path="/category" element={<Category />} />
          <Route path="/addword" element={<AddWord />} />
          <Route
            path="/clickable-visual-dictionary"
            element={<ClickableVisualDictionary />}
          />
          <Route path="/profile" element={<ProfilePage />} />
          <Route path="/ask" element={<Ask />} />
          <Route path="/thematic-dictionaries" element={<ThematicDictionaries />} />
          <Route path="/aerospace-dictionary" element={<AerospaceDictionary />} />
          <Route path="/historical-dictionary" element={<HistoricalDictionary />} />
          <Route path="/historical-dictionary/term/:id" element={<HistoricalTermDetail />} />
          <Route path="/games" element={<Games />} />
          <Route path="/tests" element={<Tests />} />
          <Route path="/tests/grammar" element={<GrammarTest />} />
          <Route path="/tests/reading" element={<ReadingTest />} />
          <Route path="/tests/vocabulary" element={<VocabularyTest />} />
          <Route path="/games/hangman" element={<HangmanGame />} />
          <Route path="/games/match-pairs" element={<MatchGame />} />
          <Route path="/games/fable" element={<InteractiveFable />} />
          <Route path="/articles" element={<Articles />} />
          <Route path="/articles/:id" element={<Article />} />
          <Route path="*" element={<NotFoundPage/>}/>
        </Routes>
        <Footer />
        </Router>
      </AuthModalProvider>
    </Provider>
  );
}

export default App;
