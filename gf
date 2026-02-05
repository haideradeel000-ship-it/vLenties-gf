<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Be My Valentine 💖</title>
    <style>
        body {
            margin: 0;
            height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            background: linear-gradient(45deg, #ff6b9d, #c44569);
            font-family: 'Arial', sans-serif;
            overflow: hidden;
            position: relative;
        }
        #hearts {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            pointer-events: none;
        }
        .heart {
            position: absolute;
            font-size: 20px;
            color: #ff69b4;
            animation: float 6s linear infinite;
        }
        @keyframes float {
            0% { transform: translateY(100vh) rotate(0deg); opacity: 1; }
            100% { transform: translateY(-100px) rotate(360deg); opacity: 0; }
        }
        .container {
            text-align: center;
            z-index: 10;
        }
        h1 {
            font-size: 3em;
            color: white;
            margin-bottom: 20px;
            text-shadow: 2px 2px 4px rgba(0,0,0,0.3);
        }
        .buttons {
            margin-top: 30px;
        }
        button {
            padding: 15px 30px;
            font-size: 1.5em;
            margin: 10px;
            border: none;
            border-radius: 50px;
            cursor: pointer;
            transition: transform 0.2s;
        }
        #noBtn {
            background: #ff4757;
            color: white;
        }
        #yesBtn {
            background: #00b894;
            color: white;
        }
        #message {
            display: none;
            font-size: 1.5em;
            color: white;
            margin-top: 20px;
        }
        @media (max-width: 600px) {
            h1 { font-size: 2em; }
        }
    </style>
</head>
<body>
    <div id="hearts"></div>
    <div class="container">
        <h1>Will you be my Valentine? 💕</h1>
        <div class="buttons">
            <button id="noBtn">No 😢</button>
            <button id="yesBtn">Yes! ❤️</button>
        </div>
        <div id="message">I knew you'd say yes! Can't wait to see you. Love you! 🌹</div>
    </div>

    <script>
        // Floating hearts
        function createHeart() {
            const heart = document.createElement('div');
            heart.className = 'heart';
            heart.innerHTML = '💖';
            heart.style.left = Math.random() * 100 + 'vw';
            heart.style.animationDuration = (Math.random() * 3 + 3) + 's';
            document.getElementById('hearts').appendChild(heart);
            setTimeout(() => heart.remove(), 6000);
        }
        setInterval(createHeart, 300);

        // Dodging No button
        const noBtn = document.getElementById('noBtn');
        noBtn.addEventListener('mouseenter', () => {
            const maxX = window.innerWidth - noBtn.offsetWidth;
            const maxY = window.innerHeight - noBtn.offsetHeight;
            noBtn.style.transform = `translate(${Math.random() * maxX}px, ${Math.random() * maxY}px)`;
        });

        // Yes button
        document.getElementById('yesBtn').addEventListener('click', () => {
            document.querySelector('.buttons').style.display = 'none';
            document.getElementById('message').style.display = 'block';
            // More hearts on yes
            for(let i = 0; i < 20; i++) createHeart();
        });
    </script>
</body>
</html>
