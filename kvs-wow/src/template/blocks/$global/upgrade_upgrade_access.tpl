{{if $async_submit_successful=='true'}}
	<div class="success" data-fancybox="refresh">
		{{if $smarty.session.status_id==3}}
			{{$lang.upgrade.success_message_premium_member|replace:"%1%":$lang.project_name}}
		{{else}}
			{{$lang.upgrade.success_message_active_member|replace:"%1%":$lang.project_name}}
		{{/if}}
	</div>
{{else}}
	<strong class="popup-title">{{$lang.upgrade.title}}</strong>
	<div class="popup-holder">
		<form action="{{$lang.urls.upgrade}}" data-form="ajax" method="post">
			<div class="generic-error hidden"></div>

			<div class="button-group">
				{{foreach item="item" from=$card_packages}}
					<div class="row">
						<div class="toggle-button inversed {{if $item.is_default==1}}active{{/if}}" data-action="choose">
							<input type="radio" class="radio" name="card_package_id" value="{{$item.package_id}}" {{if $item.is_default==1}}checked{{/if}}/>
							<span>{{$lang.memberzone.access_packages[$item.external_id]|default:$item.title}}</span>
						</div>
					</div>
				{{/foreach}}
			</div>

			<div>
				<div class="bottom">
					<input type="hidden" name="payment_option" value="2"/>
					<input type="hidden" name="back_link" value="{{$lang.urls.payment_action}}"/>
					<input type="hidden" name="action" value="upgrade"/>
					<input type="submit" class="submit" value="{{$lang.upgrade.btn_purchase}}"/>
				</div>
			</div>
		</form>
	</div>
{{/if}}