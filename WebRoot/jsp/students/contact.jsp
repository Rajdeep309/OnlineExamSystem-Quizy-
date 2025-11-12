<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <meta http-equiv="X-UA-Compatible" content="ie=edge">
    <title>Contact Us</title>

    <!-- Link Google Fonts and Icons -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.1/css/all.min.css">

    <style>
        /* Global Styles */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: #f7f7f7;
            color: #333;
            line-height: 1.6;
            padding-top: 70px;
        }

        h1, h2, h3 {
            font-weight: 600;
        }

        a {
            text-decoration: none;
        }

        /* Header Section */
        header {
            background: linear-gradient(135deg, #4caf50, #42a5f5);
            color: white;
            text-align: center;
            padding: 100px 20px;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.1);
            margin-bottom: 40px;
        }

        header h1 {
            font-size: 4.5rem;
            letter-spacing: 2px;
            animation: fadeIn 2s ease-in-out;
        }

        header p {
            font-size: 1.5rem;
            margin-top: 20px;
            animation: fadeIn 2s ease-in-out 0.5s;
        }

        @keyframes fadeIn {
            0% {
                opacity: 0;
                transform: translateY(50px);
            }

            100% {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Contact Section */
        .contact-section {
            padding: 50px 20px;
            text-align: center;
            margin: 40px auto;
            width: 80%;
            max-width: 1000px;
            background-color: white;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
            animation: fadeInUp 1.5s ease-in-out;
        }

        .contact-section h2 {
            font-size: 2.5rem;
            color: #333;
            margin-bottom: 20px;
        }

        .contact-section p {
            font-size: 1.2rem;
            color: #555;
            margin-bottom: 30px;
            line-height: 1.6;
        }

        .contact-section .info {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
        }

        .contact-section .info .item {
            width: 45%;
            margin: 20px 0;
            padding: 20px;
            background-color: #f7f7f7;
            border-radius: 8px;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        .contact-section .info .item h3 {
            font-size: 1.8rem;
            color: #333;
            margin-bottom: 10px;
        }

        .contact-section .info .item p {
            font-size: 1.1rem;
            color: #555;
        }

        /* Image Section */
        .contact-section .image {
            margin-top: 20px;
        }

        .contact-section .image img {
            width: 200px;
            height: 200px;
            border-radius: 50%;
            object-fit: cover;
            box-shadow: 0 4px 15px rgba(0, 0, 0, 0.1);
        }

        /* Footer Section */
        footer {
            background-color: #333;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }

        footer a {
            color: #ff9800;
            font-weight: bold;
        }

        footer a:hover {
            text-decoration: underline;
        }

        /* Mobile Responsiveness */
        @media (max-width: 768px) {
            header h1 {
                font-size: 3rem;
            }

            header p {
                font-size: 1.2rem;
            }

            .contact-section h2 {
                font-size: 2rem;
            }

            .contact-section p {
                font-size: 1rem;
            }

            .contact-section .info .item {
                width: 100%;
            }
        }
    </style>
</head>

<body>

    <!-- Header Section -->
    <header>
        <h1>Contact Us</h1>
        <p>Get in touch with us to learn more or ask questions</p>
    </header>

    <!-- Contact Section -->
    <div class="contact-section">
        <h2>Our Contact Information</h2>
        <p>If you have any questions, feel free to reach out to us through the following contact details.</p>

        <!-- Contact Information -->
        <div class="info">
            <!-- Contact Item: Address -->
            <div class="item">
                <h3>Our Address</h3>
                <p>1234 Education Street, Learning City, Borawan, 56789</p>
            </div>

            <!-- Contact Item: Phone -->
            <div class="item">
                <h3>Phone Number</h3>
                <p>+1 (555) 123-4567</p>
            </div>

            <!-- Contact Item: Email -->
            <div class="item">
                <h3>Email</h3>
                <p>contact@Jitborawan.com</p>
            </div>

            <!-- Contact Item: Social Media -->
            <div class="item">
                <h3>Follow Us</h3>
                <p>Facebook: <a href="#">/Jitborawan</a></p>
                <p>Twitter: <a href="#">@jitborawan_revolution</a></p>
            </div>
        </div>

        <!-- Image Section -->
        <div class="image">
            <h3>Meet the Founder</h3>
            <img src="q1.jpeg" alt="Founder Photo">
        </div>
    </div>

    <!-- Footer Section -->
    <footer>
        <p>&copy; 2025 Education Revolution. All Rights Reserved.</p>
        <p><a href="#">Privacy Policy</a> | <a href="#">Terms of Service</a></p>
    </footer>

</body>

</html>
