date > text.txt
d=$(cat text.txt)
echo "<html><head>
  <meta charset="utf-8">
  <meta http-equiv="refresh" content="30">
  <title>Dashboard</title>
</head><h2>HIDUP PRABOWO</h2><h2>Test</h2><body><h3>$d</h3></body></html>" > index.html
