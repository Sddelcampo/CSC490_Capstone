<!-- 
 CSC 490: The Political Pioneer
 home.ftlh 
 Last updated: October 5, 2026

 Description: This is the main file for The Political Pioneer Web App, this will contain the
 main structure including navigation, user information and login on the left side of the page, and 
 the dashboard and main content of the app on the bottom right quadrant of the page.
-->

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>The Political Pioneer — Resources</title>
<link rel="stylesheet" type="text/css" href="/css/styles.css">
</head>
<body class="page-dashboard page-portal">

  <div class="grid">

    <!-- Top Left Quadrant: Logo -->
    <div class="quadrant q-logo">
      <a href="/">
        <img src="/images/deSebastian_TPP_Logo.png" alt="The Political Pioneer Logo">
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
          <a href="/guide">Guide</a>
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


            <#if isUser!false>
               <a href="/search">Find Parties</a>
            </#if>

            <#if isUser!false || isOwner!false>
               <a href="/forum">Forum</a>
            </#if>

              <a href="/resources" class="active">Resources</a>
                <#if !(canCreateParty!false) && isOwner!false>
                    <a href="/createFP">Create Forum Post</a>
                </#if>
                <#if !(canCreateParty!false) && isOwner!false>
                     <a href="/partyManage">Manage Party</a>
                </#if>


            <#if canCreateParty!false && isOwner!false>
              <a href="/createParty">Create Party</a> 
            </#if>
                  
                   
            <#if isAdmin!false>
              <a href="/admin">Admin Dashboard</a>
              <a href="/createAdmin">Create Admin</a>
            </#if>
          </nav>
        </div>

        <!-- Provies a way to navigate within the portal -->
        <div class="breadcrumb">Resources</div>
          <div class="col-center">

            <div class="module red voter-tools-module">
              <h2>Voter Tools</h2>
              <div class="module-body">
                <p class="voter-tools-intro">Choose a voter service to get started:</p>
                <div class="voter-tools-grid">
                  <a class="voter-tool-card" href="/resources/voter-lookup" aria-label="Voter lookup API link">
                    <span class="voter-tool-icon" aria-hidden="true">&#128269;</span>
                    <span class="voter-tool-title">Look Up Voter Information</span>
                    <span class="voter-tool-description">Check voter registration or related voter information.</span>
                    <span class="voter-tool-action">Go to voter lookup &raquo;</span>
                  </a>
                  <a class="voter-tool-card" href="/resources/voter-registration" aria-label="Voter registration API link">
                    <span class="voter-tool-icon" aria-hidden="true">&#9998;</span>
                    <span class="voter-tool-title">Register to Vote</span>
                    <span class="voter-tool-description">Open the voter registration service.</span>
                    <span class="voter-tool-action">Go to registration &raquo;</span>
                  </a>
                  <a class="voter-tool-card" href="/resources/polling-places" aria-label="Polling place lookup API link">
                    <span class="voter-tool-icon" aria-hidden="true">&#9873;</span>
                    <span class="voter-tool-title">Find a Polling Place</span>
                    <span class="voter-tool-description">Find where to vote using your location or address.</span>
                    <span class="voter-tool-action">Go to polling place lookup &raquo;</span>
                  </a>
                  <a class="voter-tool-card" href="/questionnaire">
                    <span class="voter-tool-icon" aria-hidden="true">&#x1f4dd;</span>
                    <span class="voter-tool-title">Take The Political Questionnaire</span>
                    <span class="voter-tool-description">Want to know what you what you belive? Take our original questionnaire!</span>
                    <span class="voter-tool-action">Go to Questionnaire &raquo;</span>
                  </a>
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

  </div>

</body>

</html>