<%@ taglib prefix="spring" uri="http://www.springframework.org/tags" %>

<nav class="navbar navbar-expand-lg navbar-light bg-light">
    <div class="container-fluid">
        <a class="navbar-brand" href="/">
            <spring:message code="app.title" text="MBA Plantwala Nursery"/>
        </a>

        <ul class="navbar-nav ms-auto">
            <li class="nav-item">
                <a class="nav-link" href="/dashboard">
                    <spring:message code="menu.dashboard" text="Dashboard"/>
                </a>
            </li>
            <li class="nav-item">
                <a class="nav-link" href="/logout">
                    <spring:message code="nav.logout" text="Logout"/>
                </a>
            </li>
        </ul>

        <!-- 🌐 Language Selector -->
        <form method="get" action="/" class="d-flex ms-3">
            <select name="lang" class="form-select form-select-sm" onchange="this.form.submit()">
                <option value="en" ${pageContext.response.locale.language == 'en' ? 'selected' : ''}>English</option>
                <option value="hi" ${pageContext.response.locale.language == 'hi' ? 'selected' : ''}>हिंदी</option>
                <option value="mr" ${pageContext.response.locale.language == 'mr' ? 'selected' : ''}>मराठी</option>
            </select>
        </form>
    </div>
</nav>
<hr>
