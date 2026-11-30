<!DOCTYPE html>
<html lang="en">
  <head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>New Forum Post | TP2 Portal</title>
    <link rel="stylesheet" type="text/css" href="/css/stylesll.css">
  </head>
  <body>
    <div class="page">
      <!-- ========== LEFT SIDEBAR (same on every page) ========== -->
      <aside class="sidebar">
        <div class="logo-box">
          <img src="/images/deSebastian_TPP_Logo.png" alt="The Political Pioneer" />
        </div>

        <div class="account-box">
          <h2 class="box-header">Account &amp; Site Info</h2>

          <div class="user-row">
            <div>
              <#if Session.SPRING_SECURITY_CONTEXT??>
                <p class="welcome-text">Welcome, ${name !"Guest!"}</p>
              <#else>
                <p class="welcome-text">Welcome, Guest!</p>
              </#if>
              <div class="user-links">
                <a href="/logout">Log Out</a>
                <a href="/account">My Account</a>
              </div>
            </div>
          </div>

          <nav class="side-nav">
            <a href="/">Home</a>
            <a href="/about">About Us</a>
            <a href="/guide">Guide</a>
          </nav>

          <div class="side-about">
            <p>
              The Political Pioneer is an independent, nonpartisan platform for
              third-party organizing and voter engagement.
            </p>
          </div>
        </div>
      </aside>

      <!-- ========== MAIN AREA ========== -->
      <div class="main">
        <!-- Navbar (same on every page) -->
        <header class="navbar">
          <div class="brand">TP2 <span>Portal</span></div>

          <nav class="nav-links">
            <a href="/">Home</a>
            <a href="/account" >My Account</a>
            <a href="/resources">Resources</a>
            <#if isOwner!false><a href="/createFP" class="active">Create Forum Post</a></#if>
            <a href="/partyManage">Manage Party</a>
          </nav>

          
        </header>

        <div class="breadcrumb">
          My Account &gt; My Parties &gt; Riverbend Neighbors Party &gt; New Forum Post
        </div>

        <div class="content">
          <main class="center-column">
            <section class="box">
              <h1 class="box-header">New Forum Post</h1>

              <form id="create-forum-post-form" action="/forum/post" method="post">
                <p class="form-intro">
                  Start a discussion in your party's forum. Fields marked
                  <span class="required">*</span> are required.
                </p>

                <!-- Which party this post belongs to (party column) -->
                <!-- Posting in (not an input: the server uses the party and the logged-in user) -->
                <div class="form-row">
                  <p class="row-label">Posting in</p>
                  <div class="form-field">
                    <p>${partyName} forum, as <strong>${authorName}</strong></p>
                  </div>
                </div>

                <!-- Title -->
                <div class="form-row">
                  <label for="post-title">
                    Title <span class="required">*</span>
                  </label>
                  <div class="form-field">
                    <input type="text" id="post-title" name="title" maxlength="255" required />
                    <p class="hint">Up to 255 characters.</p>
                  </div>
                </div>

                <!-- Content -->
                <div class="form-row">
                  <label for="post-content">
                    Content <span class="required">*</span>
                  </label>
                  <div class="form-field">
                    <textarea id="post-content" name="content" maxlength="255" required></textarea>
                    <p class="hint">
                      What would you like to tell or ask your members? Up to 255
                      characters.
                    </p>
                  </div>
                </div>

                <div class="form-row">
                  <p class="row-label">Visibility</p>
                  <div class="form-field">
                    <p>Active — this post will be visible to everyone viewing the forum.</p>
                  </div>
                </div>

                <div class="form-buttons">
                  <button type="submit" class="red-button">Post to Forum</button>
                  <a href="/partyManage" class="gray-button">Cancel</a>
                </div>
              </form>
            </section>

          </main>
        </div>

        <footer class="footer">
          The Political Pioneer — a home for independent political organizing ·
          <a href="/about">About Us</a> · <a href="/terms">Terms</a> ·
          <a href="/contact">Contact</a>
        </footer>
      </div>
    </div>
  </body>
</html>