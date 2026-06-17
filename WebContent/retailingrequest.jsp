<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
    pageEncoding="ISO-8859-1"%>
<%@ page import="DBcon.dbconn" %>
<%@ page import="java.sql.ResultSet" %>
<%@ page import="java.sql.PreparedStatement" %>
<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<html lang="en">

<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>Cards Design</title>
  <style type="text/css">
  
  
  * {
  margin: 0;
  padding: 0;
}

body {
  display: flex;
  justify-content: center;
  align-items: center;
}

.main-bx {
  border-radius: 10px;
  padding: 4px;
  max-width: 318px;
  margin: 15px auto;
  box-sizing: border-box;
  box-shadow: rgba(0, 0, 0, 0.4) 0px 21px 40px,
    rgba(0, 0, 0, 0.24) 0px 18px 14px;
}

.secn-bx {
  background-color: white;
  border: 2px solid rgb(173, 215, 200);
  padding: 7px;
  border-radius: 14px;
}
#img-bx {
  margin: 3px auto;
  margin-bottom: 15px;
  border-radius: 12px;
  width: 100%;
  height: 222px;
  object-fit: cover;
  cursor: pointer;
}

.tag1 {
  margin-right: 5px;
  padding: 9px 14px;
  border: 1px solid #e5eaed;
  border-radius: 50px;
  font-size: 14px;
  font-weight: 600;
  color: #5f6874;
  text-align: center;
  overflow: hidden;
  transition: background-color 0.6s ease;
  cursor: pointer;
}

.tag1:hover {
  background-color: #6dd1cf;
}

.headr-name {
  margin-left: 4px;
  font-size: 25px;
  font-weight: 695;
  margin-top: 25px;
}

.hdr-pr {
  margin-bottom: 18px;
  margin-top: 8px;
  margin-left: 16px;
  font-size: 16px;
  color: #7f8c9b;
  line-height: 1.5;
}

.btncn {
  margin: 0 auto;
}

.read-mr {
  border: none;
  padding: 17px 28px;
  border-radius: 50px;
  font-weight: 600;
  color: #0077ff;
  background-color: #c7daee;
  margin: 0 auto;
  display: block;
  cursor: pointer;
  transition: background-color 0.8s ease;
}

.read-mr:hover {
  background-color: #6dd1cf;
}

.tooltip-container {
  position: relative;
}

.tooltip-container:hover {
  animation: shake 680ms ease-in-out forwards;
}


.tooltip-text {
  visibility: hidden;
  width: 247px;
  height: auto;
  background: rgba(184, 160, 199, 0.4);
  border-radius: 16px;
  box-shadow: 0 4px 30px rgba(0, 0, 0, 0.1);
  backdrop-filter: blur(4.8px);
  -webkit-backdrop-filter: blur(4.8px);
  border: 1px solid rgba(199, 160, 182, 0.3);
  color: rgb(31, 32, 28);
  text-align: center;
  border-radius: 7px;
  padding: 7px;
  position: absolute;
  z-index: 1;
  top: -305%;
  left: 50%;
  transform: translateX(-50%);
  opacity: 2;
  box-shadow: 0px 9px 15px rgba(0, 0, 0, 0.2);
  font-size: 16.8px;
}

.name-text {
  cursor: pointer;
  display: flex;
  justify-content: center;
  margin: 10px auto;
  font-size: 25px;
  text-align: center;
}

.tooltip-text::after {
  content: "";
  position: absolute;
  top: 100%;
  left: 50%;
  margin-left: -5px;
  border-width: 14px;
  border-style: solid;
  border-color: rgba(184, 160, 199, 0.55) transparent transparent transparent;
}

@keyframes shake {
  0% {
    transform: rotate(7deg);
  }
  50% {
    transform: rotate(-7deg);
  }
  70% {
    transform: rotate(7deg);
  }
  75% {
    transform: rotate(-5deg);
  }
  80% {
    transform: rotate(-4deg);
  }
  85% {
    transform: rotate(-2deg);
  }
  90% {
    transform: rotate(1deg);
  }
  100% {
    transform: rotate(0deg);
  }
}
  
  
  
  
  </style>
</head>

<body>

  <%
    Connection con = null;
    PreparedStatement ps = null;
    ResultSet rs = null;
    PreparedStatement ps1 = null;
    ResultSet rs1 = null;

    try {
        HttpSession s = request.getSession();
        String name = (String) s.getAttribute("name");
        
        con = dbconn.create();
        
        
        ps = con.prepareStatement("SELECT * FROM `farmerqr`.`products` WHERE retailer_name=? and retailer_status='Forwarded' ");
        ps.setString(1, name);
        rs = ps.executeQuery();
        
        while (rs.next()) {
            String productId = rs.getString(36); 

           
            ps1 = con.prepareStatement("SELECT * FROM `farmerqr`.`qr` WHERE puid=?");
            ps1.setString(1, productId);
            rs1 = ps1.executeQuery();

            if (rs1.next()) {
                String qr = rs1.getString(3); 
                String uid = rs1.getString(4);
                System.out.println(qr);
                String image = rs1.getString(5); 
                System.out.println(image);
                
                
                 
    %>
  <div class="main-bx" id="mnbxe">
    <div class="secn-bx">
      <div>
       <embed src="QRCode/<%= rs1.getString(5) %>" class="w-full h-[200px] object-cover rounded-md"/>
      </div>

      
      <div class="headr-name"><%= rs.getString(2) %></div>

      <p class="hdr-pr">
       <%= rs.getString(5) %>
      </p>

      <div class="btncn" id="anim">
        <div class="tooltip-container" onmouseenter="showTooltip()" onmouseleave="hideTooltip()">
          <button class="read-mr name-text" id="tooltp-shw" onmouseenter="showTooltip()" onmouseleave="hideTooltip()">
            <%= rs.getString(3) %>
          </button>
         <button 
    class="read-mr name-text" 
    onclick="window.location.href='retailingdetails.jsp?data=<%= uid %>'">
     Process
    </button>


          
        </div>
      </div>
    </div>
  </div>
<%
            }
            rs1.close();
            ps1.close();
        }
        rs.close();
        ps.close();
        con.close();
    } catch (SQLException e) {
        e.printStackTrace();
    } finally {
        
        if (rs1 != null) rs1.close();
        if (ps1 != null) ps1.close();
        if (rs != null) rs.close();
        if (ps != null) ps.close();
        if (con != null) con.close();
    }
    %>	
</body>
<script type="text/javascript">


function showTooltip() {
	  let tooltip = document.getElementById("tooltipe");
	 
	  tooltip.style.visibility = "visible";
	  tooltip.style.opacity = 2;
	  tooltip.style.transform = "translateX(-50%) translateY(-10px)";
	}

	function hideTooltip() {
	  var tooltip = document.getElementById("tooltipe");
	  tooltip.style.opacity = 0;
	  tooltip.style.visibility = "hidden";
	  tooltip.style.transform = "translateX(-50%) translateY(0)";
	}

	var imgBx = document.getElementById("img-bx");
	var mainBx = document.getElementById("mnbxe");

	
	imgBx.addEventListener("mouseover", function () {
	 
	  imgBx.style.animation = "shake 697ms ease-in-out forwards";
	  mainBx.style.animation = "shake 697ms ease-in-out forwards";
	});

	
	imgBx.addEventListener("mouseout", function () {
	  
	  imgBx.style.animation = "";
	  mainBx.style.animation = "";
	});


</script>
</html>