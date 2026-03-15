const express = require("express");
const bodyParser = require("body-parser");
const db = require("./db"); // Import the database connection module
const cors = require("cors");
const bcrypt = require("bcrypt"); //hash password
const multer = require("multer");
const path = require("path");
const fs = require("fs");

const app = express(); //فانکشن اکسپرس رو که اجرا میکنیم ، یه آبجکت تحویل میده که نقش وب سرور رو داره
const port = 3008;

// Middleware
app.use(bodyParser.json());
app.use(cors()); //اجازه میدی ریکویست از دامنه های دیگه هم بیاد

//اگه لوکال هاست رو با آدرس پایین و متد "گت" صدا بزنه، من فانکشن نوشته شده رو اجرا میکنم
// Routes
app.get("/search", (req, res) => {
  const searchTerm = req.query.term; //localhost/search?term=book    searchterm=book
  db.query(
    `SELECT * FROM normalwords WHERE title like "%${searchTerm}%"`,
    (err, results) => {
      //ترم رو هرجای کلمه که پیدا کردی نشون بده
      if (err) throw err; // دیبی. کوئری خودش یک متدی از آبجکت دیبی هستش که دوتا ورودی داره
      //queryString and callback Function

      res.json(results); //نتیجه یرای کاربر ارسال میشه
    }
  );
});

//endPoint=adress
app.get("/categories", (req, res) => {
  db.query(`SELECT * FROM categories`, (err, results) => {
    if (err) throw err; // دیبی. کوئری خودش یک متدی از آبجکت دیبی هستش که دوتا ورودی داره
    //queryString and callback Function

    res.json(results); //نتیجه یرای کاربر ارسال میشه
  });
});

// Daily word endpoint
app.get("/dailyword", (req, res) => {
  const currentMinute = new Date().getMinutes() % 10; // Get the current minute remainder

  const normalwordsQuery = `
    SELECT w.id, w.title, w.translate, COUNT(l.id) AS likes_count
    FROM normalwords w
    LEFT JOIN likes l ON w.id = l.visual_word_id
    WHERE w.id = ?
    GROUP BY w.id
    ORDER BY likes_count
  `;

  db.query(normalwordsQuery, [Math.min(currentMinute, 2)], (err, results) => {
    if (err) {
      console.log(err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});

app.get("/allcategories", (req, res) => {
  const categoriesQuery = "SELECT id, name, image FROM categories";

  db.query(categoriesQuery, (err, results) => {
    if (err) {
      console.log(err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});

app.get("/interactivedictionaries", (req, res) => {
  const categoriesQuery = "SELECT * FROM interactive_dictionaries";

  db.query(categoriesQuery, (err, results) => {
    if (err) {
      console.log(err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});

app.post("/interactivewords", (req, res) => {
  const categoryId = req.body.topicId;
  const categoryWordsQuery = `
    SELECT w.id, w.title, w.translate, c.name AS category, w.image, w.tags, COUNT(l.id) AS likes_count
    FROM interactive_words w
    JOIN interactive_dictionaries c ON w.dictionary_id = c.id 
    LEFT JOIN likes l ON w.id = l.interactive_word_id
    WHERE w.dictionary_id ="${categoryId}"
    GROUP BY w.id
    ORDER BY likes_count`;

  db.query(categoryWordsQuery, (err, results) => {
    if (err) {
      console.log(err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});

app.post("/category", (req, res) => {
  const categoryId = req.body.categoryId;
  const categoryWordsQuery = `
    SELECT w.id, w.title, w.translate, w.description, c.name AS category_name, w.video, w.image, w.tags, w.examples, COUNT(l.id) AS likes
    FROM normalwords w
    LEFT JOIN likes l ON w.id = l.visual_word_id
    JOIN Categories c ON w.category = c.id 
    WHERE w.category ="${categoryId}"
    GROUP BY w.id
    ORDER BY likes`;

  db.query(categoryWordsQuery, (err, results) => {
    if (err) {
      console.log(err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});
//endpoint for filter
app.post("/filter", (req, res) => {
  // وقتی کاربر  سرچ رو میزنه، مرورگر این آدرس اندپوینت مارو صدا میزنه- سرور اطلاعات فرستاده شده از طرف کاربر رو
  //داخل آبجکت req
  //قرار میده،  اینجوری ما به دیتای پست دسترسی پیدا میکنیم.
  //res: اطلاعات رو میبره تحویل مرورگرمیده

  // alphabets  :   ["Г"]
  // category  :   "2"
  // input  :   ""
  // withVideo  :   false
  req.body.alphabets;
  req.body.category;
  req.body.input;
  req.body.withVideo;
  //هرچیزی که ما فرستادیم  میره به عنوان پراپرتی داخل
  //req.body  قرار میگیره
  const { alphabets, category, input, withVideo } = req.body; //req.body destructured- به اضای هر کدوم از پراپرتی هاش  اینجا یه سری
  //variable تعریف کردیم و مقادیش نظیر به نظیر برار شده
  //مثال:
  //const alphabets= req.body.alphabets

  // normalwords table structure
  // id, title, category, image, video
  // for alphabet, titel start with alphabet
  // for input, input exists in title
  let query = `SELECT * FROM normalwords WHERE 1=1`;
  const queryParams = []; // Array for parameterized query values

  // Filter by input if provided
  if (input) {
    query += ` AND title LIKE ?`;
    queryParams.push(`%${input}%`);
  }

  // Filter by alphabets if provided
  if (alphabets && alphabets.length > 0) {
    const alphabetConditions = alphabets
      .map((alphabet) => `title LIKE '${alphabet}%'`)
      .join(" OR ");
    query += ` AND (${alphabetConditions})`;
  }

  // Filter by category if provided

  if (category) {
    query += ` category = ?`;
    queryParams.push(`${category}`); // Add category conditions
  }

  // Include image/video filters if specified

  if (withVideo) {
    query += ` AND video IS NOT NULL`;
  }
  db.query(query, queryParams, (err, results) => {
    if (err) {
      console.error(err); // Log the error for debugging
      return res.status(500).json({ error: "Database query error" });
    }

    res.json(results); // Send the results back to the client
  });
});

// Sign Up Endpoint
app.post("/signup", async (req, res) => {
  const { displayName, email, password } = req.body; //destructure
  if (!displayName || !email || !password) {
    return res.status(400).json({ error: "All fields are required" });
  }
  // Check if user already exists
  const checkUserQuery = "SELECT * FROM users WHERE email = ?";
  db.query(checkUserQuery, [email], async (error, results) => {
    if (error) {
      console.error("Database query error:", error);
      return res.status(500).json({ error: "Database error" });
    }

    if (results.length > 0) {
      // User already exists
      return res
        .status(409)
        .json({ error: "User with this email already exists" });
    } else {
      // Hash the password
      const hashedPassword = await bcrypt.hash(password, 10);
      //رفت واسه ساخت یوزر
      // Proceed to create the user
      const query =
        "INSERT INTO users (display_name, email, password, role, avatar) VALUES (?, ?, ?, ?, ?)";
      db.query(
        query,
        [displayName, email, hashedPassword, 2, 1],
        (error, results) => {
          if (error) {
            console.error("Error inserting user:", error);
            return res.status(500).json({ error: "Database error" });
          }
          res.status(201).json({ message: "User created successfully" });
        }
      );
    }
  });
});

// Login Endpoint
app.post("/login", (req, res) => {
  const { email, password } = req.body;

  const query = `SELECT u.id, u.display_name as name, r.name as user_role, a.url as avatar_url, u.password
    FROM users u
    LEFT JOIN roles r ON r.id = u.role
    LEFT JOIN avatars a ON a.id = u.avatar
    WHERE u.email = ?`;
  db.query(query, [email], async (error, results) => {
    if (error) {
      console.error("Database query error:", error);
      return res.status(500).json({ error: "Database error" });
    }

    if (results.length > 0) {
      const user = results[0];

      // Compare the password with the hashed password in the database
      const match = await bcrypt.compare(password, user.password);
      if (match) {
        // Authentication successful
        res.status(200).json({ message: "Login successful", user });
      } else {
        // Invalid password
        res.status(401).json({ error: "Invalid credentials" });
      }
    } else {
      // User not found
      res.status(404).json({ error: "User not found" });
    }
  });
});

// Login Endpoint
app.post("/fetchuser", async (req, res) => {
  const { userId } = req.body;

  const query = `
  SELECT 
    u.id, 
    u.display_name AS name, 
    r.name AS user_role, 
    a.url AS avatar_url,
    nw.id AS visual_word_id,
    nw.title AS visual_word_title,
    nw.translate AS visual_word_translate,
    nw.image AS visual_word_image,
    idic.id AS interactive_dictionary_id,
    idic.name AS interactive_dictionary_name,
    cdic.id AS clickable_dictionary_id,
    cdic.title AS clickable_dictionary_name,
    cdic.imageSrc AS clickable_dictionary_imageSrc,
    iw.id AS interactive_word_id,
    iw.title AS interactive_word_title,
    iw.translate AS interactive_word_translation,
    iw.image AS interactive_word_image,
    lid.id AS like_id
  FROM users u
  LEFT JOIN roles r ON r.id = u.role
  LEFT JOIN avatars a ON a.id = u.avatar
  LEFT JOIN likes lid ON lid.user_id = u.id
  LEFT JOIN normalwords nw ON nw.id = lid.visual_word_id
  LEFT JOIN interactive_dictionaries idic ON idic.id = lid.interactive_dictionary_id
  LEFT JOIN clickable_dictionary cdic ON cdic.id = lid.clickable_dictionary_id
  LEFT JOIN interactive_words iw ON iw.id = lid.interactive_word_id
  WHERE u.id = ?`;

  db.query(query, [userId], (error, results) => {
    if (error) {
      console.error("Database query error:", error);
      return res.status(500).json({ error: "Database error" });
    }

    if (results.length > 0) {
      const user = results[0];
      const likedItems = {
        visualWords: results
          .filter((row) => row.visual_word_id)
          .map((row) => ({
            likeId: row.like_id,
            wordId: row.visual_word_id,
            title: row.visual_word_title,
            translate: row.visual_word_translate,
            image: row.visual_word_image,
          })),
        interactiveDictionaries: results
          .filter((row) => row.interactive_dictionary_id)
          .map((row) => ({
            likeId: row.like_id,
            dictionaryId: row.interactive_dictionary_id,
            dictionaryName: row.interactive_dictionary_name,
            
          })),
        interactiveWords: results
          .filter((row) => row.interactive_word_id)
          .map((row) => ({
            likeId: row.like_id,
            wordId: row.interactive_word_id,
            wordTitle: row.interactive_word_title,
            translate: row.interactive_word_translation,
            image: row.interactive_word_image,
          })),
        clickableDictionaries: results
          .filter((row) => row.clickable_dictionary_id)
          .map((row) => ({
            likeId: row.like_id,
            dictionaryId: row.clickable_dictionary_id,
            dictionaryName: row.clickable_dictionary_name,
            imageSrc: row.clickable_dictionary_imageSrc,
          })),
      };
      user.likedItems = likedItems;
      res.status(200).json({ message: "User fetched successfully", user });
    } else {
      res.status(404).json({ error: "User not found" });
    }
  });
});

// Word Endpoint

app.get("/visualword", (req, res) => {
  const wordId = req.query.id; //localhost/search?term=book    searchterm=book
  db.query(
    `
    SELECT w.title, w.translate, w.description, c.name AS category_name, c.id AS category_id, w.video, w.image, w.tags, w.examples, COUNT(l.id) AS likes
    FROM normalwords w
    LEFT JOIN likes l ON w.id = l.visual_word_id
    JOIN Categories c ON w.category = c.id 
    WHERE w.id ="${wordId}"
    GROUP BY w.id
    ORDER BY likes`,
    (err, results) => {
      //ترم رو هرجای کلمه که پیدا کردی نشون بده
      if (err) throw err; // دیبی. کوئری خودش یک متدی از آبجکت دیبی هستش که دوتا ورودی داره
      //queryString and callback Function
      const wordData = results[0];
      const category = wordData["category_id"];
      // Query to get related words in the same category
      const relatedWordsQuery = `
        SELECT w.id, w.title, w.translate, w.image, COUNT(l.id) AS likes
        FROM normalwords w
        LEFT JOIN likes l ON w.id = l.visual_word_id
        WHERE w.category = ?
        AND w.id != ?
        GROUP BY w.id
        ORDER BY likes`;

      db.query(relatedWordsQuery, [category, wordId], (err, relatedResults) => {
        if (err) {
          console.error(err);
          return res.status(500).json({ error: "Database error" });
        }
        function shuffleArray(array) {
          for (var i = array.length - 1; i > 0; i--) {
            var j = Math.floor(Math.random() * (i + 1));
            var temp = array[i];
            array[i] = array[j];
            array[j] = temp;
          }
          return array;
        }
        res.json({ wordData, relatedWords: shuffleArray(relatedResults) });
      });
    }
  );
});

// Add Noraml Word Endpoint
app.post(
  "/addnormalword",
  multer({
    storage: multer.diskStorage({
      destination: (req, file, cb) => {
        if (file.mimetype.startsWith("image/")) {
          cb(null, path.join(__dirname, "../client/public/img/")); // Directory for images
        } else if (file.mimetype.startsWith("video/")) {
          cb(null, path.join(__dirname, "../client/public/videos/")); // Directory for videos
        } else {
          cb(new Error("Invalid file type"), false);
        }
      },
      filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname)); // Append timestamp to file name
      },
    }),
  }).fields([{ name: "image" }, { name: "video" }]),
  (req, res) => {
    const {
      title,
      translate,
      description,
      tags,
      dictionary,
      category,
      examples,
    } = req.body;
    const imageFile = req.files["image"] ? req.files["image"][0] : null;
    const videoFile = req.files["video"] ? req.files["video"][0] : null;

    const insertQuery = `
      INSERT INTO normalwords (title, translate, description, category, image, video, tags, examples)
      VALUES (?, ?, ?, ?, ?, ?, ?, ?)`;

    const values = [
      title, // From req.body
      translate, // From req.body
      description, // From req.body
      category, // From req.body
      imageFile ? "/img/" + imageFile.filename : null, // From multer
      videoFile ? "/videos/" + videoFile.filename : null, // From multer
      tags, // Assuming you have tags in your req.body
      examples, // From req.body
    ];

    // Execute the insert query
    db.query(insertQuery, values, (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ message: "Error inserting data" });
      }
      res
        .status(201)
        .json({ message: "Word added successfully", id: results.insertId });
    });
  }
);

// Add Interactive Word Endpoint
app.post(
  "/addinteractiveword",
  multer({
    storage: multer.diskStorage({
      destination: (req, file, cb) => {
        if (file.mimetype.startsWith("image/")) {
          cb(null, path.join(__dirname, "../client/public/img/")); // Directory for images
        } else {
          cb(new Error("Invalid file type"), false);
        }
      },
      filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname)); // Append timestamp to file name
      },
    }),
  }).fields([{ name: "image" }]),
  (req, res) => {
    const { title, translate, dictionary, tags } = req.body;
    const imageFile = req.files["image"] ? req.files["image"][0] : null;

    const insertQuery = `
      INSERT INTO interactive_words (title, translate, dictionary_id, image, tags)
      VALUES (?, ?, ?, ?, ?)`;

    const values = [
      title, // From req.body
      translate, // From req.body
      dictionary, // From req.body
      imageFile ? "/img/" + imageFile.filename : null, // From multer
      tags, // Assuming you have tags in your req.body
    ];

    // Execute the insert query
    db.query(insertQuery, values, (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ message: "Error inserting data" });
      }
      res
        .status(201)
        .json({ message: "Word added successfully", id: results.insertId });
    });
  }
);

// Add Normal word category
app.post(
  "/addcategory",
  multer({
    storage: multer.diskStorage({
      destination: (req, file, cb) => {
        if (file.mimetype.startsWith("image/")) {
          cb(null, path.join(__dirname, "../client/public/img/")); // Directory for images
        } else {
          cb(new Error("Invalid file type"), false);
        }
      },
      filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname)); // Append timestamp to file name
      },
    }),
  }).fields([{ name: "image" }]),
  (req, res) => {
    const { name } = req.body;
    const imageFile = req.files["image"] ? req.files["image"][0] : null;

    const insertQuery = `INSERT INTO categories (name, image) VALUES (?, ?)`;

    const values = [
      name, // From req.body
      imageFile ? imageFile.filename : null, // From multer
    ];

    // Execute the insert query
    db.query(insertQuery, values, (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ message: "Error inserting data" });
      }
      res
        .status(201)
        .json({ message: "category added successfully", id: results.insertId });
    });
  }
);

// Add interactive word dictionary
app.post(
  "/addinteractivedictionary",
  multer({
    storage: multer.diskStorage({
      destination: (req, file, cb) => {
        if (file.mimetype.startsWith("image/")) {
          cb(null, path.join(__dirname, "../client/public/img/")); // Directory for images
        } else {
          cb(new Error("Invalid file type"), false);
        }
      },
      filename: (req, file, cb) => {
        cb(null, Date.now() + path.extname(file.originalname)); // Append timestamp to file name
      },
    }),
  }).fields([{ name: "image" }]),
  (req, res) => {
    const { name } = req.body;
    const imageFile = req.files["image"] ? req.files["image"][0] : null;

    const insertQuery = `INSERT INTO interactive_dictionaries (name, image) VALUES (?, ?)`;

    const values = [
      name, // From req.body
      imageFile ? imageFile.filename : null, // From multer
    ];

    // Execute the insert query
    db.query(insertQuery, values, (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ message: "Error inserting data" });
      }
      res.status(201).json({
        message: "dictionary added successfully",
        id: results.insertId,
      });
    });
  }
);

app.post("/like", (req, res) => {
  const {
    userId,
    visualWordId,
    interactiveDictionaryId,
    clickable_dictionary_id,
    interactive_word_id,
  } = req.body;

  // Check if the user already liked the visual word
  const checkLikeQuery = `
    SELECT * FROM likes 
    WHERE user_id = ? AND (visual_word_id = ? OR interactive_dictionary_id = ? OR clickable_dictionary_id = ? OR interactive_word_id = ?)`;

  db.query(
    checkLikeQuery,
    [
      userId,
      visualWordId,
      interactiveDictionaryId,
      clickable_dictionary_id,
      interactive_word_id,
    ],
    (err, results) => {
      if (err) {
        console.error(err);
        return res.status(500).json({ error: "Database error" });
      }

      if (results.length > 0) {
        return res.status(409).json({ error: "Already liked" });
      }

      // Insert like
      const insertLikeQuery = `
      INSERT INTO likes (user_id, visual_word_id, interactive_dictionary_id, clickable_dictionary_id, interactive_word_id) 
      VALUES (?, ?, ?, ?, ?)`;

      db.query(
        insertLikeQuery,
        [
          userId,
          visualWordId,
          interactiveDictionaryId,
          clickable_dictionary_id,
          interactive_word_id,
        ],
        (err, result) => {
          if (err) {
            console.error(err);
            return res.status(500).json({ error: "Database error" });
          }
          res
            .status(201)
            .json({ message: "Liked successfully", likeId: result.insertId });
        }
      );
    }
  );
});

app.delete("/dislike/:id", (req, res) => {
  const likeId = req.params.id;

  const deleteLikeQuery = `
    DELETE FROM likes WHERE id = ?`;

  db.query(deleteLikeQuery, [likeId], (err) => {
    if (err) {
      console.error(err);
      return res.status(500).json({ error: "Database error" });
    }
    res.status(200).json({ message: "Disliked successfully" });
  });
});

// Endpoint to fetch clickable dictionary data
app.get("/clickable-dictionary/:id", (req, res) => {
  const dictionaryId = req.params.id;

  const query = `
    SELECT imageSrc, title, shapes
    FROM clickable_dictionary
    WHERE id = ?;
  `;

  db.query(query, [dictionaryId], (err, results) => {
    if (err) {
      console.error("Error fetching data:", err);
      return res.status(500).json({ error: "Failed to fetch data." });
    }

    if (results.length === 0) {
      return res.status(404).json({ error: "Dictionary not found." });
    }

    const dictionary = results[0];
    dictionary.shapes = JSON.parse(dictionary.shapes); // Parse the JSON string into an object
    res.json(dictionary);
  });
});

// Endpoint to fetch clickable dictionary data
app.get("/clickable-dictionaries", (req, res) => {
  const query = `
    SELECT id, imageSrc, title, shapes
    FROM clickable_dictionary;
  `;

  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching data:", err);
      return res.status(500).json({ error: "Failed to fetch data." });
    }

    const dictionaries = results;

    res.json(dictionaries);
  });
});

// ==================== ТЕМАТИЧЕСКИЕ СЛОВАРИ ====================

// --- Аэрокосмический словарь ---
app.get("/aerospace/categories", (req, res) => {
  db.query(
    "SELECT id, name_ru, name_en, name_fa, parent_id, sort_order FROM aerospace_categories ORDER BY sort_order, id",
    (err, results) => {
      if (err) {
        console.error("Aerospace categories error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.json(results);
    }
  );
});

app.get("/aerospace/terms", (req, res) => {
  const { categoryId, search } = req.query;
  let query = `
    SELECT t.*, c.name_ru AS category_name
    FROM aerospace_terms t
    LEFT JOIN aerospace_categories c ON t.category_id = c.id
    WHERE 1=1
  `;
  const params = [];

  if (categoryId) {
    query += " AND t.category_id = ?";
    params.push(categoryId);
  }
  if (search) {
    query += " AND (t.term_ru LIKE ? OR t.term_en LIKE ? OR t.term_fa LIKE ?)";
    const likeTerm = `%${search}%`;
    params.push(likeTerm, likeTerm, likeTerm);
  }

  query += " ORDER BY t.sort_index, t.id";

  db.query(query, params, (err, results) => {
    if (err) {
      console.error("Aerospace terms error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

app.post("/aerospace/term", (req, res) => {
  const { term_ru, term_en, term_fa, definition_ru, definition_en, definition_fa, category_id, part_of_speech, phonetic_ru, phonetic_en, examples } = req.body;
  if (!term_ru) {
    return res.status(400).json({ error: "term_ru обязателен" });
  }
  db.query(
    "INSERT INTO aerospace_terms (sort_index, term_ru, term_en, term_fa, definition_ru, definition_en, definition_fa, category_id, part_of_speech, phonetic_ru, phonetic_en, examples) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
    [
      req.body.sort_index || 0,
      term_ru,
      term_en || null,
      term_fa || null,
      definition_ru || null,
      definition_en || null,
      definition_fa || null,
      category_id || null,
      part_of_speech || null,
      phonetic_ru || null,
      phonetic_en || null,
      examples || null,
    ],
    (err, result) => {
      if (err) {
        console.error("Aerospace add term error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.status(201).json({ message: "Термин добавлен", id: result.insertId });
    }
  );
});

app.post("/aerospace/category", (req, res) => {
  const { name_ru, name_en, name_fa, sort_order } = req.body;
  if (!name_ru) {
    return res.status(400).json({ error: "name_ru обязателен" });
  }
  db.query(
    "INSERT INTO aerospace_categories (name_ru, name_en, name_fa, sort_order) VALUES (?, ?, ?, ?)",
    [name_ru, name_en || null, name_fa || null, sort_order || 0],
    (err, result) => {
      if (err) {
        console.error("Aerospace add category error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.status(201).json({ message: "Категория добавлена", id: result.insertId });
    }
  );
});

app.get("/aerospace/term/:id", (req, res) => {
  const id = req.params.id;
  db.query(
    "SELECT t.*, c.name_ru AS category_name_ru, c.name_en AS category_name_en, c.name_fa AS category_name_fa FROM aerospace_terms t LEFT JOIN aerospace_categories c ON t.category_id = c.id WHERE t.id = ?",
    [id],
    (err, results) => {
      if (err) {
        console.error("Aerospace term error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      if (results.length === 0) return res.status(404).json({ error: "Not found" });
      res.json(results[0]);
    }
  );
});

// --- Исторический словарь ---
const historicalUpload = multer({
  storage: multer.diskStorage({
    destination: (req, file, cb) => {
      let dir;
      if (file.mimetype.startsWith("image/")) {
        dir = path.join(__dirname, "../client/public/img/");
      } else if (file.mimetype.startsWith("video/")) {
        dir = path.join(__dirname, "../client/public/videos/");
      } else {
        dir = path.join(__dirname, "../client/public/documents/");
        if (!fs.existsSync(dir)) fs.mkdirSync(dir, { recursive: true });
      }
      cb(null, dir);
    },
    filename: (req, file, cb) => {
      const ext = path.extname(file.originalname) || "";
      cb(null, Date.now() + ext);
    },
  }),
}).fields([
  { name: "image", maxCount: 1 },
  { name: "video", maxCount: 1 },
  { name: "media", maxCount: 20 },
]);

app.post("/historical/term", historicalUpload, (req, res) => {
  const {
    headword_ru,
    equivalent_fa,
    date_gregorian,
    date_solar,
    interpretation,
    short,
    definition,
    history,
    stress,
    qr_code,
    graph_nodes,
    graph_links,
  } = req.body;
  if (!headword_ru || !equivalent_fa) {
    return res.status(400).json({ error: "headword_ru и equivalent_fa обязательны" });
  }

  const imageFile = req.files?.image?.[0];
  const videoFile = req.files?.video?.[0];
  const mediaFiles = req.files?.media || [];

  const imagePath = imageFile
    ? (imageFile.mimetype.startsWith("image/") ? "/img/" : "/videos/") + imageFile.filename
    : null;
  const mainVideoPath = videoFile ? "/videos/" + videoFile.filename : null;

  db.query(
    "INSERT INTO historical_terms (sort_index, headword_ru, stress, date_gregorian, date_solar, equivalent_fa, qr_code, interpretation, short, definition, history, image) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?, ?)",
    [
      req.body.sort_index || 0,
      headword_ru,
      stress || null,
      date_gregorian || null,
      date_solar || null,
      equivalent_fa,
      qr_code || null,
      interpretation || null,
      short || null,
      definition || null,
      history || null,
      imagePath,
    ],
    (err, result) => {
      if (err) {
        console.error("Historical add term error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      const termId = result.insertId;

      const insertMedia = (idx, cb) => {
        if (idx >= mediaFiles.length) return cb();
        const f = mediaFiles[idx];
        const mediaType = f.mimetype.startsWith("image/") ? "image" : f.mimetype.startsWith("video/") ? "video" : "document";
        const mediaPath = mediaType === "image" ? "/img/" + f.filename : mediaType === "video" ? "/videos/" + f.filename : "/documents/" + f.filename;
        db.query(
          "INSERT INTO historical_media (term_id, type, label, path, sort_order) VALUES (?, ?, ?, ?, ?)",
          [termId, mediaType, f.originalname || "", mediaPath, idx],
          (err2) => {
            if (err2) console.error("Historical media insert error:", err2);
            insertMedia(idx + 1, cb);
          }
        );
      };

      insertMedia(0, () => {
        let nodes = [];
        let links = [];
        try {
          if (graph_nodes) nodes = JSON.parse(graph_nodes);
          if (graph_links) links = JSON.parse(graph_links);
        } catch (e) {
          console.error("Graph JSON parse error:", e);
        }

        const insertNode = (idx, cb) => {
          if (idx >= nodes.length) return cb();
          const n = nodes[idx];
          db.query(
            "INSERT INTO historical_graph_nodes (term_id, node_id, label, x, y, node_type, date, description, sort_order) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)",
            [
              termId,
              n.node_id || n.id || `n${idx}`,
              n.label || "",
              n.x || 0,
              n.y || 0,
              n.node_type || "person",
              n.date || null,
              n.description || null,
              idx,
            ],
            (err2) => {
              if (err2) console.error("Graph node insert error:", err2);
              insertNode(idx + 1, cb);
            }
          );
        };

        const insertLink = (idx, cb) => {
          if (idx >= links.length) return cb();
          const l = links[idx];
          db.query(
            "INSERT INTO historical_graph_links (term_id, from_node, to_node) VALUES (?, ?, ?)",
            [termId, l.from || l.from_node || "", l.to || l.to_node || ""],
            (err2) => {
              if (err2) console.error("Graph link insert error:", err2);
              insertLink(idx + 1, cb);
            }
          );
        };

        insertNode(0, () => {
          insertLink(0, () => {
            if (mainVideoPath) {
              db.query(
                "INSERT INTO historical_media (term_id, type, label, path, sort_order) VALUES (?, ?, ?, ?, ?)",
                [termId, "video", "Основное видео", mainVideoPath, 999],
                () => {}
              );
            }
            res.status(201).json({ message: "Термин добавлен", id: termId });
          });
        });
      });
    }
  );
});

app.get("/historical/terms", (req, res) => {
  const { search, letter } = req.query;
  let query = "SELECT id, headword_ru, equivalent_fa, COALESCE(date_gregorian, date_solar) AS dates, short, image, LEFT(interpretation, 250) AS interpretation_preview FROM historical_terms WHERE 1=1";
  const params = [];

  if (search) {
    query += " AND (headword_ru LIKE ? OR equivalent_fa LIKE ? OR interpretation LIKE ?)";
    const likeTerm = `%${search}%`;
    params.push(likeTerm, likeTerm, likeTerm);
  }
  if (letter && letter !== "all") {
    query += " AND headword_ru LIKE ?";
    params.push(`${letter}%`);
  }

  query += " ORDER BY sort_index, headword_ru";

  db.query(query, params, (err, results) => {
    if (err) {
      console.error("Historical terms error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

app.get("/historical/term/:id", (req, res) => {
  const id = req.params.id;
  db.query("SELECT * FROM historical_terms WHERE id = ?", [id], (err, termResults) => {
    if (err) {
      console.error("Historical term error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    if (termResults.length === 0) return res.status(404).json({ error: "Not found" });

    const term = termResults[0];
    term.dates = term.date_gregorian || term.date_solar || "";
    term.ru = term.headword_ru;
    term.fa = term.equivalent_fa;

    db.query("SELECT * FROM historical_life_reign WHERE term_id = ?", [id], (err, lifeResults) => {
      if (!err && lifeResults && lifeResults.length > 0) {
        term.lifeReign = lifeResults[0];
        if (term.lifeReign.contemporaries_json) {
          try {
            term.lifeReign.contemporaries = { rulers: JSON.parse(term.lifeReign.contemporaries_json) };
          } catch (e) {
            term.lifeReign.contemporaries = { rulers: [] };
          }
        }
      }

      db.query("SELECT iran, russia, years FROM historical_sync_table WHERE term_id = ? ORDER BY sort_order", [id], (err, syncResults) => {
        term.syncTable = syncResults || [];

        db.query(
          "SELECT node_id, label, x, y, node_type, date, description FROM historical_graph_nodes WHERE term_id = ? ORDER BY sort_order",
          [id],
          (err, nodeResults) => {
            term.connections = nodeResults || [];

            db.query("SELECT from_node, to_node FROM historical_graph_links WHERE term_id = ?", [id], (err, linkResults) => {
              term.links = (linkResults || []).map((l) => ({ from: l.from_node, to: l.to_node }));

              db.query("SELECT type, label, path FROM historical_media WHERE term_id = ? ORDER BY sort_order", [id], (err, mediaResults) => {
                term.media = (mediaResults || []).map((m) => ({ type: m.type, label: m.label || "", path: m.path }));
                res.json(term);
              });
            });
          }
        );
      });
    });
  });
});

app.get("/historical/rulers", (req, res) => {
  db.query(
    "SELECT * FROM historical_rulers ORDER BY country, start_year",
    (err, results) => {
      if (err) {
        console.error("Historical rulers error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.json(results);
    }
  );
});

app.get("/historical/timeline-periods", (req, res) => {
  db.query(
    "SELECT * FROM historical_timeline_periods ORDER BY sort_order",
    (err, results) => {
      if (err) {
        console.error("Historical timeline error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.json(results);
    }
  );
});

// Change Password Endpoint
app.post("/change-password", async (req, res) => {
  const { userId, currentPassword, newPassword } = req.body;

  if (!userId || !currentPassword || !newPassword) {
    return res.status(400).json({ error: "All fields are required." });
  }

  // Query to fetch the user's current password from the database
  const query = `SELECT password FROM users WHERE id = ?`;

  db.query(query, [userId], async (error, results) => {
    if (error) {
      console.error("Database query error:", error);
      return res.status(500).json({ error: "Database error." });
    }

    if (results.length === 0) {
      return res.status(404).json({ error: "User not found." });
    }

    const user = results[0];

    // Compare the provided current password with the hashed password in the database
    const match = await bcrypt.compare(currentPassword, user.password);
    if (!match) {
      return res.status(400).json({ error: "Current password is incorrect." });
    }

    // Hash the new password
    const hashedNewPassword = await bcrypt.hash(newPassword, 10);

    // Update the password in the database
    const updateQuery = `UPDATE users SET password = ? WHERE id = ?`;

    db.query(updateQuery, [hashedNewPassword, userId], (updateError) => {
      if (updateError) {
        console.error("Error updating password:", updateError);
        return res.status(500).json({ error: "Failed to update password." });
      }

      res.status(200).json({ message: "Password updated successfully." });
    });
  });
});

// Endpoint for admin to update a user's password
app.post("/admin-change-password", async (req, res) => {
  const { userId, newPassword } = req.body;

  if (!userId || !newPassword) {
    return res.status(400).json({ error: "User ID and new password are required." });
  }

  try {
    const hashedPassword = await bcrypt.hash(newPassword, 10);

    const query = `UPDATE users SET password = ? WHERE id = ?`;

    db.query(query, [hashedPassword, userId], (err) => {
      if (err) {
        console.error("Database query error:", err);
        return res.status(500).json({ error: "Database error." });
      }
      res.status(200).json({ message: "Password updated successfully." });
    });
  } catch (error) {
    console.error("Error hashing password:", error);
    res.status(500).json({ error: "Internal server error." });
  }
});

// Endpoint for admin to change a user's role
app.post("/change-role", (req, res) => {
  const { userId, newRole } = req.body;

  if (!userId || !newRole) {
    return res.status(400).json({ error: "User ID and new role are required." });
  }

  // Query to get the role ID from the roles table
  const getRoleIdQuery = `SELECT id FROM roles WHERE name = ?`;

  db.query(getRoleIdQuery, [newRole], (roleErr, roleResults) => {
    if (roleErr) {
      console.error("Database query error:", roleErr);
      return res.status(500).json({ error: "Database error." });
    }

    if (roleResults.length === 0) {
      return res.status(400).json({ error: "Invalid role." });
    }

    const roleId = roleResults[0].id;

    // Ensure at least one admin exists
    const checkAdminQuery = `SELECT COUNT(*) AS adminCount FROM users WHERE role = 1`;

    db.query(checkAdminQuery, (adminErr, adminResults) => {
      if (adminErr) {
        console.error("Database query error:", adminErr);
        return res.status(500).json({ error: "Database error." });
      }

      const adminCount = adminResults[0].adminCount;

      if (adminCount === 1 && roleId !== 1) {
        // Check if the user being updated is the only admin
        const isOnlyAdminQuery = `SELECT role FROM users WHERE id = ?`;

        db.query(isOnlyAdminQuery, [userId], (onlyAdminErr, onlyAdminResults) => {
          if (onlyAdminErr) {
            console.error("Database query error:", onlyAdminErr);
            return res.status(500).json({ error: "Database error." });
          }

          if (onlyAdminResults.length > 0 && onlyAdminResults[0].role === 1) {
            return res.status(400).json({
              error: "At least one admin must exist. Cannot remove the last admin.",
            });
          }

          // Proceed to update the role
          updateUserRole(userId, roleId, res);
        });
      } else {
        // Proceed to update the role
        updateUserRole(userId, roleId, res);
      }
    });
  });
});

// Helper function to update the user's role
function updateUserRole(userId, roleId, res) {
  const updateRoleQuery = `UPDATE users SET role = ? WHERE id = ?`;

  db.query(updateRoleQuery, [roleId, userId], (updateErr) => {
    if (updateErr) {
      console.error("Database query error:", updateErr);
      return res.status(500).json({ error: "Database error." });
    }
    res.status(200).json({ message: "Role updated successfully." });
  });
}

// Update user profile (display name, optional password)
app.put("/update-profile", async (req, res) => {
  const { userId, display_name, currentPassword, newPassword } = req.body;

  if (!userId || !display_name) {
    return res.status(400).json({ error: "userId and display_name are required." });
  }

  try {
    if (newPassword) {
      const query = `SELECT password FROM users WHERE id = ?`;
      db.query(query, [userId], async (error, results) => {
        if (error) {
          console.error("Database query error:", error);
          return res.status(500).json({ error: "Database error." });
        }
        if (results.length === 0) {
          return res.status(404).json({ error: "User not found." });
        }
        const match = await bcrypt.compare(currentPassword, results[0].password);
        if (!match) {
          return res.status(400).json({ error: "Current password is incorrect." });
        }
        const hashedNewPassword = await bcrypt.hash(newPassword, 10);
        const updateQuery = `UPDATE users SET display_name = ?, password = ? WHERE id = ?`;
        db.query(updateQuery, [display_name, hashedNewPassword, userId], (updateErr) => {
          if (updateErr) {
            console.error("Error updating profile:", updateErr);
            return res.status(500).json({ error: "Failed to update profile." });
          }
          res.status(200).json({ message: "Profile updated successfully." });
        });
      });
    } else {
      const updateQuery = `UPDATE users SET display_name = ? WHERE id = ?`;
      db.query(updateQuery, [display_name, userId], (updateErr) => {
        if (updateErr) {
          console.error("Error updating profile:", updateErr);
          return res.status(500).json({ error: "Failed to update profile." });
        }
        res.status(200).json({ message: "Profile updated successfully." });
      });
    }
  } catch (error) {
    console.error("Error updating profile:", error);
    res.status(500).json({ error: "Internal server error." });
  }
});

// Get user's own questions and questions they replied to (with all replies for building tree)
app.get("/my-questions", (req, res) => {
  const userId = req.query.userId;
  if (!userId) {
    return res.status(400).json({ error: "userId is required." });
  }

  const myQuestionsQuery = `
    SELECT q.id, q.comment, q.parent_id, q.user_id, u.display_name
    FROM questions q
    LEFT JOIN users u ON q.user_id = u.id
    WHERE q.user_id = ? AND q.parent_id IS NULL
    ORDER BY q.id DESC
  `;

  const allQuestionsQuery = `
    SELECT q.id, q.comment, q.parent_id, q.user_id, u.display_name
    FROM questions q
    LEFT JOIN users u ON q.user_id = u.id
    ORDER BY q.id DESC
  `;

  db.query(myQuestionsQuery, [userId], (err, myQuestions) => {
    if (err) {
      console.error("Error fetching my questions:", err);
      return res.status(500).json({ error: "Failed to fetch questions." });
    }

    // Get questions user replied to (including nested replies)
    db.query(
      "SELECT id, parent_id FROM questions WHERE user_id = ? AND parent_id IS NOT NULL",
      [userId],
      (errReplies, userReplies) => {
        if (errReplies) {
          console.error("Error fetching user replies:", errReplies);
          return res.status(500).json({ error: "Failed to fetch questions." });
        }

        const getRootId = (parentId, callback) => {
          db.query(
            "SELECT id, parent_id FROM questions WHERE id = ?",
            [parentId],
            (e, rows) => {
              if (e || !rows.length) return callback(null);
              const row = rows[0];
              if (row.parent_id === null) return callback(row.id);
              getRootId(row.parent_id, callback);
            }
          );
        };

        const rootIds = new Set();
        let processed = 0;
        const finish = (repliedQuestions) => {
          db.query(allQuestionsQuery, [], (errAll, allQuestions) => {
            res.json({
              myQuestions,
              repliedQuestions: errAll ? [] : repliedQuestions,
              allQuestions: errAll ? [] : allQuestions,
            });
          });
        };
        if (userReplies.length === 0) {
          return finish([]);
        }
        userReplies.forEach((r) => {
          getRootId(r.parent_id, (rootId) => {
            if (rootId) rootIds.add(rootId);
            processed++;
            if (processed === userReplies.length) {
              const ids = [...rootIds];
              if (ids.length === 0) {
                return res.json({ myQuestions, repliedQuestions: [] });
              }
              const placeholders = ids.map(() => "?").join(",");
              const repliedQuery = `
                SELECT q.id, q.comment, q.parent_id, q.user_id, u.display_name
                FROM questions q
                LEFT JOIN users u ON q.user_id = u.id
                WHERE q.parent_id IS NULL AND q.id IN (${placeholders}) AND q.user_id != ?
                ORDER BY q.id DESC
              `;
              db.query(repliedQuery, [...ids, userId], (err2, repliedQuestions) => {
                if (err2) {
                  console.error("Error fetching replied questions:", err2);
                  return res.status(500).json({ error: "Failed to fetch questions." });
                }
                finish(repliedQuestions);
              });
            }
          });
        });
      }
    );
  });
});

// Add endpoint to fetch all users
app.get("/users", (req, res) => {
  const query = `SELECT u.id, u.display_name, u.email, u.role, r.name AS user_role FROM users u
  LEFT JOIN roles r ON r.id = u.role`;

  db.query(query, (err, results) => {
    if (err) {
      console.error("Database query error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

// Get all questions and their replies
app.get("/questions", (req, res) => {
  const query = `
    SELECT q.id, q.comment, q.parent_id, q.user_id, u.display_name
    FROM questions q
    LEFT JOIN users u ON q.user_id = u.id
    ORDER BY q.id DESC
  `;
  db.query(query, (err, results) => {
    if (err) {
      console.error("Error fetching questions:", err);
      return res.status(500).json({ error: "Failed to fetch questions." });
    }
    res.json(results);
  });
});

// Post a new question or reply
app.post("/questions", (req, res) => {
  const { comment, parent_id, user_id } = req.body;
  if (!comment || !user_id) {
    return res.status(400).json({ error: "Comment and user_id are required." });
  }
  const query = `
    INSERT INTO questions (comment, parent_id, user_id)
    VALUES (?, ?, ?)
  `;
  db.query(query, [comment, parent_id || null, user_id], (err, result) => {
    if (err) {
      console.error("Error posting question:", err);
      return res.status(500).json({ error: "Failed to post question." });
    }
    res.status(201).json({ message: "Posted successfully", id: result.insertId });
  });
});

// ==================== ТЕСТЫ (грамматика, чтение) ====================

app.get("/tests/grammar/categories", (req, res) => {
  db.query("SELECT id, name FROM grammer_categories ORDER BY id", (err, results) => {
    if (err) {
      console.error("Grammar categories error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

app.get("/tests/grammar/questions", (req, res) => {
  const { categoryId } = req.query;
  let query = "SELECT id, question, options, correct_answer, category_id FROM grammer_questions WHERE 1=1";
  const params = [];
  if (categoryId) {
    query += " AND category_id = ?";
    params.push(categoryId);
  }
  query += " ORDER BY category_id, id";
  db.query(query, params, (err, results) => {
    if (err) {
      console.error("Grammar questions error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

app.post("/tests/grammar/answer", (req, res) => {
  const { userId, liked_questions, questions, answers, answers_result } = req.body;
  if (!userId || !questions || !answers || !answers_result) {
    return res.status(400).json({ error: "userId, questions, answers, answers_result required" });
  }
  const now = new Date().toISOString().slice(0, 19).replace("T", " ");
  db.query(
    "INSERT INTO grammer_answers (user_id, liked_questions, questions, answers, answers_result, updated_at, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)",
    [userId, JSON.stringify(liked_questions || []), JSON.stringify(questions), JSON.stringify(answers), JSON.stringify(answers_result), now, now],
    (err, result) => {
      if (err) {
        console.error("Grammar answer error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.status(201).json({ message: "Saved", id: result.insertId });
    }
  );
});

app.get("/tests/reading/texts", (req, res) => {
  db.query("SELECT id, title, level, image FROM reading_texts ORDER BY id", (err, results) => {
    if (err) {
      console.error("Reading texts error:", err);
      return res.status(500).json({ error: "Database error" });
    }
    res.json(results);
  });
});

app.get("/tests/reading/text/:id", (req, res) => {
  const id = req.params.id;
  db.query("SELECT * FROM reading_texts WHERE id = ?", [id], (err, textResults) => {
    if (err || !textResults || textResults.length === 0) {
      return res.status(404).json({ error: "Not found" });
    }
    const text = textResults[0];
    db.query("SELECT id, text, options, correct_answer FROM reading_questions WHERE text_id = ? ORDER BY id", [id], (err, qResults) => {
      text.questions = err ? [] : qResults;
      db.query("SELECT id, passage, correct_answers, options FROM reading_interactives WHERE text_id = ? ORDER BY id", [id], (err, iResults) => {
        text.interactives = err ? [] : iResults;
        res.json(text);
      });
    });
  });
});

app.post("/tests/reading/answer", (req, res) => {
  const { userId, text_id, reading_answers, interactive_answers, liked } = req.body;
  if (!userId || !text_id) {
    return res.status(400).json({ error: "userId and text_id required" });
  }
  const now = new Date().toISOString().slice(0, 19).replace("T", " ");
  db.query(
    "INSERT INTO reading_answers (user_id, text_id, reading_answers, interactive_answers, liked, updated_at, created_at) VALUES (?, ?, ?, ?, ?, ?, ?)",
    [userId, text_id, JSON.stringify(reading_answers || []), JSON.stringify(interactive_answers || []), liked ? 1 : 0, now, now],
    (err, result) => {
      if (err) {
        console.error("Reading answer error:", err);
        return res.status(500).json({ error: "Database error" });
      }
      res.status(201).json({ message: "Saved", id: result.insertId });
    }
  );
});

// ============ Articles API ============
// Важно: более специфичные маршруты (/articles/filters/*, /articles/featured) должны быть ДО /articles/:id
app.get("/articles", (req, res) => {
  const { search, category, tag, year, month, author, typeId } = req.query;
  let query = `
    SELECT a.id, a.title, a.summary, a.authors, a.year, a.views_count, a.downloads_count,
           at.name AS type_name
    FROM articles a
    LEFT JOIN article_types at ON a.type_id = at.id
    WHERE 1=1
  `;
  const params = [];

  if (search && search.trim()) {
    query += ` AND (a.title LIKE ? OR a.summary LIKE ? OR a.abstract LIKE ? OR a.keywords LIKE ? OR a.authors LIKE ?)`;
    const term = `%${search.trim()}%`;
    params.push(term, term, term, term, term);
  }
  if (year) {
    query += ` AND a.year = ?`;
    params.push(parseInt(year));
  }
  if (month) {
    query += ` AND a.month = ?`;
    params.push(parseInt(month));
  }
  if (author && author.trim()) {
    query += ` AND a.authors LIKE ?`;
    params.push(`%${author.trim()}%`);
  }
  if (typeId) {
    query += ` AND a.type_id = ?`;
    params.push(parseInt(typeId));
  }
  if (category) {
    query += ` AND EXISTS (SELECT 1 FROM article_category_link acl WHERE acl.article_id = a.id AND acl.category_id = ?)`;
    params.push(parseInt(category));
  }
  if (tag) {
    query += ` AND EXISTS (SELECT 1 FROM article_tag_link atl WHERE atl.article_id = a.id AND atl.tag_id = ?)`;
    params.push(parseInt(tag));
  }

  query += ` ORDER BY a.year DESC, a.id DESC`;

  db.query(query, params, (err, results) => {
    if (err) {
      console.error("Articles list error:", err);
      return res.status(500).json({ error: err.message });
    }
    res.json(results);
  });
});

app.get("/articles/filters/categories", (req, res) => {
  db.query("SELECT id, name FROM article_categories ORDER BY name", (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

app.get("/articles/filters/tags", (req, res) => {
  db.query("SELECT id, name FROM article_tags ORDER BY name", (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

app.get("/articles/filters/types", (req, res) => {
  db.query("SELECT id, name FROM article_types ORDER BY id", (err, results) => {
    if (err) return res.status(500).json({ error: err.message });
    res.json(results);
  });
});

app.get("/articles/featured", (req, res) => {
  db.query(
    `SELECT a.id, a.title, a.summary, a.authors, a.year, at.name AS type_name
     FROM articles a
     LEFT JOIN article_types at ON a.type_id = at.id
     ORDER BY a.views_count DESC, a.id DESC
     LIMIT 4`,
    (err, results) => {
      if (err) return res.status(500).json({ error: err.message });
      res.json(results);
    }
  );
});

app.get("/articles/:id", (req, res) => {
  const id = parseInt(req.params.id);
  if (!id) return res.status(400).json({ error: "Invalid id" });

  db.query(
    `SELECT a.*, at.name AS type_name FROM articles a
     LEFT JOIN article_types at ON a.type_id = at.id
     WHERE a.id = ?`,
    [id],
    (err, results) => {
      if (err) {
        console.error("Article fetch error:", err);
        return res.status(500).json({ error: err.message });
      }
      if (!results.length) return res.status(404).json({ error: "Article not found" });
      res.json(results[0]);
    }
  );
});

app.post("/articles/:id/view", (req, res) => {
  const id = parseInt(req.params.id);
  if (!id) return res.status(400).json({ error: "Invalid id" });
  db.query("UPDATE articles SET views_count = views_count + 1 WHERE id = ?", [id], (err) => {
    if (err) console.error("View count error:", err);
    res.json({ ok: true });
  });
});

app.post("/articles/:id/download", (req, res) => {
  const id = parseInt(req.params.id);
  if (!id) return res.status(400).json({ error: "Invalid id" });
  db.query("UPDATE articles SET downloads_count = downloads_count + 1 WHERE id = ?", [id], (err) => {
    if (err) console.error("Download count error:", err);
    res.json({ ok: true });
  });
});

// Start the server
const seedThematic = require("./seedThematicDictionaries");
app.listen(port, () => {
  console.log(`Server running on http://localhost:${port}`);
  seedThematic.run();
});

//سرور روی پورت داده شده که الان 3000 است اجرا می شود
//در صورت موفقیت آمیز بودن، کال بک فانکشن که ورودی دوم listen
// است، اجرا می شود
