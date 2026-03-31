const jwt = require("jsonwebtoken");

const JWT_SECRET = process.env.JWT_SECRET || "lexoverse-dev-secret-change-in-production";
const JWT_EXPIRES = "7d";

function extractToken(req) {
  const h = req.headers.authorization;
  if (h && typeof h === "string" && h.startsWith("Bearer ")) {
    return h.slice(7).trim();
  }
  return null;
}

/**
 * @param {{ id: number, user_role?: string }} user — поля как из SELECT (name роли как user_role)
 */
function signToken(user) {
  const role = user.user_role || "user";
  return jwt.sign({ sub: user.id, role }, JWT_SECRET, { expiresIn: JWT_EXPIRES });
}

function requireAuth(req, res, next) {
  const token = extractToken(req);
  if (!token) {
    return res.status(401).json({ error: "Требуется авторизация" });
  }
  try {
    const payload = jwt.verify(token, JWT_SECRET);
    req.auth = { sub: Number(payload.sub), role: payload.role };
    next();
  } catch (e) {
    return res.status(401).json({ error: "Сессия недействительна. Войдите снова." });
  }
}

function requireAdmin(req, res, next) {
  if (!req.auth || req.auth.role !== "admin") {
    return res.status(403).json({ error: "Недостаточно прав (нужен администратор)" });
  }
  next();
}

module.exports = {
  signToken,
  requireAuth,
  requireAdmin,
  extractToken,
  JWT_SECRET,
};
