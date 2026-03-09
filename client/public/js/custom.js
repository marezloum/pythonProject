(function () {
  function applyOpenStyles() {
    var lines = document.querySelectorAll(".line");
    var lineOne = document.querySelector(".line-one");
    var lineTwo = document.querySelector(".line-two");
    var menu = document.querySelector(".menu");
    var isLoggedIn = document.querySelector("header.header-logged-in");
    var menuWidth = isLoggedIn ? "850px" : "500px";
    if (lines.length) lines.forEach(function (l) { l.style.cssText = "width: " + menuWidth + "; transition: width .5s, transform .2s linear .5s; cursor: default;"; });
    if (lineOne) lineOne.style.cssText = "transform: translatey(15px); transition: width .5s, transform .2s linear .5s;";
    if (lineTwo) lineTwo.style.cssText = "transform: translatey(-20px); transition: width .5s, transform .2s linear .5s;";
    if (menu) menu.style.cssText = "visibility: visible; opacity: 1; transition: visibility .5s linear .6s, opacity .5s;";
  }

  function applyClosedStyles() {
    var lines = document.querySelectorAll(".line");
    var lineOne = document.querySelector(".line-one");
    var lineTwo = document.querySelector(".line-two");
    var menu = document.querySelector(".menu");
    if (lines.length) lines.forEach(function (l) { l.style.cssText = "width: 50px; transition: transform .3s linear .5s, width .5s; cursor: pointer;"; });
    if (lineOne) lineOne.style.cssText = "transform: translatey(35px); transition: transform .3s linear .5s, width .5s;";
    if (lineTwo) lineTwo.style.cssText = "transform: translatey(-35px); transition: transform .3s linear .5s, width .5s;";
    if (menu) menu.style.cssText = "visibility: hidden; opacity: 0; transition: visibility .2s, opacity .5s;";
  }

  function init() {
    var lines = document.querySelectorAll(".line");
    var menu = document.querySelector(".menu");
    if (!lines.length || !menu) return;

    lines.forEach(function (line) {
      line.addEventListener("click", function () {
        applyOpenStyles();
      });
    });

    menu.addEventListener("click", function () {
      applyClosedStyles();
    });

    var center = document.querySelector(".center");
    document.addEventListener("mouseup", function (e) {
      if (center && !center.contains(e.target)) {
        applyClosedStyles();
      }
    });
  }

  if (document.readyState === "loading") {
    document.addEventListener("DOMContentLoaded", init);
  } else {
    init();
  }
})();
