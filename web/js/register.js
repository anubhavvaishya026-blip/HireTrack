/* 
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/JavaScript.js to edit this template
 */
function toggleForm() {

    var role = document.getElementById("role").value;

    if (role == "student") {

        document.getElementById("studentForm").style.display = "block";
        document.getElementById("companyForm").style.display = "none";

    }

    else if (role == "company") {

        document.getElementById("studentForm").style.display = "none";
        document.getElementById("companyForm").style.display = "block";

    }

    else {

        document.getElementById("studentForm").style.display = "none";
        document.getElementById("companyForm").style.display = "none";

    }

}
function loadDistrict() {

    var state = document.getElementById("state").value;

    var district = document.getElementById("district");

    district.innerHTML = "";

    if (state == "UP") {

        district.innerHTML = `
            <option value="">Select District</option>
            <option>Lucknow</option>
            <option>Kanpur</option>
            <option>Agra</option>
            <option>Prayagraj</option>
            <option>Varanasi</option>
            <option>Gorakhpur</option>
            <option>Ayodhya</option>
            <option>Meerut</option>
        `;

    }

    else if (state == "Delhi") {

        district.innerHTML = `
            <option value="">Select District</option>
            <option>New Delhi</option>
            <option>North Delhi</option>
            <option>South Delhi</option>
            <option>East Delhi</option>
            <option>West Delhi</option>
        `;

    }

    else if (state == "Bihar") {

        district.innerHTML = `
            <option value="">Select District</option>
            <option>Patna</option>
            <option>Gaya</option>
            <option>Muzaffarpur</option>
            <option>Bhagalpur</option>
        `;

    }

    else if (state == "Rajasthan") {

        district.innerHTML = `
            <option value="">Select District</option>
            <option>Jaipur</option>
            <option>Jodhpur</option>
            <option>Kota</option>
            <option>Udaipur</option>
        `;

    }

    else {

        district.innerHTML = `
            <option value="">Select District</option>
        `;

    }

}
function loadCollege() {

    var district = document.getElementById("district").value;

    var college = document.getElementById("college");

    college.innerHTML = "";


    if (district == "Lucknow") {

        college.innerHTML = `
            <option value="">Select College</option>
            <option value="AKTU">AKTU Lucknow</option>
            <option value="BBD">BBD University</option>
            <option value="LPC">Lucknow Polytechnic</option>
        `;

    }

    else if (district == "Kanpur") {

        college.innerHTML = `
            <option value="">Select College</option>
            <option value="HBTU">HBTU Kanpur</option>
            <option value="PSIT">PSIT Kanpur</option>
        `;

    }

    else if (district == "Agra") {

        college.innerHTML = `
            <option value="">Select College</option>
            <option value="DBRAU">DBRAU Agra</option>
            <option value="AGP">Agra Polytechnic</option>
        `;

    }

    else {

        college.innerHTML = `
            <option value="">Select College</option>
        `;

    }

}



function loadBranch() {

    var college = document.getElementById("college").value;

    var branch = document.getElementById("branch");

    branch.innerHTML = "";


    if (college == "AKTU") {

        branch.innerHTML = `
            <option value="">Select Branch</option>
            <option>Computer Science Engineering</option>
            <option>Information Technology</option>
            <option>Artificial Intelligence</option>
            <option>Electronics Engineering</option>
        `;

    }


    else if (college == "BBD") {

        branch.innerHTML = `
            <option value="">Select Branch</option>
            <option>Computer Science</option>
            <option>Mechanical Engineering</option>
            <option>Civil Engineering</option>
        `;

    }


    else if (college == "HBTU") {

        branch.innerHTML = `
            <option value="">Select Branch</option>
            <option>Computer Science</option>
            <option>Electrical Engineering</option>
            <option>Chemical Engineering</option>
        `;

    }


    else if (college == "PSIT") {

        branch.innerHTML = `
            <option value="">Select Branch</option>
            <option>Computer Science</option>
            <option>AI & Machine Learning</option>
            <option>Data Science</option>
        `;

    }


    else {

        branch.innerHTML = `
            <option value="">Select Branch</option>
        `;

    }

}


