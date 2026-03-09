import { Link } from "react-router-dom";
import "./NotFoundPage.scss";
const NotFoundPage = () => {
  return (
    <div className="not-found flex-1-1">
      <div className="content">
        <h1>Oops, Page not found!!!</h1>
      </div>
      <button>
        <Link to="/">Home</Link>
      </button>
    </div>
  );
};

export default NotFoundPage;
