// 只在「高燃截取」網頁上作用：把擴充收到的快捷鍵轉給網頁。
(() => {
  const root = document.documentElement;
  if (root.dataset.hypeclip === undefined) return; // 不是高燃截取的網頁

  root.dataset.hypeclipExt = '1';
  window.postMessage({ source: 'hypeclip-ext', cmd: 'hello' }, '*');

  chrome.runtime.onMessage.addListener((msg, _sender, sendResponse) => {
    if (!msg || msg.type !== 'hypeclip:clip') return;
    window.postMessage({ source: 'hypeclip-ext', cmd: 'clip' }, '*');
    sendResponse({ state: root.dataset.hypeclip || 'idle' });
  });
})();
