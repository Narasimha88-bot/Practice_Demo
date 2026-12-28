<%@ page contentType="text/html; charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <meta name="viewport" content="width=device-width, initial-scale=1">
  <title>Demo web app by Narasimha</title>
  <link rel="stylesheet" href="css/style.css">
</head>
<body>
  <main>
    <h1>Build. Ship. Run.</h1>
    <p>A sample application for practising a CI/CD pipeline.</p>
    <ol>
      <li><strong>Build</strong> Maven packages the WAR file.</li>
      <li><strong>Ship</strong> Docker puts it in a Tomcat image.</li>
      <li><strong>Run</strong> Jenkins deploys the container.</li>
    </ol>
    <p><a href="health">Check application health</a></p>
  </main>
  <footer>Designed by Narasimha</footer>
</body>
</html>
