
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Spring MVC Execution Flow</title>

<style>
* {
	margin: 0;
	padding: 0;
	box-sizing: border-box;
}

body {
	font-family: 'Segoe UI', Arial, sans-serif;
	background: #f1f5f9;
	color: #1e293b;
	padding: 30px 15px;
}

.container {
	max-width: 1100px;
	margin: auto;
}

.header {
	text-align: center;
	background: linear-gradient(135deg, #123c69, #2563eb);
	color: white;
	padding: 35px 20px;
	border-radius: 16px;
	margin-bottom: 30px;
}

.header h1 {
	font-size: 32px;
	margin-bottom: 12px;
}

.header p {
	font-size: 16px;
	color: #dbeafe;
}

.section {
	background: white;
	padding: 25px;
	border-radius: 14px;
	margin-bottom: 25px;
	box-shadow: 0 4px 15px rgba(0, 0, 0, 0.06);
}

.section h2 {
	color: #1d4ed8;
	margin-bottom: 20px;
	font-size: 23px;
}

.section-intro {
	color: #64748b;
	margin-bottom: 20px;
	line-height: 1.7;
}

/* FLOW DIAGRAM */
.flow {
	display: flex;
	flex-direction: column;
	align-items: center;
	gap: 10px;
}

.flow-box {
	width: 90%;
	max-width: 500px;
	padding: 16px;
	text-align: center;
	border-radius: 10px;
	border: 2px solid #bfdbfe;
	background: #eff6ff;
}

.flow-box h3 {
	font-size: 17px;
	color: #1e40af;
	margin-bottom: 5px;
}

.flow-box p {
	color: #475569;
	font-size: 13px;
}

.arrow {
	color: #2563eb;
	font-size: 25px;
	font-weight: bold;
	line-height: 1;
}

.controller {
	background: #dcfce7;
	border-color: #86efac;
}

.controller h3 {
	color: #166534;
}

.service {
	background: #fef3c7;
	border-color: #fcd34d;
}

.service h3 {
	color: #92400e;
}

.view {
	background: #f3e8ff;
	border-color: #d8b4fe;
}

.view h3 {
	color: #7e22ce;
}

.database {
	background: #fee2e2;
	border-color: #fca5a5;
}

.database h3 {
	color: #991b1b;
}

/* TWO WAY FLOW */
.branch {
	width: 100%;
	display: flex;
	justify-content: center;
	align-items: stretch;
	gap: 15px;
}

.branch .flow-box {
	width: 42%;
	max-width: 230px;
}

.branch-arrow {
	display: flex;
	align-items: center;
	gap: 12px;
	color: #2563eb;
	font-size: 22px;
	font-weight: bold;
}

/* STEP CARDS */
.steps {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 15px;
}

.step-card {
	padding: 18px;
	background: #f8fafc;
	border-left: 4px solid #2563eb;
	border-radius: 9px;
}

.step-card h3 {
	color: #1e40af;
	font-size: 16px;
	margin-bottom: 8px;
}

.step-card p {
	color: #475569;
	font-size: 14px;
	line-height: 1.6;
}

.number {
	display: inline-flex;
	width: 27px;
	height: 27px;
	justify-content: center;
	align-items: center;
	background: #2563eb;
	color: white;
	border-radius: 50%;
	margin-right: 7px;
}

/* CODE */
.code {
	background: #0f172a;
	color: #93c5fd;
	padding: 18px;
	border-radius: 10px;
	overflow-x: auto;
	font-size: 14px;
	line-height: 1.7;
	margin-top: 12px;
}

.highlight {
	color: #86efac;
}

.footer {
	text-align: center;
	padding: 20px;
	color: #64748b;
	font-size: 14px;
}

@media ( max-width : 650px) {
	.header h1 {
		font-size: 24px;
	}
	.steps {
		grid-template-columns: 1fr;
	}
	.section {
		padding: 18px 12px;
	}
	.branch {
		flex-direction: column;
		align-items: center;
	}
	.branch .flow-box {
		width: 90%;
	}
	.flow-box {
		width: 100%;
	}
}
</style>
</head>

<body>

	<div class="container">

		<!-- HEADER -->

		<div class="header">
			<h1>Spring MVC Architecture</h1>
			<p>Understand how a client request is processed in Spring MVC</p>
		</div>

		<!-- INTRODUCTION -->

		<div class="section">
			<h2>What is Spring MVC?</h2>

			<p class="section-intro">Spring MVC is a web framework based on
				the Model-View-Controller design pattern. It handles HTTP requests,
				processes business logic, prepares model data and returns a view to
				the client.</p>
		</div>

		<!-- EXECUTION FLOW DIAGRAM -->

		<div class="section">

			<h2>Spring MVC Execution Flow Diagram</h2>

			<p class="section-intro">Follow the complete request-response
				cycle of Spring MVC.</p>

			<div class="flow">

				<div class="flow-box">
					<h3>1. Client / Browser</h3>
					<p>User sends an HTTP request</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box">
					<h3>2. DispatcherServlet</h3>
					<p>Front Controller - receives all incoming requests</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box">
					<h3>3. HandlerMapping</h3>
					<p>Identifies the appropriate Controller for the request</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box">
					<h3>4. HandlerAdapter</h3>
					<p>Invokes the selected Controller</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box controller">
					<h3>5. Controller</h3>
					<p>Processes the request and calls the Service layer</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box service">
					<h3>6. Service Layer</h3>
					<p>Executes business logic</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box database">
					<h3>7. DAO / Repository</h3>
					<p>Communicates with the Database</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box database">
					<h3>8. Database</h3>
					<p>Stores and retrieves application data</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box service">
					<h3>9. Service → Controller</h3>
					<p>Returns the processed result to the Controller</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box controller">
					<h3>10. Model / ModelAndView</h3>
					<p>Controller prepares model data and returns a logical view
						name</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box">
					<h3>11. ViewResolver</h3>
					<p>Resolves the logical view name to the actual JSP page</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box view">
					<h3>12. View (JSP)</h3>
					<p>Renders the page using the model data</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box">
					<h3>13. DispatcherServlet</h3>
					<p>Returns the rendered HTTP response</p>
				</div>

				<div class="arrow">↓</div>

				<div class="flow-box controller">
					<h3>14. Client / Browser</h3>
					<p>Displays the final response to the user</p>
				</div>

			</div>

		</div>

		<!-- EXPLANATION -->

		<div class="section">

			<h2>Step-by-Step Explanation</h2>

			<div class="steps">

				<div class="step-card">
					<h3>
						<span class="number">1</span>Client Request
					</h3>
					<p>The user enters a URL or clicks a button. The browser sends
						an HTTP request to the server.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">2</span>DispatcherServlet
					</h3>
					<p>It acts as the Front Controller and receives the incoming
						request.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">3</span>HandlerMapping
					</h3>
					<p>It identifies which Controller method should handle the
						incoming request.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">4</span>HandlerAdapter
					</h3>
					<p>It invokes the selected Controller using the appropriate
						execution mechanism.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">5</span>Controller
					</h3>
					<p>The Controller handles the request, calls the Service layer
						and prepares the response.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">6</span>Service Layer
					</h3>
					<p>It contains the business logic and communicates with the
						Repository layer.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">7</span>Repository / DAO
					</h3>
					<p>It performs database operations such as insert, update,
						delete and retrieve.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">8</span>Database
					</h3>
					<p>It stores application data and sends the requested results
						back.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">9</span>Model
					</h3>
					<p>The Controller adds the required data to the Model for
						displaying in the JSP page.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">10</span>ViewResolver
					</h3>
					<p>It resolves the logical view name into the actual JSP file
						location.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">11</span>JSP View
					</h3>
					<p>JSP receives the model data and generates the final HTML
						response.</p>
				</div>

				<div class="step-card">
					<h3>
						<span class="number">12</span>Browser Response
					</h3>
					<p>DispatcherServlet sends the rendered response back to the
						client browser.</p>
				</div>

			</div>
		</div>

		<!-- EXAMPLE -->

		<div class="section">

			<h2>Real-Time Example</h2>

			<p class="section-intro">Suppose a user opens the following URL:
			</p>

			<div class="code">http://localhost:8080/MyApp/home</div>

			<p class="section-intro" style="margin-top: 20px">
				<b>Controller.java</b>
			</p>

			<div class="code">
				@Controller<br> public class HomeController {<br>
				<br> &nbsp;&nbsp;@GetMapping("/home")<br>
				&nbsp;&nbsp;public String home(Model model) {<br>
				<br> &nbsp;&nbsp;&nbsp;&nbsp;model.addAttribute("name",
				"Bhawani");<br> &nbsp;&nbsp;&nbsp;&nbsp;return "info";<br>
				<br> &nbsp;&nbsp;}<br> }
			</div>

			<p class="section-intro" style="margin-top: 20px">
				<b>ViewResolver Configuration</b>
			</p>

			<div class="code">
				prefix = "/WEB-INF/views/"<br> suffix = ".jsp"
			</div>

			<p class="section-intro" style="margin-top: 20px">
				The logical view name <span class="highlight">info</span> is
				resolved to:
			</p>

			<div class="code">/WEB-INF/views/info.jsp</div>

			<p class="section-intro" style="margin-top: 20px">
				<b>info.jsp</b>
			</p>

			<div class="code">&lt;h1&gt;Welcome ${name}&lt;/h1&gt;</div>

			<p class="section-intro" style="margin-top: 20px">
				<b>Final Browser Output:</b>
			</p>

			<div
				style="background: #dcfce7; color: #166534; padding: 20px; border-radius: 10px; text-align: center; font-size: 23px; font-weight: bold;">
				Welcome Bhawani</div>

		</div>

		<!-- FOOTER -->

		<div class="footer">
			<p>Learn Spring MVC | Understand the Flow | Build Applications</p>
			<p>Designed for Java Full Stack Developers</p>
		</div>

	</div>

</body>
</html>
