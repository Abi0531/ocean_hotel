<%-- gallery.jsp - Ocean View Resort Gallery Page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Gallery - Ocean View Resort</title>
            <meta name="description"
                content="Browse stunning photos of Ocean View Resort — rooms, facilities, dining, beach, and more. Get inspired for your next luxury getaway.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/gallery.css">
        </head>

        <body>
            <%@ include file="nav.jsp" %>

                <!-- Page Hero -->
                <section class="page-hero">
                    <div class="page-hero-content">
                        <div class="page-badge">&#128247; Photo Gallery</div>
                        <h1>Resort <span>Gallery</span></h1>
                        <p>A visual journey through the breathtaking beauty of Ocean View Resort — where every corner
                            tells a story.</p>
                    </div>
                </section>

                <!-- Breadcrumb -->
                <div class="breadcrumb-bar">
                    <div class="breadcrumb-inner">
                        <a href="home.jsp">&#127968; Home</a>
                        <span>&#8250;</span>
                        <span>Gallery</span>
                    </div>
                </div>

                <!-- Gallery Section -->
                <section class="gallery-section">
                    <div class="gallery-wrapper">

                        <!-- Filter Bar -->
                        <div class="filter-bar">
                            <button class="filter-btn active" data-filter="all" id="filter-all">&#128248; All
                                Photos</button>
                            <button class="filter-btn" data-filter="rooms" id="filter-rooms">&#127968; Rooms &amp;
                                Suites</button>
                            <button class="filter-btn" data-filter="pool" id="filter-pool">&#127946; Pool &amp;
                                Spa</button>
                            <button class="filter-btn" data-filter="dining" id="filter-dining">&#127860; Dining</button>
                            <button class="filter-btn" data-filter="beach" id="filter-beach">&#127774; Beach</button>
                            <button class="filter-btn" data-filter="events" id="filter-events">&#127881; Events</button>
                        </div>

                        <!-- Masonry Grid -->
                        <div class="gallery-grid" id="galleryGrid">

                            <!-- Rooms -->
                            <div class="gallery-item" data-cat="rooms" data-title="Deluxe Ocean Room"
                                data-src="https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=1200">
                                <img src="https://images.unsplash.com/photo-1611892440504-42a792e24d32?w=600"
                                    alt="Deluxe Ocean Room" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Deluxe Ocean Room</div>
                                    <div class="overlay-cat">Rooms &amp; Suites</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="beach" data-title="Pristine Private Beach"
                                data-src="https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=1200">
                                <img src="https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=600"
                                    alt="Pristine Private Beach" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Pristine Private Beach</div>
                                    <div class="overlay-cat">Beach</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="pool" data-title="Infinity Pool at Dusk"
                                data-src="https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=1200">
                                <img src="https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=600"
                                    alt="Infinity Pool at Dusk" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Infinity Pool at Dusk</div>
                                    <div class="overlay-cat">Pool &amp; Spa</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="dining" data-title="Fine Dining Experience"
                                data-src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=1200">
                                <img src="https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=600"
                                    alt="Fine Dining Experience" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Fine Dining Experience</div>
                                    <div class="overlay-cat">Dining</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="rooms" data-title="Presidential Suite"
                                data-src="https://images.unsplash.com/photo-1590490360182-c33d57733427?w=1200">
                                <img src="https://images.unsplash.com/photo-1590490360182-c33d57733427?w=600"
                                    alt="Presidential Suite" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Presidential Suite</div>
                                    <div class="overlay-cat">Rooms &amp; Suites</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="beach" data-title="Sunset on the Shore"
                                data-src="https://images.unsplash.com/photo-1519046904884-53103b34b206?w=1200">
                                <img src="https://images.unsplash.com/photo-1519046904884-53103b34b206?w=600"
                                    alt="Sunset on the Shore" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Sunset on the Shore</div>
                                    <div class="overlay-cat">Beach</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="pool" data-title="Luxury Spa Treatment"
                                data-src="https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=1200">
                                <img src="https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=600"
                                    alt="Luxury Spa Treatment" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Luxury Spa Treatment</div>
                                    <div class="overlay-cat">Pool &amp; Spa</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="dining" data-title="Oceanfront Breakfast"
                                data-src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=1200">
                                <img src="https://images.unsplash.com/photo-1504674900247-0877df9cc836?w=600"
                                    alt="Oceanfront Breakfast" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Oceanfront Breakfast</div>
                                    <div class="overlay-cat">Dining</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="rooms" data-title="Executive Suite Living Area"
                                data-src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=1200">
                                <img src="https://images.unsplash.com/photo-1582719478250-c89cae4dc85b?w=600"
                                    alt="Executive Suite Living Area" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Executive Suite</div>
                                    <div class="overlay-cat">Rooms &amp; Suites</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="events" data-title="Beachfront Wedding"
                                data-src="https://images.unsplash.com/photo-1519741347686-c1e0aadf4611?w=1200">
                                <img src="https://images.unsplash.com/photo-1519741347686-c1e0aadf4611?w=600"
                                    alt="Beachfront Wedding" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Beachfront Wedding</div>
                                    <div class="overlay-cat">Events</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="beach" data-title="Kayaking Adventure"
                                data-src="https://images.unsplash.com/photo-1530549387789-4c1017266635?w=1200">
                                <img src="https://images.unsplash.com/photo-1530549387789-4c1017266635?w=600"
                                    alt="Kayaking Adventure" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Kayaking Adventure</div>
                                    <div class="overlay-cat">Beach</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="pool" data-title="Pool Day Bliss"
                                data-src="https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=1200">
                                <img src="https://images.unsplash.com/photo-1464822759023-fed622ff2c3b?w=600"
                                    alt="Pool Day Bliss" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Pool Day Bliss</div>
                                    <div class="overlay-cat">Pool &amp; Spa</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="dining" data-title="Craft Cocktails Bar"
                                data-src="https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=1200">
                                <img src="https://images.unsplash.com/photo-1551024709-8f23befc6f87?w=600"
                                    alt="Craft Cocktails Bar" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Craft Cocktails Bar</div>
                                    <div class="overlay-cat">Dining</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="events" data-title="Gala Dinner Night"
                                data-src="https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=1200">
                                <img src="https://images.unsplash.com/photo-1511795409834-ef04bbd61622?w=600"
                                    alt="Gala Dinner Night" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Gala Dinner Night</div>
                                    <div class="overlay-cat">Events</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="rooms" data-title="Private Balcony View"
                                data-src="https://images.unsplash.com/photo-1566073771259-6a8506099945?w=1200">
                                <img src="https://images.unsplash.com/photo-1566073771259-6a8506099945?w=600"
                                    alt="Private Balcony View" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Private Balcony View</div>
                                    <div class="overlay-cat">Rooms &amp; Suites</div>
                                </div>
                            </div>

                            <div class="gallery-item" data-cat="beach" data-title="Aerial Beach View"
                                data-src="https://images.unsplash.com/photo-1473116763249-2faaef81ccda?w=1200">
                                <img src="https://images.unsplash.com/photo-1473116763249-2faaef81ccda?w=600"
                                    alt="Aerial Beach View" loading="lazy">
                                <div class="gallery-overlay">
                                    <div class="overlay-zoom">&#128269;</div>
                                    <div class="overlay-title">Aerial Beach View</div>
                                    <div class="overlay-cat">Beach</div>
                                </div>
                            </div>

                        </div><!-- /gallery-grid -->
                    </div>
                </section>

                <!-- Lightbox -->
                <div class="lightbox" id="lightbox" role="dialog" aria-modal="true" aria-label="Image viewer">
                    <button class="lightbox-close" id="lbClose" aria-label="Close">&#10005;</button>
                    <button class="lightbox-nav" id="lbPrev" aria-label="Previous">&#8249;</button>
                    <div class="lightbox-inner">
                        <img class="lightbox-img" id="lbImg" src="" alt="">
                        <div class="lightbox-caption">
                            <strong id="lbTitle"></strong>
                            <span id="lbCat"></span>
                        </div>
                    </div>
                    <button class="lightbox-nav" id="lbNext" aria-label="Next">&#8250;</button>
                </div>

                <!-- CTA Section -->
                <section class="cta-section">
                    <div class="section-tag">Ready to Experience This?</div>
                    <h2>Make It Your Reality</h2>
                    <p>Book your stay at Ocean View Resort and create memories as beautiful as these pictures.</p>
                    <div class="cta-buttons">
                        <a href="booking.jsp" class="btn btn-primary">&#128197; Book Your Stay</a>
                        <a href="rooms.jsp" class="btn btn-outline">&#127968; View Rooms</a>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>

                    <script>
                        // ===== FILTER LOGIC =====
                        const filterBtns = document.querySelectorAll('.filter-btn');
                        const items = document.querySelectorAll('.gallery-item');

                        filterBtns.forEach(btn => {
                            btn.addEventListener('click', () => {
                                filterBtns.forEach(b => b.classList.remove('active'));
                                btn.classList.add('active');

                                const filter = btn.dataset.filter;
                                items.forEach(item => {
                                    if (filter === 'all' || item.dataset.cat === filter) {
                                        item.classList.remove('hidden');
                                    } else {
                                        item.classList.add('hidden');
                                    }
                                });

                                updateVisibleItems();
                            });
                        });

                        // ===== LIGHTBOX LOGIC =====
                        let visibleItems = [];
                        let currentIndex = 0;

                        function updateVisibleItems() {
                            visibleItems = Array.from(items).filter(el => !el.classList.contains('hidden'));
                        }

                        updateVisibleItems();

                        function openLightbox(index) {
                            currentIndex = index;
                            const item = visibleItems[currentIndex];
                            document.getElementById('lbImg').src = item.dataset.src;
                            document.getElementById('lbImg').alt = item.dataset.title;
                            document.getElementById('lbTitle').textContent = item.dataset.title;
                            document.getElementById('lbCat').textContent = item.querySelector('.overlay-cat').textContent;
                            document.getElementById('lightbox').classList.add('open');
                            document.body.style.overflow = 'hidden';
                        }

                        function closeLightbox() {
                            document.getElementById('lightbox').classList.remove('open');
                            document.getElementById('lbImg').src = '';
                            document.body.style.overflow = '';
                        }

                        items.forEach(item => {
                            item.addEventListener('click', () => {
                                updateVisibleItems();
                                const idx = visibleItems.indexOf(item);
                                if (idx !== -1) openLightbox(idx);
                            });
                        });

                        document.getElementById('lbClose').addEventListener('click', closeLightbox);

                        document.getElementById('lbPrev').addEventListener('click', () => {
                            currentIndex = (currentIndex - 1 + visibleItems.length) % visibleItems.length;
                            openLightbox(currentIndex);
                        });

                        document.getElementById('lbNext').addEventListener('click', () => {
                            currentIndex = (currentIndex + 1) % visibleItems.length;
                            openLightbox(currentIndex);
                        });

                        // Close on backdrop click
                        document.getElementById('lightbox').addEventListener('click', e => {
                            if (e.target === document.getElementById('lightbox')) closeLightbox();
                        });

                        // Keyboard navigation
                        document.addEventListener('keydown', e => {
                            if (!document.getElementById('lightbox').classList.contains('open')) return;
                            if (e.key === 'Escape') closeLightbox();
                            if (e.key === 'ArrowLeft') { currentIndex = (currentIndex - 1 + visibleItems.length) % visibleItems.length; openLightbox(currentIndex); }
                            if (e.key === 'ArrowRight') { currentIndex = (currentIndex + 1) % visibleItems.length; openLightbox(currentIndex); }
                        });
                    </script>
        </body>

        </html>