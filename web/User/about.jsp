<%-- about.jsp - Ocean View Resort About Page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>About Us - Ocean View Resort</title>
            <meta name="description"
                content="Learn the story behind Ocean View Resort — our history, mission, values, and the passionate team dedicated to delivering world-class hospitality.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/about.css">
        </head>

        <body>
            <%@ include file="nav.jsp" %>

                <!-- Page Hero -->
                <section class="page-hero">
                    <div class="page-hero-content">
                        <div class="page-badge">&#127754; Our Story</div>
                        <h1>About <span>Ocean View Resort</span></h1>
                        <p>A legacy of luxury, warmth, and breathtaking seaside hospitality — built over 15 years of
                            passion and dedication.</p>
                    </div>
                </section>

                <!-- Breadcrumb -->
                <div class="breadcrumb-bar">
                    <div class="breadcrumb-inner">
                        <a href="home.jsp">&#127968; Home</a>
                        <span>&#8250;</span>
                        <span>About Us</span>
                    </div>
                </div>

                <!-- Our Story -->
                <section class="story-section">
                    <div class="story-inner">
                        <div class="story-img-wrap">
                            <img src="https://images.unsplash.com/photo-1540541338287-41700207dee6?w=900"
                                alt="Ocean View Resort exterior">
                            <div class="story-badge">&#127964; Est. 2009 · Beachfront City</div>
                        </div>
                        <div class="story-text">
                            <span class="section-tag">Our Story</span>
                            <h2>Born from a <span>Love of the Ocean</span></h2>
                            <p>What began as a small family-run guesthouse overlooking a pristine stretch of coastline
                                has grown into one of the region's most celebrated luxury resorts. Our founder, James
                                Harrington, believed that every guest deserved to wake up to the sound of waves and fall
                                asleep under a canopy of stars.</p>
                            <p>Over 15 years, that vision has become a reality. Today, Ocean View Resort is a sanctuary
                                where world-class facilities meet the raw beauty of the sea — a place where memories are
                                made and moments last a lifetime.</p>
                            <p>We remain a family at heart, guided by the same values of warmth, authenticity, and an
                                unwavering commitment to excellence that James first instilled in every member of our
                                team.</p>
                            <div class="story-highlights">
                                <div class="story-hi">
                                    <div class="story-hi-num">15+</div>
                                    <div class="story-hi-label">Years of Excellence</div>
                                </div>
                                <div class="story-hi">
                                    <div class="story-hi-num">150+</div>
                                    <div class="story-hi-label">Luxury Rooms</div>
                                </div>
                                <div class="story-hi">
                                    <div class="story-hi-num">98%</div>
                                    <div class="story-hi-label">Guest Satisfaction</div>
                                </div>
                                <div class="story-hi">
                                    <div class="story-hi-num">24/7</div>
                                    <div class="story-hi-label">Concierge</div>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- Mission & Values -->
                <section class="values-section">
                    <div class="section-header">
                        <span class="section-tag">What Drives Us</span>
                        <h2>Our Mission &amp; Values</h2>
                        <p>Every decision we make is guided by a set of core values that put our guests at the centre of
                            everything.</p>
                    </div>
                    <div class="values-grid">
                        <div class="value-card">
                            <div class="value-icon">&#10024;</div>
                            <h3>Excellence</h3>
                            <p>We never settle for ordinary. Every room, dish, and interaction is crafted to exceed the
                                highest expectations of our guests.</p>
                        </div>
                        <div class="value-card">
                            <div class="value-icon">&#129505;</div>
                            <h3>Warmth &amp; Care</h3>
                            <p>Hospitality is about human connection. We treat every guest like family — with genuine
                                warmth from arrival to farewell.</p>
                        </div>
                        <div class="value-card">
                            <div class="value-icon">&#127807;</div>
                            <h3>Sustainability</h3>
                            <p>We honour the natural beauty that surrounds us by operating responsibly — from solar
                                energy to locally sourced ingredients.</p>
                        </div>
                        <div class="value-card">
                            <div class="value-icon">&#128218;</div>
                            <h3>Heritage</h3>
                            <p>We celebrate local culture and traditions, weaving authentic coastal stories into every
                                corner of the resort experience.</p>
                        </div>
                    </div>
                </section>

                <!-- Timeline -->
                <section class="timeline-section">
                    <div class="section-header">
                        <span class="section-tag">Our Journey</span>
                        <h2>Milestones That Shaped Us</h2>
                        <p>From a guesthouse to an acclaimed luxury resort — every chapter has been written with
                            passion.</p>
                    </div>
                    <div class="timeline">
                        <div class="tl-item">
                            <div class="tl-year">2009</div>
                            <div class="tl-dot"></div>
                            <div class="tl-body">
                                <h4>&#127968; The Beginning</h4>
                                <p>James Harrington opens a 12-room beachfront guesthouse, welcoming the resort's very
                                    first guests with home-cooked meals and ocean sunrise views.</p>
                            </div>
                        </div>
                        <div class="tl-item">
                            <div class="tl-year">2013</div>
                            <div class="tl-dot"></div>
                            <div class="tl-body">
                                <h4>&#127946; Infinity Pool Opens</h4>
                                <p>We expanded the resort with our iconic oceanfront infinity pool and the first
                                    fine-dining restaurant, doubling our room capacity to 60.</p>
                            </div>
                        </div>
                        <div class="tl-item">
                            <div class="tl-year">2016</div>
                            <div class="tl-dot"></div>
                            <div class="tl-body">
                                <h4>&#128134; Luxury Spa Launch</h4>
                                <p>The award-winning Ocean Wellness Spa opened, quickly earning regional recognition for
                                    its signature marine-inspired treatments.</p>
                            </div>
                        </div>
                        <div class="tl-item">
                            <div class="tl-year">2019</div>
                            <div class="tl-dot"></div>
                            <div class="tl-body">
                                <h4>&#127942; 5-Star Rating</h4>
                                <p>Ocean View Resort was awarded its first 5-star rating by the National Tourism
                                    Authority, cementing its place among the region's finest resorts.</p>
                            </div>
                        </div>
                        <div class="tl-item">
                            <div class="tl-year">2024</div>
                            <div class="tl-dot"></div>
                            <div class="tl-body">
                                <h4>&#127758; Global Recognition</h4>
                                <p>Named one of Asia's Top 10 Luxury Beach Resorts by Condé Nast Traveller. We welcomed
                                    our 100,000th guest and unveiled our Presidential Villa collection.</p>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- Team Section -->
                <section class="team-section">
                    <div class="section-header">
                        <span class="section-tag">The People Behind the Magic</span>
                        <h2>Meet Our Leadership Team</h2>
                        <p>Passionate professionals united by a shared love of exceptional hospitality and the ocean.
                        </p>
                    </div>
                    <div class="team-grid">
                        <div class="team-card">
                            <img class="team-photo"
                                src="https://images.unsplash.com/photo-1560250097-0b93528c311a?w=400"
                                alt="James Harrington - Founder & CEO">
                            <div class="team-info">
                                <h4>James Harrington</h4>
                                <div class="team-role">Founder &amp; CEO</div>
                                <p class="team-bio">With 25 years in luxury hospitality, James' vision of ocean-first
                                    living has driven the resort's growth into an internationally recognised
                                    destination.</p>
                                <div class="team-socials">
                                    <a href="#" class="team-social-link" title="LinkedIn">&#128188;</a>
                                    <a href="#" class="team-social-link" title="Email">&#9993;</a>
                                </div>
                            </div>
                        </div>
                        <div class="team-card">
                            <img class="team-photo"
                                src="https://images.unsplash.com/photo-1573496359142-b8d87734a5a2?w=400"
                                alt="Sophia Lane - General Manager">
                            <div class="team-info">
                                <h4>Sophia Lane</h4>
                                <div class="team-role">General Manager</div>
                                <p class="team-bio">A Lausanne Hotel School graduate, Sophia brings 18 years of
                                    international resort management expertise, ensuring flawless operations every day.
                                </p>
                                <div class="team-socials">
                                    <a href="#" class="team-social-link" title="LinkedIn">&#128188;</a>
                                    <a href="#" class="team-social-link" title="Email">&#9993;</a>
                                </div>
                            </div>
                        </div>
                        <div class="team-card">
                            <img class="team-photo"
                                src="https://images.unsplash.com/photo-1622021142947-da7dedc7c39a?w=400"
                                alt="Marco Rossini - Executive Chef">
                            <div class="team-info">
                                <h4>Marco Rossini</h4>
                                <div class="team-role">Executive Chef</div>
                                <p class="team-bio">Michelin-star trained in Milan and Tokyo, Marco curates menus that
                                    celebrate local coastal ingredients with contemporary culinary artistry.</p>
                                <div class="team-socials">
                                    <a href="#" class="team-social-link" title="LinkedIn">&#128188;</a>
                                    <a href="#" class="team-social-link" title="Email">&#9993;</a>
                                </div>
                            </div>
                        </div>
                        <div class="team-card">
                            <img class="team-photo"
                                src="https://images.unsplash.com/photo-1594824476967-48c8b964273f?w=400"
                                alt="Amara Silva - Spa Director">
                            <div class="team-info">
                                <h4>Amara Silva</h4>
                                <div class="team-role">Spa &amp; Wellness Director</div>
                                <p class="team-bio">A certified holistic therapist with 14 years of experience, Amara
                                    leads our award-winning spa team in delivering transformative wellness journeys.</p>
                                <div class="team-socials">
                                    <a href="#" class="team-social-link" title="LinkedIn">&#128188;</a>
                                    <a href="#" class="team-social-link" title="Email">&#9993;</a>
                                </div>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- Awards -->
                <section class="awards-section">
                    <div class="section-header">
                        <span class="section-tag">Recognition</span>
                        <h2>Awards &amp; Accolades</h2>
                        <p>Our commitment to excellence has been recognised by some of the world's most respected
                            hospitality institutions.</p>
                    </div>
                    <div class="awards-grid">
                        <div class="award-item">
                            <div class="award-icon">&#127942;</div>
                            <div class="award-title">5-Star Rating</div>
                            <div class="award-year">National Tourism Authority · 2019</div>
                        </div>
                        <div class="award-item">
                            <div class="award-icon">&#127758;</div>
                            <div class="award-title">Asia's Top Beach Resort</div>
                            <div class="award-year">Condé Nast Traveller · 2024</div>
                        </div>
                        <div class="award-item">
                            <div class="award-icon">&#128134;</div>
                            <div class="award-title">Best Luxury Spa</div>
                            <div class="award-year">World Spa Awards · 2023</div>
                        </div>
                        <div class="award-item">
                            <div class="award-icon">&#127807;</div>
                            <div class="award-title">Green Globe Certified</div>
                            <div class="award-year">Sustainability Award · 2022</div>
                        </div>
                        <div class="award-item">
                            <div class="award-icon">&#127860;</div>
                            <div class="award-title">Fine Dining Excellence</div>
                            <div class="award-year">Taste of Luxury · 2023</div>
                        </div>
                    </div>
                </section>

                <!-- CTA -->
                <section class="cta-section">
                    <div class="section-tag">Be Part of Our Story</div>
                    <h2>Come Experience It for Yourself</h2>
                    <p>Every guest adds a new chapter to our story. We'd love to welcome you to Ocean View Resort.</p>
                    <div class="cta-buttons">
                        <a href="booking.jsp" class="btn btn-primary">&#128197; Book Your Stay</a>
                        <a href="contact.jsp" class="btn btn-outline">&#128222; Contact Us</a>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>
        </body>

        </html>