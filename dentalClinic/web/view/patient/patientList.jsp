<h2>Patient List</h2>

<a href="patients?action=create">Add Patient</a>

<table border="1">
<tr>
<th>ID</th>
<th>Name</th>
<th>Phone</th>
<th>Action</th>
</tr>

<c:forEach var="p" items="${patients}">
<tr>
<td>${p.id}</td>
<td>${p.fullName}</td>
<td>${p.phone}</td>
<td>
<a href="patients?action=view&id=${p.id}">View</