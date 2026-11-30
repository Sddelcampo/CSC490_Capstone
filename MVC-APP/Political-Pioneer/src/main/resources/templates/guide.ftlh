<!-- 
 CSC 490: The Political Pioneer
 guide.ftlh 
 Last updated: November 28, 2026

 Description: Informational page explaining how to navigate the site.
-->

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>The Political Pioneer — Guide</title>
<link rel="stylesheet" type="text/css" href="/css/styles.css">
</head>

<body class="page-dashboard page-portal">

  <div class="grid">

    <!-- Top Left Quadrant: Logo -->
    <div class="quadrant q-logo">
      <a href="/">
        <img src="images/deSebastian_TPP_Logo.png" alt="The Political Pioneer Logo">
      </a>
    </div>

    <!-- Bottom Left Quadrant: Account, general info, & site navigation -->
    <div class="quadrant q-side">
      <h2>Account &amp; Site Info</h2>
      <div class="body">
        <div class="account-block">
          <div>
            <#if Session.SPRING_SECURITY_CONTEXT??>
              <p class="welcome-text">Welcome, ${name !"Guest!"}</p>
            <#else>
              <p class="welcome-text">Welcome, Guest!</p>
            </#if>
            <div class="account-links">
              <#if Session.SPRING_SECURITY_CONTEXT??>
              <a href="/logout">Log Out</a>
              <a href="/account">My Account</a>
              <#else>
              <a href="/acctlogin">Log In</a>
                <a href="/signup">Sign Up</a>
              </#if>
            </div>
          </div>
        </div>
        <nav>
          <a href="/home">Home</a>
          <a href="/aboutus">About Us</a>
          <a href="/guide" class="active">Guide</a>
        </nav>
        <div class="info-text">
          <p style="margin-top:0;">The Political Pioneer is an independent, nonpartisan platform for
            third-party organizing and voter engagement.</p>
        </div>
      </div>
    </div>

    <!-- Right Quadrant: main portal content -->
    <div class="quadrant q-portal">
      <div class="body">

        <div class="mastbar">
          <div class="logo">TP2 <span>Portal</span></div>
          <nav class="tabs">
            <a href="/home">Home</a>
            <#if Session.SPRING_SECURITY_CONTEXT??>
              <a href="/account">My Account</a>
            </#if>

            <#if !isUser!false>
              <a href="/search">Find Parties</a>
            </#if>

            <#if !(isAdmin!false) && !isUser!false>
                <a href="/forum">Forum</a>
            </#if>

            <a href="/resources">Resources</a>

            <#if isOwner!false>
              <a href="/createFP">Create Forum Post</a>
            </#if>
            
            <#if isOwner!false>
              <a href="/partyManage">Manage Party</a>
            </#if>
            
            <#if isAdmin!false>
              <a href="/admin">Admin Dashboard</a>
              <a href="/createAdmin">Create Admin</a>
            </#if>
            
            <#if isOwner!false>
              <a href="/createParty">Create Party</a>
            </#if>
          </nav>
        </div>

        <div class="breadcrumb">Home > Guide</div>

        <div class="content-area">
          <div class="module">
            <h2>Site Guide</h2>
            <div class="module-body">
              <p style="margin-top:0;">Here's how to get around The Political Pioneer:</p>
              <ul>
                <li><b>Home</b> — Here you are able to find information on the platform and its features.</li>
                <li><b>My Account</b> — Adjust your profile settings and manage your account information.</li>
                <li><b>Find Parties</b> — Search for parties by name or location.</li>
                <li><b>Forum</b> — Once you find a party, you can participate in discussions and share your thoughts.</li>
                <li><b>Resources</b> — voter tools, organizing tools, and guides, including the Political Questionnaire.</li>
                <li><b>Events</b> — upcoming town halls, voter drives, and workshops posted by parties.</li>
              </ul>
            </div>
          </div>

          <div class="module gold">
            <h2>Account &amp; Site Info Panel</h2>
            <div class="module-body">
              <p style="margin-top:0; margin-bottom: 0;">The panel in the bottom-left corner of every page gives you
                quick access to your account, the site nav (Home, About Us, Guide, Settings, Report a
                Concern), and links to report a bug or contact the dev team.</p>
            </div>
          </div>

        </div>
      </div>

      <div class="footer">
        The Political Pioneer &mdash; a home for independent political organizing &middot;
        <a href="/aboutus">About Us</a> &middot; <a href="/adminLogin"> Admin Login</a>
      </div>
    </div>
  </div>
</body>
</html>
