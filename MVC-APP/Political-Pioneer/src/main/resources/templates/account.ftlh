<!-- 
 CSC 490: The Political Pioneer
 account.ftlh 
 Last updated: November 28, 2026

 Description: This is the user account file for The Political Pioneer. This is the user portal: 
 It contains their Political Questionnaire scores on the left, their bio and posts
 in the center, and their site activity on the right.
-->

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>The Political Pioneer — My Account</title>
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
          <a href="/aboutus" class="active">About Us</a>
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
             <a href="/account" class="active">My Account</a>
            </#if>


            <#if isUser!false>
               <a href="/search">Find Parties</a>
            </#if>

            <#if isUser!false || isOwner!false>
               <a href="/forum">Forum</a>
            </#if>

              <a href="/resources">Resources</a>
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
        <div class="breadcrumb">My Account</div>

        <!-- Ensures that the portal is formatted in a layout where you can read within 3 column blocks -->
        <div class="layout">

          <!-- Allows users to modify their account information -->
          <div class="col-center">

            <#if (isUser!false) || (isOwner!false)>
              <div class="module red">
                <h2>Account Details</h2>
                <div class="module-body">
                  <#if profileUpdated!false>
                    <p role="status">Your account details were updated.</p>
                  </#if>
                  <form action="/account/profile" method="post">
                  <div class="form-field">
                    <label for="profile-first-name">First name</label>
                    <input id="profile-first-name" type="text" name="firstName" value="${profileFirstName!}" required>
                  </div>

                  <div class="form-field">
                    <label for="profile-last-name">Last name</label>
                    <input id="profile-last-name" type="text" name="lastName" value="${profileLastName!}" required>
                  </div>
                  
                  <div class="form-field">
                    <label for="profile-username">Username</label>
                    <input id="profile-username" type="text" value="${profileUserName!}" readonly>
                    <small>Your username cannot be changed.</small>
                  </div>
  
                  <div class="form-field">
                    <label for="profile-email">Email</label>
                    <input id="profile-email" type="email" name="email" value="${profileEmail!}">  
                  </div>


                  <div class="form-actions">
                    <button type="submit" class="btn primary">Save Account Details</button>
                  </div>

                  </form>
                </div>
              </div>
            </#if>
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
