(function () {
    const form = document.getElementById('waitlist');
    const input = document.getElementById('email');
    const msg = document.getElementById('formMsg');
    const button = form.querySelector('button');

    const STORAGE_KEY = 'axonflow.waitlist';

    const isValidEmail = (value) =>
        /^[^\s@]+@[^\s@]+\.[^\s@]{2,}$/.test(value.trim());

    const setMessage = (text, type) => {
        msg.textContent = text;
        msg.className = 'form-msg' + (type ? ' ' + type : '');
    };

    const saveLocally = (email) => {
        try {
            const existing = JSON.parse(localStorage.getItem(STORAGE_KEY) || '[]');
            if (!existing.includes(email)) {
                existing.push(email);
                localStorage.setItem(STORAGE_KEY, JSON.stringify(existing));
            }
        } catch (_) { /* storage may be unavailable */ }
    };

    form.addEventListener('submit', async (e) => {
        e.preventDefault();
        const email = input.value.trim();

        if (!isValidEmail(email)) {
            setMessage('Please enter a valid email address.', 'error');
            input.focus();
            return;
        }

        button.disabled = true;
        const originalLabel = button.textContent;
        button.textContent = 'Joining...';
        setMessage('', '');

        // TODO: replace with your real endpoint (Formspree, Resend, Supabase, etc.)
        // Example: await fetch('https://formspree.io/f/your-id', { method: 'POST', ... })
        await new Promise((r) => setTimeout(r, 600));

        saveLocally(email);

        form.reset();
        button.disabled = false;
        button.textContent = originalLabel;
        setMessage("You're on the list. We'll be in touch soon.", 'success');
    });
})();
