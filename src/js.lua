JS = {
    HideMic = [[
        if (!window.__microphoneObserver) {
            const hideMicrophones = () => {
                document.querySelectorAll('.hotkeys-tips__mic').forEach(el => {
                    el.style.display = 'none';
                });
            };

            hideMicrophones();

            window.__microphoneObserver = new MutationObserver(() => {
                hideMicrophones();
            });

            window.__microphoneObserver.observe(document.body, {
                childList: true,
                subtree: true
            });
        }
    ]],
    ShowMic = [[
        if (window.__microphoneObserver) {
            window.__microphoneObserver.disconnect();
            window.__microphoneObserver = null;
        }

        document.querySelectorAll('.hotkeys-tips__mic').forEach(el => {
            el.style.display = '';
        });
    ]]
}
