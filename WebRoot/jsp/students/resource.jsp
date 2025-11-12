<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="ISO-8859-1">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Learning Resources</title>
    <style>
        /* Basic Reset */
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Arial', sans-serif;
            background: linear-gradient(135deg, #6a11cb, #2575fc); /* Soft Blue Gradient */
            color: #fff;
            text-align: center;
            padding: 50px;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            transition: background-color 0.3s ease-in-out;
        }

        h2 {
            font-size: 42px;
            margin-bottom: 20px;
            text-shadow: 2px 2px 15px rgba(0, 0, 0, 0.3);
            font-weight: bold;
        }

        p {
            font-size: 18px;
            margin-bottom: 30px;
            text-shadow: 1px 1px 10px rgba(0, 0, 0, 0.3);
        }

        /* Styling the buttons */
        .resource-btn {
            display: inline-block;
            padding: 20px 40px;
            margin: 15px;
            font-size: 20px;
            font-weight: bold;
            text-transform: uppercase;
            background-color: #6a11cb; /* Purple */
            color: #fff;
            border: 2px solid #6a11cb;
            border-radius: 25px;
            text-decoration: none;
            cursor: pointer;
            transition: all 0.4s ease;
            box-shadow: 0 8px 15px rgba(0, 0, 0, 0.3);
            width: 220px;
            text-align: center;
        }

        .resource-btn:hover {
            background-color: #3f0071; /* Darker Purple */
            transform: translateY(-5px); /* Lift on hover */
            box-shadow: 0 12px 20px rgba(0, 0, 0, 0.4); /* Enhanced shadow */
        }

        .resource-btn:active {
            transform: translateY(0); /* Return to normal size on click */
        }

        /* Flexbox Layout for the buttons */
        .button-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            align-items: center;
            margin-top: 30px;
        }

        /* Hover Effect and Animation */
        .resource-btn:nth-child(odd) {
            animation: buttonAnimation 0.5s ease-in-out;
        }

        .resource-btn:nth-child(even) {
            animation: buttonAnimation 0.7s ease-in-out;
        }

        @keyframes buttonAnimation {
            0% {
                transform: translateY(20px);
                opacity: 0;
            }
            100% {
                transform: translateY(0);
                opacity: 1;
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            .resource-btn {
                font-size: 18px;
                padding: 15px 30px;
            }

            h2 {
                font-size: 32px;
            }

            .button-container {
                flex-direction: column;
            }
        }
    </style>
</head>
<body>

    <h2>Learning Resources</h2>
    <p>Choose a topic below to get started:</p>

    <!-- Resource Buttons -->
    <div class="button-container">
        <a href="https://www.learnjavaonline.org/" class="resource-btn" target="_blank">Learn Java</a>
        <a href="https://www.learnpython.org/" class="resource-btn" target="_blank">Learn Python</a>
        <a href="https://www.w3schools.com/html/" class="resource-btn" target="_blank">Learn HTML</a>
        <a href="https://www.w3schools.com/css/" class="resource-btn" target="_blank">Learn CSS</a>
        <a href="https://www.w3schools.com/js/" class="resource-btn" target="_blank">Learn JavaScript</a>
        <a href="https://www.codecademy.com/learn" class="resource-btn" target="_blank">Codecademy</a>
        <a href="https://www.freecodecamp.org/" class="resource-btn" target="_blank">FreeCodeCamp</a>
        <a href="https://www.udemy.com/" class="resource-btn" target="_blank">Udemy</a>
        <a href="https://www.coursera.org/" class="resource-btn" target="_blank">Coursera</a>
        <a href="https://www.edx.org/" class="resource-btn" target="_blank">EdX</a>
        <a href="https://www.sololearn.com/" class="resource-btn" target="_blank">SoloLearn</a>
        <a href="https://www.khanacademy.org/computing" class="resource-btn" target="_blank">Khan Academy</a>
        <a href="https://www.geeksforgeeks.org/" class="resource-btn" target="_blank">GeeksforGeeks</a>
        <a href="https://www.codewars.com/" class="resource-btn" target="_blank">CodeWars</a>
        <a href="https://www.hackerrank.com/" class="resource-btn" target="_blank">HackerRank</a>
        <a href="https://www.theodinproject.com/" class="resource-btn" target="_blank">The Odin Project</a>
    </div>

</body>
</html>
