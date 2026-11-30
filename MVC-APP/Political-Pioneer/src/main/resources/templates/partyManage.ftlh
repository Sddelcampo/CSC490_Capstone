<#ftl output_format="HTML" auto_esc=true>
<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Party Control Panel | TP2 Portal</title>
    <link rel="stylesheet" type="text/css" href="/css/stylesll.css">
</head>

<body>
    <div class="page">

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


        <div class="main">

            <header class="navbar">
                <div class="brand">TP2 <span>Portal</span></div>

                <nav class="nav-links">
                     <a href="/home">Home</a>
                      <#if Session.SPRING_SECURITY_CONTEXT??>
             <a href="/account">My Account</a>
            </#if>

            <#if isUser!false>
               <a href="/parties">Find Parties</a>
            </#if>

              <a href="/resources">Resources</a>
                <#if isOwner!false>
                    <a href="/createFP">Create Forum Post</a>
                </#if>
                <#if isOwner!false>
                     <a href="/partyManage" class="active">Manage Party</a>
                </#if>


            <#if canCreateParty!false>
              <a href="/createParty">Create Party</a> 
            </#if>
                  
                   
            <#if isAdmin!false>
              <a href="/admin">Admin Dashboard</a>
              <a href="/createAdmin">Create Admin</a>
            </#if>
               </nav>
                    
                
            </header>

            <div class="breadcrumb">My Account &gt; My Parties &gt; Riverbend Neighbors Party</div>


            <div class="content">

                <main class="center-column">

                    <section class="box">
                        <h1 class="box-header">Party Control Panel</h1>
                        <div class="party-summary">
                            <div class="color-square"></div>
                            <div>
                                <p class="party-title">${partyName!"N/A"}</p>
                                <p class="meta-text">Status: ${status!"N/A"} · Owner: ${lastName!"N/A"}</p>
                                <p class="summary-text">
                                    ${description! "No Description"}
                                </p>
                                <div class="link-row">
                                   
                                </div>
                            </div>
                        </div>
                    </section>


                    <section class="box">
                        <h2 class="box-header">Members</h2>

                        <form class="toolbar" action="#" method="get">
                          
                           
                            <span class="toolbar-count toolbar-count-left">${memberCount} members</span>
                        </form>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Member</th>

                                        <th>Status</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <#list pm as member>
                                        <tr>
                                            <td><a href="#">${member.user.firstName} ${member.user.lastName}</a></td>
                                            <td class="status-red">${member.status}</td>
                                            <td class="no-wrap">
                                                <form action="/partyManage/members/${member.user.userId}/remove"
                                                      method="post" class="inline-form">
                                                    <button type="submit" class="red-button">Remove</button>
                                                </form>
                                            </td>
                                        </tr>
                                    </#list>
                                   
                                    
                                    
                                </tbody>
                            </table>
                        </div>

                       
                    </section>

                    <!-- Forum posts -->
                    <section class="box">
                        <h2 class="box-header">Forum Posts</h2>

                        <div class="toolbar">
                            <a href="/createFP" class="red-button">+ New Forum Post</a>
                            <span class="toolbar-count">${forumPostCount} posts · ${hiddenForumPostCount} hidden</span>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Author</th>
                                        <th>Posted</th>
                                        <th>Visibility</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <#list forumPosts as post>
                                        <tr>
                                            <td>${post.title!"Untitled"}</td>
                                            <td class="no-wrap">${post.author!"Unknown"}</td>
                                            <td class="no-wrap">${post.createdAt!""}</td>
                                            <td<#if post.visible?? && !post.visible> class="status-red"</#if>>${post.visibility!"unknown"}</td>
                                            <td class="no-wrap">
                                                <#if post.canEdit!false>
                                                    <a href="/forum/post/${post.id?c}?edit=true#edit-post">Edit</a> |
                                                </#if>
                                                <form action="/partyManage/forum-posts/${post.id?c}/delete"
                                                      method="post" class="inline-form">
                                                    <button type="submit" class="red-button small-delete-button">Delete</button>
                                                </form>
                                            </td>
                                        </tr>
                                    <#else>
                                        <tr><td colspan="5">No forum posts yet.</td></tr>
                                    </#list>
                                </tbody>
                            </table>
                        </div>

                        <div class="box-footer">
                            <span class="muted">Showing ${forumPostCount} of ${forumPostCount}</span>
                            <a href="/forum">View all forum posts »</a>
                        </div>
                    </section>


                    <section class="box">
                        <h2 class="box-header">Announcements</h2>

                        <div class="toolbar">
                            <a href="/createannouncement" class="red-button">+ Publish Announcement</a>
                            <span class="toolbar-count">${announcementCount} published</span>
                        </div>

                        <div class="table-scroll">
                            <table class="data-table">
                                <thead>
                                    <tr>
                                        <th>Title</th>
                                        <th>Published</th>
                                        <th>Message</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <#list announcements as announcement>
                                        <tr>
                                            <td>${announcement.title!"Untitled"}</td>
                                            <td class="no-wrap">${announcement.createdAt!""}</td>
                                            <td>${announcement.description!""}</td>
                                            <td class="no-wrap">
                                                <a href="/partyManage/announcements/${announcement.id?c}/edit">Edit</a> |
                                                <form action="/partyManage/announcements/${announcement.id?c}/delete"
                                                      method="post" class="inline-form">
                                                    <button type="submit" class="red-button small-delete-button">Delete</button>
                                                </form>
                                            </td>
                                        </tr>
                                    <#else>
                                        <tr><td colspan="4">No announcements yet.</td></tr>
                                    </#list>
                                </tbody>
                            </table>
                        </div>

                        <div class="box-footer">
                            <span class="muted">Showing ${announcementCount} of ${announcementCount}</span>
                            <span class="muted">published announcements</span>
                        </div>
                    </section>
                </main>
            </div>

            <div class="footer">
        The Political Pioneer &mdash; a home for independent political organizing &middot;
        <a href="/aboutus">About Us</a> &middot; <a href="/adminLogin"> Admin Login</a>
      </div>
        </div>
    </div>
</body>

</html>