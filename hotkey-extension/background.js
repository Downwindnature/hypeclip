// 高燃截取・遊戲中快捷鍵
// 全域快捷鍵（Chrome 沒有焦點時也有效）→ 通知所有開著的「高燃截取」分頁剪片。

const BADGE = {
  ok: ['OK', '#16a34a'],   // 有分頁正在回溯錄影，已剪下
  idle: ['OFF', '#b45309'], // 找到網頁，但還沒按「開始回溯錄影」
  none: ['?', '#dc2626'],   // 沒找到網頁（或擴充還沒注入，請重新整理網頁）
};

async function fire() {
  let tabs = [];
  try { tabs = await chrome.tabs.query({}); } catch (e) { return; }
  const states = await Promise.all(tabs.map(async (tab) => {
    if (tab.id == null) return null;
    try {
      const res = await chrome.tabs.sendMessage(tab.id, { type: 'hypeclip:clip' });
      return res && res.state ? res.state : null;
    } catch (e) {
      return null; // 這個分頁沒有「高燃截取」
    }
  }));
  const kind = states.includes('ready') ? 'ok' : states.includes('idle') ? 'idle' : 'none';
  const [text, color] = BADGE[kind];
  try {
    await chrome.action.setBadgeBackgroundColor({ color });
    await chrome.action.setBadgeText({ text });
    setTimeout(() => { chrome.action.setBadgeText({ text: '' }).catch(() => {}); }, 2500);
  } catch (e) {}
}

chrome.commands.onCommand.addListener((command) => {
  if (command === 'clip') fire();
});

// 點工具列上的擴充圖示也能剪
chrome.action.onClicked.addListener(() => { fire(); });
