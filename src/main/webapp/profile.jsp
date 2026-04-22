<%@ page import="com.studentmanagement.model.User" %>
<%
    User user = (User) session.getAttribute("user");
    if(user == null){
        response.sendRedirect("login.jsp");
    }
%>

<jsp:include page="WEB-INF/views/header.jsp"/>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <jsp:include page="WEB-INF/views/sidebar.jsp"/>

        <!-- Main Content -->
        <div class="col-md-10 p-4">

            <h3>👤 User Profile</h3>

            <jsp:include page="WEB-INF/views/messages.jsp"/>

            <div class="card shadow mt-3 p-4">
                <h5 class="mb-3">Profile Details</h5>

                <table class="table">
                    <tr>
                        <th>Name:</th>
                        <td><%= user.getName() %></td>
                    </tr>
                    <tr>
                        <th>Email:</th>
                        <td><%= user.getEmail() %></td>
                    </tr>
                    <tr>
                        <th>User ID:</th>
                        <td><%= user.getId() %></td>
                    </tr>
                </table>

                <div class="mt-3">
                    <a href="dashboard.jsp" class="btn btn-primary">Back to Dashboard</a>
                </div>
            </div>

        </div>
    </div>
</div>

<jsp:include page="WEB-INF/views/footer.jsp"/>