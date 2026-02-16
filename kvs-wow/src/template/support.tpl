{{assign var="page_title" value=$lang.html.static_html_title.support}}
{{assign var="page_description" value=$lang.html.static_html_description.support}}
{{assign var="page_keywords" value=$lang.html.static_html_keywords.support}}
{{assign var="page_canonical" value=$lang.urls.support}}

{{include file="include_header_general.tpl"}}

    <div class="content custom">
        <div class="main-content">
            <div class="wrapper static-page">
                <section class="static-page-support">
                    <h4 class="static-page__title">Support</h4>
                    <div class="static-page__content">
                        <p>
                            If you have any problems , please contact <span class="mark">{{$lang.mail.support}}</span>
                        </p>
                    </div>
                </section>
            </div>
        </div>
        {{insert name="getGlobal" global_id="search_results_similar_searches"}}
    </div>

{{include file="include_footer_general.tpl"}}