<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
    <%@ page import="java.util.List" %>
        <%@ page import="java.util.ArrayList" %>
            <%@ page import="model.RoomType" %>
                <%@ page import="dao.RoomTypeDAO" %>
                    <%@ page import="service.RoomTypeService" %>
                        <%@ page import="util.DBConnection" %>
                            <%@ page import="java.sql.Connection" %>

                                <%-- Fetch room types at the beginning of the page --%>
                                    <% List<RoomType> availableRoomTypes = null;
                                        try {
                                        Connection conn = DBConnection.getDatabaseConnection();
                                        if (conn != null) {
                                        RoomTypeDAO rtDao = new RoomTypeDAO(conn);
                                        RoomTypeService rtService = new RoomTypeService(rtDao);
                                        availableRoomTypes = rtService.getAllRoomTypes();
                                        conn.close(); // Always close the connection
                                        }
                                        } catch (Exception e) {
                                        e.printStackTrace();
                                        availableRoomTypes = new ArrayList<>(); // Initialize empty list to avoid null
                                            }
                                            %>

                                            <!DOCTYPE html>
                                            <html lang="en">

                                            <head>
                                                <meta charset="UTF-8">
                                                <meta name="viewport" content="width=device-width, initial-scale=1.0">
                                                <title>Book Your Stay - Ocean View Resort</title>
                                                <link rel="preconnect" href="https://fonts.googleapis.com">
                                                <link
                                                    href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&family=Playfair+Display:wght@400;600;700&display=swap"
                                                    rel="stylesheet">
                                                <style>
                                                    :root {
                                                        --ocean-dark: #0d2b45;
                                                        --ocean-blue: #0277bd;
                                                        --ocean-mid: #0288d1;
                                                        --ocean-light: #29b6f6;
                                                        --coral: #ff6b6b;
                                                        --gold: #f9a825;
                                                        --white: #fff;
                                                        --glass: rgba(255, 255, 255, .12);
                                                        --shadow: 0 20px 60px rgba(0, 0, 0, .15);
                                                    }

                                                    * {
                                                        margin: 0;
                                                        padding: 0;
                                                        box-sizing: border-box
                                                    }

                                                    body {
                                                        font-family: 'Poppins', sans-serif;
                                                        background: #f0f7ff;
                                                        color: #1a2a3a;
                                                        min-height: 100vh
                                                    }

                                                    /* HERO */
                                                    .booking-hero {
                                                        background: linear-gradient(135deg, var(--ocean-dark) 0%, var(--ocean-blue) 50%, var(--ocean-light) 100%);
                                                        padding: 70px 20px 110px;
                                                        text-align: center;
                                                        position: relative;
                                                        overflow: hidden
                                                    }

                                                    .booking-hero::before {
                                                        content: '';
                                                        position: absolute;
                                                        inset: 0;
                                                        background: url("data:image/svg+xml,%3Csvg width='60' height='60' viewBox='0 0 60 60' xmlns='http://www.w3.org/2000/svg'%3E%3Cg fill='%23fff' fill-opacity='.04'%3E%3Cpath d='M36 34v-4h-2v4h-4v2h4v4h2v-4h4v-2h-4zm0-30V0h-2v4h-4v2h4v4h2V6h4V4h-4zM6 34v-4H4v4H0v2h4v4h2v-4h4v-2H6zM6 4V0H4v4H0v2h4v4h2V6h4V4H6z'/%3E%3C/g%3E%3C/svg%3E")
                                                    }

                                                    .booking-hero .wave {
                                                        position: absolute;
                                                        bottom: -1px;
                                                        left: 0;
                                                        width: 100%
                                                    }

                                                    .hero-badge {
                                                        display: inline-flex;
                                                        align-items: center;
                                                        gap: 8px;
                                                        background: var(--glass);
                                                        border: 1px solid rgba(255, 255, 255, .25);
                                                        color: #fff;
                                                        padding: 6px 18px;
                                                        border-radius: 50px;
                                                        font-size: .82rem;
                                                        font-weight: 500;
                                                        margin-bottom: 20px;
                                                        backdrop-filter: blur(8px)
                                                    }

                                                    .booking-hero h1 {
                                                        font-family: 'Playfair Display', serif;
                                                        font-size: clamp(2rem, 5vw, 3.2rem);
                                                        color: #fff;
                                                        margin-bottom: 14px;
                                                        line-height: 1.2
                                                    }

                                                    .booking-hero h1 span {
                                                        color: var(--ocean-light)
                                                    }

                                                    .booking-hero p {
                                                        color: rgba(255, 255, 255, .8);
                                                        font-size: 1rem;
                                                        max-width: 520px;
                                                        margin: 0 auto
                                                    }

                                                    /* WIZARD */
                                                    .wizard-wrap {
                                                        max-width: 940px;
                                                        margin: -68px auto 60px;
                                                        padding: 0 20px;
                                                        position: relative;
                                                        z-index: 2
                                                    }

                                                    /* PROGRESS */
                                                    .progress-steps {
                                                        display: flex;
                                                        align-items: center;
                                                        justify-content: center;
                                                        background: #fff;
                                                        border-radius: 16px 16px 0 0;
                                                        padding: 26px 40px;
                                                        box-shadow: 0 -4px 20px rgba(0, 0, 0, .06)
                                                    }

                                                    .step-item {
                                                        display: flex;
                                                        align-items: center;
                                                        flex: 1;
                                                        position: relative
                                                    }

                                                    .step-item:not(:last-child)::after {
                                                        content: '';
                                                        flex: 1;
                                                        height: 2px;
                                                        background: #e0eaf4;
                                                        margin: 0 12px;
                                                        transition: background .4s
                                                    }

                                                    .step-item.completed:not(:last-child)::after {
                                                        background: var(--ocean-blue)
                                                    }

                                                    .step-circle {
                                                        width: 42px;
                                                        height: 42px;
                                                        border-radius: 50%;
                                                        display: flex;
                                                        align-items: center;
                                                        justify-content: center;
                                                        font-weight: 700;
                                                        font-size: .95rem;
                                                        background: #e8f4fd;
                                                        color: #90a4ae;
                                                        border: 2px solid #e0eaf4;
                                                        transition: all .4s;
                                                        flex-shrink: 0
                                                    }

                                                    .step-item.active .step-circle {
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        color: #fff;
                                                        border-color: var(--ocean-blue);
                                                        box-shadow: 0 4px 15px rgba(2, 119, 189, .35);
                                                        transform: scale(1.1)
                                                    }

                                                    .step-item.completed .step-circle {
                                                        background: linear-gradient(135deg, #00897b, #26a69a);
                                                        color: #fff;
                                                        border-color: #00897b
                                                    }

                                                    .step-info {
                                                        margin-left: 10px
                                                    }

                                                    .step-number-label {
                                                        font-size: .68rem;
                                                        color: #90a4ae;
                                                        text-transform: uppercase;
                                                        letter-spacing: .5px;
                                                        line-height: 1
                                                    }

                                                    .step-name {
                                                        font-size: .85rem;
                                                        font-weight: 600;
                                                        color: #37474f;
                                                        line-height: 1.3
                                                    }

                                                    .step-item.active .step-name {
                                                        color: var(--ocean-blue)
                                                    }

                                                    /* PANEL */
                                                    .wizard-panel {
                                                        display: none;
                                                        background: #fff;
                                                        padding: 38px 42px;
                                                        border-radius: 0 0 16px 16px;
                                                        box-shadow: var(--shadow);
                                                        animation: slideIn .35s ease
                                                    }

                                                    .wizard-panel.active {
                                                        display: block
                                                    }

                                                    @keyframes slideIn {
                                                        from {
                                                            opacity: 0;
                                                            transform: translateY(16px)
                                                        }

                                                        to {
                                                            opacity: 1;
                                                            transform: translateY(0)
                                                        }
                                                    }

                                                    .panel-heading {
                                                        margin-bottom: 28px;
                                                        padding-bottom: 20px;
                                                        border-bottom: 1px solid #f0f7ff
                                                    }

                                                    .panel-heading h2 {
                                                        font-family: 'Playfair Display', serif;
                                                        font-size: 1.6rem;
                                                        color: var(--ocean-dark)
                                                    }

                                                    .panel-heading p {
                                                        color: #607d8b;
                                                        font-size: .9rem;
                                                        margin-top: 4px
                                                    }

                                                    /* FORM */
                                                    .two-col {
                                                        display: grid;
                                                        grid-template-columns: 1fr 1fr;
                                                        gap: 20px
                                                    }

                                                    .full-col {
                                                        grid-column: 1/-1
                                                    }

                                                    .form-group label {
                                                        display: block;
                                                        margin-bottom: 7px;
                                                        font-weight: 600;
                                                        font-size: .83rem;
                                                        color: #455a64;
                                                        text-transform: uppercase;
                                                        letter-spacing: .4px
                                                    }

                                                    .form-group input,
                                                    .form-group select,
                                                    .form-group textarea {
                                                        width: 100%;
                                                        padding: 13px 16px;
                                                        border: 1.5px solid #cfd8dc;
                                                        border-radius: 10px;
                                                        outline: none;
                                                        font-family: 'Poppins', sans-serif;
                                                        font-size: .92rem;
                                                        color: #263238;
                                                        background: #fafeff;
                                                        transition: border-color .25s, box-shadow .25s
                                                    }

                                                    .form-group input:focus,
                                                    .form-group select:focus,
                                                    .form-group textarea:focus {
                                                        border-color: var(--ocean-blue);
                                                        box-shadow: 0 0 0 4px rgba(2, 119, 189, .1);
                                                        background: #fff
                                                    }

                                                    .form-group.error input,
                                                    .form-group.error select {
                                                        border-color: var(--coral)
                                                    }

                                                    .error-msg {
                                                        display: none;
                                                        color: var(--coral);
                                                        font-size: .75rem;
                                                        margin-top: 5px
                                                    }

                                                    .form-group.error .error-msg {
                                                        display: block
                                                    }

                                                    /* ROOM TYPES - Updated for multiple selection */
                                                    .section-sub {
                                                        font-size: .78rem;
                                                        text-transform: uppercase;
                                                        letter-spacing: 1px;
                                                        color: var(--ocean-blue);
                                                        font-weight: 700;
                                                        margin: 28px 0 14px
                                                    }

                                                    .room-type-grid {
                                                        display: grid;
                                                        grid-template-columns: repeat(auto-fill, minmax(155px, 1fr));
                                                        gap: 14px;
                                                        margin-bottom: 8px
                                                    }

                                                    .room-type-card {
                                                        border: 2px solid #e0eaf6;
                                                        padding: 20px 14px;
                                                        border-radius: 14px;
                                                        text-align: center;
                                                        cursor: pointer;
                                                        transition: all .28s;
                                                        background: #fafeff;
                                                        position: relative;
                                                        overflow: hidden
                                                    }

                                                    .room-type-card::before {
                                                        content: '';
                                                        position: absolute;
                                                        top: 0;
                                                        left: 0;
                                                        right: 0;
                                                        height: 3px;
                                                        background: linear-gradient(90deg, var(--ocean-blue), var(--ocean-light));
                                                        transform: scaleX(0);
                                                        transition: transform .28s
                                                    }

                                                    .room-type-card:hover {
                                                        border-color: var(--ocean-light);
                                                        background: #f0faff;
                                                        transform: translateY(-3px);
                                                        box-shadow: 0 8px 25px rgba(2, 119, 189, .14)
                                                    }

                                                    .room-type-card:hover::before,
                                                    .room-type-card.selected::before {
                                                        transform: scaleX(1)
                                                    }

                                                    .room-type-card.selected {
                                                        border-color: var(--ocean-blue);
                                                        background: #e3f2fd;
                                                        box-shadow: 0 8px 25px rgba(2, 119, 189, .2)
                                                    }

                                                    .rt-icon {
                                                        font-size: 2.2rem;
                                                        margin-bottom: 10px
                                                    }

                                                    .rt-name {
                                                        font-weight: 700;
                                                        font-size: .9rem;
                                                        color: var(--ocean-dark);
                                                        margin-bottom: 4px
                                                    }

                                                    .rt-price {
                                                        font-size: .8rem;
                                                        color: var(--ocean-blue);
                                                        font-weight: 600
                                                    }

                                                    .rt-count {
                                                        font-size: .7rem;
                                                        color: var(--ocean-dark);
                                                        margin-top: 5px;
                                                        background: rgba(2, 119, 189, 0.1);
                                                        padding: 2px 6px;
                                                        border-radius: 12px;
                                                        display: inline-block;
                                                    }

                                                    /* PRICE CALC */
                                                    .price-calc-wrap {
                                                        display: grid;
                                                        grid-template-columns: 1fr 1fr;
                                                        gap: 16px;
                                                        background: linear-gradient(135deg, #e8f4fd, #f0faff);
                                                        padding: 22px;
                                                        border-radius: 14px;
                                                        margin-top: 26px;
                                                        border: 1.5px solid #cce5f6
                                                    }

                                                    .stay-summary,
                                                    .price-calc-card {
                                                        background: #fff;
                                                        border-radius: 10px;
                                                        padding: 16px 18px;
                                                        box-shadow: 0 2px 12px rgba(0, 0, 0, .06)
                                                    }

                                                    .pc-label {
                                                        font-size: .78rem;
                                                        font-weight: 700;
                                                        color: var(--ocean-blue);
                                                        text-transform: uppercase;
                                                        letter-spacing: .5px;
                                                        margin-bottom: 10px
                                                    }

                                                    .stay-stat {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                        padding: 6px 0;
                                                        border-bottom: 1px dashed #e8f4fd;
                                                        font-size: .85rem
                                                    }

                                                    .stay-stat:last-child {
                                                        border-bottom: none
                                                    }

                                                    .stay-stat span {
                                                        color: #78909c
                                                    }

                                                    .stay-stat strong {
                                                        color: var(--ocean-dark);
                                                        font-weight: 600
                                                    }

                                                    .calc-row {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        font-size: .84rem;
                                                        padding: 5px 0;
                                                        border-bottom: 1px dashed #e8f4fd;
                                                        color: #546e7a
                                                    }

                                                    .calc-row:last-child {
                                                        border: none
                                                    }

                                                    .calc-row strong {
                                                        color: var(--ocean-dark)
                                                    }

                                                    .calc-divider {
                                                        height: 1px;
                                                        background: #cce5f6;
                                                        margin: 10px 0
                                                    }

                                                    .calc-total-row {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                        margin-top: 8px
                                                    }

                                                    .calc-total-label {
                                                        font-weight: 600;
                                                        color: var(--ocean-dark);
                                                        font-size: .9rem
                                                    }

                                                    .calc-total-amount {
                                                        font-size: 1.6rem;
                                                        font-weight: 800;
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        -webkit-background-clip: text;
                                                        background-clip: text;
                                                        -webkit-text-fill-color: transparent
                                                    }

                                                    /* ROOMS SELECT */
                                                    .rooms-select-wrap {
                                                        margin-top: 22px
                                                    }

                                                    .selected-rooms-info {
                                                        background: #e3f2fd;
                                                        border-radius: 10px;
                                                        padding: 10px 15px;
                                                        margin: 10px 0;
                                                        font-size: .85rem;
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                    }

                                                    #selectedRooms {
                                                        height: 110px;
                                                        border-radius: 10px
                                                    }

                                                    .help-text {
                                                        font-size: .78rem;
                                                        color: #90a4ae;
                                                        margin-top: 6px
                                                    }

                                                    /* BUTTONS */
                                                    .wizard-actions {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                        margin-top: 36px;
                                                        padding-top: 22px;
                                                        border-top: 1px solid #f0f7ff
                                                    }

                                                    .btn-next,
                                                    .btn-confirm {
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        color: #fff;
                                                        padding: 13px 32px;
                                                        border-radius: 10px;
                                                        border: none;
                                                        font-family: 'Poppins', sans-serif;
                                                        font-weight: 600;
                                                        font-size: .92rem;
                                                        cursor: pointer;
                                                        transition: all .25s;
                                                        box-shadow: 0 4px 15px rgba(2, 119, 189, .3)
                                                    }

                                                    .btn-next:hover,
                                                    .btn-confirm:hover {
                                                        transform: translateY(-2px);
                                                        box-shadow: 0 8px 25px rgba(2, 119, 189, .45)
                                                    }

                                                    .btn-back {
                                                        background: #eceff1;
                                                        color: #546e7a;
                                                        padding: 13px 28px;
                                                        border-radius: 10px;
                                                        border: none;
                                                        font-family: 'Poppins', sans-serif;
                                                        font-weight: 600;
                                                        font-size: .92rem;
                                                        cursor: pointer;
                                                        transition: all .25s
                                                    }

                                                    .btn-back:hover {
                                                        background: #cfd8dc;
                                                        color: #263238
                                                    }

                                                    /* CONFIRM */
                                                    .confirm-hero {
                                                        text-align: center;
                                                        padding: 10px 0 28px
                                                    }

                                                    .confirm-icon {
                                                        width: 72px;
                                                        height: 72px;
                                                        border-radius: 50%;
                                                        background: linear-gradient(135deg, #e3f2fd, #b3e5fc);
                                                        display: flex;
                                                        align-items: center;
                                                        justify-content: center;
                                                        font-size: 2rem;
                                                        margin: 0 auto 16px;
                                                        box-shadow: 0 8px 25px rgba(2, 119, 189, .18)
                                                    }

                                                    .confirm-hero h2 {
                                                        font-family: 'Playfair Display', serif;
                                                        font-size: 1.5rem;
                                                        color: var(--ocean-dark)
                                                    }

                                                    .confirm-hero p {
                                                        color: #78909c;
                                                        font-size: .88rem;
                                                        margin-top: 6px
                                                    }

                                                    .booking-summary-card {
                                                        background: linear-gradient(135deg, #f0faff, #e8f4fd);
                                                        border: 1.5px solid #cce5f6;
                                                        border-radius: 14px;
                                                        padding: 24px;
                                                        margin-bottom: 20px
                                                    }

                                                    .bs-row {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                        padding: 10px 0;
                                                        border-bottom: 1px dashed #cce5f6;
                                                        font-size: .9rem
                                                    }

                                                    .bs-row:last-child {
                                                        border-bottom: none
                                                    }

                                                    .bs-key {
                                                        color: #78909c;
                                                        font-weight: 500
                                                    }

                                                    .bs-val {
                                                        color: var(--ocean-dark);
                                                        font-weight: 700
                                                    }

                                                    .bs-total {
                                                        display: flex;
                                                        justify-content: space-between;
                                                        align-items: center;
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        padding: 18px 24px;
                                                        border-radius: 12px;
                                                        margin-bottom: 8px
                                                    }

                                                    .total-label {
                                                        color: rgba(255, 255, 255, .85);
                                                        font-weight: 600
                                                    }

                                                    .total-amount {
                                                        font-size: 1.8rem;
                                                        font-weight: 800;
                                                        color: #fff
                                                    }

                                                    /* TRUST */
                                                    .trust-strip {
                                                        display: flex;
                                                        gap: 28px;
                                                        justify-content: center;
                                                        flex-wrap: wrap;
                                                        margin-top: 40px;
                                                        margin-bottom: 8px;
                                                        padding: 0 20px
                                                    }

                                                    .trust-item {
                                                        display: flex;
                                                        align-items: center;
                                                        gap: 8px;
                                                        color: #546e7a;
                                                        font-size: .82rem;
                                                        font-weight: 500
                                                    }

                                                    .trust-item span:first-child {
                                                        font-size: 1.2rem
                                                    }

                                                    /* ROOM CARDS (CUTE) */
                                                    .room-card-grid {
                                                        display: grid;
                                                        grid-template-columns: repeat(auto-fill, minmax(110px, 1fr));
                                                        gap: 12px;
                                                        margin-top: 15px;
                                                    }

                                                    .room-mini-card {
                                                        background: #fff;
                                                        border: 2px solid #e0eaf4;
                                                        border-radius: 12px;
                                                        padding: 12px;
                                                        text-align: center;
                                                        cursor: pointer;
                                                        transition: all 0.3s cubic-bezier(0.4, 0, 0.2, 1);
                                                        position: relative;
                                                        display: flex;
                                                        flex-direction: column;
                                                        align-items: center;
                                                        gap: 4px;
                                                    }

                                                    .room-mini-card:hover {
                                                        transform: translateY(-4px);
                                                        border-color: var(--ocean-light);
                                                        box-shadow: 0 6px 15px rgba(2, 119, 189, 0.1);
                                                    }

                                                    .room-mini-card.selected {
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        border-color: var(--ocean-blue);
                                                        color: #fff;
                                                        box-shadow: 0 8px 20px rgba(2, 119, 189, 0.3);
                                                    }

                                                    .room-mini-card.selected .rm-number {
                                                        color: #fff;
                                                    }

                                                    .room-mini-card.selected .rm-icon {
                                                        filter: brightness(0) invert(1);
                                                    }

                                                    .rm-icon {
                                                        font-size: 1.5rem;
                                                        margin-bottom: 2px;
                                                    }

                                                    .rm-number {
                                                        font-weight: 700;
                                                        font-size: 0.85rem;
                                                        color: var(--ocean-dark);
                                                    }

                                                    .rm-status {
                                                        font-size: 0.65rem;
                                                        text-transform: uppercase;
                                                        font-weight: 600;
                                                        letter-spacing: 0.5px;
                                                        opacity: 0.8;
                                                    }

                                                    .room-mini-card.selected .rm-status {
                                                        opacity: 1;
                                                    }

                                                    /* RESPONSIVE */
                                                    @media(max-width:680px) {
                                                        .wizard-panel {
                                                            padding: 24px 18px
                                                        }

                                                        .two-col {
                                                            grid-template-columns: 1fr
                                                        }

                                                        .price-calc-wrap {
                                                            grid-template-columns: 1fr
                                                        }

                                                        .progress-steps {
                                                            padding: 18px 12px
                                                        }

                                                        .step-info {
                                                            display: none
                                                        }

                                                        .step-item:not(:last-child)::after {
                                                            margin: 0 6px
                                                        }

                                                        .room-card-grid {
                                                            grid-template-columns: repeat(auto-fill, minmax(90px, 1fr));
                                                        }
                                                    }

                                                    /* Multiple room types selection styles */
                                                    .selection-info {
                                                        background: linear-gradient(135deg, var(--ocean-blue), var(--ocean-light));
                                                        color: white;
                                                        padding: 10px 15px;
                                                        border-radius: 8px;
                                                        margin-top: 10px;
                                                        font-size: .85rem;
                                                    }

                                                    .room-type-badge {
                                                        background: white;
                                                        color: var(--ocean-dark);
                                                        padding: 3px 8px;
                                                        border-radius: 15px;
                                                        margin: 0 3px;
                                                        display: inline-block;
                                                        font-size: .75rem;
                                                    }
                                                </style>
                                            </head>

                                            <body>
                                                <%@ include file="nav.jsp" %>

                                                    <!-- HERO -->
                                                    <div class="booking-hero">
                                                        <div class="hero-badge">&#128197; Reserve Your Room</div>
                                                        <h1>Book Your <span>Perfect Stay</span></h1>
                                                        <p>Experience luxury and serenity at Ocean View Resort. Complete
                                                            your reservation in three easy steps.</p>
                                                        <svg class="wave" xmlns="http://www.w3.org/2000/svg"
                                                            viewBox="0 0 1440 60" preserveAspectRatio="none"
                                                            style="height:60px">
                                                            <path fill="#f0f7ff"
                                                                d="M0,32L80,37.3C160,43,320,53,480,48C640,43,800,21,960,16C1120,11,1280,21,1360,26.7L1440,32L1440,60L1360,60C1280,60,1120,60,960,60C800,60,640,60,480,60C320,60,160,60,80,60L0,60Z" />
                                                        </svg>
                                                    </div>

                                                    <!-- WIZARD -->
                                                    <div class="wizard-wrap">
                                                        <!-- Progress Steps -->
                                                        <div class="progress-steps">
                                                            <div class="step-item active" id="si-1">
                                                                <div class="step-circle" id="sc-1">1</div>
                                                                <div class="step-info">
                                                                    <div class="step-number-label">Step 1</div>
                                                                    <div class="step-name">Stay Info</div>
                                                                </div>
                                                            </div>
                                                            <div class="step-item" id="si-2">
                                                                <div class="step-circle" id="sc-2">2</div>
                                                                <div class="step-info">
                                                                    <div class="step-number-label">Step 2</div>
                                                                    <div class="step-name">Guest Details</div>
                                                                </div>
                                                            </div>
                                                            <div class="step-item" id="si-3">
                                                                <div class="step-circle" id="sc-3">3</div>
                                                                <div class="step-info">
                                                                    <div class="step-number-label">Step 3</div>
                                                                    <div class="step-name">Confirmation</div>
                                                                </div>
                                                            </div>
                                                        </div>

                                                        <form id="bookingForm"
                                                            action="${pageContext.request.contextPath}/BookingServlet"
                                                            method="POST">
                                                            <input type="hidden" id="finalRoomTypesCount"
                                                                name="roomTypesCount">
                                                            <input type="hidden" id="finalTypeId" name="typeId">
                                                            <input type="hidden" id="finalRoomCost" name="roomCost">
                                                            <input type="hidden" id="finalAddOns" name="addOns">
                                                            <input type="hidden" id="finalAddOnsCost" name="addOnsCost">
                                                            <input type="hidden" id="finalTotalCost" name="totalCost">
                                                            <div id="roomIdsHiddenContainer"></div>

                                                            <!-- STEP 1 -->
                                                            <div class="wizard-panel active" id="panel-1">
                                                                <div class="panel-heading">
                                                                    <h2>&#128197; Select Dates &amp; Rooms</h2>
                                                                    <p>Choose your check-in / check-out dates and select
                                                                        multiple room types and rooms.</p>
                                                                </div>
                                                                <div class="two-col">
                                                                    <div class="form-group" id="fg-checkin">
                                                                        <label for="checkInDate">Check-in Date</label>
                                                                        <input type="date" id="checkInDate"
                                                                            name="checkInDate" required>
                                                                        <span class="error-msg">Please select a valid
                                                                            check-in date.</span>
                                                                    </div>
                                                                    <div class="form-group" id="fg-checkout">
                                                                        <label for="checkOutDate">Check-out Date</label>
                                                                        <input type="date" id="checkOutDate"
                                                                            name="checkOutDate" required>
                                                                        <span class="error-msg">Check-out must be after
                                                                            check-in.</span>
                                                                    </div>
                                                                    <div class="form-group" id="fg-guests">
                                                                        <label for="numGuests">Number of Guests</label>
                                                                        <select id="numGuests" name="numGuests">
                                                                            <option value="1">1 Guest</option>
                                                                            <option value="2" selected>2 Guests</option>
                                                                            <option value="3">3 Guests</option>
                                                                            <option value="4">4 Guests</option>
                                                                            <option value="5">5 Guests</option>
                                                                            <option value="6">6 Guests</option>
                                                                            <option value="7">7 Guests</option>
                                                                            <option value="8">8 Guests</option>
                                                                            <option value="9">9 Guests</option>
                                                                            <option value="10">10+ Guests</option>
                                                                        </select>
                                                                    </div>
                                                                    <div class="form-group">
                                                                        <label for="promoCode">Promo Code <span
                                                                                style="font-weight:400;color:#90a4ae">(optional)</span></label>
                                                                        <input type="text" id="promoCode"
                                                                            name="promoCode" placeholder="e.g. OCEAN10">
                                                                    </div>
                                                                </div>

                                                                <div class="price-calc-wrap" id="pricCalcWrap"
                                                                    style="display:none">
                                                                    <div class="stay-summary">
                                                                        <div class="pc-label">Stay Summary</div>
                                                                        <div class="stay-stat">
                                                                            <span>Check-in</span><strong
                                                                                id="sumCI">?</strong></div>
                                                                        <div class="stay-stat">
                                                                            <span>Check-out</span><strong
                                                                                id="sumCO">?</strong></div>
                                                                        <div class="stay-stat">
                                                                            <span>Nights</span><strong
                                                                                id="sumNights">0</strong></div>
                                                                        <div class="stay-stat">
                                                                            <span>Guests</span><strong
                                                                                id="sumGuests">2</strong></div>
                                                                        <div class="stay-stat"><span>Rooms
                                                                                Selected</span><strong
                                                                                id="sumRooms">0</strong></div>
                                                                    </div>
                                                                    <div class="price-calc-card">
                                                                        <div class="pc-label">Price Breakdown</div>
                                                                        <div id="roomBreakdown"></div>
                                                                        <div class="calc-divider"></div>
                                                                        <div class="calc-total-row">
                                                                            <span class="calc-total-label">Est.
                                                                                Total</span>
                                                                            <span class="calc-total-amount"
                                                                                id="calcTotal">$0</span>
                                                                        </div>
                                                                    </div>
                                                                </div>

                                                                <p class="section-sub">&#127968; Choose Room Types
                                                                    (Click to select multiple)</p>
                                                                <div class="room-type-grid" id="roomTypeGrid">
                                                                    <% if (availableRoomTypes !=null) { for (RoomType rt
                                                                        : availableRoomTypes) { if (rt !=null) { %>
                                                                        <label class="room-type-card"
                                                                            id="rt-<%= rt.getTypeId() %>"
                                                                            onclick="toggleRoomType(this, '<%= rt.getTypeId() %>', '<%= rt.getTypeName() %>', <%= rt.getBasePrice() %>)">
                                                                            <input type="checkbox" name="roomType"
                                                                                value="<%= rt.getTypeId() %>"
                                                                                style="display:none">
                                                                            <% String icon="&#127968;" ; String
                                                                                nl=rt.getTypeName().toLowerCase();
                                                                                if(nl.contains("deluxe"))
                                                                                icon="&#127771;" ; else
                                                                                if(nl.contains("suite"))
                                                                                icon="&#127754;" ; else
                                                                                if(nl.contains("executive"))
                                                                                icon="&#11088;" ; else
                                                                                if(nl.contains("presidential"))
                                                                                icon="&#128081;" ; %>
                                                                                <div class="rt-icon">
                                                                                    <%= icon %>
                                                                                </div>
                                                                                <div class="rt-name">
                                                                                    <%= rt.getTypeName() %>
                                                                                </div>
                                                                                <div class="rt-price">$<%=
                                                                                        rt.getBasePrice() %> /night
                                                                                </div>
                                                                        </label>
                                                                        <% } } } %>
                                                                </div>

                                                                <div id="selectedTypesInfo" class="selection-info"
                                                                    style="display:none">
                                                                    <strong>Selected Room Types:</strong> <span
                                                                        id="selectedTypesList"></span>
                                                                </div>

                                                                <p id="rtError"
                                                                    style="color:var(--coral);font-size:.78rem;margin-top:6px;display:none">
                                                                    Please select at least one room type.</p>

                                                                <div id="multipleRoomsContainer"></div>

                                                                <div class="wizard-actions">
                                                                    <span></span>
                                                                    <button type="button" class="btn-next"
                                                                        onclick="goToStep2()">Next: Guest Details
                                                                        &#8594;</button>
                                                                </div>
                                                            </div>

                                                            <!-- STEP 2 -->
                                                            <div class="wizard-panel" id="panel-2">
                                                                <div class="panel-heading">
                                                                    <h2>&#128100; Guest Details</h2>
                                                                    <p>Fill in the primary guest information for your
                                                                        reservation.</p>
                                                                </div>
                                                                <div class="two-col">
                                                                    <div class="form-group" id="fg-firstName">
                                                                        <label for="firstName">First Name</label>
                                                                        <input type="text" id="firstName"
                                                                            name="firstName" placeholder="John"
                                                                            required>
                                                                        <span class="error-msg">First name is
                                                                            required.</span>
                                                                    </div>
                                                                    <div class="form-group" id="fg-lastName">
                                                                        <label for="lastName">Last Name</label>
                                                                        <input type="text" id="lastName" name="lastName"
                                                                            placeholder="Smith" required>
                                                                        <span class="error-msg">Last name is
                                                                            required.</span>
                                                                    </div>
                                                                    <div class="form-group full-col" id="fg-email">
                                                                        <label for="guestEmail">Email Address</label>
                                                                        <input type="email" id="guestEmail"
                                                                            name="guestEmail"
                                                                            placeholder="john@example.com" required>
                                                                        <span class="error-msg">Valid email is
                                                                            required.</span>
                                                                    </div>
                                                                    <div class="form-group" id="fg-phone">
                                                                        <label for="guestPhone">Phone / WhatsApp</label>
                                                                        <input type="tel" id="guestPhone"
                                                                            name="guestPhone"
                                                                            placeholder="+1 234 567 8900" required>
                                                                        <span class="error-msg">Phone number is
                                                                            required.</span>
                                                                    </div>
                                                                    <div class="form-group" id="fg-country">
                                                                        <label for="guestCountry">Country</label>
                                                                        <select id="guestCountry" name="guestCountry"
                                                                            required>
                                                                            <option value="">— Select country —</option>
                                                                            <option>United States</option>
                                                                            <option>United Kingdom</option>
                                                                            <option>Australia</option>
                                                                            <option>Canada</option>
                                                                            <option>France</option>
                                                                            <option>Germany</option>
                                                                            <option>Japan</option>
                                                                            <option>China</option>
                                                                            <option>India</option>
                                                                            <option>Sri Lanka</option>
                                                                            <option>Other</option>
                                                                        </select>
                                                                        <span class="error-msg">Please select a
                                                                            country.</span>
                                                                    </div>
                                                                    <div class="form-group full-col">
                                                                        <label for="specialReq">Special Requests <span
                                                                                style="font-weight:400;color:#90a4ae">(optional)</span></label>
                                                                        <textarea id="specialReq" name="specialReq"
                                                                            rows="3"
                                                                            placeholder="Early check-in, dietary requirements, room preferences..."></textarea>
                                                                    </div>
                                                                </div>
                                                                <div class="wizard-actions">
                                                                    <button type="button" class="btn-back"
                                                                        onclick="goToStep(1)">&#8592; Back</button>
                                                                    <button type="button" class="btn-next"
                                                                        onclick="goToStep3()">Review &amp; Confirm
                                                                        &#8594;</button>
                                                                </div>
                                                            </div>

                                                            <!-- STEP 3 -->
                                                            <div class="wizard-panel" id="panel-3">
                                                                <div class="confirm-hero">
                                                                    <div class="confirm-icon">&#128717;</div>
                                                                    <h2>Review Your Booking</h2>
                                                                    <p>Please check the details below before confirming
                                                                        your reservation.</p>
                                                                </div>
                                                                <div class="booking-summary-card">
                                                                    <div class="bs-row"><span class="bs-key">Room
                                                                            Types</span><span class="bs-val"
                                                                            id="cs-roomTypes">—</span></div>
                                                                    <div class="bs-row"><span class="bs-key">Rooms
                                                                            Selected</span><span class="bs-val"
                                                                            id="cs-roomCount">0</span></div>
                                                                    <div class="bs-row"><span
                                                                            class="bs-key">Check-in</span><span
                                                                            class="bs-val" id="cs-checkin">—</span>
                                                                    </div>
                                                                    <div class="bs-row"><span
                                                                            class="bs-key">Check-out</span><span
                                                                            class="bs-val" id="cs-checkout">—</span>
                                                                    </div>
                                                                    <div class="bs-row"><span
                                                                            class="bs-key">Nights</span><span
                                                                            class="bs-val" id="cs-nights">0</span></div>
                                                                    <div class="bs-row"><span
                                                                            class="bs-key">Guests</span><span
                                                                            class="bs-val" id="cs-guests">2</span></div>
                                                                    <div class="bs-row"><span class="bs-key">Guest
                                                                            Name</span><span class="bs-val"
                                                                            id="cs-name">—</span></div>
                                                                </div>
                                                                <div class="bs-total">
                                                                    <span class="total-label">Estimated Total</span>
                                                                    <span class="total-amount" id="cs-total">$0</span>
                                                                </div>
                                                                <div class="wizard-actions">
                                                                    <button type="button" class="btn-back"
                                                                        onclick="goToStep(2)">&#8592; Back</button>
                                                                    <button type="submit" class="btn-confirm">&#128197;
                                                                        Confirm Booking</button>
                                                                </div>
                                                            </div>
                                                        </form>
                                                    </div>

                                                    <div class="trust-strip">
                                                        <div class="trust-item"><span>&#128274;</span><span>Secure
                                                                Booking</span></div>
                                                        <div class="trust-item"><span>&#128717;</span><span>Instant
                                                                Confirmation</span></div>
                                                        <div class="trust-item"><span>&#127775;</span><span>Best Rate
                                                                Guarantee</span></div>
                                                        <div class="trust-item"><span>&#128222;</span><span>24/7
                                                                Support</span></div>
                                                        <div class="trust-item"><span>&#10003;</span><span>Free
                                                                Cancellation</span></div>
                                                    </div>

                                                    <%@ include file="footer.jsp" %>

                                                        <script>
                                                            // Data structures to store selections
                                                            let selectedRoomTypes = new Map(); // typeId -> {name, price, rooms: []}
                                                            let allSelectedRooms = new Map(); // roomId -> {roomNumber, typeId, price}
                                                            let nights = 0;

                                                            (function () {
                                                                const today = new Date().toISOString().split('T')[0];
                                                                const inEl = document.getElementById('checkInDate'),
                                                                    outEl = document.getElementById('checkOutDate');
                                                                inEl.min = today;
                                                                outEl.min = today;
                                                                inEl.value = today;
                                                                const tmr = new Date();
                                                                tmr.setDate(tmr.getDate() + 1);
                                                                outEl.value = tmr.toISOString().split('T')[0];
                                                                inEl.addEventListener('change', () => {
                                                                    if (outEl.value <= inEl.value) {
                                                                        const n = new Date(inEl.value);
                                                                        n.setDate(n.getDate() + 1);
                                                                        outEl.value = n.toISOString().split('T')[0];
                                                                    }
                                                                    outEl.min = inEl.value;
                                                                    updateNights();
                                                                    fetchAllAvailableRooms();
                                                                });
                                                                outEl.addEventListener('change', () => {
                                                                    updateNights();
                                                                    fetchAllAvailableRooms();
                                                                });
                                                                document.getElementById('numGuests').addEventListener('change', updateSummary);
                                                            })();

                                                            function updateNights() {
                                                                const ci = document.getElementById('checkInDate').value,
                                                                    co = document.getElementById('checkOutDate').value;
                                                                if (!ci || !co || co <= ci) {
                                                                    document.getElementById('pricCalcWrap').style.display = 'none';
                                                                    return false;
                                                                }
                                                                nights = Math.round((new Date(co) - new Date(ci)) / 86400000);
                                                                return true;
                                                            }

                                                            function toggleRoomType(card, typeId, name, price) {
                                                                const checkbox = card.querySelector('input[type="checkbox"]');
                                                                checkbox.checked = !checkbox.checked;

                                                                if (checkbox.checked) {
                                                                    card.classList.add('selected');
                                                                    selectedRoomTypes.set(typeId, {
                                                                        name: name,
                                                                        price: price,
                                                                        rooms: []
                                                                    });
                                                                } else {
                                                                    card.classList.remove('selected');
                                                                    selectedRoomTypes.delete(typeId);
                                                                    // Remove all rooms of this type from allSelectedRooms
                                                                    for (let [roomId, room] of allSelectedRooms) {
                                                                        if (room.typeId == typeId) {
                                                                            allSelectedRooms.delete(roomId);
                                                                        }
                                                                    }
                                                                }

                                                                updateSelectedTypesDisplay();
                                                                fetchAllAvailableRooms();
                                                            }

                                                            function updateSelectedTypesDisplay() {
                                                                const typesList = document.getElementById('selectedTypesList');
                                                                const typesInfo = document.getElementById('selectedTypesInfo');

                                                                if (selectedRoomTypes.size > 0) {
                                                                    let types = [];
                                                                    selectedRoomTypes.forEach((value, key) => {
                                                                        types.push(value.name);
                                                                    });
                                                                    typesList.innerHTML = types.join(' • ');
                                                                    typesInfo.style.display = 'block';
                                                                } else {
                                                                    typesInfo.style.display = 'none';
                                                                }
                                                            }

                                                            function fetchAllAvailableRooms() {
                                                                if (!updateNights() || selectedRoomTypes.size === 0) return;

                                                                const container = document.getElementById('multipleRoomsContainer');
                                                                container.innerHTML = '';

                                                                selectedRoomTypes.forEach((value, typeId) => {
                                                                    fetchRoomsForType(typeId, value.name, value.price);
                                                                });
                                                            }

                                                            function fetchRoomsForType(typeId, typeName, price) {
                                                                const ci = document.getElementById('checkInDate').value;
                                                                const co = document.getElementById('checkOutDate').value;

                                                                const typeSection = document.createElement('div');
                                                                typeSection.className = 'rooms-select-wrap';
                                                                typeSection.id = `type-section-${typeId}`;
                                                                typeSection.innerHTML = `
                <h4 style="color: var(--ocean-dark); margin: 20px 0 10px;">${typeName} Rooms ($${price}/night)</h4>
                <div id="roomContainer-${typeId}" class="room-card-grid">
                    <p style="font-size:0.85rem; color:#90a4ae">Loading rooms...</p>
                </div>
                <select id="selectedRooms-${typeId}" multiple style="display:none"></select>
            `;
                                                                document.getElementById('multipleRoomsContainer').appendChild(typeSection);

                                                                const url = '<%= request.getContextPath() %>/AjaxRoomServlet?action=getAvailableRooms&typeId=' + typeId + '&checkIn=' + ci + '&checkOut=' + co;

                                                                fetch(url).then(r => r.json()).then(data => {
                                                                    const roomContainer = document.getElementById(`roomContainer-${typeId}`);
                                                                    const hiddenSelect = document.getElementById(`selectedRooms-${typeId}`);

                                                                    roomContainer.innerHTML = '';
                                                                    hiddenSelect.innerHTML = '';

                                                                    if (data.length === 0) {
                                                                        roomContainer.innerHTML = '<p style="color:var(--coral); font-size:0.85rem;">🌸 No rooms available for these dates.</p>';
                                                                    } else {
                                                                        data.forEach((room, index) => {
                                                                            // Check if room is already selected globally
                                                                            const isSelected = allSelectedRooms.has(room.roomId.toString());

                                                                            const card = document.createElement('div');
                                                                            card.className = 'room-mini-card';
                                                                            if (isSelected) card.classList.add('selected');
                                                                            card.innerHTML = `
                            <div class="rm-icon">🏨</div>
                            <div class="rm-number">Room ${room.roomNumber}</div>
                            <div class="rm-status">Available</div>
                        `;
                                                                            card.onclick = () => toggleRoomSelection(room.roomId, room.roomNumber, typeId, price, card);
                                                                            roomContainer.appendChild(card);

                                                                            const opt = document.createElement('option');
                                                                            opt.value = room.roomId;
                                                                            opt.textContent = `Room ${room.roomNumber}`;
                                                                            if (isSelected) opt.selected = true;
                                                                            hiddenSelect.appendChild(opt);
                                                                        });
                                                                    }
                                                                }).catch(() => {
                                                                    document.getElementById(`roomContainer-${typeId}`).innerHTML =
                                                                        '<p style="color:var(--coral); font-size:0.85rem;">❌ Error loading rooms.</p>';
                                                                });
                                                            }

                                                            function toggleRoomSelection(roomId, roomNumber, typeId, price, cardElement) {
                                                                roomId = roomId.toString();

                                                                if (allSelectedRooms.has(roomId)) {
                                                                    // Deselect
                                                                    allSelectedRooms.delete(roomId);
                                                                    cardElement.classList.remove('selected');

                                                                    // Update hidden select for this type
                                                                    const hiddenSelect = document.getElementById(`selectedRooms-${typeId}`);
                                                                    if (hiddenSelect) {
                                                                        const options = Array.from(hiddenSelect.options);
                                                                        const option = options.find(o => o.value == roomId);
                                                                        if (option) option.selected = false;
                                                                    }
                                                                } else {
                                                                    // Select
                                                                    allSelectedRooms.set(roomId, {
                                                                        roomNumber: roomNumber,
                                                                        typeId: typeId,
                                                                        price: price
                                                                    });
                                                                    cardElement.classList.add('selected');

                                                                    // Update hidden select for this type
                                                                    const hiddenSelect = document.getElementById(`selectedRooms-${typeId}`);
                                                                    if (hiddenSelect) {
                                                                        const options = Array.from(hiddenSelect.options);
                                                                        const option = options.find(o => o.value == roomId);
                                                                        if (option) option.selected = true;
                                                                    }
                                                                }

                                                                updateSummary();
                                                            }

                                                            function updateSummary() {
                                                                if (!updateNights()) return;

                                                                document.getElementById('sumCI').innerText = document.getElementById('checkInDate').value;
                                                                document.getElementById('sumCO').innerText = document.getElementById('checkOutDate').value;
                                                                document.getElementById('sumNights').innerText = nights;
                                                                document.getElementById('sumGuests').innerText = document.getElementById('numGuests').value;
                                                                document.getElementById('sumRooms').innerText = allSelectedRooms.size;

                                                                // Build room breakdown
                                                                const breakdown = document.getElementById('roomBreakdown');
                                                                breakdown.innerHTML = '';

                                                                let totalCost = 0;
                                                                const roomsByType = new Map();

                                                                allSelectedRooms.forEach((room, roomId) => {
                                                                    if (!roomsByType.has(room.typeId)) {
                                                                        roomsByType.set(room.typeId, {
                                                                            count: 0,
                                                                            price: room.price
                                                                        });
                                                                    }
                                                                    roomsByType.get(room.typeId).count++;
                                                                });

                                                                roomsByType.forEach((value, typeId) => {
                                                                    const typeTotal = value.count * value.price * nights;
                                                                    totalCost += typeTotal;
                                                                    breakdown.innerHTML += `
                    <div class="calc-row">
                        <span>${value.count} x Room Type ($${value.price}/night x ${nights} nights)</span>
                        <strong>$${typeTotal.toLocaleString()}</strong>
                    </div>
                `;
                                                                });

                                                                document.getElementById('calcTotal').innerText = '$' + totalCost.toLocaleString();
                                                                document.getElementById('pricCalcWrap').style.display = 'grid';
                                                            }

                                                            function goToStep(n) {
                                                                document.querySelectorAll('.wizard-panel').forEach(p => p.classList.remove('active'));
                                                                document.getElementById('panel-' + n).classList.add('active');
                                                                [1, 2, 3].forEach(i => {
                                                                    const si = document.getElementById('si-' + i),
                                                                        sc = document.getElementById('sc-' + i);
                                                                    si.classList.remove('active', 'completed');
                                                                    if (i < n) {
                                                                        si.classList.add('completed');
                                                                        sc.innerHTML = '&#10003;';
                                                                    }
                                                                    if (i === n) {
                                                                        si.classList.add('active');
                                                                        sc.innerText = i;
                                                                    }
                                                                    if (i > n) {
                                                                        sc.innerText = i;
                                                                    }
                                                                });
                                                                window.scrollTo({
                                                                    top: 0,
                                                                    behavior: 'smooth'
                                                                });
                                                            }

                                                            function goToStep2() {
                                                                if (selectedRoomTypes.size === 0) {
                                                                    document.getElementById('rtError').style.display = 'block';
                                                                    return;
                                                                }
                                                                document.getElementById('rtError').style.display = 'none';

                                                                const ci = document.getElementById('checkInDate').value,
                                                                    co = document.getElementById('checkOutDate').value;
                                                                let v = true;
                                                                if (!ci) {
                                                                    document.getElementById('fg-checkin').classList.add('error');
                                                                    v = false;
                                                                } else {
                                                                    document.getElementById('fg-checkin').classList.remove('error');
                                                                }

                                                                if (!co || co <= ci) {
                                                                    document.getElementById('fg-checkout').classList.add('error');
                                                                    v = false;
                                                                } else {
                                                                    document.getElementById('fg-checkout').classList.remove('error');
                                                                }

                                                                if (v) goToStep(2);
                                                            }

                                                            function goToStep3() {
                                                                const fn = document.getElementById('firstName').value.trim(),
                                                                    ln = document.getElementById('lastName').value.trim();
                                                                const em = document.getElementById('guestEmail').value.trim(),
                                                                    ph = document.getElementById('guestPhone').value.trim();
                                                                const co = document.getElementById('guestCountry').value;

                                                                let v = true;
                                                                const ck = (fgId, cond) => {
                                                                    if (cond) {
                                                                        document.getElementById(fgId).classList.add('error');
                                                                        v = false;
                                                                    } else {
                                                                        document.getElementById(fgId).classList.remove('error');
                                                                    }
                                                                };

                                                                ck('fg-firstName', !fn);
                                                                ck('fg-lastName', !ln);
                                                                ck('fg-email', !em);
                                                                ck('fg-phone', !ph);
                                                                ck('fg-country', !co);

                                                                if (!v) return;

                                                                // Prepare data for confirmation
                                                                let roomTypesList = [];
                                                                let firstTypeId = null;
                                                                selectedRoomTypes.forEach((value, key) => {
                                                                    roomTypesList.push(value.name);
                                                                    if (!firstTypeId) firstTypeId = key;
                                                                });

                                                                document.getElementById('cs-roomTypes').innerText = roomTypesList.join(' + ');
                                                                document.getElementById('cs-roomCount').innerText = allSelectedRooms.size;
                                                                document.getElementById('cs-checkin').innerText = document.getElementById('checkInDate').value;
                                                                document.getElementById('cs-checkout').innerText = document.getElementById('checkOutDate').value;
                                                                document.getElementById('cs-nights').innerText = nights;
                                                                document.getElementById('cs-guests').innerText = document.getElementById('numGuests').value;
                                                                document.getElementById('cs-name').innerText = fn + ' ' + ln;

                                                                // Calculate total
                                                                let total = 0;
                                                                allSelectedRooms.forEach(room => {
                                                                    total += room.price * nights;
                                                                });

                                                                document.getElementById('cs-total').innerText = '$' + total.toLocaleString();

                                                                // Set hidden form values
                                                                document.getElementById('finalRoomTypesCount').value = selectedRoomTypes.size;
                                                                document.getElementById('finalTypeId').value = firstTypeId || 0;
                                                                document.getElementById('finalRoomCost').value = total;
                                                                document.getElementById('finalAddOns').value = 'None';
                                                                document.getElementById('finalAddOnsCost').value = 0;
                                                                document.getElementById('finalTotalCost').value = total;

                                                                // Clear and populate roomIds hidden container
                                                                const roomIdsContainer = document.getElementById('roomIdsHiddenContainer');
                                                                roomIdsContainer.innerHTML = '';
                                                                allSelectedRooms.forEach((value, roomId) => {
                                                                    const input = document.createElement('input');
                                                                    input.type = 'hidden';
                                                                    input.name = 'roomIds';
                                                                    input.value = roomId;
                                                                    roomIdsContainer.appendChild(input);
                                                                });

                                                                goToStep(3);
                                                            }
                                                        </script>
                                            </body>

                                            </html>