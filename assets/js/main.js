(function () {
  "use strict";

  // 明暗主题切换
  var btn = document.getElementById("theme-toggle");
  if (btn) {
    btn.addEventListener("click", function () {
      var cur = document.documentElement.dataset.theme || "dark";
      var next = cur === "dark" ? "light" : "dark";
      document.documentElement.dataset.theme = next;
      try { localStorage.setItem("omom-video-theme", next); } catch (e) {}
    });
  }

  var frame = document.getElementById("player-frame");

  // B站分集选集：点击某集切换播放器到对应 P
  document.querySelectorAll(".playlist[data-bvid]").forEach(function (list) {
    list.addEventListener("click", function (e) {
      var item = e.target.closest(".playlist-item");
      if (!item || !frame) return;
      var bvid = list.getAttribute("data-bvid");
      var p = item.getAttribute("data-p");
      frame.src = "https://player.bilibili.com/player.html?bvid=" + bvid + "&p=" + p + "&autoplay=1&high_quality=1&danmaku=0";
      list.querySelectorAll(".playlist-item").forEach(function (b) { b.classList.remove("active"); });
      item.classList.add("active");
      if (frame.scrollIntoView) frame.scrollIntoView({ behavior: "smooth", block: "start" });
    });
  });

  // YouTube 播放列表选集：点击某视频切换播放器
  document.querySelectorAll(".playlist[data-kind='youtube']").forEach(function (list) {
    list.addEventListener("click", function (e) {
      var item = e.target.closest(".playlist-item");
      if (!item || !frame) return;
      var vid = item.getAttribute("data-vid");
      frame.src = "https://www.youtube.com/embed/" + vid + "?autoplay=1";
      list.querySelectorAll(".playlist-item").forEach(function (b) { b.classList.remove("active"); });
      item.classList.add("active");
      if (frame.scrollIntoView) frame.scrollIntoView({ behavior: "smooth", block: "start" });
    });
  });
})();