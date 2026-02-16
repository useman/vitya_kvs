<div id="{{$block_uid}}">
	{{assign var="gender_id1" value=$config.gender_id1|default:'all'}}

	{{if $config.gender_id1=='0'}}
		{{assign var="gender_id1" value=0}}
	{{elseif $config.gender_id1=='1'}}
		{{assign var="gender_id1" value=1}}
	{{/if}}
	<div class="headline">
		<h1>
			{{if $list_type=='section'}}
				{{assign var="list_models_title" value=$lang.models.list_title_by_section_sorting[$sort_by]|replace:"%1%":$section}}
			{{else}}
				{{assign var="list_models_title" value=$lang.models.list_title_by_sorting[$sort_by]}}
			{{/if}}
			{{$list_models_title}}{{if $nav.page_now>1}}{{$lang.common_list.paginated_postfix|replace:"%1%":$nav.page_now}}{{/if}}
		</h1>

		<div class="filters js-modal" id="download-button">
            <i class="icon icon-filter"></i>
        </div>

		<div class="filters-container" id="download-modal">
            <div class="filters__wrapper">

                <div class="filters-item filters-item-country">
                    <div class="filters__label">
                        {{$lang.models.info_line1}}
                    </div>
                    <div class="sort sort__full">
                        <strong>
                            {{if $country!=''}}
                                {{$country}}
                            {{else}}
                                {{$lang.models.alphabet_all}}
                            {{/if}}
                        </strong>
                        <ul data-country>
                            <li class="filters-item-country-input-container">
                                <input type="text" class="input live-search js-search-country filters-item-country-input">
                            </li>
                            {{if $country!=''}}
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}{{if $gender_id1=='0' || $gender_id1=='1'}}?gender_id={{$gender_id1}}{{/if}}">{{$lang.models.alphabet_all}}</a>
                                </li>
                            {{/if}}
                            {{foreach item="item" from=$list_countries key="key"}}
                                {{query_kvs select="count" table="`$config.tables_prefix`models" assign="country" where_country_id=$key where_gender_id=$gender_id1}}
                                {{if $country>0}}
                                    <li>
                                        <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?country_id={{$key}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}">
                                            <span class="list-flag"><i class="flag flag-{{$lang.list_countries_code[$key]}}"></i></span>
                                            {{$item}}
                                        </a>
                                    </li>
                                {{/if}}
                            {{/foreach}}
                        </ul>
                    </div>
                </div>

                <div class="filters-item">
                    <div class="filters__label">
                        {{$lang.list_sorting_text_sort}}
                    </div>
                    <div class="sort sort__full">
                        <strong>{{$lang.models.list_sorting[$sort_by]}}</strong>
                        <ul id="_sort_list">
                            {{assign var="array_sortings" value=$lang.urls.models_videos_sort}}
                            {{foreach from=$array_sortings item="item" key="key"}}

                            {{if $sort_by!=$key}}
                            <li>
                                <a href="{{$item}}{{if $country_id!=''}}?country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}{{if $country_id!=''}}&{{else}}?{{/if}}gender_id={{$gender_id1}}{{/if}}">{{$lang.models.list_sorting[$key]}}</a>
                            </li>
                            {{/if}}
                            {{/foreach}}
                        </ul>
                    </div>
                </div>

                <div class="filters-item">
                    <div class="filters__label">
                        Alphabet
                    </div>
                    <div  class="select sort-wrap show sort sort__full">
                        <div  class="select__label sort-btn">
                            <strong>All</strong>
                        </div>
                        <div class="select__list sort-list alphabet-list">
                            <ul class="alphabet">
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=A{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="A">A</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=B{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="B">B</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=C{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="C">C</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=D{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="D">D</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=E{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="E">E</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=F{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="F">F</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=G{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="G">G</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=H{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="H">H</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=I{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="I">I</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=J{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="J">J</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=K{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="K">K</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=L{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="L">L</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=M{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="M">M</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=N{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="N">N</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=O{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="O">O</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=P{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="P">P</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=Q{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="Q">Q</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=R{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="R">R</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=S{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="S">S</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=T{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="T">T</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=U{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="U">U</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=V{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="V">V</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=W{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="W">W</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=X{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="X">X</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=Y{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="Y">Y</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}?section22=Z{{if $country_id!=''}}&country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}&gender_id={{$gender_id1}}{{/if}}"
                                       data-section="Z">Z</a>
                                </li>
                                <li>
                                    <a href="{{$lang.urls.models_videos_sort[$sort_by]}}{{if $country_id!='' || $gender_id1=='0' || $gender_id1=='1'}}?{{/if}}{{if $country_id!=''}}country_id={{$country_id}}{{/if}}{{if $gender_id1=='0' || $gender_id1=='1'}}{{if $country_id!=''}}&{{/if}}gender_id={{$gender_id1}}{{/if}}"
                                       class="all selected"
                                       data-section="">
                                        All
                                    </a>
                                </li>
                                <li class="filters_name">
                                    <button class="js-name btn_name current" data-name="first">First Name</button>
                                    <button class="js-name btn_name" data-name="last">Last Name</button>
                                </li>
                            </ul>
                        </div>
                    </div>
                </div>

                <div class="filters-item">
                    <div class="filters__label">
                        {{$lang.memberzone.search_members_label_gender}}
                    </div>
                    <div class="sort sort__full">
                        <strong>
                            {{if $gender_id1==1}}
                                {{$lang.models.gender_male}}
                            {{elseif $gender_id1==0}}
                                {{$lang.models.gender_female}}
                            {{else}}
                                {{$lang.models.alphabet_all}}
                            {{/if}}
                        </strong>
                        <ul id="_sort_list">
                            <li>
                                <a  href="{{$lang.urls.models_videos_sort[$sort_by]}}?{{if $country_id!=''}}country_id={{$country_id}}&{{/if}}">{{$lang.models.alphabet_all}}</a>
                            </li>
                            <li>
                                <a  href="{{$lang.urls.models_videos_sort[$sort_by]}}?{{if $country_id!=''}}country_id={{$country_id}}&{{/if}}gender_id=0">{{$lang.models.gender_female}}</a>
                            </li>
                            <li>
                                <a {{if $gender_id1==1}}class="filters__gender--current"{{/if}} href="{{$lang.urls.models_videos_sort[$sort_by]}}?{{if $country_id!=''}}country_id={{$country_id}}&{{/if}}gender_id=1">{{$lang.models.gender_male}}</a>
                            </li>
                        </ul>
                    </div>
                </div>
            </div>
		</div>


	</div>
	<div class="box">
		<div class="list-models">
			<div class="list-models-container" id="{{$block_uid}}_items">
				{{if count($data)>0}}
					{{foreach item="item" from=$data}}
						<a class="item" href="{{$lang.urls.videos_by_model|replace:"%DIR%":$item.dir|replace:"%ID%":$item.model_id}}" title="{{$item.title}}">
							<div class="img">
								{{if $item.screenshot1!=''}}
									<img loading="lazy" class="thumb{{if $lang.enable_thumb_lazyload=='true'}} lazy-load{{/if}}" {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="{{$item.base_files_url}}/{{$item.screenshot1}}" alt="{{$item.title}}"/>
								{{else}}
									<span class="no-thumb">{{$lang.models.list_label_no_image}}</span>
								{{/if}}

								{{if $item.country_id!='' && $item.country_id!='0'}}
									<span title="{{$list_countries[$item.country_id]}}" class="country">
										<img loading="lazy" {{if $lang.enable_thumb_lazyload=='true'}}class="lazy-load"{{/if}} {{if $lang.enable_thumb_lazyload=='true'}}src="data:image/gif;base64,R0lGODlhAQABAIAAAAAAAP///yH5BAEAAAAALAAAAAABAAEAAAIBRAA7" data-original{{else}}src{{/if}}="{{$lang.urls.list_countries_code_src}}{{$lang.list_countries_code[$item.country_id]}}.svg">
									</span>
								{{/if}}
							</div>
							{{assign var="shemale" value="false"}}
							{{foreach item=item3 from=$item.tags}}
								{{if $item3.tag_id == $lang.shemale.tag_id}}
									{{assign var="shemale" value="true"}}
								{{/if}}
							{{/foreach}}
							<span class="title">
								{{$item.title}}
								{{if $shemale == 'true'}}
									<svg class="icon icon-shemale"><use xlink:href="#icon-shemale"></use></svg>
								{{/if}}
							</span>
							<div class="model-statistics">
                                <span class="stat-item">
                                    <svg data-v-5bebbf26="" class="svg-icon svg-icon-video" aria-hidden="true"><use data-v-5bebbf26="" xlink:href="#video"></use></svg>
                                    {{$item.total_videos}}
                                  </span>

                                  <span class="stat-item">
                                    <svg data-v-5bebbf26="" class="svg-icon svg-icon-eye" aria-hidden="true"><use data-v-5bebbf26="" xlink:href="#eye"></use></svg>
                                    {{$item.model_viewed}}
                                  </span>
                            </div>
						</a>
					{{/foreach}}
				{{else}}
					<div class="empty-content">{{$lang.common_list.no_data}}</div>
				{{/if}}
			</div>
		</div>
	</div>
	{{assign var="pagination_custom_parameters" value="section:`$section`"}}
	{{include file="include_pagination_block_common.tpl"}}
</div>
