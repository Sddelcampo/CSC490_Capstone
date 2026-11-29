    const sortForm = document.getElementById("sort-form");
    const sortSelect = document.getElementById("sort");
    const radiusField = document.getElementById("radius-field");
    const locationStatus = document.getElementById("location-status");
    const addressSearchForm = document.getElementById("address-search-form");
    const addressInput = document.getElementById("address");
    const addressStatus = document.getElementById("address-status");

    sortSelect.addEventListener("change", () => {
      radiusField.hidden = sortSelect.value !== "location" && sortSelect.value !== "default";
    });

    addressSearchForm.addEventListener("submit", async (event) => {
      event.preventDefault();
      const address = addressInput.value.trim();
      if (!address) {
        addressStatus.textContent = "Enter an address to look it up.";
        return;
      }

      const submitButton = addressSearchForm.querySelector("button[type='submit']");
      submitButton.disabled = true;
      addressStatus.textContent = "Looking up address...";

      try {
        const geocoderUrl = new URL("https://nominatim.openstreetmap.org/search");
        geocoderUrl.searchParams.set("format", "jsonv2");
        geocoderUrl.searchParams.set("limit", "1");
        geocoderUrl.searchParams.set("q", address);

        const response = await fetch(geocoderUrl, {
          headers: { "Accept": "application/json" }
        });
        if (!response.ok) {
          throw new Error("The address lookup service returned an error.");
        }

        const results = await response.json();
        if (!Array.isArray(results) || results.length === 0) {
          addressStatus.textContent = "No matching address was found. Try adding a city or region.";
          return;
        }

        const latitude = Number(results[0].lat);
        const longitude = Number(results[0].lon);
        if (!Number.isFinite(latitude) || !Number.isFinite(longitude)
            || latitude < -90 || latitude > 90 || longitude < -180 || longitude > 180) {
          throw new Error("The address lookup returned invalid coordinates.");
        }

        document.getElementById("lng").value = longitude;
        document.getElementById("lat").value = latitude;
        sortSelect.value = "location";
        sortForm.submit();
      } catch (error) {
        addressStatus.textContent = error.message || "Address lookup failed. Please try again.";
      } finally {
        submitButton.disabled = false;
      }
    });

    sortForm.addEventListener("submit", (event) => {
      if (sortSelect.value === "alignment"
          || (document.getElementById("lng").value && document.getElementById("lat").value)) {
        return;
      }

      event.preventDefault();
      if (!navigator.geolocation) {
        locationStatus.textContent = "This browser does not support location access.";
        return;
      }

      locationStatus.textContent = "Getting your location...";
      navigator.geolocation.getCurrentPosition(
        (position) => {
          document.getElementById("lng").value = position.coords.longitude;
          document.getElementById("lat").value = position.coords.latitude;
          sortForm.submit();
        },
        () => {
          locationStatus.textContent =
            "Location access is required for this sort. Check your browser permission and try again.";
        }
      );
    });