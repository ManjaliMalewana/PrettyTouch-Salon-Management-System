<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<style>
#pt-testimonials { background: #F3E8DF; padding: 90px 24px; color: #3C2922; scroll-margin-top: 110px; }
#pt-testimonials .pt-review-wrap { max-width: 1200px; margin: auto; }
#pt-testimonials .pt-review-heading { text-align: center; margin: 0 auto 48px; }
#pt-testimonials .pt-review-label { color: #914C63; font-size: 12px; letter-spacing: 3px; font-weight: 600; text-transform: uppercase; }
#pt-testimonials h2 { font: 400 clamp(2rem,4vw,3.5rem)/1.2 Georgia,serif; color: #3C2922; margin: 16px 0; }
#pt-testimonials .pt-review-line { width: 65px; height: 1px; background: #B89570; margin: 22px auto; }
#pt-testimonials .pt-review-heading p { color: #765E55; font-size: 15px; }
#pt-testimonials #ratingsGrid { display: grid; grid-template-columns: repeat(3,minmax(0,1fr)); gap: 26px; }
#pt-testimonials .pt-review-card { display: flex; flex-direction: column; min-height: 270px; padding: 30px; background: #FFFAF5; border: 1px solid #DDC5B0; border-radius: 20px; box-shadow: 0 10px 30px rgba(60,41,34,.06); animation: ptReviewIn .65s ease both; animation-delay: var(--pt-delay,0ms); }
#pt-testimonials .pt-quote { font: 64px/.65 Georgia,serif; color: #B89570; margin: 8px 0 15px; }
#pt-testimonials .pt-stars { display: flex; gap: 4px; color: #99712D; font-size: 18px; margin-bottom: 18px; }
#pt-testimonials .pt-empty-star { color: #C6B7AB; }
#pt-testimonials .pt-comment { color: #634D44; font: italic 18px/1.65 Georgia,serif; overflow-wrap: anywhere; margin: 0 0 26px; white-space: pre-wrap; }
#pt-testimonials .pt-review-person { display: flex; align-items: center; gap: 12px; padding-top: 18px; border-top: 1px solid #EBD9C9; margin-top: auto; }
#pt-testimonials .pt-avatar { width: 44px; height: 44px; flex: 0 0 44px; display: grid; place-items: center; border-radius: 50%; background: #EBD9C9; font-weight: 600; color: #3C2922; }
#pt-testimonials .pt-person-name { font-size: 14px; font-weight: 600; overflow-wrap: anywhere; }
#pt-testimonials .pt-controls { display: flex; align-items: center; justify-content: center; flex-wrap: wrap; gap: 15px; margin-top: 30px; }
#pt-testimonials .pt-controls[hidden], #pt-testimonials [hidden] { display: none !important; }
#pt-testimonials .pt-control { border: 1px solid #B89570; background: #FFFAF5; color: #3C2922; border-radius: 50px; padding: 11px 20px; cursor: pointer; font-size: 13px; transition: background .25s,color .25s; }
#pt-testimonials .pt-control:hover { background: #3C2922; color: #FFFAF5; }
#pt-testimonials .pt-control:disabled { opacity: .5; cursor: default; }
#pt-testimonials .pt-control:focus-visible { outline: 2px solid #914C63; outline-offset: 4px; }
#pt-testimonials #noRatings { text-align: center; color: #765E55; padding: 25px; }
@keyframes ptReviewIn { from { opacity: 0; transform: translateY(20px); } to { opacity: 1; transform: translateY(0); } }
@media(max-width: 950px) { #pt-testimonials #ratingsGrid { grid-template-columns: repeat(2,minmax(0,1fr)); } }
@media(max-width: 650px) { #pt-testimonials { padding: 60px 18px; } #pt-testimonials #ratingsGrid { grid-template-columns: 1fr; } }
@media(prefers-reduced-motion: reduce) { #pt-testimonials .pt-review-card { animation: none; } #pt-testimonials .pt-control { transition: none; } }
</style>
<section id="pt-testimonials" class="feedback-section" aria-labelledby="pt-review-title">
  <div class="pt-review-wrap">
    <div class="pt-review-heading">
      <span class="pt-review-label">Kind Words From Our Clients</span>
      <h2 id="pt-review-title">Beauty, Through Your Eyes.</h2>
      <div class="pt-review-line" aria-hidden="true"></div>
      <p>Every beautiful experience has a story.</p>
    </div>
    <div id="noRatings" role="status">Loading customer reviews...</div>
    <div id="ratingsGrid" aria-label="Customer reviews"></div>
    <div class="pt-controls" id="pt-review-controls" hidden>
      <button type="button" class="pt-control" id="pt-review-next">More reviews <span aria-hidden="true">&#8594;</span></button>
      <button type="button" class="pt-control" id="pt-review-pause">Pause rotation</button>
    </div>
  </div>
</section>
<script>
(function () {
    const section = document.getElementById('pt-testimonials');
    const grid = document.getElementById('ratingsGrid');
    const status = document.getElementById('noRatings');
    const controls = document.getElementById('pt-review-controls');
    const nextButton = document.getElementById('pt-review-next');
    const pauseButton = document.getElementById('pt-review-pause');
    const motion = window.matchMedia('(prefers-reduced-motion: reduce)');
    let nextStart = 0, busy = false, hasMore = false, visible = true;
    let paused = motion.matches, hovering = false, focused = false, timer = null;
    let lastSignature = '', pageStart = 0;
    function element(tag, cls, value) {
        const node = document.createElement(tag);
        node.className = cls;
        if (value !== undefined) node.textContent = value;
        return node;
    }
    function makeCard(data, index) {
        const card = element('article', 'pt-review-card');
        card.style.setProperty('--pt-delay', (index * 120) + 'ms');
        const user = data.createdByFullUser || {};
        const name = [user.firstName, user.lastName].filter(Boolean).join(' ').trim() || 'Customer';
        const initials = name.split(/\s+/).slice(0,2).map(function (word) { return word.charAt(0).toUpperCase(); }).join('');
        const rating = Math.max(0, Math.min(5, Math.round(Number(data.rating) || 0)));
        const quote = element('div','pt-quote','\u201c');
        quote.setAttribute('aria-hidden','true');
        const stars = element('div','pt-stars');
        stars.setAttribute('role','img');
        stars.setAttribute('aria-label',rating + ' out of 5 stars');
        for (let i=0; i<5; i++) {
            const star = element('span',i<rating?'':'pt-empty-star',i<rating?'\u2605':'\u2606');
            star.setAttribute('aria-hidden','true'); stars.appendChild(star);
        }
        const comment = element('p','pt-comment',String(data.comment || data.shortComment || ''));
        const person = element('div','pt-review-person');
        const avatar = element('span','pt-avatar',initials);
        avatar.setAttribute('aria-hidden','true');
        person.append(avatar,element('span','pt-person-name',name));
        card.append(quote,stars,comment,person);
        return card;
    }
    function schedule() {
        clearTimeout(timer);
        if (!paused && !hovering && !focused && visible && !document.hidden && hasMore && !busy) {
            timer = setTimeout(function () { loadPage(nextStart); }, 8000);
        }
    }
    function loadPage(start) {
        if (busy) return;
        busy = true; nextButton.disabled = true; clearTimeout(timer);
        $.ajax({
            url: '<%=request.getContextPath()%>/feedback/get',
            type: 'GET',
            data: {start: String(start), count: '3'},
            success: function(response) {
                const reviews = response && Array.isArray(response.feedbacks) ? response.feedbacks : [];
                if (!reviews.length) {
                    if (start !== 0 && grid.children.length) { nextStart = 0; hasMore = pageStart !== 0; }
                    else { status.textContent = 'No customer reviews yet.'; status.hidden = false; hasMore = false; }
                    return;
                }
                const signature = JSON.stringify(reviews);
                if (signature !== lastSignature) {
                    const fragment = document.createDocumentFragment();
                    reviews.forEach(function(review,i) { fragment.appendChild(makeCard(review,i)); });
                    grid.replaceChildren(fragment); lastSignature = signature;
                }
                status.hidden = true;
                pageStart = start;
                const candidate = Number(response.nextStart);
                nextStart = Number.isFinite(candidate) && candidate >= 0 ? candidate : 0;
                hasMore = nextStart !== start;
                controls.hidden = !hasMore;
            },
            error: function() {
                status.textContent = 'Customer reviews are temporarily unavailable.';
                status.hidden = false;
                hasMore = false;
            },
            complete: function() { busy = false; nextButton.disabled = false; controls.hidden = !hasMore; schedule(); }
        });
    }
    function updatePause() { pauseButton.textContent = paused ? 'Play rotation' : 'Pause rotation'; }
    nextButton.addEventListener('click',function(){ loadPage(nextStart); });
    pauseButton.addEventListener('click',function(){ paused = !paused; updatePause(); schedule(); });
    section.addEventListener('mouseenter',function(){ hovering = true; schedule(); });
    section.addEventListener('mouseleave',function(){ hovering = false; schedule(); });
    section.addEventListener('focusin',function(){ focused = true; schedule(); });
    section.addEventListener('focusout',function(e){ focused = section.contains(e.relatedTarget); schedule(); });
    document.addEventListener('visibilitychange',schedule);
    if (motion.addEventListener) motion.addEventListener('change',function(e){ if(e.matches) paused=true; updatePause(); schedule(); });
    if ('IntersectionObserver' in window) {
        const observer = new IntersectionObserver(function(entries){ visible=entries[0].isIntersecting; schedule(); });
        observer.observe(section);
    }
    updatePause();
    $(function(){ loadPage(0); });
})();
</script>
