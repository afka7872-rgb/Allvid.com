<!DOCTYPE html><html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Social Video Platform</title>
  <style>
    body {
      margin: 0;
      font-family: Arial, sans-serif;
      background: #0f172a;
      color: #fff;
    }
    header {
      background: #020617;
      padding: 15px 20px;
      display: flex;
      justify-content: space-between;
      align-items: center;
    }
    header h1 {
      margin: 0;
      font-size: 22px;
      color: #38bdf8;
    }
    nav a {
      color: #fff;
      margin-left: 15px;
      text-decoration: none;
      font-size: 14px;
    }
    .container {
      padding: 20px;
    }
    .upload-box {
      background: #020617;
      padding: 20px;
      border-radius: 10px;
      margin-bottom: 25px;
    }
    .upload-box input, .upload-box button {
      width: 100%;
      padding: 10px;
      margin-top: 10px;
      border-radius: 6px;
      border: none;
    }
    .upload-box button {
      background: #38bdf8;
      color: #000;
      font-weight: bold;
      cursor: pointer;
    }
    .video-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
      gap: 20px;
    }
    .video-card {
      background: #020617;
      border-radius: 10px;
      overflow: hidden;
    }
    video {
      width: 100%;
      height: 200px;
      object-fit: cover;
    }
    .video-info {
      padding: 10px;
    }
    .video-info h3 {
      margin: 5px 0;
      font-size: 16px;
    }
    .actions {
      display: flex;
      justify-content: space-between;
      font-size: 14px;
    }
    .actions span {
      cursor: pointer;
      color: #38bdf8;
    }
    footer {
      text-align: center;
      padding: 15px;
      background: #020617;
      margin-top: 30px;
      font-size: 13px;
    }
  </style>
</head>
<body><header>
  <h1>VideoSocial</h1>
  <nav>
    <a href="#">Home</a>
    <a href="#">Trending</a>
    <a href="#">Profile</a>
  </nav>
</header><div class="container">  <div class="upload-box">
    <h2>Upload Video</h2>
    <input type="text" placeholder="Video title" />
    <input type="file" accept="video/*" />
    <button>Upload</button>
  </div>  <div class="video-grid">
    <div class="video-card">
      <video controls>
        <source src="sample1.mp4" type="video/mp4">
      </video>
      <div class="video-info">
        <h3>My First Video</h3>
        <div class="actions">
          <span>👍 Like</span>
