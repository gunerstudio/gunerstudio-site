// Visitor statistics with GoatCounter: no cookies, nothing stored in the visitor's browser.
// Links in posts look like https://gunerstudio.se/?utm_campaign=2027-01-05-drums&utm_source=instagram
(function () {
  var CODE = "gunerstudio";   // the account name in https://<CODE>.goatcounter.com
  if (location.hostname.replace(/^www\./, "") !== "gunerstudio.se") return;

  // Remember which post the visitor came from by passing it along in links within the site,
  // so that an application can be traced to a post even if it is sent from another page.
  var q = new URLSearchParams(location.search);
  var post = (q.get("utm_campaign") || q.get("from") || "").toLowerCase().replace(/[^a-z0-9_-]/g, "").slice(0, 60);
  if (post) document.querySelectorAll("a[href]").forEach(function (a) {
    if (a.origin !== location.origin || a.getAttribute("href").charAt(0) === "#") return;
    var u = new URL(a.href);
    u.searchParams.set("from", post);
    a.href = u.href;
  });

  // Called by the forms once an application has been sent. Never includes anything the visitor typed.
  window.countEvent = function (name) {
    if (window.goatcounter && window.goatcounter.count)
      window.goatcounter.count({ path: name + (post ? "-from-" + post : ""), title: name, event: true });
  };

  var s = document.createElement("script");
  s.async = true;
  s.src = "https://gc.zgo.at/count.js";
  s.dataset.goatcounter = "https://" + CODE + ".goatcounter.com/count";
  document.head.appendChild(s);
})();
