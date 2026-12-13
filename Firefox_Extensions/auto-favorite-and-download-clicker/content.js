chrome.runtime.onMessage.addListener((request) => {
  if (request.action !== "clickButtons") {
    return;
  }

  const favoriteButton = document.querySelector("#favorite");
  const downloadButton = document.querySelector("#download");

  if (favoriteButton) {
    favoriteButton.click();
  }

  if (downloadButton) {
    setTimeout(() => {
      downloadButton.click();

      setTimeout(() => {
        const torrentButton = [...document.querySelectorAll(".download-menu-item")]
          .find(btn => btn.textContent.trim() === "Torrent");

        if (torrentButton) {
          torrentButton.click();
        }
      }, 250);

    }, 1265); // 1000 milliseconds = 1 second || Avg Human Reaction Time is 265ms
  }
});
