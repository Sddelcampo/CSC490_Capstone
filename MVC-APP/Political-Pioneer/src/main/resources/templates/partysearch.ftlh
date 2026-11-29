<!-- 
 CSC 490: The Political Pioneer
 partysearch.ftlh 
 Last updated: November 8, 2026

 Description: This is the main file for The Political Pioneer search feature. This will contain the
 main structure including navigation, user information and login on the left side of the page, and 
 the search results of the app on the bottom right quadrant of the page.
-->

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>The Political Pioneer — My Account</title>
<link rel="stylesheet" type="text/css" href="/css/styles.css">
<script src="/js/search.js" defer></script>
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
              <a href="/account">My Account</a>
            </#if>

            <#if !(isAdmin!false)>
              <a href="/search" class="active">Find Parties</a>
            </#if>

            <#if !(isAdmin!false)>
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

        <!-- Provies a way to navigate within the portal -->
        <div class="breadcrumb">Find Parties</div>

        <!-- Ensures that the portal is formatted in a layout where you can read within 3 column blocks -->
        <div class="layout">

          <!-- Left Sidebar -->
          <div class="col-left">
            <div class="module gold">
              <h2>Find Parties Near an Address</h2>
              <div class="module-body">
                <form id="address-search-form" class="address-search-form">
                  <label for="address">Enter an address</label>
                  <input id="address" name="address" type="text" maxlength="300" required
                         placeholder="Street, city, region">
                  <button class="btn primary" type="submit">Find Location</button>
                  <p id="address-status" role="status" aria-live="polite"></p>
                </form>
                <p class="geocoder-attribution">
                  Address lookup by
                  <a href="https://www.openstreetmap.org/copyright" target="_blank" rel="noopener noreferrer">OpenStreetMap contributors</a>.
                  Your address is sent to Nominatim for lookup.
                </p>
              </div>
            </div>
          </div>

          <!-- Center Bar -->
          <div class="col-center">

            <div class="module red">
              <h2>Parties Matching Your Alignment</h2>
              <form id="sort-form" class="party-sort-form" method="get" action="/search">
                <label for="sort">Sort parties by:</label>
                <select id="sort" name="sort">
                  <option value="alignment"<#if sort == "alignment"> selected</#if>>Alignment</option>
                  <option value="location"<#if sort == "location"> selected</#if>>Location</option>
                  <option value="default"<#if sort == "default"> selected</#if>>Default</option>
                </select>
                <div id="radius-field" class="radius-field"<#if sort != "location" && sort != "default"> hidden</#if>>
                  <label for="radiusKm">Search radius:</label>
                  <span class="radius-select-wrap">
                    <select id="radiusKm" name="radiusKm" class="radius-select">
                      <option value="1"<#if radiusKm == 1> selected</#if>>1 Km</option>
                      <option value="10"<#if radiusKm == 10> selected</#if>>10 Km</option>
                      <option value="100"<#if radiusKm == 100> selected</#if>>100 Km</option>
                      <option value="1000"<#if radiusKm == 1000> selected</#if>>1000 Km</option>
                      <option value="10000"<#if radiusKm == 10000> selected</#if>>10000 Km</option>
                    </select>
                  </span>
                </div>
                <input type="hidden" id="lng" name="lng" value="${lng!}">
                <input type="hidden" id="lat" name="lat" value="${lat!}">
                <button class="btn primary" type="submit">Apply</button>
                <span id="location-status" role="status" aria-live="polite"></span>
              </form>
              <div class="module-body" style="padding:0;">

                <#if searchError??>
                  <p style="padding: 12px;">${searchError}</p>
                <#elseif parties?? && parties?has_content>
                  <#list parties as party>
                    <div class="party-row">
                      <div class="party-swatch" style="background:#2E7D32;"></div>
                      <div class="party-info">
                        <a href="/partyDetail/${party.partyId?c}"> <div class="name">${party.partyName!"Unnamed party"}</div></a>
                       
                        <div class="meta">Status: ${party.status!"Unknown"}</div>
                        <div class="tagline">${party.description!""}</div>
                      </div>
                    </div>
                  </#list>
                <#else>
                  <p style="padding: 12px;">No parties were found for this sorting option.</p>
                </#if>

              </div>
            </div>

            <!-- <div style="text-align:center; margin: 10px 0;">
              <a href="#" class="btn primary">+ Start a New Party Page</a>
              <a href="#" class="btn">Browse All 52 Parties &raquo;</a>
            </div> -->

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