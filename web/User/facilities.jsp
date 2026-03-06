<%-- facilities.jsp - Ocean View Resort Facilities Page --%>
    <%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
        <!DOCTYPE html>
        <html lang="en">

        <head>
            <meta charset="UTF-8">
            <meta name="viewport" content="width=device-width, initial-scale=1.0">
            <title>Facilities - Ocean View Resort</title>
            <meta name="description"
                content="Explore world-class facilities at Ocean View Resort — infinity pool, spa, fine dining, water sports, fitness centre and more.">
            <link rel="preconnect" href="https://fonts.googleapis.com">
            <link
                href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                rel="stylesheet">
            <link rel="stylesheet" href="${pageContext.request.contextPath}/User/css/facilities.css">
        </head>

        <body>
            <%@ include file="nav.jsp" %>

                <!-- Page Hero -->
                <section class="page-hero">
                    <div class="page-hero-content">
                        <div class="page-badge">&#127946; World-Class Amenities</div>
                        <h1>Our <span>Facilities</span></h1>
                        <p>Indulge in a world of leisure — from our oceanfront infinity pool to award-winning spa
                            treatments, every detail is crafted for your enjoyment.</p>
                    </div>
                </section>

                <!-- Breadcrumb -->
                <div class="breadcrumb-bar">
                    <div class="breadcrumb-inner">
                        <a href="home.jsp">&#127968; Home</a>
                        <span>&#8250;</span>
                        <span>Facilities</span>
                    </div>
                </div>

                <!-- Main Facilities Section -->
                <section class="facilities-section">
                    <div class="section-header">
                        <span class="section-tag">Explore &amp; Unwind</span>
                        <h2>Premium Resort Facilities</h2>
                        <p>Thoughtfully designed spaces where luxury meets nature — everything you need for an
                            unforgettable stay.</p>
                    </div>

                    <div class="facilities-grid">

                        <!-- Infinity Pool -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1571896349842-33c89424de2d?w=800')">
                                <div class="facility-badge">Signature</div>
                                <div class="facility-icon-float">&#127946;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Infinity Pool</h3>
                                <p>Dive into our stunning oceanfront infinity pool perched above the horizon. The
                                    seamless edge creates a breathtaking illusion of merging with the sea — perfect for
                                    morning laps or sunset swims.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#127777; Heated</span>
                                    <span class="fac-tag">&#127754; Ocean View</span>
                                    <span class="fac-tag">&#128101; Adults &amp; Kids Areas</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Open daily 6:00 AM – 10:00 PM</div>
                            </div>
                        </div>

                        <!-- Luxury Spa -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1544161515-4ab6ce6db874?w=800')">
                                <div class="facility-badge">Award Winning</div>
                                <div class="facility-icon-float">&#128134;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Luxury Spa &amp; Wellness</h3>
                                <p>Surrender to total relaxation in our ocean-inspired spa. Choose from over 30
                                    signature treatments — Thai massages, deep-tissue therapies, aromatherapy rituals,
                                    and holistic wellness programs.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#129532; 30+ Treatments</span>
                                    <span class="fac-tag">&#127807; Aromatherapy</span>
                                    <span class="fac-tag">&#129494; Steam &amp; Sauna</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Open daily 8:00 AM – 9:00 PM</div>
                            </div>
                        </div>

                        <!-- Fine Dining -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1414235077428-338989a2e8c0?w=800')">
                                <div class="facility-badge">5-Star Dining</div>
                                <div class="facility-icon-float">&#127860;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Fine Dining Restaurant</h3>
                                <p>Savour culinary masterpieces crafted by internationally acclaimed chefs. Our open-air
                                    restaurant offers panoramic ocean views and a menu inspired by fresh, locally
                                    sourced ingredients.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#127758; International Cuisine</span>
                                    <span class="fac-tag">&#127865; Cocktail Bar</span>
                                    <span class="fac-tag">&#127807; Vegan Options</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Breakfast 6:30 AM – 10:30 AM | Dinner 6:00 PM –
                                    11:00 PM</div>
                            </div>
                        </div>

                        <!-- Water Sports -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1530549387789-4c1017266635?w=800')">
                                <div class="facility-badge">Adventure</div>
                                <div class="facility-icon-float">&#127940;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Water Sports Centre</h3>
                                <p>Ride the waves with our full suite of ocean adventures — surfing lessons, kayaking,
                                    paddleboarding, jet skiing, snorkelling tours, and guided scuba diving sessions for
                                    all skill levels.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#129318; Surfing</span>
                                    <span class="fac-tag">&#129370; Kayaking</span>
                                    <span class="fac-tag">&#129395; Scuba Diving</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Open daily 7:00 AM – 6:00 PM</div>
                            </div>
                        </div>

                        <!-- Fitness Centre -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1534438327276-14e5300c3a48?w=800')">
                                <div class="facility-badge">State-of-the-Art</div>
                                <div class="facility-icon-float">&#127947;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Fitness Centre</h3>
                                <p>Maintain your fitness routine with ocean views as your backdrop. Our fully equipped
                                    gym features the latest cardio machines, free weights, yoga studio, and expert
                                    personal trainers on call.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#129340; Cardio Zone</span>
                                    <span class="fac-tag">&#9970; Yoga Studio</span>
                                    <span class="fac-tag">&#128170; Personal Trainers</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Open 24 hours</div>
                            </div>
                        </div>

                        <!-- Private Beach -->
                        <div class="facility-card">
                            <div class="facility-img"
                                style="background-image: url('https://images.unsplash.com/photo-1507525428034-b723cf961d3e?w=800')">
                                <div class="facility-badge">Exclusive</div>
                                <div class="facility-icon-float">&#127774;</div>
                            </div>
                            <div class="facility-body">
                                <h3>Private Beach</h3>
                                <p>Escape to our pristine 400-metre private beach reserved exclusively for guests.
                                    Recline on premium sun loungers with butler service, enjoy beach bonfires, and watch
                                    spectacular sunsets.</p>
                                <div class="facility-tags">
                                    <span class="fac-tag">&#127794; 400m Shoreline</span>
                                    <span class="fac-tag">&#9728; Butler Service</span>
                                    <span class="fac-tag">&#128293; Beach Bonfires</span>
                                </div>
                                <div class="facility-divider"></div>
                                <div class="facility-hours">&#128336; Open daily 6:00 AM – 8:00 PM</div>
                            </div>
                        </div>

                    </div>
                </section>

                <!-- Highlights Strip -->
                <section class="highlights-strip">
                    <div class="highlights-inner">
                        <div class="highlight-item">
                            <div class="highlight-icon">&#127946;</div>
                            <div class="highlight-number">3</div>
                            <div class="highlight-label">Swimming Pools</div>
                        </div>
                        <div class="highlight-item">
                            <div class="highlight-icon">&#128134;</div>
                            <div class="highlight-number">30+</div>
                            <div class="highlight-label">Spa Treatments</div>
                        </div>
                        <div class="highlight-item">
                            <div class="highlight-icon">&#127860;</div>
                            <div class="highlight-number">5</div>
                            <div class="highlight-label">Dining Venues</div>
                        </div>
                        <div class="highlight-item">
                            <div class="highlight-icon">&#127940;</div>
                            <div class="highlight-number">12</div>
                            <div class="highlight-label">Water Activities</div>
                        </div>
                    </div>
                </section>

                <!-- Additional Amenities -->
                <section class="amenities-section">
                    <div class="section-header">
                        <span class="section-tag">More Perks</span>
                        <h2>Additional Amenities</h2>
                        <p>Every detail at Ocean View Resort has been carefully curated to elevate your experience.</p>
                    </div>

                    <div class="amenities-grid">
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#127955;</div>
                            <div class="amenity-text">
                                <h4>Tennis Courts</h4>
                                <p>Two floodlit courts with complimentary racquet rental and coaching sessions available
                                    on request.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128225;</div>
                            <div class="amenity-text">
                                <h4>24/7 Concierge</h4>
                                <p>Our multilingual concierge team is available around the clock to organise tours,
                                    transfers, and reservations.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128444;</div>
                            <div class="amenity-text">
                                <h4>Business Centre</h4>
                                <p>Fully equipped conference rooms with high-speed Wi-Fi, AV equipment, and secretarial
                                    support.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128717;</div>
                            <div class="amenity-text">
                                <h4>Kids Club</h4>
                                <p>Supervised activities and entertainment programmes for children aged 4–12, daily 9 AM
                                    to 6 PM.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128663;</div>
                            <div class="amenity-text">
                                <h4>Airport Transfer</h4>
                                <p>Luxury limousine transfers available to and from the airport. Book through our
                                    concierge team.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128507;</div>
                            <div class="amenity-text">
                                <h4>Event Venues</h4>
                                <p>Stunning beachfront and indoor venues for weddings, corporate events, and private
                                    celebrations.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#128265;</div>
                            <div class="amenity-text">
                                <h4>Live Entertainment</h4>
                                <p>Nightly live music, cultural performances, and themed beach parties for all guests to
                                    enjoy.</p>
                            </div>
                        </div>
                        <div class="amenity-card">
                            <div class="amenity-icon-box">&#127796;</div>
                            <div class="amenity-text">
                                <h4>Nature Walks</h4>
                                <p>Guided eco-tours through our lush tropical gardens and surrounding coastal nature
                                    trails.</p>
                            </div>
                        </div>
                    </div>
                </section>

                <!-- CTA Section -->
                <section class="cta-section">
                    <div class="section-tag">Ready to Indulge?</div>
                    <h2>Experience It All First-Hand</h2>
                    <p>Book your stay today and unlock access to every world-class facility Ocean View Resort has to
                        offer.</p>
                    <div class="cta-buttons">
                        <a href="booking.jsp" class="btn btn-primary">&#128197; Book Your Stay</a>
                        <a href="rooms.jsp" class="btn btn-outline">&#127968; View Rooms</a>
                    </div>
                </section>

                <%@ include file="footer.jsp" %>
        </body>

        </html>