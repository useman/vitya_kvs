{{assign var="page_title" value=$lang.html.static_html_title.dmca}}
{{assign var="page_description" value=$lang.html.static_html_description.dmca}}
{{assign var="page_keywords" value=$lang.html.static_html_keywords.dmca}}
{{assign var="page_canonical" value=$lang.urls.dmca}}

{{include file="include_header_general.tpl"}}

<div class="content custom">
	<div class="main-content">
		<div class="wrapper static-page">
			<section>
				<h4 class="static-page__title">DMCA</h4>
				<div class="static-page__content">
					<p>Pursuant to Title 17, Section 512(c)(2) of the United States Code, if you believe that
						any of your
						copyrighted material is being infringed on the Website, we have designated an agent to
						receive
						notifications of claimed copyright infringement.
					</p>
					<p>Notifications should be e-mailed to
						<span class="mark">{{$lang.mail.support}}</span>
						with Subject ‘DMCA’ or use
						<a href="{{$lang.urls.support}}"> Contact Form </a>
						to notifications.
					</p>
					<p>All notifications not relevant to us or ineffective under the law will receive no
						response or action
						thereupon. Pursuant to Title 17, Section 512(c)(3) of the United States Code, an
						effective
						notification
						of claimed infringement must be a written communication to our agent that includes
						substantially the
						following:</p>
					<ul>
						<li>Identification of the copyrighted work that is believed to be infringed. Please
							describe the work
							and, where possible, include a copy or the location (e.g., a URL) of an authorized
							version of the
							work</li>
						<li>Identification of the material that is believed to be infringing and its location.
							Please describe
							the material and provide a URL or any other pertinent information that will allow us
							to locate the
							material on the Website</li>
						<li>Information that will allow us to contact you, including your address, telephone
							number and, if
							available, your e-mail address</li>
						<li>A statement that you have a good faith belief that the use of the material
							complained of is not
							authorized by you, your agent or the law</li>
						<li>A statement that the information in the notification is accurate and that under
							penalty of perjury
							that you are the owner or are authorized to act on behalf of the owner of the work
							that is allegedly
							infringed</li>
						<li>A physical or electronic signature from the copyright holder or an authorized
							representative</li>
					</ul>
				</div>
			</section>
		</div>
	</div>
	{{insert name="getGlobal" global_id="search_results_similar_searches"}}
</div>

{{include file="include_footer_general.tpl"}}