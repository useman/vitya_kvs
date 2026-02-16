{{if $async_submit_successful=='true'}}
	<form>
		<div class="success hidden" data-fancybox="message" data-fancybox-redirect-to="/">
			{{if $smarty.post.action=='change_complete'}}
				{{$lang.edit_video.success_message_edit}}
			{{else}}
				{{$lang.edit_video.success_message_upload}}
			{{/if}}
		</div>
	</form>  
{{else}}
	{{assign var="is_locked" value="false"}}
	{{assign var="is_screenshots_locked" value="false"}}
	{{if $smarty.post.video_id>0}}
		{{if $change_forbidden==1}}
			{{assign var="is_locked" value="true"}}
		{{/if}}
		{{if $change_screenshots_forbidden==1}}
			{{assign var="is_screenshots_locked" value="true"}}
		{{/if}}
	{{/if}}
	{{if $smarty.post.is_locked==1}}
		{{assign var="is_locked" value="true"}}
	{{/if}}
	{{if $is_locked=='true'}}
		{{assign var="is_screenshots_locked" value="true"}}
	{{/if}}

	<div class="content page-upload custom">
		<div class="headline"></div>
		<div class="form-upload-holder">
			<form class="form-upload form-upload1" method="post" enctype="multipart/form-data" data-form="ajax-upload" data-continue-form="video_info_form">
				<div class="row">
					<div class="file-control">
						<input type="file" id="file-upload" required name="content" data-label="Upload file from your local disk" class="input-file icon icon-upload file" accept="video/mp4,video/x-m4v,video/*">
						<div id="upPrBar" class="upload-bar"></div>
					</div>
				</div>
			</form>
			<form id="video_info_form" class="form-upload {{if $smarty.post.video_id==0}}hidden1{{/if}}" data-form="ajax" method="post">
				
				<div class="form__wrapper">
					<div class="success hidden" data-fancybox="message" data-fancybox-redirect-to="/">
						{{if $smarty.post.action=='change_complete'}}
							{{$lang.edit_video.success_message_edit}}
						{{else}}
							{{$lang.edit_video.success_message_upload}}
						{{/if}}
					</div>
					<div class="row">
						<label for="edit_video_title" class="field-label required label">{{$lang.edit_video.field_title}}</label>
						<input type="text" name="title" id="edit_video_title" class="input input-upload" value="{{$smarty.post.title}}" placeholder="{{$lang.edit_video.field_title_hint}}" {{if $lang.videos.truncate_title_to>0}}maxlength="{{$lang.videos.truncate_title_to}}"{{/if}} {{if $is_locked=='true'}}readonly{{/if}}/>
						<div class="field-error down hidden">{{$lang.validation.common.required}}</div>
					</div>
					{{if count($list_categories)>0}}
						<div class="row">
							{{assign var="category_ids" value=""}}
							{{assign var="category_text" value=""}}
							{{foreach item="category_id" from=$smarty.post.category_ids}}
								{{foreach item="item" from=$list_categories}}
									{{if $category_id==$item.category_id}}
										{{if $category_ids!=''}}
											{{assign var="category_ids" value="`$category_ids`, "}}
											{{assign var="category_text" value="`$category_text`, "}}
										{{/if}}
										{{assign var="category_ids" value="`$category_ids``$item.category_id`"}}
										{{assign var="category_text" value="`$category_text``$item.title`"}}
									{{/if}}
								{{/foreach}}
							{{/foreach}}
							<div class="label"> {{$lang.edit_video.field_category}} </div>
							<input type="hidden" id="edit_video_categories" class="textfield" value="{{$category_text}}" placeholder="{{$lang.edit_video.field_categories_hint|replace:"%1%":$max_categories}}" readonly/>
							<div class="field-error down hidden">{{$lang.edit_video.field_categories}}</div>
							<div class="categories upload_categories">
								{{foreach item="item" from=$list_categories key="key"}}
									{{if $key<30 && $item.title!=''}}
										<div class="categories__item">
											<label class="checkbox-wrapper" for="c_{{$item.category_id}}">
												<input type="checkbox" id="c_{{$item.category_id}}" name="category_ids[]" value="{{$item.category_id}}">
												<span class="checkmark"></span>
											</label>
											{{$item.title}}
										</div>
									{{/if}}
								{{/foreach}}
							</div>
						</div>
					{{/if}}

					{{if count($list_content_sources)>0}}
						<div class="row">
							<div class="label"> {{$lang.edit_video.field_sponsor}} </div>
							<div class="field-error down"></div>
							<div class="categories custom">
								{{foreach item=item from=$list_content_sources key="key"}}
									{{if $key<30}}
										<div class="categories__item">
											<label class="checkbox-wrapper" for="s_{{$item.content_source_id}}">
												<input type="radio" id="s_{{$item.content_source_id}}" name="content_source_id" value="{{$item.content_source_id}}">
												<span class="checkmark"></span>
											</label>
											{{$item.title}}
										</div> 
									{{/if}}
								{{/foreach}}
							</div>
						</div>
					{{/if}}

					{{if $use_captcha==1 && $recaptcha_site_key==''}}
						<div class="image row">
							<label for="edit_video_code" class="field-label required label">{{$lang.common_forms.field_captcha}}</label>
							<img src="{{$lang.urls.captcha|replace:"%ID%":"video_edit"}}?rand={{$smarty.now}}" alt="{{$lang.common_forms.field_captcha_image}}"/>
							<input type="text" name="code" id="edit_video_code" class="textfield input input-upload" autocomplete="off"/>
							<div class="field-error up"></div>
						</div>
					{{/if}}

					<div class="bottom upload-form__group">
						{{if $use_captcha==1 && $recaptcha_site_key!=''}}
							<div class="captcha-control upload-form__captcha">
								<div data-name="code">
									<div data-recaptcha-key="{{$recaptcha_site_key}}" data-recaptcha-theme="{{if $lang.theme.style=='metal'}}dark{{else}}light{{/if}}"></div>
									<div class="field-error down"></div>
								</div>
							</div>
							<input type="button" class="js-upload submit btn btn-accent" value="{{$lang.edit_video.btn_upload}}" disabled/>
						{{else}}
							<input type="button" class="js-upload submit btn btn-accent" value="{{$lang.edit_video.btn_upload}}" disabled/>
						{{/if}}
					</div>
				</div>
			</form>
		</div>
	</div>
{{/if}}