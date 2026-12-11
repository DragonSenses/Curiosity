chrome.commands.onCommand.addListener((command) => {
  console.log("Command fired:", command);

  if (command === "click-buttons") {
    chrome.tabs.query({ active: true, currentWindow: true }, (tabs) => {
      if (!tabs.length) return;

      chrome.tabs.sendMessage(tabs[0].id, {
        action: "clickButtons"
      });
    });
  }
});
