<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="t" tagdir="/WEB-INF/tags" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<t:pageTemplate pageTitle="Cars">
    <h1>Cars</h1>

    <!-- Formularul adaugat pentru a trimite actiunea de stergere -->
    <form method="POST" action="${pageContext.request.contextPath}/Cars">
        <div class="mb-3">
            <a href="${pageContext.request.contextPath}/AddCar" class="btn btn-primary">Add Car</a>
            <button class="btn btn-danger" type="submit">Delete Cars</button>
        </div>

        <!-- Lista de mașini -->
        <c:forEach var="car" items="${cars}">
            <div class="row mb-2 d-flex align-items-center">
                <!-- Noul checkbox -->
                <div class="col-md-1 text-center">
                    <input type="checkbox" name="car_ids" value="${car.id}" />
                </div>

                <div class="col-md-3 text-center">
                        ${car.licensePlate}
                </div>
                <div class="col-md-2 text-center">
                        ${car.parkingSpot}
                </div>
                <div class="col-md-3 text-center">
                        ${car.ownerName}
                </div>
                <div class="col-md-3 text-center">
                    <a class="btn btn-secondary" href="${pageContext.request.contextPath}/EditCar?id=${car.id}">Edit Car</a>
                </div>
            </div>
        </c:forEach>
    </form>

    <div class="mt-4">
        Free parking spots: ${numberOfFreeParkingSpots}
    </div>
</t:pageTemplate>