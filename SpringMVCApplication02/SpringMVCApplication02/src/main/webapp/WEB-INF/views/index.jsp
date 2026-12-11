
<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Spring Interview Preparation 2027</title>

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
	line-height: 1.6;
}

.container {
	max-width: 1250px;
	margin: auto;
	padding: 25px 18px;
}

/* HEADER */
.hero {
	background: linear-gradient(135deg, #142b4a, #2563eb);
	padding: 55px 25px;
	border-radius: 18px;
	text-align: center;
	color: white;
	margin-bottom: 25px;
}

.hero h1 {
	font-size: 36px;
	margin-bottom: 12px;
}

.hero p {
	color: #dbeafe;
	font-size: 16px;
}

.hero-tag {
	display: inline-block;
	background: rgba(255, 255, 255, 0.15);
	padding: 7px 18px;
	border-radius: 30px;
	margin-bottom: 18px;
	font-size: 13px;
}

/* INTRO */
.intro {
	background: white;
	padding: 25px;
	border-radius: 14px;
	margin-bottom: 25px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.04);
}

.intro h2 {
	color: #1d4ed8;
	margin-bottom: 10px;
}

/* STATS */
.stats {
	display: grid;
	grid-template-columns: repeat(4, 1fr);
	gap: 15px;
	margin-bottom: 30px;
}

.stat {
	background: white;
	padding: 20px;
	border-radius: 12px;
	text-align: center;
	border-bottom: 4px solid #2563eb;
}

.stat h2 {
	font-size: 28px;
	color: #2563eb;
}

.stat p {
	color: #64748b;
	font-size: 13px;
}

/* SECTION */
.section-title {
	margin: 35px 0 18px;
}

.section-title h2 {
	color: #172554;
	font-size: 25px;
}

.section-title p {
	color: #64748b;
	margin-top: 5px;
}

/* MODULE CARDS */
.modules {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 20px;
}

.module {
	background: white;
	padding: 23px;
	border-radius: 14px;
	box-shadow: 0 3px 12px rgba(0, 0, 0, 0.05);
	transition: 0.3s;
	border: 1px solid #e2e8f0;
}

.module:hover {
	transform: translateY(-4px);
	box-shadow: 0 8px 20px rgba(0, 0, 0, 0.09);
}

.module-header {
	display: flex;
	align-items: center;
	gap: 13px;
	margin-bottom: 14px;
}

.module-icon {
	width: 45px;
	height: 45px;
	border-radius: 11px;
	display: flex;
	align-items: center;
	justify-content: center;
	font-size: 23px;
	background: #dbeafe;
}

.module h3 {
	color: #1e3a8a;
	font-size: 19px;
}

.module small {
	color: #64748b;
	font-size: 12px;
}

.module ul {
	padding-left: 20px;
	margin: 13px 0;
}

.module li {
	color: #475569;
	font-size: 14px;
	margin: 6px 0;
}

.badge {
	display: inline-block;
	padding: 4px 11px;
	border-radius: 20px;
	font-size: 11px;
	font-weight: bold;
}

.high {
	background: #dcfce7;
	color: #166534;
}

.medium {
	background: #fef3c7;
	color: #92400e;
}

.advanced {
	background: #f3e8ff;
	color: #7e22ce;
}

/* ROADMAP */
.roadmap {
	background: white;
	padding: 25px;
	border-radius: 14px;
}

.roadmap-item {
	border-left: 3px solid #2563eb;
	padding: 0 0 25px 22px;
	position: relative;
}

.roadmap-item:last-child {
	padding-bottom: 0;
}

.roadmap-item:before {
	content: "";
	position: absolute;
	width: 13px;
	height: 13px;
	background: #2563eb;
	border-radius: 50%;
	left: -8px;
	top: 5px;
}

.roadmap-item h3 {
	color: #1e40af;
	font-size: 17px;
}

.roadmap-item p {
	color: #64748b;
	font-size: 14px;
}

/* INTERVIEW FORMAT */
.interview {
	background: #0f172a;
	color: white;
	padding: 28px;
	border-radius: 15px;
	margin-top: 25px;
}

.interview h2 {
	margin-bottom: 15px;
	color: #93c5fd;
}

.interview-grid {
	display: grid;
	grid-template-columns: repeat(2, 1fr);
	gap: 15px;
}

.interview-card {
	background: #1e293b;
	padding: 17px;
	border-radius: 10px;
}

.interview-card h3 {
	color: #86efac;
	font-size: 16px;
	margin-bottom: 7px;
}

.interview-card p {
	color: #cbd5e1;
	font-size: 13px;
}

/* TIPS */
.tips {
	background: white;
	border-radius: 14px;
	padding: 25px;
	margin-top: 25px;
}

.tips h2 {
	color: #1d4ed8;
	margin-bottom: 12px;
}

.tips ul {
	padding-left: 22px;
}

.tips li {
	margin: 9px 0;
	color: #475569;
}

/* FOOTER */
footer {
	text-align: center;
	padding: 30px 10px;
	color: #64748b;
	font-size: 13px;
}

/* RESPONSIVE */
@media ( max-width : 750px) {
	.modules {
		grid-template-columns: 1fr;
	}
	.stats {
		grid-template-columns: repeat(2, 1fr);
	}
	.interview-grid {
		grid-template-columns: 1fr;
	}
	.hero h1 {
		font-size: 27px;
	}
}

@media ( max-width : 400px) {
	.stats {
		grid-template-columns: 1fr;
	}
}
</style>
</head>

<body>

	<div class="container">

		<!-- HERO SECTION -->

		<header class="hero">

			<div class="hero-tag">JAVA FULL STACK DEVELOPER | INTERVIEW
				ROADMAP</div>

			<h1>Spring Framework</h1>

			<p>
				Complete Spring Interview Preparation Roadmap <br> Learn
				Concepts | Understand Internals | Crack Interviews
			</p>

		</header>

		<!-- INTRODUCTION -->

		<section class="intro">

			<h2>Welcome to Spring Interview Preparation 2027</h2>

			<p>Spring is one of the most widely used Java frameworks for
				developing enterprise-level applications. This roadmap covers
				important Spring Framework modules, Spring Boot, REST APIs, database
				integration, security, microservices and testing concepts. Prepare
				each module with theoretical concepts, practical implementation and
				interview questions.</p>

		</section>

		<!-- STATISTICS -->

		<div class="stats">

			<div class="stat">
				<h2>14+</h2>
				<p>Spring Technology Areas</p>
			</div>

			<div class="stat">
				<h2>100+</h2>
				<p>Important Concepts</p>
			</div>

			<div class="stat">
				<h2>3</h2>
				<p>Preparation Levels</p>
			</div>

			<div class="stat">
				<h2>2027</h2>
				<p>Interview Roadmap</p>
			</div>

		</div>

		<!-- CORE MODULES -->

		<div class="section-title">
			<h2>01. Core Spring Framework Modules</h2>
			<p>Build a strong foundation in Spring Framework.</p>
		</div>

		<div class="modules">

			<!-- CORE -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">⚙️</div>
					<div>
						<h3>Spring Core</h3>
						<small>IoC Container and Dependency Injection</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is Spring Framework?</li>
					<li>What is IoC and IoC Container?</li>
					<li>Dependency Injection and its types</li>
					<li>Spring Bean and Bean Definition</li>
					<li>Bean Scopes and Bean Lifecycle</li>
					<li>@Component, @Bean and @Configuration</li>
					<li>@Autowired, @Qualifier and @Primary</li>
					<li>Constructor and Setter Injection</li>
					<li>Component Scanning</li>
					<li>BeanFactory vs ApplicationContext</li>
					<li>BeanPostProcessor and Aware Interfaces</li>
					<li>ApplicationContext lifecycle</li>
				</ul>

			</div>

			<!-- AOP -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🔍</div>
					<div>
						<h3>Spring AOP</h3>
						<small>Aspect-Oriented Programming</small>
					</div>
				</div>

				<span class="badge high">IMPORTANT</span>

				<ul>
					<li>What is AOP?</li>
					<li>Cross-cutting Concerns</li>
					<li>Aspect and Advice</li>
					<li>JoinPoint and Pointcut</li>
					<li>Before, After and Around Advice</li>
					<li>@Aspect and @Before</li>
					<li>Weaving and AOP Proxy</li>
					<li>JDK Dynamic Proxy vs CGLIB</li>
					<li>Real-time use cases of AOP</li>
				</ul>

			</div>

			<!-- JDBC -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🗄️</div>
					<div>
						<h3>Spring JDBC</h3>
						<small>Database Connectivity</small>
					</div>
				</div>

				<span class="badge high">IMPORTANT</span>

				<ul>
					<li>What is Spring JDBC?</li>
					<li>JdbcTemplate</li>
					<li>Advantages of JdbcTemplate</li>
					<li>RowMapper and ResultSetExtractor</li>
					<li>PreparedStatement</li>
					<li>NamedParameterJdbcTemplate</li>
					<li>DAO Design Pattern</li>
					<li>Exception Translation</li>
					<li>CRUD Operations</li>
				</ul>

			</div>

			<!-- ORM -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">💾</div>
					<div>
						<h3>Spring ORM</h3>
						<small>Object Relational Mapping</small>
					</div>
				</div>

				<span class="badge medium">IMPORTANT</span>

				<ul>
					<li>What is ORM?</li>
					<li>Spring and Hibernate Integration</li>
					<li>SessionFactory</li>
					<li>HibernateTemplate</li>
					<li>Entity Mapping</li>
					<li>Lazy and Eager Loading</li>
					<li>First-Level and Second-Level Cache</li>
					<li>ORM vs JDBC</li>
				</ul>

			</div>

			<!-- TRANSACTION -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🔄</div>
					<div>
						<h3>Spring Transaction Management</h3>
						<small>Managing Database Transactions</small>
					</div>
				</div>

				<span class="badge high">IMPORTANT</span>

				<ul>
					<li>What is Transaction Management?</li>
					<li>Programmatic vs Declarative Transactions</li>
					<li>@Transactional</li>
					<li>Transaction Propagation</li>
					<li>Transaction Isolation</li>
					<li>Rollback Rules</li>
					<li>PlatformTransactionManager</li>
					<li>ACID Properties</li>
				</ul>

			</div>

			<!-- MVC -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🌐</div>
					<div>
						<h3>Spring MVC</h3>
						<small>Model View Controller Architecture</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is Spring MVC?</li>
					<li>MVC Architecture</li>
					<li>DispatcherServlet</li>
					<li>HandlerMapping and HandlerAdapter</li>
					<li>Controller and Model</li>
					<li>Model, ModelMap and ModelAndView</li>
					<li>ViewResolver</li>
					<li>@Controller and @RequestMapping</li>
					<li>@RequestParam and @PathVariable</li>
					<li>Form Handling and Data Binding</li>
					<li>Exception Handling</li>
					<li>Spring MVC Execution Flow</li>
				</ul>

			</div>

		</div>

		<!-- SPRING BOOT AND DATA -->

		<div class="section-title">
			<h2>02. Spring Boot and Data Technologies</h2>
			<p>Important technologies for modern Java backend development.</p>
		</div>

		<div class="modules">

			<!-- BOOT -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🚀</div>
					<div>
						<h3>Spring Boot</h3>
						<small>Rapid Application Development</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is Spring Boot?</li>
					<li>Spring vs Spring Boot</li>
					<li>Auto Configuration</li>
					<li>@SpringBootApplication</li>
					<li>Starter Dependencies</li>
					<li>Embedded Tomcat Server</li>
					<li>application.properties / YAML</li>
					<li>Spring Boot Profiles</li>
					<li>ConfigurationProperties and @Value</li>
					<li>Spring Boot Actuator</li>
					<li>CommandLineRunner and ApplicationRunner</li>
					<li>Spring Boot DevTools</li>
				</ul>

			</div>

			<!-- DATA JPA -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">📚</div>
					<div>
						<h3>Spring Data JPA</h3>
						<small>Database Persistence</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is JPA and Hibernate?</li>
					<li>JPA vs Hibernate vs JDBC</li>
					<li>@Entity and @Id</li>
					<li>JpaRepository and CrudRepository</li>
					<li>EntityManager</li>
					<li>OneToOne and OneToMany</li>
					<li>ManyToOne and ManyToMany</li>
					<li>JPQL and Native Queries</li>
					<li>Derived Query Methods</li>
					<li>Pagination and Sorting</li>
					<li>N+1 Query Problem</li>
					<li>Entity Lifecycle</li>
				</ul>

			</div>

			<!-- REST -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🔗</div>
					<div>
						<h3>Spring REST API</h3>
						<small>RESTful Web Services</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is REST API?</li>
					<li>REST Principles</li>
					<li>@RestController</li>
					<li>@GetMapping and @PostMapping</li>
					<li>@PutMapping and @DeleteMapping</li>
					<li>@RequestBody and @ResponseBody</li>
					<li>ResponseEntity</li>
					<li>HTTP Methods and Status Codes</li>
					<li>DTO and Entity Difference</li>
					<li>Global Exception Handling</li>
					<li>Validation using @Valid</li>
					<li>API Versioning and Documentation</li>
				</ul>

			</div>

			<!-- SECURITY -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🔐</div>
					<div>
						<h3>Spring Security</h3>
						<small>Application Security</small>
					</div>
				</div>

				<span class="badge high">VERY IMPORTANT</span>

				<ul>
					<li>What is Spring Security?</li>
					<li>Authentication vs Authorization</li>
					<li>Security Filter Chain</li>
					<li>SecurityContext and Authentication</li>
					<li>UserDetails and UserDetailsService</li>
					<li>PasswordEncoder and BCrypt</li>
					<li>Role-Based Access Control</li>
					<li>Form Login</li>
					<li>JWT Authentication</li>
					<li>OAuth 2.0 Basics</li>
					<li>CSRF and CORS</li>
					<li>Method-Level Security</li>
				</ul>

			</div>

		</div>

		<!-- ADVANCED -->

		<div class="section-title">
			<h2>03. Advanced Spring Technologies</h2>
			<p>Useful for advanced backend and enterprise developer
				interviews.</p>
		</div>

		<div class="modules">

			<!-- CLOUD -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">☁️</div>
					<div>
						<h3>Spring Cloud & Microservices</h3>
						<small>Distributed Application Architecture</small>
					</div>
				</div>

				<span class="badge advanced">ADVANCED</span>

				<ul>
					<li>Monolithic vs Microservices</li>
					<li>Service Discovery</li>
					<li>Eureka Server and Client</li>
					<li>API Gateway</li>
					<li>Spring Cloud Config</li>
					<li>OpenFeign Client</li>
					<li>Load Balancing</li>
					<li>Circuit Breaker and Resilience4j</li>
					<li>Distributed Tracing</li>
					<li>Inter-service Communication</li>
				</ul>

			</div>

			<!-- TESTING -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🧪</div>
					<div>
						<h3>Spring Testing</h3>
						<small>Unit and Integration Testing</small>
					</div>
				</div>

				<span class="badge high">IMPORTANT</span>

				<ul>
					<li>Unit Testing vs Integration Testing</li>
					<li>JUnit 5</li>
					<li>Mockito</li>
					<li>@Mock and @InjectMocks</li>
					<li>@SpringBootTest</li>
					<li>@WebMvcTest</li>
					<li>MockMvc</li>
					<li>@DataJpaTest</li>
					<li>Test Assertions</li>
					<li>Mocking Dependencies</li>
				</ul>

			</div>

			<!-- WEBFLUX -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">⚡</div>
					<div>
						<h3>Spring WebFlux</h3>
						<small>Reactive Programming</small>
					</div>
				</div>

				<span class="badge advanced">ADVANCED</span>

				<ul>
					<li>What is Reactive Programming?</li>
					<li>Spring MVC vs WebFlux</li>
					<li>Mono and Flux</li>
					<li>Reactive Streams</li>
					<li>Non-blocking I/O</li>
					<li>WebClient</li>
					<li>Backpressure</li>
				</ul>

			</div>

			<!-- BATCH -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">📦</div>
					<div>
						<h3>Spring Batch</h3>
						<small>Batch Processing</small>
					</div>
				</div>

				<span class="badge advanced">ADVANCED</span>

				<ul>
					<li>What is Batch Processing?</li>
					<li>Job and Step</li>
					<li>JobLauncher</li>
					<li>ItemReader</li>
					<li>ItemProcessor</li>
					<li>ItemWriter</li>
					<li>Chunk Processing</li>
					<li>JobRepository</li>
					<li>Retry and Skip</li>
				</ul>

			</div>

			<!-- INTEGRATION -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🔄</div>
					<div>
						<h3>Spring Integration</h3>
						<small>Enterprise Application Integration</small>
					</div>
				</div>

				<span class="badge advanced">ADVANCED</span>

				<ul>
					<li>Messaging Architecture</li>
					<li>Message Channels</li>
					<li>Message Endpoints</li>
					<li>Message Transformers</li>
					<li>Message Routing</li>
					<li>Enterprise Integration Patterns</li>
				</ul>

			</div>

			<!-- GRAPHQL -->

			<div class="module">

				<div class="module-header">
					<div class="module-icon">🧩</div>
					<div>
						<h3>Spring for GraphQL</h3>
						<small>Flexible API Querying</small>
					</div>
				</div>

				<span class="badge advanced">ADVANCED</span>

				<ul>
					<li>What is GraphQL?</li>
					<li>REST vs GraphQL</li>
					<li>Schema and Types</li>
					<li>Query and Mutation</li>
					<li>Data Fetchers</li>
					<li>GraphQL Controller</li>
				</ul>

			</div>

		</div>

		<!-- INTERVIEW ROADMAP -->

		<div class="section-title">
			<h2>04. Recommended Learning Roadmap</h2>
			<p>Follow this order to build your Spring knowledge step by step.</p>
		</div>

		<div class="roadmap">

			<div class="roadmap-item">
				<h3>Level 1 – Spring Fundamentals</h3>
				<p>Spring Core, IoC, DI, Beans, Autowiring, Bean Lifecycle and
					AOP.</p>
			</div>

			<div class="roadmap-item">
				<h3>Level 2 – Database Integration</h3>
				<p>Spring JDBC, Spring ORM, Hibernate, JPA and Transaction
					Management.</p>
			</div>

			<div class="roadmap-item">
				<h3>Level 3 – Web Development</h3>
				<p>Spring MVC, DispatcherServlet, Controllers, JSP, REST APIs
					and HTTP concepts.</p>
			</div>

			<div class="roadmap-item">
				<h3>Level 4 – Spring Boot Development</h3>
				<p>Auto Configuration, Starters, Profiles, Spring Data JPA and
					Actuator.</p>
			</div>

			<div class="roadmap-item">
				<h3>Level 5 – Application Security</h3>
				<p>Spring Security, Authentication, Authorization, JWT and OAuth
					2.0.</p>
			</div>

			<div class="roadmap-item">
				<h3>Level 6 – Advanced Development</h3>
				<p>Microservices, Spring Cloud, Testing, WebFlux and system
					design.</p>
			</div>

		</div>

		<!-- INTERVIEW FORMAT -->

		<section class="interview">

			<h2>05. Java Developer Interview Preparation Format – 2027</h2>

			<p style="color: #cbd5e1; margin-bottom: 20px;">Prepare for the
				different assessment and interview stages commonly used in Java
				backend and full-stack hiring. Actual rounds vary by company.</p>

			<div class="interview-grid">

				<div class="interview-card">
					<h3>01. Technical Fundamentals</h3>
					<p>Core Java, OOPs, Collections, Exception Handling, Java 8,
						Multithreading and SQL.</p>
				</div>

				<div class="interview-card">
					<h3>02. Spring Technical Round</h3>
					<p>IoC, DI, Bean Lifecycle, Spring Boot, MVC, REST API, JPA and
						Security.</p>
				</div>

				<div class="interview-card">
					<h3>03. Coding Round</h3>
					<p>String problems, Arrays, Collections, Java Streams, SQL
						queries and problem solving.</p>
				</div>

				<div class="interview-card">
					<h3>04. Project Discussion</h3>
					<p>Project architecture, database design, API implementation,
						debugging and real-time scenarios.</p>
				</div>

				<div class="interview-card">
					<h3>05. Practical / Machine Test</h3>
					<p>Build REST APIs, CRUD operations, database connectivity,
						validation and debugging.</p>
				</div>

				<div class="interview-card">
					<h3>06. HR Round</h3>
					<p>Self-introduction, strengths, weaknesses, career goals,
						communication and teamwork.</p>
				</div>

			</div>

		</section>

		<!-- PREPARATION TIPS -->

		<section class="tips">

			<h2>06. Important Preparation Tips</h2>

			<ul>
				<li>Understand the concept before memorizing the definition.</li>
				<li>Practice writing Spring code without copying examples.</li>
				<li>Understand the internal working of Spring annotations.</li>
				<li>Prepare real-time scenarios for every major concept.</li>
				<li>Build at least one complete Spring Boot REST API project.</li>
				<li>Practice SQL, Java Streams and coding problems regularly.</li>
				<li>Be ready to explain your project architecture confidently.</li>
				<li>Practice technical questions in your own words.</li>
			</ul>

		</section>

		<!-- FOOTER -->

		<footer>
			<h3>Spring Framework Interview Preparation 2027</h3>
			<p>Learn • Practice • Build • Revise • Crack Interviews</p>
			<p style="margin-top: 8px;">Designed for Java Full Stack
				Developer Aspirants</p>
		</footer>

	</div>

</body>
</html>
