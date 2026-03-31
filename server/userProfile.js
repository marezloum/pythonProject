const db = require("./db");

const PROFILE_QUERY = `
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

function buildUserFromRows(results) {
  if (!results || results.length === 0) return null;
  const user = { ...results[0] };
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
  return user;
}

function loadUserProfile(userId, callback) {
  db.query(PROFILE_QUERY, [userId], (error, results) => {
    if (error) return callback(error);
    callback(null, buildUserFromRows(results));
  });
}

module.exports = { loadUserProfile, PROFILE_QUERY };
