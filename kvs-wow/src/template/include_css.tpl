{{strip}}
<style>
	body, 
	html {
		scroll-behavior: smooth;
	}

	/* :root {
	  --player-color: #ff0000;
	} */  
 
	.ktk-videoplayer {
		position: relative;  
		height: 100%;
		width: 100%; 
	}

	.ktk-loading {
		position: absolute;
		width: 100%;
		height: 100%;
		top: 0;
		left: 0;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.ktk-loading-icon {
		animation: ktkLoading linear 2s infinite;
	}

	@keyframes ktkLoading {
		0% {
			transform: rotate(0);
		}

		100% {
			transform: rotate(360deg);
		}
	}

	.jwplayer video {
		outline: none;
	}

	.jwplayer.jw-state-idle .jw-media:hover~.jw-controls .jw-display-icon-display .jw-icon-display,
	.jwplayer .jw-display-icon-display .jw-icon-display:hover {
		background: #ff0000;
		background: var(--player-color);
	}

	.jwplayer .jw-controls-backdrop {
		background: linear-gradient(to bottom, rgba(0, 0, 0, 0.4) 0%, rgba(0, 0, 0, 0) 33%, rgba(0, 0, 0, 0) 77%, rgba(0, 0, 0, 0.4) 100%);
	}

	.jwplayer .jw-icon-airplay {
		display: none !important;
	}

	.jwplayer .jw-time-tip {
		margin-bottom: 0;
		box-shadow: none;
	}

	.jwplayer .jw-time-tip .jw-text {
		background: none;
		color: #fff;
		font-size: 12px;
		font-weight: 600;
		text-shadow: 0 0 5px black;
	}

	.jwplayer .jw-time-tip::after {
		display: none;
	}

	.jwplayer .jw-time-thumb {
		border: 2px solid #fff;
	}

	.jwplayer .jw-controlbar {
		z-index: 2;
	}

	.jwplayer .jw-controls.jw-settings-open .jw-slider-time {
		pointer-events: none;
	}

	.jwplayer.jw-state-idle .jw-media::after {
		content: "";
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		pointer-events: all;
	}

	.jwplayer.jw-flag-ads .jw-controls .jw-icon-display {
		display: none;
	}

	.jwplayer.jw-state-idle .jw-controls {
		background: none;
	}

	.jwplayer.jw-state-idle .jw-icon-airplay {
		display: none !important;
	}

	.jwplayer.jw-flag-touch.jw-state-paused .jw-display-controls .jw-display-icon-container {
		display: block;
	}

	.jw-related-toggle-button {
		display: none;
		position: absolute;
		top: 20px;
		right: 20px;
		color: #fff !important;
		background-color: rgba(50, 50, 50, 0.7) !important;
		height: 36px;
		width: 36px;
		border-radius: 3px;
		pointer-events: all;
		z-index: 2;
		cursor: pointer;
		align-items: center;
		justify-content: center;
		opacity: 1;
		z-index: 9;
	}

	.vjs-playing+.jw-related-toggle-button {
		opacity: 0;
		z-index: -9;
	}

	.jw-related-toggle-button svg {
		width: 20px;
		height: 20px;
	}

	.jw-related-toggle-button .jw-tooltip {
		bottom: 2px;
		right: calc(100% + 10px);
		background: #fff;
		padding: 10px;
		line-height: 1;
		display: none;
	}

	.jw-related-toggle-button .jw-tooltip::after {
		content: "";
		top: 18px;
		position: absolute;
		left: calc(100% - 2px);
		height: 10px;
		width: 10px;
		border-radius: 1px;
		background-color: currentColor;
		transform-origin: 75% 50%;
		transform: translate(-50%, -50%) rotate(45deg);
		z-index: -1;
	}

	.jw-related-toggle-button .jw-tooltip .jw-text {
		color: #000;
	}

	.jw-related-toggle-button:hover .jw-tooltip {
		display: block;
	}

	.jw-state-paused .jw-related-toggle-button {
		display: flex;
	}

	.jw-state-idle .jw-related-toggle-button {
		display: flex;
	}

	.jw-state-complete .jw-related-toggle-button {
		display: flex;
	}

	.jw-breakpoint--1 .jw-related-toggle-button {
		display: none !important;
	}

	.jw-breakpoint-0 .jw-related-toggle-button {
		display: none !important;
	}

	.jw-breakpoint-1 .jw-related-toggle-button {
		display: none !important;
	}

	.jw-breakpoint-2 .jw-related-toggle-button {
		display: none !important;
	}

	.jw-related {
		width: 100%;
		position: absolute;
		background: rgba(50, 50, 50, 0.7);
		bottom: 70px;
		left: 0;
		overflow: hidden;
		padding: 10px 15px 15px;
		pointer-events: all;
		display: none;
		z-index: 1;
	}

	.jw-related-header {
		display: flex;
		justify-content: space-between;
		align-items: center;
		font-size: 14px;
		color: #fff;
	}

	.jw-related-close {
		width: 20px;
		height: 20px;
		cursor: pointer;
		opacity: 0.8;
	}

	.jw-related-close:hover {
		opacity: 1;
	}

	.jw-related-container {
		position: relative;
	}

	.jw-related-container-prev,
	.jw-related-container-next {
		z-index: 2;
		position: absolute;
		top: calc(50% - 20px);
		display: flex;
		align-items: center;
		justify-content: center;
		width: 40px;
		height: 40px;
		border: none;
		border-radius: 50%;
		background: rgba(50, 50, 50, 0.7);
		color: #fff;
		cursor: pointer;
	}

	@media (min-width: 1025px) {

		.jw-related-container-prev:hover,
		.jw-related-container-next:hover {
			background: #ff0000;
			background: var(--player-color);
		}
	}



	.jw-related-container-prev {
		left: -10px;
	}

	.jw-related-container-next {
		right: -10px;
	}

	.jw-related-carousel {
		display: flex;
		margin: 10px 0 0;
		overflow-x: scroll;
		-ms-overflow-style: none;
		scrollbar-width: none;
	}

	.jw-related-carousel::-webkit-scrollbar {
		display: none;
	}

	.jw-related-scrollbar {
		margin-top: 10px;
		width: 100%;
		height: 5px;
		background: rgba(255, 255, 255, 0.47);
		;
		position: relative;
	}

	.jw-related-scrollbar-line {
		position: absolute;
		top: 0;
		left: 0;
		height: 100%;
		width: 50%;
		background: #fff;
	}

	.jw-state-idle .jw-related {
		bottom: 0;
	}

	.jw-timeline-hovered .jw-related {
		opacity: 0.4;
	}

	.jw-related-video {
		width: 16.6666666667%;
		flex-shrink: 0;
		color: #fff;
		position: relative;
		margin-right: 10px;
		-webkit-user-drag: none;
		-webkit-user-select: none;
		-moz-user-select: none;
		-ms-user-select: none;
		user-select: none;
	}

	.jw-related-video-img {
		padding-top: 56.25%;
		background-size: cover;
		position: relative;
	}

	.jw-related-video-img img {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		-o-object-fit: cover;
		object-fit: cover;
	}

	.jw-related-video-hover {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		opacity: 0;
		transition: 0.3s;
		background: linear-gradient(180deg, #000, rgba(0, 0, 0, 0));
	}

	.jw-related-video-hover .jw-related-video-title {
		position: absolute;
		top: 0;
		left: 0;
		padding: 10px;
		width: 100%;
		max-height: 40px;
		overflow: hidden;
		text-overflow: ellipsis;
		font-size: 12px;
	}

	.jw-related-video-hover .jw-related-video-duration {
		position: absolute;
		bottom: 5px;
		right: 5px;
		padding: 1px 4px;
		background: #000;
		font-size: 10px;
		border-radius: 3px;
	}

	.jw-related-video:hover .jw-related-video-hover {
		opacity: 1;
	}

	.jw-breakpoint-5 .jw-related-video {
		width: 20%;
	}

	.jw-breakpoint-4 .jw-related-video {
		width: 20%;
	}

	.jw-breakpoint-3 .jw-related-video {
		width: 25%;
	}

	.jw-breakpoint-2 .jw-related-video {
		width: 33.3333333333%;
	}

	.jw-breakpoint-1 .jw-related-video {
		width: 50%;
	}

	.jw-breakpoint-0 .jw-related-video {
		width: 50%;
	}

	.jw-breakpoint--1 .jw-related-video {
		width: 50%;
	}

	.jw-related-all-videos {
		background: rgba(255, 255, 255, 0.47);
		;
		display: flex;
		justify-content: center;
		align-items: center;
		transition: 0.3s;
		text-align: center;
		padding: 0 10px;
	}

	.jw-related-all-videos svg {
		margin-left: 5px;
	}

	.jw-breakpoint--1 .jw-related-all-videos {
		font-size: 14px;
	}

	.jw-breakpoint-0 .jw-related-all-videos {
		font-size: 14px;
	}

	.jw-breakpoint-1 .jw-related-all-videos {
		font-size: 14px;
	}

	.jw-breakpoint-2 .jw-related-all-videos {
		font-size: 14px;
	}

	.jw-breakpoint-3 .jw-related-all-videos {
		font-size: 14px;
	}

	.jw-breakpoint-4 .jw-related-all-videos {
		font-size: 14px;
	}

	@media (min-width: 1025px) {
		.jw-related-all-videos:hover {
			border-color: rgb(255, 255, 255);
		}
	}



	.jw-breakpoint-2.jwplayer:not(.jw-flag-fullscreen) .jw-related {
		display: none !important;
	}

	.jw-breakpoint-1.jwplayer:not(.jw-flag-fullscreen) .jw-related {
		display: none !important;
	}

	.jw-breakpoint-0.jwplayer:not(.jw-flag-fullscreen) .jw-related {
		display: none !important;
	}

	.jw-breakpoint--1.jwplayer:not(.jw-flag-fullscreen) .jw-related {
		display: none !important;
	}

	.jwplayer.jw-opened-related:not(.jw-state-playing) .jw-related {
		display: block;
	}

	.jwplayer.jw-opened-related .jw-display-controls {
		margin-top: -110px;
	}

	.jw-settings-open .jw-related {
		opacity: 0.7;
		pointer-events: none;
	}

	.jwplayer .jw-next-video {
		position: absolute;
		background: rgba(50, 50, 50, 0.7);
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		display: flex;
		align-items: center;
		justify-content: center;
		-webkit-backdrop-filter: blur(5px);
		backdrop-filter: blur(5px);
	}

	.jwplayer .jw-next-video-container {
		width: 340px;
	}

	.jw-breakpoint-1.jwplayer .jw-next-video-container {
		width: 300px;
	}

	.jwplayer .jw-next-video-top {
		margin-top: 15px;
	}

	.jwplayer .jw-next-video-timer {
		color: rgba(255, 255, 255, 0.5);
		font-size: 14px;
	}

	.jwplayer .jw-next-video-timer span {
		color: #fff;
		font-weight: 600;
	}

	.jwplayer .jw-next-video-thumb {
		position: relative;
		width: 100%;
	}

	.jwplayer .jw-next-video-thumb img {
		width: 100%;
	}

	.jwplayer .jw-next-video-thumb span {
		position: absolute;
		bottom: 10px;
		right: 10px;
		background: rgba(50, 50, 50, 0.7);
		color: #fff;
		border-radius: 3px;
		font-size: 12px;
		padding: 2px 5px;
	}

	.jwplayer .jw-next-video-title {
		color: #fff;
		margin-top: 15px;
	}

	.jwplayer .jw-next-video-buttons {
		display: flex;
		margin-top: 15px;
	}

	.jwplayer .jw-next-video-buttons button {
		width: 100%;
		flex-grow: 1;
		background: rgb(50, 50, 50);
		font-size: 14px;
		font-weight: 600;
		text-transform: uppercase;
		color: #fff;
		display: flex;
		align-items: center;
		justify-content: center;
		height: 36px;
		cursor: pointer;
		transition: 0.3s;
		outline: none;
		border: none;
	}

	.jwplayer .jw-next-video-buttons button:last-child {
		margin-left: 10px;
	}

	@media (min-width: 1025px) {
		.jwplayer .jw-next-video-buttons button:hover {
			background: #ff0000;
			background: var(--player-color);
		}
	}



	.jw-breakpoint-5.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-container {
		width: 60%;
	}

	.jw-breakpoint-4.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-container {
		width: 60%;
	}

	.jw-breakpoint-3.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-container {
		width: 70%;
	}

	.jw-breakpoint-5.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper {
		display: flex;
	}

	.jw-breakpoint-5.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-top {
		width: 100%;
		flex-grow: 1;
	}

	.jw-breakpoint-5.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-bottom {
		width: 100%;
		flex-grow: 1;
		margin-left: 15px;
		display: flex;
		flex-direction: column;
		justify-content: center;
	}

	.jw-breakpoint-4.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper {
		display: flex;
	}

	.jw-breakpoint-4.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-top {
		width: 100%;
		flex-grow: 1;
	}

	.jw-breakpoint-4.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-bottom {
		width: 100%;
		flex-grow: 1;
		margin-left: 15px;
		display: flex;
		flex-direction: column;
		justify-content: center;
	}

	.jw-breakpoint-3.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper {
		display: flex;
	}

	.jw-breakpoint-3.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-top {
		width: 100%;
		flex-grow: 1;
	}

	.jw-breakpoint-3.jwplayer:not(.jw-flag-fullscreen) .jw-next-video-wrapper .jw-next-video-bottom {
		width: 100%;
		flex-grow: 1;
		margin-left: 15px;
		display: flex;
		flex-direction: column;
		justify-content: center;
	}

	@media (orientation: landscape) {
		.jw-breakpoint-5.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-5.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-5.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint-4.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-4.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-4.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint-3.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-3.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-3.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint-2.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-2.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-2.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint-1.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-1.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-1.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint-0.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint-0.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint-0.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}

		.jw-breakpoint--1.jwplayer .jw-next-video-wrapper {
			display: flex;
		}

		.jw-breakpoint--1.jwplayer .jw-next-video-wrapper .jw-next-video-top {
			width: 100%;
			flex-grow: 1;
		}

		.jw-breakpoint--1.jwplayer .jw-next-video-wrapper .jw-next-video-bottom {
			width: 100%;
			flex-grow: 1;
			margin-left: 15px;
			display: flex;
			flex-direction: column;
			justify-content: center;
		}
	}

	.jwplayer .jw-logo {
		margin: 0;
		padding: 15px;
		background: rgba(50, 50, 50, 0.3);
		display: none;
		align-items: center;
		color: #fff;
		font-size: 14px;
		bottom: 20px;
		left: 0;
		-webkit-backdrop-filter: blur(5px);
		backdrop-filter: blur(5px);
		white-space: nowrap;
	}

	.jwplayer .jw-logo img {
		height: 16px;
		margin-left: 10px;
	}

	.jwplayer.jw-breakpoint-7 .jw-logo {
		font-size: 16px;
	}

	.jwplayer.jw-breakpoint-7 .jw-logo img {
		height: 20px;
	}

	.jwplayer.jw-breakpoint-6 .jw-logo {
		font-size: 16px;
	}

	.jwplayer.jw-breakpoint-6 .jw-logo img {
		height: 20px;
	}

	.jwplayer.jw-breakpoint-2 .jw-logo {
		padding: 10px;
		font-size: 12px;
		bottom: 10px;
	}

	.jwplayer.jw-breakpoint-2 .jw-logo img {
		height: 10px;
		margin-left: 5px;
	}

	.jwplayer.jw-breakpoint-1 .jw-logo {
		padding: 10px;
		font-size: 12px;
		bottom: 10px;
	}

	.jwplayer.jw-breakpoint-1 .jw-logo img {
		height: 10px;
		margin-left: 5px;
	}

	.jwplayer.jw-breakpoint-0 .jw-logo {
		padding: 10px;
		font-size: 12px;
		bottom: 10px;
	}

	.jwplayer.jw-breakpoint-0 .jw-logo img {
		height: 10px;
		margin-left: 5px;
	}

	.jwplayer.jw-breakpoint--1 .jw-logo {
		padding: 10px;
		font-size: 12px;
		bottom: 10px;
	}

	.jwplayer.jw-breakpoint--1 .jw-logo img {
		height: 10px;
		margin-left: 5px;
	}

	.jwplayer.jw-state-idle.jw-embed-player .jw-logo {
		display: flex;
	}

	.jwplayer .jw-title {
		width: auto;
		padding: 20px 20px 0;
		max-width: calc(100% - 55px);
		pointer-events: all;
		text-shadow: 0 0 2px rgba(0, 0, 0, 0.5);
		text-decoration: none;
	}

	.jwplayer .jw-title-primary {
		padding: 0;
		opacity: 0.9;
		display: none;
	}

	.jwplayer .jw-title-primary:not(:empty) {
		margin-bottom: 10px;
	}

	.jwplayer .jw-title-primary:hover {
		opacity: 1;
	}

	.jwplayer .jw-title-primary a {
		color: #fff;
	}

	.jwplayer .jw-title-secondary {
		padding: 0;
		margin: 0;
		opacity: 0.9;
		display: none;
		font-size: 14px;
	}

	.jwplayer .jw-title-secondary span {
		display: inline-block;
		padding: 5px;
		background: #ff0000;
		background: var(--player-color);
		color: #fff;
		border-radius: 3px;
	}

	.jwplayer .jw-title-secondary:hover {
		opacity: 1;
	}

	.jwplayer.jw-breakpoint-6 .jw-title-primary {
		font-size: 21px;
	}

	.jwplayer.jw-breakpoint-5 .jw-title-primary {
		font-size: 19px;
	}

	.jwplayer.jw-breakpoint-4 .jw-title-primary {
		font-size: 19px;
	}

	.jwplayer.jw-breakpoint-3 .jw-title-primary {
		font-size: 17px;
	}

	.jwplayer.jw-breakpoint-2 .jw-title {
		max-width: 100%;
		padding: 10px 10px 0;
	}

	.jwplayer.jw-breakpoint-2 .jw-title-primary {
		font-size: 15px;
	}

	.jwplayer.jw-breakpoint-2 .jw-title-secondary {
		font-size: 12px;
	}

	.jwplayer.jw-breakpoint-1 .jw-title {
		max-width: 100%;
		padding: 10px 10px 0;
	}

	.jwplayer.jw-breakpoint-1 .jw-title-primary {
		font-size: 14px;
	}

	.jwplayer.jw-breakpoint-1 .jw-title-secondary {
		font-size: 12px;
	}

	.jwplayer.jw-breakpoint-0 .jw-title {
		max-width: 100%;
		padding: 10px 10px 0;
	}

	.jwplayer.jw-breakpoint-0 .jw-title-primary {
		font-size: 14px;
	}

	.jwplayer.jw-breakpoint-0 .jw-title-secondary {
		font-size: 12px;
	}

	.jwplayer.jw-breakpoint--1 .jw-title {
		max-width: 100%;
		padding: 10px 10px 0;
	}

	.jwplayer.jw-breakpoint--1 .jw-title-primary {
		font-size: 14px;
	}

	.jwplayer.jw-breakpoint--1 .jw-title-secondary {
		font-size: 12px;
	}

	.jwplayer.jw-state-playing:not(.jw-flag-user-inactive) .jw-title {
		display: block;
	}

	.jwplayer.jw-state-playing:not(.jw-flag-user-inactive) .jw-title-primary {
		display: block;
	}

	.jwplayer.jw-state-playing:not(.jw-flag-user-inactive) .jw-title-secondary {
		display: block;
	}

	.jwplayer.jw-state-idle .jw-title {
		display: block;
	}

	.jwplayer.jw-state-idle .jw-title-primary {
		display: block;
	}

	.jwplayer.jw-state-idle .jw-title-secondary {
		display: block;
	}

	.jwplayer.jw-state-paused .jw-title {
		display: block;
	}

	.jwplayer.jw-state-paused .jw-title-primary {
		display: block;
	}

	.jwplayer.jw-state-paused .jw-title-secondary {
		display: block;
	}

	.jwplayer.jw-state-completed .jw-title {
		display: block;
	}

	.jwplayer.jw-state-completed .jw-title-primary {
		display: block;
	}

	.jwplayer.jw-state-completed .jw-title-secondary {
		display: block;
	}

	.jwplayer.jw-flag-small-player .jw-title-secondary {
		display: none;
	}

	.jwplayer.jw-flag-ads .jw-title {
		display: none !important;
	}

	.jwplayer .jw-display-controls {
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.jwplayer .jw-display-icon-container {
		padding: 0;
	}

	.jwplayer .jw-display-icon-container .jw-svg-icon {
		width: 40px;
		height: 40px;
		line-height: 40px;
	}

	.jwplayer .jw-display-icon-container .jw-icon-display {
		position: relative;
		background: rgba(50, 50, 50, 0.3);
		border-radius: 50%;
		margin: 0 10px;
		padding: 5px;
		color: #fff;
		transition: 0.1s;
	}

	.jwplayer .jw-display-icon-container .jw-icon-display:disabled {
		opacity: 0.3;
	}

	.jwplayer .jw-display-icon-container .jw-icon-display .time {
		position: absolute;
		top: -35px;
		color: #ffffff;
		text-shadow: 0px 0px 2px #000000;
		line-height: 1;
		border-radius: 5px;
		font-size: 12px;
		background: rgba(0, 0, 0, 0.3);
		padding: 5px;
	}

	.jwplayer.jw-breakpoint-5 .jw-display-icon-container .jw-icon-display {
		width: 70px;
		height: 70px;
	}

	.jwplayer.jw-breakpoint-4 .jw-display-icon-container .jw-icon-display {
		width: 60px;
		height: 60px;
	}

	.jwplayer.jw-breakpoint-3 .jw-display-icon-container {
		margin: 0 15px;
	}

	.jwplayer.jw-breakpoint-3 .jw-display-icon-container .jw-icon-display {
		width: 50px;
		height: 50px;
	}

	.jwplayer.jw-breakpoint-3 .jw-display-icon-container .jw-svg-icon {
		width: 30px;
		height: 30px;
	}

	.jwplayer.jw-breakpoint-2 .jw-display-icon-container {
		margin: 0 10px;
	}

	.jwplayer.jw-breakpoint-2 .jw-display-icon-container .jw-icon-display {
		width: 50px;
		height: 50px;
	}

	.jwplayer.jw-breakpoint-2 .jw-display-icon-container .jw-svg-icon {
		width: 30px;
		height: 30px;
	}

	.jwplayer.jw-breakpoint-1 .jw-display-icon-container {
		margin: 0;
	}

	.jwplayer.jw-breakpoint-1 .jw-display-icon-container .jw-icon-display {
		width: 40px;
		height: 40px;
	}

	.jwplayer.jw-breakpoint-1 .jw-display-icon-container .jw-svg-icon {
		width: 30px;
		height: 30px;
	}

	.jwplayer.jw-breakpoint-0 .jw-display-icon-container {
		margin: 0;
	}

	.jwplayer.jw-breakpoint-0 .jw-display-icon-container .jw-icon-display {
		width: 40px;
		height: 40px;
	}

	.jwplayer.jw-breakpoint-0 .jw-display-icon-container .jw-svg-icon {
		width: 30px;
		height: 30px;
	}

	.jwplayer.jw-breakpoint--1 .jw-display-icon-container {
		margin: 0;
	}

	.jwplayer.jw-breakpoint--1 .jw-display-icon-container .jw-icon-display {
		width: 40px;
		height: 40px;
	}

	.jwplayer.jw-breakpoint--1 .jw-display-icon-container .jw-svg-icon {
		width: 30px;
		height: 30px;
	}

	.jwplayer .jw-controlbar {
		z-index: 2;
	}

	.jwplayer .jw-controlbar .jw-button-container {
		padding: 0 12px !important;
	}

	.jwplayer .jw-controlbar .jw-controls-logo {
		width: 80px !important;
		max-height: 46px;
		margin-right: 10px;
		opacity: 0.9;
	}

	.jwplayer .jw-controlbar .jw-controls-logo .jw-button-image {
		max-height: 100%;
		width: 100%;
	}

	.jw-breakpoint-3.jwplayer .jw-controlbar .jw-controls-logo {
		width: 50px !important;
	}

	.jw-breakpoint-2.jwplayer .jw-controlbar .jw-controls-logo {
		width: 50px !important;
	}

	.jw-breakpoint-1.jwplayer .jw-controlbar .jw-controls-logo {
		width: 50px !important;
	}

	.jw-breakpoint-0.jwplayer .jw-controlbar .jw-controls-logo {
		width: 50px !important;
	}

	.jw-breakpoint--1.jwplayer .jw-controlbar .jw-controls-logo {
		width: 50px !important;
	}

	.jwplayer .jw-controlbar .jw-controls-logo:hover {
		opacity: 1;
	}

	.jwplayer .jw-controlbar .jw-icon-rewind {
		display: none;
	}

	.jwplayer .jw-controlbar .jw-icon-volume {
		margin-right: 10px;
	}

	.jwplayer .jw-controlbar .jw-slider-volume.jw-slider-vertical {
		padding-bottom: 5px;
	}

	.jwplayer .jw-controlbar .jw-svg-icon-fullscreen-on {
		background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' style='width:24px;height:24px' viewBox='0 0 24 24'%3E%3Cpath fill='%23fff' d='M5,5H10V7H7V10H5V5M14,5H19V10H17V7H14V5M17,14H19V19H14V17H17V14M10,17V19H5V14H7V17H10Z' /%3E%3C/svg%3E");
	}

	.jwplayer .jw-controlbar .jw-svg-icon-fullscreen-on path {
		display: none;
	}

	.jwplayer .jw-controlbar .jw-svg-icon-fullscreen-off {
		background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' style='width:24px;height:24px' viewBox='0 0 24 24'%3E%3Cpath fill='%23fff' d='M14,14H19V16H16V19H14V14M5,14H10V19H8V16H5V14M8,5H10V10H5V8H8V5M19,8V10H14V5H16V8H19Z' /%3E%3C/svg%3E");
	}

	.jwplayer .jw-controlbar .jw-svg-icon-fullscreen-off path {
		display: none;
	}

	.jwplayer .jw-controlbar .jw-icon-fullscreen {
		opacity: 0.8;
	}

	.jwplayer .jw-controlbar .jw-icon-fullscreen:hover {
		opacity: 1;
	}

	.jwplayer .jw-controlbar .jw-icon-cc {
		display: none;
	}

	.jwplayer .jw-controlbar .jw-slider-time {
		padding: 0 15px !important;
		height: 17px !important;
	}

	.jwplayer .jw-controlbar .jw-slider-time .jw-progress,
	.jwplayer .jw-controlbar .jw-slider-time .jw-knob {
		background: #ff0000;
		background: var(--player-color);
	}

	.jwplayer .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer .jw-controlbar .jw-icon-volume {
		height: 46px !important;
		width: 46px !important;
	}

	.jwplayer .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer .jw-controlbar .jw-icon-volume .jw-svg-icon {
		height: 24px !important;
		width: 24px !important;
	}

	.jwplayer .jw-controlbar [role=timer] {
		height: 46px !important;
		width: -moz-fit-content !important;
		width: fit-content !important;
		font-size: 14px !important;
		opacity: 0.8;
	}

	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-button-container,
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-button-container,
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-button-container,
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-button-container,
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-button-container {
		padding: 0 0 0 10px !important;
	}

	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-slider-time,
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-slider-time,
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-slider-time,
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-slider-time,
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-slider-time {
		padding: 0 10px !important;
		height: 5px !important;
	}

	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-icon-volume,
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-icon-volume,
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-icon-volume,
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-icon-volume,
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo),
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-icon-volume {
		height: 40px !important;
		width: 40px !important;
	}

	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer.jw-breakpoint-3 .jw-controlbar .jw-icon-volume .jw-svg-icon,
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer.jw-breakpoint-2 .jw-controlbar .jw-icon-volume .jw-svg-icon,
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer.jw-breakpoint-1 .jw-controlbar .jw-icon-volume .jw-svg-icon,
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer.jw-breakpoint-0 .jw-controlbar .jw-icon-volume .jw-svg-icon,
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-icon-inline:not([role=timer]):not(.jw-controls-logo) .jw-svg-icon,
	.jwplayer.jw-breakpoint--1 .jw-controlbar .jw-icon-volume .jw-svg-icon {
		height: 20px !important;
		width: 20px !important;
	}

	.jwplayer.jw-breakpoint-3 .jw-controlbar [role=timer],
	.jwplayer.jw-breakpoint-2 .jw-controlbar [role=timer],
	.jwplayer.jw-breakpoint-1 .jw-controlbar [role=timer],
	.jwplayer.jw-breakpoint-0 .jw-controlbar [role=timer],
	.jwplayer.jw-breakpoint--1 .jw-controlbar [role=timer] {
		font-size: 12px !important;
	}

	.jwplayer .jw-settings-menu {
		height: auto !important;
		width: auto !important;
		right: 15px !important;
		bottom: 65px !important;
		background: rgba(50, 50, 50, 0.7);
		z-index: 2;
	}

	.jwplayer .jw-settings-menu .jw-settings-topbar {
		display: none;
	}

	.jwplayer .jw-settings-menu .jw-settings-topbar [role=menuitemradio] {
		display: none;
	}

	.jwplayer .jw-settings-menu .jw-settings-submenu {
		padding: 0;
	}

	.jwplayer .jw-settings-menu .jw-settings-content-item {
		padding: 10px !important;
		font-weight: 600;
		font-size: 14px !important;
	}

	.jwplayer .jw-settings-menu .jw-settings-content-item::before {
		content: "";
		display: none;
	}

	.jwplayer .jw-settings-menu .jw-settings-item-active {
		background: #ff0000;
		background: var(--player-color);
	}

	.jwplayer.jw-breakpoint-1 .jw-settings-menu,
	.jwplayer.jw-breakpoint-0 .jw-settings-menu,
	.jwplayer.jw-breakpoint--1 .jw-settings-menu {
		height: 100% !important;
		width: 100% !important;
		right: 0 !important;
		bottom: 0 !important;
	}

	.jwplayer.jw-breakpoint-1 .jw-settings-menu .jw-settings-topbar,
	.jwplayer.jw-breakpoint-0 .jw-settings-menu .jw-settings-topbar,
	.jwplayer.jw-breakpoint--1 .jw-settings-menu .jw-settings-topbar {
		display: block;
	}

	.jwplayer.jw-breakpoint-1 .jw-settings-menu .jw-settings-submenu,
	.jwplayer.jw-breakpoint-0 .jw-settings-menu .jw-settings-submenu,
	.jwplayer.jw-breakpoint--1 .jw-settings-menu .jw-settings-submenu {
		padding: 10px 5px 10px 10px;
	}

	.jwplayer.jw-breakpoint-1.jw-flag-fullscreen .jw-settings-menu,
	.jwplayer.jw-breakpoint-0.jw-flag-fullscreen .jw-settings-menu,
	.jwplayer.jw-breakpoint--1.jw-flag-fullscreen .jw-settings-menu {
		height: -moz-fit-content !important;
		height: fit-content !important;
	}

	.jw-preplay {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.jw-preplay-top {
		display: flex;
		align-items: center;
		justify-content: space-between;
		font-size: 12px;
		line-height: 1;
		background: rgba(50, 50, 50, 0.7);
		color: #fff;
	}

	.jw-preplay-close {
		width: 24px;
		height: 24px;
		display: flex;
		justify-content: center;
		align-items: center;
		cursor: pointer;
	}

	.jw-preplay-label {
		padding: 0 10px;
	}

	.jw-preplay-body {
		display: flex;
		background: rgba(50, 50, 50, 0.7);
		padding: 0px 5px 5px;
	}

	.jw-preplay-block {
		width: 300px;
		height: 250px;
		background: #fff;
	}

	.jw-preplay-block:last-child {
		margin-left: 5px;
	}

	.jw-breakpoint-4 .jw-preplay-block {
		width: 270px;
		height: 225px;
	}

	.jw-breakpoint-4 .jw-preplay-block>* {
		transform: scale(0.9);
		transform-origin: top left;
	}

	.jw-breakpoint-3 .jw-preplay-block {
		width: 210px;
		height: 175px;
	}

	.jw-breakpoint-3 .jw-preplay-block>* {
		transform: scale(0.7);
		transform-origin: top left;
	}

	.jw-breakpoint-2 .jw-preplay-block {
		width: 210px;
		height: 175px;
	}

	.jw-breakpoint-2 .jw-preplay-block>* {
		transform: scale(0.7);
		transform-origin: top left;
	}

	.jw-breakpoint-1 .jw-preplay-block {
		width: 210px;
		height: 175px;
	}

	.jw-breakpoint-1 .jw-preplay-block>* {
		transform: scale(0.7);
		transform-origin: top left;
	}

	.jw-breakpoint-0 .jw-preplay-block {
		width: 210px;
		height: 175px;
	}

	.jw-breakpoint-0 .jw-preplay-block>* {
		transform: scale(0.7);
		transform-origin: top left;
	}

	.jw-breakpoint--1 .jw-preplay-block {
		width: 210px;
		height: 175px;
	}

	.jw-breakpoint--1 .jw-preplay-block>* {
		transform: scale(0.7);
		transform-origin: top left;
	}

	.jw-preplay-bottom {
		display: flex;
		justify-content: center;
		margin-top: 10px;
	}

	.jw-preplay-play {
		padding: 0 15px;
		height: 34px;
		cursor: pointer;
		color: #fff;
		background: #ff0000;
		background: var(--player-color);
		display: flex;
		align-items: center;
	}

	.jw-preplay-play svg {
		margin-right: 5px;
	}

	.deo-player .deo-player-seekbar-filler {
		background: #ff0000;
		background: var(--player-color);
	}

	.deo-player .deo-player-seekbar-handle {
		background: #ff0000;
		background: var(--player-color);
	}

	.deo-player .deo-player-options {
		background: #ff0000;
		background: var(--player-color);
	}

	.deo-player .deo-player-options-selector-2-col input.selected,
	.deo-player .deo-player-options-selector-x input.selected {
		color: #000;
	}

	.deo-player .deo-player-vol-filler {
		background: #ff0000;
		background: var(--player-color);
	}

	.deo-loading .deo-loading-icon {
		border-color: #ff0000 #ff0000 #ff0000 transparent;
		border-color: var(--player-color) var(--player-color) var(--player-color) transparent;
	}

	body,
	div,
	dl,
	dt,
	dd,
	ul,
	ol,
	li,
	h1,
	h2,
	h3,
	h4,
	h5,
	h6,
	pre,
	form,
	fieldset,
	input,
	textarea,
	p,
	blockquote,
	th,
	td {
		margin: 0;
		padding: 0
	}

	fieldset,
	img {
		border: 0
	}

	* {
		outline: none;
		text-decoration: none
	}

	img,
	object,
	embed {
		vertical-align: bottom
	}

	*,
	*:before,
	*:after {
		-webkit-box-sizing: border-box;
		box-sizing: border-box
	}

	address,
	caption,
	cite,
	code,
	dfn,
	em,
	th,
	var {
		font-style: normal;
		font-weight: normal
	}

	ol,
	ul {
		list-style: none
	}

	caption,
	th {
		text-align: left
	}

	html {
		height: 100%
	}

	body {
		font-family: sans-serif;
		min-height: 100%;
		min-width: 320px;
		position: relative;
		color: rgba(255, 255, 255, 0.47);
		-webkit-text-size-adjust: none;
		-ms-text-size-adjust: none;
		font-weight: 400;
		background: #121212;
	}

	body .logo__img--premium {
		display: none
	}

	body.premium .logo__img {
		display: none
	}

	body.premium .logo__img--premium {
		display: inline
	}

	@media screen and (max-width: 420px) {
		body.premium .logo__img--premium {
			display: none
		}
	}

	body.premium .logo__img--mobile {
		display: none
	}

	@media screen and (max-width: 420px) {
		body.premium .logo__img--mobile.logo__img--premium {
			display: block;
			width: 65px
		}
	}

	@font-face {
		/* font-family: "icomoon";
	  src: url("/images/fonts/icomoon.eot?nddhpi");
	  src: url("/images/fonts/icomoon.eot?nddhpi#iefix") format("embedded-opentype"), url("/images/fonts/icomoon.ttf?nddhpi") format("truetype"), url("/images/fonts/icomoon.woff?nddhpi") format("woff"), url("/images/fonts/icomoon.svg?nddhpi#icomoon") format("svg");
	  font-weight: normal;
	  font-style: normal; */

		font-family: 'icon';
		src: url('/img/fonts/icon.eot?kjec7i');
		src: url('/img/fonts/icon.eot?kjec7i#iefix') format('embedded-opentype'),
			url('/img/fonts/icon.ttf?kjec7i') format('truetype'),
			url('/img/fonts/icon.woff?kjec7i') format('woff'),
			url('/img/fonts/icon.svg?kjec7i#icon') format('svg');
		font-weight: normal;
		font-style: normal;
		font-display: block;
	}

	.container {
		margin: 0 auto;
		position: relative;
		min-height: 100vh;
		padding-bottom: 152px
	}

	@media screen and (max-width: 1024px) {
		.container {
			padding-bottom: 224px
		}
	}

	.content {
		max-width: 1400px;
		padding: 0 10px;
		width: 100%;
		margin: 0 auto;
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-ms-flex-wrap: wrap;
		flex-wrap: wrap
	}

	@media (max-width:1024px) {
		.content.custom {
			padding-top: 128px;
		}
	}

	@media (max-width:420px) {
		.content.custom {
			padding-top: 112px;
		}
	}

	/* @media screen and (max-width: 1024px) {
	  .content_mobile {
	  padding-top: 10px !important
	  }
	} */

	.main-container {
		width: 100%
	}

	.headline {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		margin: 0 0 16px;
		padding: 16px 0 0;
		width: 100%;
		justify-content: space-between
	}

	@media screen and (max-width: 420px) {
		.headline {
			padding: 16px 0 0;
			margin: 0 0 16px
		}
	}

	.headline h1,
	.headline h2 {
		font-weight: 600;
		font-size: 18px;
		line-height: 18px;
		color: #fff
	}

	@media screen and (max-width: 420px) {

		.headline h1,
		.headline h2 {
			font-size: 16px
		}
	}

	.headline .button,
	.headline .more {
		padding: 7px 15px;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: black;
		background-color: #8ab4f8;
		border-radius: 4px;
		margin: 2px 0 2px 3px;
		border: 1px solid transparent;
		transition: box-shadow 0.2s linear;
	}

	.headline .more {
		margin: 0 0 0 3px;
	}

	@media (min-width: 1025px) {

		.headline .button:hover,
		.headline .more:hover {
			box-shadow: 0 0 6px #8ab4f8;
		}
	}

	.headline .more i {
		display: inline-block;
		transform: rotate(-90deg);
		font-size: 6px;
		position: relative;
		top: -2px;
	}


	.headline .more span {
		white-space: nowrap
	}

	.main-content {
		width: 100%;
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-ms-flex-wrap: wrap;
		flex-wrap: wrap;
		-webkit-box-align: start;
		-ms-flex-align: start;
		align-items: flex-start;
		padding: 0 0 40px
	}

	@media screen and (max-width: 1024px) {
		.main-content {
			padding: 0 0 20px
		}
	}

	.box {
		margin: 0 0 20px;
		width: 100%
	}

	.logo {
		-webkit-box-ordinal-group: 2;
		-ms-flex-order: 1;
		order: 2;
		-webkit-box-flex: 0
	}

	.logo a {
		display: block
	}

	@media screen and (max-width: 1024px) {
		.logo__img {
			width: 162px
		}
	}

	@media screen and (max-width: 420px) {
		.logo__img {
			display: none
		}
	}

	.logo__img--mobile {
		display: none
	}

	@media screen and (max-width: 420px) {
		.logo__img--mobile {
			display: block;
			width: 40px
		}
	}

	.margin-fix {
		margin: -10px 0 0 -10px;
		font-size: 0;
		line-height: 0
	}

	.hidden {
		display: none !important
	}

	.hidden.show {
		display: block !important;
	}

	/* .support__email {
	  display: inline-flex;
	  font-style: normal
	}
	
	.support__email:after {
	  content: "support@pornhits.com";
	  white-space: pre-line;
	  color: #8ab4f8
	} */

	.mark {
		color: #8ab4f8;
	}

	#s-vda {
		width: 100%;
		margin-top: 20px
	}

	#s-vda:empty {
		display: none
	}

	.qlink {
		display: flex;
		background: #8ab4f8;
		align-items: center;
		justify-content: center;
		color: black;
		height: 35px;
		border-radius: 5px;
		font-weight: bold;
		margin-top: 5px
	}

	@media (min-width: 1025px) {
		.qlink:hover {
			background: #b80c74
		}
	}



	.or {
		height: 20px;
		position: relative;
		margin: 15px 0
	}

	.or::before {
		content: 'or';
		display: block;
		z-index: 11;
		background: #28282e;
		padding: 5px 10px;
		width: fit-content;
		margin: 0 auto;
		position: relative;
		line-height: 1
	}

	.or::after {
		z-index: 10;
		content: '';
		display: block;
		height: 1px;
		background: #9e9e9e;
		position: absolute;
		width: 100%;
		top: 50%;
		transform: translateY(-50%)
	}

	.ndrdheiyfs {
		margin-bottom: 20px
	}

	.ndrdheiyfs>div {
		width: 100%
	}

	.ndrdheiyfs>div>div {
		margin: 0 0 50px -10px;
		width: calc(100% + 10px);
		display: inline-flex
	}

	@media screen and (max-width: 420px) {
		.ndrdheiyfs>div>div {
			margin: -15px 0 0 -10px;
			display: block
		}
	}

	.ndrdheiyfs>div>div>div {
		width: calc(100%/4 - 10px);
		margin: 0 0 0 10px
	}

	@media screen and (max-width: 420px) {
		.ndrdheiyfs>div>div>div {
			display: block;
			width: calc(100% - 10px);
			margin: 0 0 50px 10px
		}
	}

	.ndrdheiyfs>div>div>div.clear {
		display: none
	}

	.ndrdheiyfs>div>div>div>a {
		display: block;
		position: relative;
		width: 100%;
		padding-top: 56.25%;
		cursor: pointer;
		height: 100%;
		font: inherit
	}

	.ndrdheiyfs>div>div>div>a>div:first-child>div:first-child {
		width: 100%;
		position: absolute;
		height: 100%;
		top: 0;
		background-repeat: no-repeat;
		background-position: top !important;
		background-size: cover;
		z-index: 1
	}

	.ndrdheiyfs>div>div>div>a>div:nth-child(2) {
		position: absolute;
		bottom: -33px;
		color: #fff;
		width: 100%
	}

	.ndrdheiyfs>div>div>div>a>div:nth-child(2)>div {
		display: none
	}

	.ndrdheiyfs>div>div>div>a>div:nth-child(2)>div:first-child {
		display: block;
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis
	}

	@media screen and (max-width: 420px) {
		.__nbox-video>div>div>div {
			width: calc(50% - 10px);
			float: left
		}
	}

	.exo-native-widget-item-image {
		position: absolute;
		left: 0;
		top: 0;
		width: 100%;
		height: 100%;
		background-position: top center !important;
		background-size: cover;
		background-repeat: no-repeat
	}

	@media screen and (max-width: 420px) {
		.__nbox-video:after {
			content: "";
			display: block;
			clear: both
		}
	}

	@media (min-width: 1025px) {
		.__nbox .__nat_link:hover .__nat_title {
			font-weight: inherit
		}
	}



	.__nbox .__nat_box {
		margin: 0 0 50px -10px;
		width: calc(100% + 10px)
	}

	.__nbox .__nat_item {
		max-width: inherit;
		height: auto;
		overflow: visible;
		margin: 0 0 0 10px;
		width: calc(100%/4)
	}

	.__nbox a.__nat_link {
		padding-top: 56.25%
	}

	.__nbox .__nat_title {
		bottom: -33px;
		background: none;
		padding: 0;
		color: #fff;
		font-size: 16px;
		font-weight: 600;
		font-family: 'Source Sans Pro', sans-serif
	}

	.__nbox .__nat_ad {
		text-shadow: none;
		font-size: 10px;
		line-height: 20px;
		font-weight: 100;
		opacity: .85
	}

	img.__nat_pixi {
		position: absolute;
		top: 0;
		opacity: 0
	}

	@media screen and (max-width: 420px) {
		.__nbox {
			display: block
		}

		.__nbox .__nat_box {
			display: block;
			width: 100%;
			margin: -10px 0 0 -10px
		}

		.__nbox .__nat_item {
			width: 100%;
			display: block;
			margin: 0 0 50px 10px
		}

		.__nbox-video .__nat_item {
			width: calc(50% - 10px);
			float: left
		}

		.__nbox-video .__nat_box {
			width: calc(100% + 10px)
		}
	}

	.__nbox-video {
		display: block
	}

	@media screen and (min-width: 421px) {
		.__nbox .__nat_item {
			width: calc(100%/4 - 10px)
		}
	}

	.header__bn {
		display: flex;
		justify-content: center;
		overflow: hidden;
		margin-top: 12px;
		margin: 12px auto 0;
		width: 300px;
		height: 100px
	}

	.video-right-top {
		flex-direction: column;
		display: flex;
		align-items: center
	}

	.video-right-top .right-advertisement img {
		width: 100%;
		height: 100%;
		display: block;
	}

	@media (max-width: 767px) {
		.video-right-top {
			flex-direction: row;
			justify-content: center;
			padding-top: 15px
		}

		.video-right-top .text {
			font-size: 15px !important
		}
	}

	.video-right-top>div:not(:last-child) {
		margin-bottom: 8px
	}

	@media (max-width: 1200px) {
		.video-right-top>div:first-child+div {
			margin-bottom: 8px
		}
	}

	.video-right-top>div {
		overflow: hidden;
		width: 300px;
		height: 250px
	}

	@media (max-width: 767px) {
		.video-right-top>div#ntv_b {
			margin: 0 10px 10px
		}
		.theatre_video .video-right-top>div#ntv_b {
			margin: 0 10px
		}
	}

	@media (max-width: 500px) {
		.video-right-top>div#ntv_b {
			margin-right: 0;
		}
	}

	@media (max-width: 1200px) {
		.video-right-top>div {
			width: calc(300px * 0.7);
			height: calc(250px * 0.7)
		}

		.video-right-top iframe {
			transform: scale(0.7);
			transform-origin: top left
		}
	}

	@media (max-width: 767px) {
		.video-right-top .right-advertisement {
			width: calc(300px * 0.6);
			height: calc(250px * 0.6)
		}

		.video-right-top iframe {
			transform: scale(0.6);
			transform-origin: top left
		}
	}

	@media (max-width: 580px) {
		.video-right-top .right-advertisement {
			width: calc(300px * 0.5);
			height: calc(250px * 0.5)
		}

		.video-right-top iframe {
			transform: scale(0.5);
			transform-origin: top left
		}
	}

	@media (max-width: 500px) {
		.video-right-top .right-advertisement:last-child {
			display: none;
		}
	}

	@media (max-width: 330px) {
		.video-right-top .right-advertisement:nth-child(2) {
			display: none;
		}
	}

	.video-right-top+div {
		margin-top: 4px;
		text-decoration: none;
		display: flex;
		justify-content: center
	}

	.video-right-top+div a {
		color: rgba(255, 255, 255, 0.5);
		font-size: 12px;
		text-decoration: none
	}

	.index-ntv {
		overflow: hidden;
		width: calc(300px * 0.75);
		height: calc(250px * 0.75);
		margin-bottom: 15px
	}

	.index-ntv img,
	.index-ntv iframe {
		transform: scale(0.75);
		transform-origin: top left
	}

	@media (max-width: 1460px) {
		.index-ntv {
			width: calc(300px * 0.7);
			height: calc(250px * 0.7)
		}

		.index-ntv img,
		.index-ntv iframe {
			transform: scale(0.7);
			transform-origin: top left
		}
	}

	.btn {
		display: flex;
		align-items: center;
		height: 40px;
		padding: 0 16px;
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		color: #fff;
		border-radius: 4px;
		outline: none;
		-webkit-appearance: none;
		-moz-appearance: none;
		border: none;
		cursor: pointer
	}

	.btn-accent {
		background-color: #8ab4f8;
		color: black;
	}

	.btn-min {
		height: 28px;
		padding: 0 8px
	}

	.btn-min svg {
		margin-right: 4px
	}

	.btn-upload {
		height: 44px;
		width: 44px;
		padding: 0;
		justify-content: center;
		background: #353535;
		transition: box-shadow 0.2s linear;
	}

	@media (min-width: 1025px) {
		.btn-upload:hover {
			box-shadow: 0 0 4px rgba(255, 255, 255, 0.47);
		}
	}



	.btn-accent[disabled] {
		opacity: 0.3
	}

	.header {
		z-index: 20;
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		background: #1a1a1a;
		flex-direction: column
	}

	@media screen and (max-width: 1024px) {
		.header {
			position: fixed;
			top: 0;
			left: 0;
			width: 100%;
			transition: top 0.6s ease-in-out;
		}

		.header.hide {
			top: -100%;
		}
	}

	.header .content {
		align-items: center;
		justify-content: space-between;
		overflow: visible
	}

	.header__top {
		position: relative;
		height: 76px;
		display: flex;
		transition: top 0.5s;
		z-index: 100
	}

	.header__top .btn-upload {
		order: 3;
		margin-right: 16px
	}

	@media screen and (max-width: 1024px) {
		.header__top .btn-upload {
			display: none
		}
	}

	/* @media screen and (max-width: 1024px) {
	  .header__top {
	  background: #1a1a1a;
	  position: fixed
	  }
	} */

	@media screen and (max-width: 420px) {
		.header__top {
			height: 60px
		}
	}

	.header__sites {
		padding: 3px 0;
		border-top: 1px solid #313131;
		border-bottom: 1px solid #313131;
	}

	/* @media screen and (max-width: 1024px) {
	  .header__sites {
	  border-top: none;
	  margin-top: 60px
	  }
	} */

	.header .sites__list {
		display: flex;
		align-items: center;
		padding: 8px 0;
		justify-content: space-between;
		width: 100%
	}

	@media screen and (max-width: 1279px) {
		.header .sites__list {
			overflow: auto;
		}
	}

	.header .sites__item {
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.76);
		margin: 0;
		text-align: center;
		white-space: nowrap;
		transition: color 0.2s, background 0.2s, box-shadow 0.2s linear;

		background: #353535;
		border-radius: 4px;
		padding: 0 8px;
		padding: 0 6px;
		line-height: 30px;
		border: 1px solid transparent;
	}

	@media (min-width: 1025px) {
		.header .sites__item:hover {
			color: rgba(0, 0, 0, 1);
			background: #8ab4f8;
			box-shadow: 0 0 6px #8ab4f8;
		}
	}

	.header .sites__item:first-child {
		margin-left: 0
	}

	.header .sites__item--hl {
		display: flex;
		align-items: center
	}

	.header .sites__item--hl+A+A+A+A+A+A+A+A+A {
		{{* display: none *}}
	}

	.header .sites__item--hl SPAN {
		display: inline-flex;
		margin-right: 5px;
		color: #8ab4f8;
		font-size: 10px
	}

	.header .sites__item--hl IMG {
		display: inline-flex;
		margin-right: 5px;
		width: 12px;
		height: 12px
	}

	.header .sites__item--hl svg {
		width: 13px;
		height: 13px;
		margin-right: 5px;
		fill: #ffffff4d;
		position: relative;
		margin-top: -2px
	}

	@media (min-width: 1025px) {
		.header .sites__item--hl:hover SVG {
			fill: rgba(255, 255, 255, 0.9)
		}
	}

	@media screen and (max-width: 1279px) {
		.header .sites__item {
			white-space: nowrap;
			background: #353535;
			border-radius: 4px;
			margin: 0 4px;
			padding: 0 8px
		}
	}

	@media screen and (max-width: 1024px) {
		.header .sites__item {
			line-height: 30px
		}
	}

	.header .sites__all {
		white-space: nowrap;
		color: #8ab4f8;
	}

	.header .sites__list {
		scrollbar-width: none
	}

	.header .sites__list::-webkit-scrollbar {
		display: none
	}

	.header .sites__list::-webkit-scrollbar-thumb {
		display: none
	}

	.header .sites__list {
		scrollbar-width: thin
	}

	.header .sites__list {
		scrollbar-width: thin
	}

	.header .sites__list::-webkit-scrollbar {
		display: block;
		height: 5px;
		background: rgba(255, 255, 255, 0.47);
	}

	.header .sites__list::-webkit-scrollbar {
		display: block;
		height: 5px;
		background: rgba(255, 255, 255, 0.47);
	}

	.header .sites__list::-webkit-scrollbar-thumb {
		display: block;
		background: rgba(255, 255, 255, 0.5);
		border-radius: 2px
	}

	.header .sites__list::-webkit-scrollbar-thumb {
		display: block;
		background: rgba(255, 255, 255, 0.5);
		border-radius: 2px
	}

	.search {
		max-width: 400px;
		max-width: 480px;
		-webkit-box-ordinal-group: 3;
		-ms-flex-order: 2;
		order: 2;
		-webkit-box-flex: 1;
		-ms-flex: 1 1;
		flex: 1 1;
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-pack: center;
		-ms-flex-pack: center;
		justify-content: center;
		padding: 0 10px
	}

	@media (max-width: 1024px) {
		.search {
			position: absolute;
			top: 0;
			left: 0;
			max-width: 1025px;
			width: 100%;
			background-color: #1a1a1a;
			height: 76px;
			display: flex;
			align-items: center;
			justify-content: space-between;
			transform: translateY(-100%);
			opacity: 0;
			visibility: hidden;
			background-color: #1a1a1a;
			z-index: 200;
			transition: transform 0.3s ease-in-out,
				opacity 0.3s ease-in-out,
				visibility 0.3s ease-in-out;
		}

		.search.show {
			transform: translateY(0);
			opacity: 1;
			visibility: visible;
		}

	}

	@media screen and (max-width: 420px) {
		.search {
			padding-left: 16px;
			height: 60px;
			;
		}
	}

	.search form {
		border-radius: 4px;
		-webkit-box-flex: 0;
		-ms-flex: 0 1 400px;
		flex: 0 1 400px;
		-ms-flex: 0 1 520px;
		flex: 0 1 520px;
		position: relative;
		margin-left: 40px
	}

	.search form input::placeholder {
		transition: color 0.2s linear;
	}

	@media (min-width: 1025px) {
		.search form input:hover::placeholder {
			color: white;
		}
	}


	@media screen and (max-width: 1279px) {
		.search form {
			margin-left: 16px
		}
	}

	@media screen and (max-width: 1024px) {
		.search form {
			margin-left: 0;
			flex: 0 1 auto;
			max-width: 1025px;
			width: 100%;
		}
	}

	.search-text input {
		border-radius: 4px;
		width: 100%;
		border: 0;
		background: black;
		color: white;
		border: 1px solid #313131;
		padding: 13px 60px 13px 16px;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		border-radius: 4px;
	}

	@media (max-width:1024px) {
		.search-text input {
			background: white;
			color: black;
		}
	}

	.search-text input:focus {
		outline: none
	}

	.search-button {
		position: absolute;
		top: 0;
		right: 0;
		height: 100%;
		width: 40px;
		background: url("/img/search.svg") center no-repeat;
		text-indent: -1000px;
		overflow: hidden;
		cursor: pointer;
		border: none;
		transition: opacity 0.2s linear;
		opacity: 0.6;
	}

	@media (max-width: 1024px) {
		.search-button { 
			background: url("/img/search.svg") black center no-repeat;
		}
	}

	@media (min-width: 1025px) {
		.search-button:hover {
			opacity: 1;
		}
	}

	.autocomplete-suggestions {
		background: #121212;
		padding: 10px 0 0;
		overflow-y: auto;
	}

	@media (max-width:1024px) {
		.autocomplete-suggestions {
			width: 100% !important;
			left: 0 !important;
			max-height: 100% !important;
		}
	}

	.autocomplete-suggestions div:first-child {
		/*display: none !important;*/
	}

	.autocomplete-suggestions .autocomplete-group {
		display: flex;
		color: #fff;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		padding: 0 16px;
		align-items: center;
		height: 40px;
		text-transform: capitalize;
		background: #1a1a1a;
	}

	.autocomplete-suggestions .autocomplete-suggestion a {
		display: flex;
		text-overflow: ellipsis;
		overflow: hidden;
		color: rgba(255, 255, 255, 0.38);
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		padding: 0 16px;
		align-items: center;
		cursor: pointer;
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis;
		display: block;
		transition: color 0.2s linear,
			background-color 0.2s linear;
		padding: 5px 15px;
		border-bottom: 1px solid #353535;
	}

	@media (max-width:1024px) {
		.autocomplete-suggestions .autocomplete-suggestion a {
			padding: 10px 15px;
		}
	}

	.autocomplete-suggestions .autocomplete-suggestion .autocomplete-quantity {
   		display: none;
	}

	.autocomplete-suggestion strong {
		color: #8ab4f8;
		transition: color 0.2s linear,
			background-color 0.2s linear;
	}

	.search-response__list {
		display: none
	}

	@media (min-width: 1025px) {
		.search .search-button:hover {
			opacity: 1
		}

		.autocomplete-suggestions .autocomplete-suggestion a:hover {
			background-color: #8ab4f8;
			color: #000;
		}

		.autocomplete-suggestion:hover strong {
			color: #000;
		}
	}


	.header nav {
		order: 3;
		flex: 1
	}

	@media screen and (max-width: 1024px) {
		.header nav {
			flex: none
		}
	}

	.header+nav {
		border: 1px solid #dfe0e1;
		border-left: 0;
		border-right: 0;
		background-color: #fff
	}

	.navigation {
		position: relative
	}

	@media (min-width: 1025px) {
		.navigation a:hover {
			color: grey;
		}
	}

	.header-burger {
		display: none;
		width: 100%;
		padding: 8px 0;
		margin: 0;
		border: none;
		background: transparent;
		cursor: pointer;
		order: 1;
	}

	.header-search {
		display: none;
		width: 100%;
		padding: 8px 0;
		margin: 0;
		border: none;
		background: transparent;
		cursor: pointer;
		color: white;
		order: 3;
		width: 100%;
	}

	.header-close {
		display: none;
		position: absolute;
		top: 20px;
		left: 5px;
	}

	.search-close {
		display: none;
		border: none;
		background: transparent;
		margin-left: 10px;
		padding: 0;
	}

	.header-search span {
		background: url(/img/search.svg) center no-repeat;
		background-size: 25px;
		width: 25px;
		height: 25px;
	}

	@media (max-width: 1024px) {

		.header-burger,
		.header-search {
			display: flex;
			max-width: fit-content;
			z-index: 100;
		}

		.header-close,
		.search-close {
			display: block;
		}


	}

	.header-burger .icon {
		display: inline-block;
		position: relative
	}



	.navigation .button {
		display: none;
		width: 100%;
		padding: 8px 0;
		margin: 0;
		border: none;
		background: transparent;
		cursor: pointer
	}

	@media screen and (max-width: 1024px) {
		.navigation .button {
			display: block;
			width: auto;
			top: 6px;
			left: 10px;
		}
	}

	.navigation .button .icon {
		display: inline-block;
		position: relative
	}

	.navigation {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		max-width: 1260px;
		padding: 0 10px;
		width: 100%;
		margin: 0 auto
	}

	@media screen and (max-width: 1024px) {
		.navigation {
			padding: 0
		}
	}

	.navigation.open .primary {
		opacity: 1;
		visibility: visible;
		-webkit-transform: translateX(0);
		transform: translateX(0)
	}

	.navigation .primary {
		font-size: 14px;
		font-weight: 500;
		display: flex;
		flex: 1 1;
		justify-content: flex-end;
		align-items: center;
		text-align: center
	}

	.navigation .primary ul {
		display: flex;
		margin-left: 40px
	}

	@media screen and (max-width: 1400px) {
		.navigation .primary ul {
			margin-left: 16px
		}
	}

	@media screen and (max-width: 1024px) {
		.navigation .primary ul {
			width: 100%;
			margin-left: 0;
			flex-direction: column
		}
	}

	/*
	.navigation .primary .button {
		display: none
	}

	@media screen and (max-width: 1024px) {
		.navigation .primary .button {
			display: inline-flex;
			top: 10px;
			right: 8px;
			width: auto;
			position: absolute
		}
	} */

	@media screen and (max-width: 1024px) {
		.navigation .primary {
			opacity: 1;
			visibility: visible;
			position: fixed;
			-ms-flex-wrap: wrap;
			flex-wrap: wrap;
			flex-direction: column;
			justify-content: center;
			top: 0;
			left: 0;
			bottom: 0;
			width: 100%;
			background-color: #1a1a1a;
			padding: 10px;
			-webkit-transform: translateX(-100%);
			transform: translateX(-100%);
			-webkit-box-shadow: 0 3px 7px rgba(0, 0, 0, 0.28);
			box-shadow: 0 3px 7px rgba(0, 0, 0, 0.28);
			-webkit-transition: opacity 0.3s, visibility 0.3s, -webkit-transform 0.3s;
			transition: opacity 0.3s, visibility 0.3s, -webkit-transform 0.3s;
			transition: transform 0.3s, opacity 0.3s, visibility 0.3s;
			transition: transform 0.3s, opacity 0.3s, visibility 0.3s, -webkit-transform 0.3s;
			transition: transform 0.3s, opacity 0.3s, visibility 0.3s,
				-webkit-transform 0.3s;
			z-index: 1001
		}
	}

	.navigation .primary li,
	.navigation .primary .item-list {
		margin-left: 40px
	}

	@media (max-width: 1400px) {
		.item-list {
			margin-left: 0;
		}
	}

	@media (min-width: 1025px) {
		.navigation .primary .item-list a:hover {
			color: rgba(255, 255, 255, 0.6);
		}
	}

	@media screen and (max-width: 1400px) {

		.navigation .primary li,
		.navigation .primary .item-list {
			margin-left: 10px
		}

		.navigation .primary .item-list:nth-child(2) {
			margin-left: 0;
		}

	}

	@media screen and (max-width: 1024px) {

		.navigation .primary li,
		.navigation .primary .item-list {
			margin-left: 0
		}
	}

	.navigation .primary--upload {
		display: none
	}

	@media screen and (max-width: 1024px) {
		.navigation .primary--upload {
			display: block
		}
	}

	.navigation .primary li:first-child,
	.navigation .primary .item-list:first-child {
		-webkit-box-flex: 0;
		-ms-flex: 0 0 50px;
		flex: 0 0 50px;
		-ms-flex-item-align: stretch;
		-ms-grid-row-align: stretch;
		align-self: stretch;
		margin-left: 0
	}

	.navigation .primary a {
		display: block;
		padding: 17px 4px;
		position: relative;
		color: rgba(255, 255, 255, 0.9);
		-webkit-transition: color 0.3s;
		transition: color 0.3s;
		white-space: nowrap;
		-webkit-box-flex: 1;
		-ms-flex: 1 1;
		flex: 1 1;
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		transition: color 0.2s linear;
	}

	.navigation .primary a img {
		margin-right: 8px;
		height: 20px;
		height: auto;
		width: 16px;
	}

	@media (min-width: 1025px) {
		.navigation .primary a:hover::before {
			width: 100%
		}

		.navigation .primary .highlight.drop a:hover::before {
			width: auto
		}

		.navigation .primary a:hover {
			color: #fff
		}

		.navigation .primary a:hover::before {
			width: 100%
		}

		.navigation .primary .highlight.drop a:hover::before {
			width: auto
		}
	}

	@media (min-width: 1025px) {
		.navigation .primary a:hover {
			/* color: #fff; */
			color: rgba(255, 255, 255, 0.6);
		}
	}


	.footer {
		width: 100%;
		background: #1a1a1a;
		position: absolute;
		bottom: 0;
		left: 0
	}

	@media screen and (max-width: 1024px) {
		.footer {
			padding-top: 24px
		}
	}

	.footer-row {
		display: flex;
		justify-content: space-between;
		width: 100%;
		height: 112px;
		align-items: center
	}

	@media screen and (max-width: 1024px) {
		.footer-row {
			height: auto
		}
	}

	.main-logo-l {}

	@media (max-width:1024px) {
		.header .logo {
			position: absolute;
			left: 50%;
			transform: translateX(-50%);
		}
	}

	@media (max-width:420px) {
		.header .logo img {
			max-height: 50px;
		}
	}

	@media (max-width:400px) {
		.header .logo img {
			max-width: 220px;
			/* width: 100%; */
			object-fit: contain;
		}
	}

	.footer-row .logo {
		order: 0
	}

	.footer-row .logo img {
		width: auto;
	}

	@media screen and (max-width: 1024px) {
		.footer-row .logo {
			display: none
		}
	}

	.footer-row-column .links {
		display: flex
	}

	@media screen and (max-width: 1024px) {
		.footer-row-column .links {
			flex-direction: column
		}
	}

	.footer-row-column .links a {
		color: rgba(255, 255, 255, 0.9);
		display: block;
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		margin-right: 40px
	}

	.footer-row-column .links a.ios-link {
		display: none
	}

	.footer-row-column .links a.ios-link.show {
		display: inline-block
	}

	@media screen and (max-width: 1024px) {
		.footer-row-column .links a {
			margin-bottom: 12px
		}
	}

	.footer-row-column .links a:last-child {
		margin-right: 0
	}

	@media (min-width: 1025px) {
		.footer-row-column .links a:hover {
			color: #fff
		}
	}



	.footer .copyright {
		font-size: 12px;
		line-height: 20px;
		font-weight: 600;
		border-top: 1px solid #313131;
		width: 100%;
		height: 40px;
		display: flex;
		align-items: center;
		justify-content: center
	}

	@media screen and (max-width: 1024px) {
		.footer .copyright {
			justify-content: flex-start;
			border-top: none;
			padding: 0 10px
		}
	}

	.footer .scroll-up {
		width: 44px;
		height: 44px;
		border-radius: 4px;
		background: #353535;
		display: flex;
		align-items: center;
		justify-content: center;
		cursor: pointer;
		transition: box-shadow 0.2s linear;
	}

	@media (min-width: 1025px) {
		.footer .scroll-up:hover {
			box-shadow: 0 0 4px rgba(255, 255, 255, 0.47);
		}
	}



	@media screen and (max-width: 420px) {

		.sidebar+.main-container .list-videos .item,
		.sidebar+.main-container .list-sponsors .item {
			width: 100%;
			padding-left: 10px;
			margin-left: 0;
		}

		.index_page .margin-fix {
			margin: -10px 0 0 -10px;
		}

		.index_page .main-container .list-videos .item {
			/*width: calc(100%/2 - 10px);
			margin: 10px 0 0 10px;
			padding-left: 0;*/
		}
	}

	.sidebar {
		border-radius: 5px;
		background-color: transparent;
		width: 206px;
		margin: 16px 0 0 16px;
		order: 2;
		height: 100%
	}

	@media screen and (max-width: 1024px) {
		.sidebar {
			display: none
		}
	}

	.sidebar.category_ids {
		max-height: 1400px;
		overflow: hidden;
		overflow-y: auto;
	}

	.sidebar__item:last-child {
		position: sticky;
		top: 32px
	}

	.sidebar .list {
		margin-bottom: 32px
	}

	.sidebar .list li {
		display: flex;
		padding: 0 24px
	}

	.sidebar .list li .rating {
		margin-left: 8px;
		color: rgba(255, 255, 255, 0.47);
	}

	.sidebar .list li a {
		transition: color 0.2s linear;
	}

	@media (min-width: 1025px) {
		.sidebar .list li a:hover {
			color: rgba(255, 255, 255, 0.6);
		}
	}


	.sidebar .list li:nth-child(even) {
		background: #1a1a1a;
		border-radius: 4px;
	}

	.sidebar .headline {
		padding: 0;
		margin: 0
	}

	.sidebar h2,
	.sidebar h3,
	.sidebar h4 {
		width: 100%
	}

	.sidebar h2 a,
	.sidebar h3 a,
	.sidebar h4 a {
		color: rgba(255, 255, 255, 0.68);
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		padding-left: 24px;
		width: 100%;
		height: 32px;
		display: block;
		background: #1a1a1a;
		align-items: center;
		display: flex;
		text-decoration: none;
		transition: color 0.2s linear;
		border-radius: 4px;
	}

	@media (min-width: 1025px) {

		.sidebar h2 a:hover,
		.sidebar h3 a:hover,
		.sidebar h4 a:hover,
		.sidebar h5 a:hover {
			color: white;
		}
	}


	.sidebar+.main-container {
		width: calc(100% - 231px)
	}

	@media screen and (max-width: 1024px) {
		.sidebar+.main-container {
			width: 100%
		}
	}

	.sidebar .list a {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-pack: justify;
		-ms-flex-pack: justify;
		justify-content: space-between;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		color: #fff;
		font-size: 14px;
		position: relative;
		cursor: pointer;
		min-height: 32px;
		padding: 8px 0
	}

	.list-comments,
	.list-subscriptions,
	.list-playlists,
	.list-members,
	.list-messages,
	.list-models,
	.list-sponsors,
	.list-channels,
	.list-categories,
	.list-tags,
	.list-albums,
	.list-albums-images,
	.list-videos-screenshots {
		width: 100%
	}

	.list-playlists .item,
	.list-models .item,
	.list-sponsors .item,
	.list-channels .item,
	.list-albums .item,
	.list-albums-images .item,
	.list-videos .item,
	.list-videos-screenshots .item {
		display: inline-block;
		text-align: left;
		background: transparent;
		vertical-align: top;
		cursor: pointer;
		margin: 10px 0 0 10px;
		width: calc(100%/4 - 10px)
	}

	@media (max-width: 860px) {

		.list-playlists .item,
		.list-models .item,
		.list-sponsors .item,
		.list-channels .item,
		.list-albums .item,
		.list-albums-images .item,
		.list-videos .item,
		.list-videos-screenshots .item {
			width: calc(100%/3 - 10px)
		}
	}

	@media (max-width: 580px) {
		.list-playlists .item,
		.list-models .item,
		.list-sponsors .item,
		.list-channels .item,
		.list-albums .item,
		.list-albums-images .item,
		.list-videos .item,
		.list-videos-screenshots .item {
			width: calc(100%/2 - 10px);
			width: calc(50% - 10px);
			width: calc(100% - 10px);
		}

		.list-models .item,
		.list-albums .item,
		.list-albums-images .item,
		.list-videos .item {
			width: calc(100% - 10px) !important;
		}
	}

	@media screen and (max-width: 420px) {

		.list-playlists .item,
		.list-models .item,
		.list-sponsors .item,
		.list-channels .item,
		.list-albums .item,
		.list-albums-images .item,
		.list-videos .item,
		.list-videos-screenshots .item {
			/* margin: 0; */
			width: 100%;
			width: calc(50% - 10px);
			/* margin-bottom: 16px */
		}
		.list-playlists .item,
		.list-models .item,
		.list-albums .item,
		.list-albums-images .item,
		.list-videos .item {
			/* margin: 0; */
			width: 100%;
			width: calc(50% - 10px);
			/* margin-bottom: 16px */
		}
	}

	@media screen and (max-width: 550px) {
		.new_page1 .margin-fix {
			margin: -10px 0 0 !important
		}

		.new_page1 .list-playlists .item,
		.new_page1 .list-models .item,
		.new_page1 .list-sponsors .item,
		.new_page1 .list-channels .item,
		.new_page1 .list-albums .item,
		.new_page1 .list-albums-images .item,
		.new_page1 .list-videos .item,
		.new_page1 .list-videos-screenshots .item {
			margin: 10px 0 0 !important;
			width: 100% !important;
			/* margin-bottom: 16px */
		}
	}

	@media (max-width: 1024px) {
		.sites .list-videos .item {
			width: calc(100%/4 - 10px)
		}
	}

	@media (max-width: 860px) {
		.sites .list-videos .item {
			width: calc(100%/3 - 10px)
		}

		.sites .list-videos .item:nth-child(4) {
			display: none
		}
	}

	@media (max-width: 630px) {
		.sites .list-videos .item {
			width: calc(100%/2 - 10px)
		}

		.sites .list-videos .item:nth-child(4) {
			display: inline-block
		}
	}

	.list-videos .item {
		cursor: default;
		position: relative;
	}

	.list-videos-screenshots .img,
	.list-videos .img,
	.list-sponsors .img {
		width: 100%;
		padding-bottom: 56.25%;
		-webkit-backface-visibility: hidden;
		backface-visibility: hidden
	}

	.item .img video,
	.item .img .thumb {
		position: absolute;
		top: 0;
		bottom: 0;
		left: 0;
		right: 0;
		width: 100%;
		height: 100%;
		border-radius: 5px;
		-webkit-backface-visibility: hidden;
		backface-visibility: hidden;
		overflow: hidden;
		/* transition: transform 0.2s linear; */
	}

	/* @media (min-width: 1025px) {
		.item .img:hover .thumb {
			transform: scale(1.05);
		}
	} */


	.item .wrap {
		display: flex;
		align-items: center;
		color: #bcbcbc;
		font-size: 12px;
		line-height: 1.2
	}

	.item .wrap div:before {
		font-family: "icon" !important;

		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		position: absolute;
		left: 0;
		top: 50%;
		-webkit-transform: translateY(-50%);
		transform: translateY(-50%);
		z-index: 1;
		font-size: 14px
	}

	.item .wrap .videos {
		margin-right: 8px
	}

	.item .wrap .videos::before {
		content: "\e91c"
	}

	.item .wrap .views {
		padding-left: 22px;
		color: rgba(255, 255, 255, 0.47)
	}

	.item .wrap .views::before {
		left: 2px;
		content: "\e901";
	}

	.item .wrap div {
		position: relative;
		padding-left: 16px;
		color: rgba(255, 255, 255, 0.47);
		font-size: 14px;
		line-height: 20px
	}

	.item .wrap div.k4 {
		padding: 0;
		line-height: 0;
		position: absolute;
		top: 5px;
		right: 5px;
		border-radius: 20px;
		background: #1a2132;
		background: transparent;
		width: 19px;
		height: 19px;
		display: flex;
		overflow: hidden;
		border-radius: 2px;
	}

	.item .wrap div.k4 .icon {
		position: relative;
		width: auto;
		height: auto;
	}

	.item .wrap div.k4 .icon::before {
		content: '';
		position: absolute;
		top: 50%;
		left: 50%;
		display: block;
		background: #1a2132;
		transform: translate3d(-50%, -50%, 0);
		width: 19px;
		height: 17px;
	}

	.item .wrap div.k4 svg {
		fill: #ecff31;
		width: 19px;
		height: 19px;
		position: relative;
		z-index: 1;
		transform: scale(1.15);
	}

	@media (max-width: 992px) {
		.index_page .item .wrap div.k4 {
			{{* position: static;
			margin-right: 8px;
			width: 17px;
			height: 17px; *}}
		}

		.index_page .item .wrap div.k4 svg {
			{{* width: 17px;
			height: 17px; *}}
		}
	}

	.item .wrap .rating--accent {
		color: #8ab4f8
	}

	.item .wrap .rating::before {
		content: "\e900";
	}

	.item .wrap .rating.negative::before {
		-webkit-transform: rotate(180deg);
		transform: rotate(180deg);
		top: calc(50% - 7px)
	}

	.no-thumb {
		display: block;
		height: 100%;
		background-size: 6rem;
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		display: flex;
		align-items: center;
		justify-content: center;
		color: rgba(255, 255, 255, 0.9);
		font-size: 15px;
	}

	.item.disabled .img {
		background-color: #212121
	}

	.item.disabled .img img {
		opacity: 0.3
	}

	.item .title {
		display: block;
		margin: 10px 0 5px;
		-webkit-transition: color 0.3s;
		transition: color 0.3s;
		overflow: hidden;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: #fff;
		white-space: nowrap;
		text-overflow: ellipsis;
		transition: color 0.2s linear;
	}

	@media (min-width: 1025px) {
		.item .title:hover {
			color: #8ab4f8;
		}
	}


	.item .wrap .rating {
		color: #8ab4f8;
		position: relative;
		margin-right: 8px
	}

	.item .positive,
	.item .negative {
		color: rgba(255, 255, 255, 0.47);
	}

	.item .img {
		position: relative;
		background-color: rgb(26, 26, 26);
		overflow: hidden;
		border-radius: 5px;
		overflow: hidden;
	}

	.item .img--tf {
		width: 100%;
		padding-bottom: 56.25%;
		backface-visibility: hidden
	}

	.item .img .videos {
		position: absolute; 
		background: #000;
		font-weight: 600;
		font-size: 12px;
		line-height: 20px;
		right: 4px;
		bottom: 4px;
		color: #fff;
		border-radius: 4px;
	}

	.item .img .duration {
		position: absolute;
		background: #000;
		border-radius: 4px;
		right: 4px;
		bottom: 4px;
		font-weight: 600;
		font-size: 12px;
		line-height: 20px;
		color: #fff
	}

	.item .img .country {
		position: absolute;
		right: 8px;
		top: 8px;
		width: 16px
	}

	.item .img .country img {
		max-width: 100%;
		min-width: 100%;
		max-height: 12px
	}

	.item .img .duration {
		padding: 0 4px
	}

	.item .img .videos {
		padding-left: 20px;
		padding-right: 4px
	}

	.item .img .videos::before {
		font-family: "icon" !important;
		content: "\e902";
		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		position: absolute;
		left: 4px;
		top: 50%;
		-webkit-transform: translateY(-50%);
		transform: translateY(-50%);
		z-index: 1;
		font-size: 10px
	}

	.item .models {
		position: relative;
		white-space: nowrap;
		overflow: hidden;
		text-overflow: ellipsis
	}

	.item .models__item {
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
		transition: color 0.2s linear;
		position: relative;
		padding: 0 5px 0 0;
		display: inline-block;
		margin: 0 5px 0 0;
	}

	.item .models__item::after {
		content: ',';
		display: inline-block;
		position: relative;
		left: -4px;
		color: rgba(255, 255, 255, 0.47);
		position: absolute;
		left: auto;
		right: 0;
	}

	.item .models__item:last-child:after {
		content: '';
	}

	@media (min-width: 1025px) {
		.item .models__item:hover {
			color: #8ab4f8
		}
	}


	.item .models__item span {
		color: rgba(255, 255, 255, 0.47) !important
	}

	.no-thumb {
		background: #1a1a1a
	}

	.no-thumb::after {
		position: absolute;
		content: attr(data-title);
		line-height: 1;
		color: #D4D2D9;
		text-transform: uppercase;
		font-weight: 300;
		font-size: 12px;
		top: 50%;
		word-break: break-word;
		left: 0;
		width: 100%;
		text-align: center;
		transform: translate3d(0, -50%, 0)
	}

	.dropdown {
		position: relative
	}

	@media (min-width: 1025px) {
		.dropdown:hover .dropdown-content {
			animation: slidedown .3s;
			/* display: block; */
			opacity: 1;
			visibility: visible;
		}
	}



	.dropdown a {
		cursor: pointer
	}

	@media screen and (max-width: 1024px) {
		.dropdown-link {
			display: none !important
		}
	}

	.dropdown-content {
		/* display: none; */
		position: absolute;
		background: #2d2c39;
		z-index: 100;
		margin-left: -24px;
		opacity: 0;
		visibility: hidden;
		transition: opacity 0.2s linear,
			visibility 0.2s linear;
	}

	@media screen and (max-width: 1024px) {
		.dropdown-content {
			/* display: block; */
			position: relative;
			margin-left: 0;
			background: transparent;
			opacity: 1;
			visibility: visible;
		}
	}

	.dropdown-list a {
		text-align: left;
		padding: 17px 24px !important;
		background-color: transparent;
		transition: background-color 0.2s linear;
	}

	@media screen and (max-width: 1024px) {
		.dropdown-list a {
			text-align: center
		}
	}

	@media (min-width: 1025px) {
		.dropdown-list a:hover {
			background: #262330
		}

		.dropdown-list a:hover {
			background-color: #262330;
			color: white !important;
			transition: background-color 0.2s linear;
		}
	}

	.pagination {
		text-align: center
	}

	.pagination-holder {
		display: inline-block;
		vertical-align: bottom
	}

	.pagination ul {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-ms-flex-wrap: wrap;
		flex-wrap: wrap;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		-webkit-box-pack: center;
		-ms-flex-pack: center;
		justify-content: center
	}

	.pagination ul .prev svg {
		transform: rotate(180deg)
	}

	@media screen and (max-width: 767px) {
		.pagination ul {
			flex-wrap: nowrap;
		}
		/*.pagination ul li {
			display: none;
		}*/

		.pagination-holder {
			width: 100%;
			overflow-x: auto;
		}

		.pagination-holder ul ul {
			overflow: auto;
			justify-content: flex-start;
		}
	}

	.pagination ul .next,
	.pagination ul .prev {
		background: #8ab4f8
	}

	.pagination ul .next .link,
	.pagination ul .prev .link {
		position: relative;
		height: 34px;
		display: flex;
		justify-content: center;
		padding: 0
	}

	.pagination ul .next .link:before,
	.pagination ul .prev .link:before {
		position: absolute;
		top: 50%;
		z-index: 1;
		border: solid #fff;
		border-width: 0 4px 4px 0;
		display: inline-block;
		padding: 5px;
		content: "";
		color: #fff;
		border-radius: 4px
	}

	.pagination ul .next .link:before {
		transform: translateY(-50%) rotate(315deg);
		margin-right: 2px
	}

	.pagination ul .prev .link:before {
		transform: translateY(-50%) rotate(135deg);
		margin-left: 2px
	}

	.pagination ul .next.no_link,
	.pagination ul .prev.no_link {
		cursor: default;
		opacity: .8;
		pointer-events: none;
	}

	.pagination li {
		min-width: 36px;
		margin: 1.5px;
		border: 1px solid #313131;
		border-radius: 2px
	}

	@media screen and (max-width: 420px) {
		.pagination li a {
			max-width: 50px;
			overflow: hidden;
			white-space: nowrap;
			text-overflow: ellipsis
		}
	}

	@media screen and (max-width: 640px) {

		.pagination li.last,
		.pagination li.jump,
		.pagination li.first {
			display: none;
		}
	}

	.pagination a,
	.pagination span {
		display: block;
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		border-radius: 4px;
		padding: 7px 12px;
		color: rgba(255, 255, 255, 0.5);
		-webkit-transition: background-color 0.3s, color 0.3s;
		transition: background-color 0.3s, color 0.3s;
	}

	@media screen and (max-width: 420px) {

		.pagination a,
		.pagination span {
			padding: 7px 10px
		}
	}

	@media (min-width: 1025px) {
		.pagination a:hover {
			color: #ffffff
		}

		.pagination a:hover {
			color: #ffffff
		}

		.pagination a:hover path {
			fill-opacity: 1
		}

		.pagination a:hover path {
			fill-opacity: 1
		}

		.next:hover,
		.prev:hover {
			box-shadow: 0 0 4px #8ab4f8
		}
	}



	.next,
	.prev {
		transition: box-shadow 0.2s linear;
	}

	@media (min-width: 1025px) {

		.next:hover,
		.prev:hover {
			box-shadow: 0 0 5px #8ab4f8;
		}
	}


	.pagination .page-current a,
	.pagination .page-current span {
		color: rgba(255, 255, 255, 0.9);
		background-color: #1a1a1a;
		border-radius: 2px;
		pointer-events: none
	}

	.sort {
		position: relative;
		border-radius: 4px;
		background-color: #8ab4f8;
		color: black;
		font-size: 12px;
		font-weight: 500;
		letter-spacing: 0.3px;
		padding: 8px 10px;
		margin: 0 15px 0 0;
		min-width: 140px;
		-webkit-transition: background-color 0.3s, border-radius 0.3s;
		transition: background-color 0.3s, border-radius 0.3s
	}

	.sort.sort--open {
		border-radius: 4px 4px 0 0;
	}

	@media screen and (max-width: 767px) {
		.sort {
			min-width: auto;
		}
	}

	.sort strong {
		padding: 0 17px 0 0;
		display: block;
		text-align: center
	}

	/* @media screen and (max-width: 767px) {
	  .sort strong {
	  display: none
	  }
	} */
	.sort__full {
		border-radius: 4px;
		background: #1a1a1a;
	}

	@media screen and (max-width: 420px) {
		.sort__full {
			background: #1a1a1a;
			padding: 8px 10px
		}
	}

	@media screen and (max-width: 420px) {
		.sort__full strong {
			display: block
		}
	}

	.sort:last-child {
		margin: 0
	}

	.sort:before {
		font-family: "icon" !important;

		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		position: absolute;
		right: 10px;
		top: 50%;
		-webkit-transform: translateY(-50%) rotate(0);
		transform: translateY(-50%) rotate(0);
		z-index: 1;
		font-size: 4px;
		content: "\e903";
		will-change: transform;
		-webkit-backface-visibility: hidden;
		backface-visibility: hidden;
		-webkit-transition: -webkit-transform 0.3s;
		transition: -webkit-transform 0.3s;
		transition: transform 0.3s;
		transition: transform 0.3s, -webkit-transform 0.3s
	}

	/* @media screen and (max-width: 767px) {
	  .sort:before {
	  content: none
	  }
	} */

	@media (min-width: 1025px) {

		.sort:focus,
		.sort:hover {
			box-shadow: 0 0 4px #8ab4f8
		}
	}



	.sort--open:before {
		-webkit-transform: translateY(-50%) rotate(180deg);
		transform: translateY(-50%) rotate(180deg)
	}

	.sort .icon {
		display: none;
	}

	@media (max-width:767px) {
		.sort .icon {
			display: block;
			text-align: center;

		}

		.sort {
			/*padding: 2px;*/
			min-width: 28px;
			min-height: 28px;
			display: flex;
			align-items: center;
			justify-content: center;


		}

		.sort ul {
			min-width: 140px;
		}

		.sort .icon::before {
			font-size: 16px;
		}

		.sort.sort-model {
			display: flex;
			align-items: center;
			justify-content: center;
			height: 28px;
			/*max-width: 28px;
			width: 100%;
			flex: 1 0 auto;*/
			margin-left: 20px;
		}

		.sort.sort-channels {
			display: flex;
			align-items: center;
			justify-content: center;
			max-width: 28px;
			width: 100%;
			height: 28px;
			flex: 1 0 auto;
			margin-left: 20px;
		}
	}

	.modal-button.filters {
		display: flex;
		align-items: center;
	}

	.modal-button.filters .icon:before {
		font-size: 14px;
	}

	.modal-button.filters .icon {
		padding-bottom: 2px;
	}

	.sort ul {
		position: absolute;
		top: 100%;
		width: 100%;
		right: 0;
		z-index: 100;
		background: #121212;
		border-radius: 0 0 4px 4px;
		display: none;
		-webkit-transition: opacity 0.3s, visibility 0.3s;
		transition: opacity 0.3s, visibility 0.3s;
		box-shadow: 0px 4px 2px rgba(25, 35, 59, 0.02);
		max-height: 300px;
		overflow: auto;
		z-index: 10;
	}

	.sort.sort-model ul {
		background-color: #1a1a1a;
		min-width: 140px;
	}

	.sort.filter-channels ul {
		background-color: #222222;
	}



	.sort ul::-webkit-scrollbar {
		width: 4px;
		background: rgba(255, 255, 255, 0.47);
	}

	.sort ul::-webkit-scrollbar-thumb {
		background: #25252C;
		opacity: 0.1
	}

	@media screen and (max-width: 420px) {
		.sort ul {
			min-width: 140px
		}
	}

	.sort--open ul {
		display: block
	}

	.sort ul li:first-child {
		margin-top: 5px;
		display: block !important;
	}

	.sort ul li:first-child {
		margin-top: 0
	}

	.sort ul a {
		display: block;
		padding: 8px 5px;
		text-align: center;
		background: transparent;
		-webkit-transition: background 0.3s, color 0.3s;
		transition: background 0.3s, color 0.3s;
		color: rgba(255, 255, 255, 0.47);
		font-size: 16px
	}

	@media (min-width: 1025px) {
		.sort ul a:hover {
			color: #ffffff;
			background: #353535;
			cursor: pointer
		}

		.sort.sort-model ul a:hover {
			color: #ffffff;
			background: #393939;
			cursor: pointer
		}

		.sort.filter-channels ul a:hover {
			background-color: #1a1a1a;
			color: #ffffff;
			cursor: pointer
		}
	}



	.sort {
		cursor: pointer
	}

	.checkbox-wrapper {
		display: flex;
		position: relative;
		cursor: pointer;
		-webkit-user-select: none;
		-moz-user-select: none;
		-ms-user-select: none;
		user-select: none;
		align-items: center;
		margin-right: 8px
	}

	.checkbox-wrapper input {
		position: absolute;
		opacity: 0;
		cursor: pointer;
		height: 0;
		width: 0
	}

	.checkmark {
		height: 14px;
		width: 14px;
		border: 1px solid rgba(255, 255, 255, 0.47);
	}

	@media (min-width: 1025px) {
		.checkbox-wrapper:hover input~.checkmark {
			border: 1px solid #fff
		}
	}



	.checkmark:after {
		content: "";
		position: absolute;
		display: none
	}

	.checkbox-wrapper input:checked~.checkmark:after {
		display: flex
	}

	.checkbox-wrapper .checkmark:after {
		left: 4px;
		width: 5px;
		height: 10px;
		border: solid white;
		border-width: 0 2px 2px 0;
		-webkit-transform: rotate(45deg);
		-ms-transform: rotate(45deg);
		transform: rotate(45deg)
	}

	.modal--ios .modal-content {
		flex-direction: column;
		align-items: center
	}

	.modal--ios .modal-content h4 {
		max-width: 320px
	}

	.modal--ios .download-inner {
		margin-top: 2px;
		display: flex;
		align-items: center
	}

	.modal--ios .download-title {
		display: inline-flex;
		font-size: 15px;
		margin-right: 10px;
		color: #FFF
	}

	.modal--ios .download__button svg {
		margin-right: 0
	}

	.modal-container {
		display: none;
		position: fixed;
		z-index: 10000000;
		left: 0;
		top: 0;
		width: 100%;
		height: 100%;
		overflow: auto;
		background-color: #000;
		background-color: rgba(0, 0, 0, 0.4)
	}

	.modal.open .modal-container {
		display: flex
	}

	.modal-wrapper {
		min-width: 290px;
		margin: auto;
		background: #1a1a1a;
		border-radius: 2px;
		padding: 28px;
		position: relative;
		z-index: 100000000;
	}

	.modal-wrapper--transparent {
		background: transparent;
		padding: 0
	}

	.modal-wrapper--transparent .modal-close svg path {
		fill: black;
		fill-opacity: 1
	}

	.modal-close,
	.modal .ios-close {
		position: absolute;
		top: 12px;
		right: 12px;
		cursor: pointer
	}

	.modal-title {
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
		text-align: center;
		margin-bottom: 16px
	}

	.modal #ntv_a,
	.modal #ntv_b,
	.modal #ntv_c {
		border: 1px solid rgba(255, 255, 255, 0.05);
		min-height: 250px;
		max-height: 250px;
		min-width: 300px
	}

	.modal-content {
		display: flex
	}

	@media screen and (max-width: 1024px) {
		.modal-content {
			flex-direction: column
		}
	}

	@media screen and (max-width: 420px) {
		.modal-content #ntv_b {
			display: none
		}
	}

	.e-c-base {
		fill: none;
		stroke: #303038;
		stroke-width: 2px
	}

	.timer {
		position: relative;
		display: flex;
		flex-direction: column;
		align-items: center
	}

	.timer .circle {
		display: flex;
		position: relative
	}

	.timer .circle--invisible {
		visibility: hidden
	}

	.timer a {
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: black;
		background: #8ab4f8;
		border-radius: 4px;
		height: 40px;
		display: flex;
		align-items: center;
		position: absolute;
		bottom: 50%;
		padding: 0 24px;
		justify-content: center
	}

	.e-c-progress {
		fill: none;
		stroke: #8ab4f8;
		stroke-width: 4px;
		transition: stroke-dashoffset 0.7s
	}

	#e-pointer {
		transition: transform 0.7s
	}

	.display-remain-time {
		position: absolute;
		top: 0;
		right: 0;
		width: 100%;
		height: 100%;
		color: #fff;
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		display: flex;
		align-items: center;
		justify-content: center
	}

	/* .noty_layout_mixin,
	#noty_layout__topRight {
	  position: fixed;
	  margin: 0;
	  padding: 0;
	  z-index: 9999999;
	  transform: translateZ(0) scale(1, 1);
	  backface-visibility: hidden;
	  -webkit-font-smoothing: subpixel-antialiased;
	  filter: blur(0);
	  -webkit-filter: blur(0);
	  max-width: 90%
	}
	
	#noty_layout__topRight {
	  top: 20px;
	  right: 20px;
	  width: 325px
	}
	
	.noty_progressbar {
	  display: none
	}
	
	.noty_has_timeout.noty_has_progressbar .noty_progressbar {
	  display: none
	}
	
	.noty_bar {
	  -webkit-backface-visibility: hidden;
	  -webkit-transform: translate(0, 0) translateZ(0) scale(1, 1);
	  transform: translate(0, 0) scale(1, 1);
	  -webkit-font-smoothing: subpixel-antialiased;
	  overflow: hidden
	}
	
	.noty_effects_open {
	  opacity: 0;
	  transform: translate(50%);
	  animation: noty_anim_in 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55);
	  animation-fill-mode: forwards
	}
	
	.noty_effects_close {
	  animation: noty_anim_out 0.5s cubic-bezier(0.68, -0.55, 0.265, 1.55);
	  animation-fill-mode: forwards
	}
	
	.noty_fix_effects_height {
	  animation: noty_anim_height 75ms ease-out
	}
	
	.noty_close_with_click {
	  cursor: pointer
	}
	
	@keyframes noty_anim_in {
	  100% {
	  transform: translate(0);
	  opacity: 1
	  }
	}
	
	@keyframes noty_anim_out {
	  100% {
	  transform: translate(50%);
	  opacity: 0
	  }
	}
	
	@keyframes noty_anim_height {
	  100% {
	  height: 0
	  }
	}
	
	.noty_theme__mint.noty_bar {
	  margin: 4px 0;
	  overflow: hidden;
	  border-radius: 2px;
	  position: relative
	}
	
	.noty_theme__mint.noty_bar .noty_body {
	  padding: 0 20px;
	  font-size: 14px;
	  height: 58px;
	  display: flex;
	  align-items: center
	}
	
	.noty_theme__mint.noty_bar .noty_buttons {
	  padding: 10px
	}
	
	.noty_theme__mint.noty_type__error,
	.noty_theme__mint.noty_type__info,
	.noty_theme__mint.noty_type__information,
	.noty_theme__mint.noty_type__success {
	  background-color: #202020;
	  color: #fff;
	  font-weight: 600;
	  font-size: 14px;
	  line-height: 20px
	}
	
	.noty_theme__mint.noty_type__error {
	  padding-left: 42px
	}
	
	.noty_theme__mint.noty_type__error:before {
	  content: "\e922";
	  font-family: "icomoon" !important;
	  position: absolute;
	  left: 26px;
	  height: 100%;
	  display: flex;
	  align-items: center
	}
	
	.noty_theme__mint.noty_type__success {
	  padding-left: 42px
	}
	
	.noty_theme__mint.noty_type__success:before {
	  content: '\e904';
	  font-family: "icomoon" !important;
	  left: 26px;
	  position: absolute;
	  height: 100%;
	  display: flex;
	  align-items: center
	} */

	.filters {
		min-width: 20px;
		min-height: 20px;
		cursor: pointer;
		padding: 5px 16px;
		border-radius: 4px;
		display: flex;
		background-color: #8ab4f8;
		align-items: center;
		color: black;
		transition: color 0.3s ease-in-out,
			box-shadow 0.3s ease-in-out;
	}

	@media (min-width: 1025px) {
		.filters:hover {
			color: #1a1a1a !important;
		}
	}

	.filters__gender {
		display: flex;
		background: #121212;
		border-radius: 4px;
		overflow: hidden
	}

	.filters__gender a {
		display: flex;
		height: 40px;
		flex: 1;
		justify-content: center;
		align-items: center;
		color: rgba(255, 255, 255, 0.47);
		font-weight: 600;
		font-size: 14px;
		line-height: 20px
	}

	/* .filters__gender a:last-child {
	  background-color: #121722;
	} */

	.filters__gender .action,
	.filters__gender--current {
		color: #fff !important;
		background-color: #353535;
	}

	.filters__wrapper {
		width: 100%
	}

	.filters__wrapper .sort {
		margin: 0;
		background-color: #313131;
		color: white;
	}

	@media (min-width: 1025px) {
		.filters__wrapper .sort:hover {
			box-shadow: 0 0 4px #303038
		}
	}

	.filters__label {
		font-weight: 600;
		font-size: 12px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.9);
		margin-bottom: 8px;
		margin-top: 12px
	}

	.filters__button--label {
		margin-left: 6px
	}

	@media screen and (max-width: 767px) {
		.filters__button--label {
			display: none
		}
	}

	@media (min-width: 1025px) {
		.filters:hover {
			cursor: pointer;
			box-shadow: 0 0 6px #8ab4f8
		}
	}

	.form__wrapper {
		padding: 20px 20px 40px;
		background: #1a1a1a;
		border-radius: 4px
	}

	@media screen and (max-width: 550px) {
		.form__wrapper {
			padding: 20px 10px 40px 10px;
		}
	}

	.form__wrapper .image.row img {
		margin-bottom: 8px;
	}

	/* .form__images {
	  margin-top: 3px;
	  display: grid;
	  display: -ms-grid;
	  grid-template-columns: repeat(4, 1fr);
	  -ms-grid-column: 2;
	  grid-gap: 3px;
	  margin-bottom: 12px
	}
	
	.form__images--item {
	  padding-top: 75%;
	  background-color: #28282F;
	  border: 2px solid transparent;
	  background-size: cover;
	  background-position: center;
	  background-repeat: no-repeat
	}
	
	.form__images--item-active {
	  border: 2px solid #8ab4f8
	} */

	.input {
		background: #28282F;
		border-radius: 4px;
		outline: none;
		height: 40px;
		width: 100%;
		border: none;
		padding: 0 16px;
		margin-bottom: 12px;
		color: #fff
	}

	.input.live-search {
		background: white;
		color: black;
		border-radius: 0;
	}

	.label {
		font-style: normal;
		font-weight: 600;
		font-size: 12px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.5);
		margin-bottom: 8px;
		display: block;
		width: 100%;
	}

	.input-file {
		position: relative;
		width: 100%;
		color: #fff;
		height: 216px !important;
		border-radius: 4px;
		border: 3px solid transparent;
		background-color: #1a1a1a;
	}

	.input-file.icon::before {
		position: absolute;
		top: 40%;
		left: 50%;
		transform: translate(-50%, -50%);
		font-size: 120px;
		color: #121212;
		z-index: 2;
		pointer-events: none;
	}

	.input-file::-webkit-file-upload-button {
		visibility: hidden
	}

	.input-file::after {
		content: attr(data-label);
		position: absolute;
		top: 50%;
		left: 50%;
		transform: translate(-50%, -50%);
		display: inline-flex;
		padding: 5px 8px 50px;
		outline: none;
		white-space: nowrap;
		font-family: sans-serif;
		font-style: normal;
		font-size: 20px;
		line-height: 20px;
		height: 216px;
		border-radius: 4px;
		width: 100%;
		border: 3px solid transparent;
		align-items: flex-end;
		justify-content: center;
		/* background: #1a1a1a url("/img/upload.svg") center 20px no-repeat; */
		background-color: #1a1a1a;
		cursor: pointer;
		z-index: 1;
	}

	.upload-form__group {
		display: flex;
		justify-content: space-between;
		align-items: center;
		min-width: 100%;
	}

	@media screen and (max-width: 550px) {
		.upload-form__group {
			flex-direction: column-reverse;
			justify-content: center;
		}

		.upload-form__captcha {
			margin-bottom: 30px;
		}
	}

	.upload-form__captcha {
		max-width: 304px;
		max-height: 78px;
		width: 100%;
		height: 100%;
		cursor: pointer;
	}

	.upload-form__captcha img {
		width: 100%;
		height: 100%;
		object-fit: contain;
	}

	.input-upload {
		background-color: #232323;
	}

	@media screen and (max-width: 420px) {
		.input-file::after {
			background: #1a1a1a;
			height: 80px !important;
			padding: 0;
			align-items: center
		}

		.input-file {
			height: 80px;
		}
		.page-upload .form-upload-holder .icon-upload {
			height: 80px !important;
		}

		.input-file.icon::before {
			display: none;
		}
	}

	.input-file--active::after {
		border: 3px solid #8ab4f8
	}

	.categories {
		background: #232323;
		border-radius: 4px;
		outline: none;
		max-height: 200px;
		width: 100%;
		padding: 12px;
		overflow: auto;
		margin-bottom: 12px;
		display: grid;
		grid-template-columns: repeat(3, 1fr)
	}

	.categories.custom {
		margin-bottom: 30px;
	}

	@media screen and (max-width: 420px) {
		.categories {
			grid-template-columns: 1fr
		}
	}

	.categories .checkbox-wrapper .checkmark:after {
		border-color: #8ab4f8;
		left: 10px
	}

	@media (min-width: 1025px) {
		.categories .checkbox-wrapper:hover input~.checkmark {
			border: none
		}
	}



	.categories__item {
		display: flex;
		margin-bottom: 12px;
		color: rgba(255, 255, 255, 0.9);
		font-size: 14px;
		align-items: center
	}

	.categories__item .checkmark {
		border: none;
		height: 24px;
		width: 24px;
		background: black;
		display: flex;
		align-items: center
	}

	.categories::-webkit-scrollbar {
		display: none
	}


	.progressbar .progress,
	.upload-bar {
		width: 0;
		height: 3px;
		background-color: #8ab4f8;
		border-radius: 2px;
		position: relative;
		top: -10px;
		z-index: 3;
		width: 0;
	}

	.upload-bar.progress {
		width: 100%;
	}

	.progressbar .text {
		display: none;
	}

	.select {
		min-width: 20px;
		min-height: 20px;
		cursor: pointer;
		padding: 5px 16px;
		border-radius: 4px;
		display: flex;
		background-color: #303038;
		align-items: center;
		color: #fff
	}

	.tags {
		display: flex;
		flex-wrap: wrap;
		margin-bottom: 40px;
		width: 100%
	}

	.tags-related {
		width: 100%;
		display: flex;
		margin-bottom: 10px;
		flex-wrap: wrap
	}

	@media (max-width: 1024px) {
		.tags-related {
			overflow-y: scroll;
			scrollbar-width: none;
			flex-wrap: nowrap
		}

		.tags-related::-webkit-scrollbar {
			display: none
		}
	}

	.tags-related--player {
		margin-top: 15px;
		margin-bottom: -5px
	}

	@media (max-width: 1024px) {
		.tags-related--player {
			margin-top: 5px;
			margin-bottom: 10px
		}
	}

	.tags__title {
		display: block;
		width: 100%;
		color: #fff;
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		margin-bottom: 22px
	}

	.tags__item {
		background: #1a1a1a;
		padding: 0 8px;
		margin: 0 8px 8px 0;
		height: 27px;
		border-radius: 4px;
		display: flex;
		align-items: center;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
		white-space: nowrap;
		transition: color 0.2s linear;
	}

	@media (min-width: 1025px) {
		.tags__item:hover {
			color: #fff;
		}
	}


	.page_desc,
	.seo {
		padding: 40px 0;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.5)
	}

	.page_desc h2,
	.seo h2 {
		color: #fff;
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		margin-bottom: 12px
	}

	.page_desc a,
	.seo a {
		color: #8ab4f8;
		transition: color 0.2s linear;
	}

	@media (min-width: 1025px) {

		.page_desc a:hover,
		.seo a:hover {
			color: white;
		}
	}


	.download {
		display: none
	}

	.download--show {
		display: block
	}

	@media screen and (max-width: 1024px) {
		.download--ios {
			padding-top: 5px;
			margin: 0 auto
		}
	}

	@media (max-width: 640px) {
		.download--ios {
			display: flex;
			width: 100%;
			justify-content: center
		}
	}

	.download .chrome-web-store {
		display: inline-flex;
		align-items: center;
		border: 1px solid rgba(255, 255, 255, 0.9);
		border-radius: 3px;
		padding: 2px 10px;
		cursor: pointer
	}

	.download .chrome-web-store-icon {
		width: 50px;
		height: 50px;
		display: flex;
		align-items: center;
		justify-content: center
	}

	.download .chrome-web-store-icon svg {
		height: 40px
	}

	.download .chrome-web-store-text {
		margin-left: 10px;
		font-weight: 600;
		color: rgba(255, 255, 255, 0.9)
	}

	.download #downloader-download {
		display: none
	}

	.download__wrapper {
		width: 320px;
		display: block;
		color: inherit
	}

	.download__wrapper p {
		margin: 16px 0
	}

	.download__wrapper .btn-accent {
		width: fit-content
	}

	.download__title {
		display: flex;
		align-items: center;
		justify-content: space-between;
		color: #fff;
		padding: 0 0 12px;
		border-bottom: 1px solid #46464C
	}

	.download__button {
		cursor: pointer;
		display: flex;
		align-items: center
	}

	.download__button svg {
		margin-right: 8px
	}

	.download__logo {
		width: 32px;
		height: 32px;
		background-image: url("/images/downloader-logo.png");
		background-size: cover
	}

	.extension {
		color: #fff;
		display: none;
		align-items: center;
		cursor: pointer
	}

	.extension__title {
		margin-right: 5px
	}

	.extension--show {
		display: inline-flex
	}

	.ft {
		padding: 12px 0;
		margin-top: 24px;
		display: flex;
		justify-content: center;
		flex-wrap: wrap;
		transform-origin: center top
	}

	@media screen and (max-width: 1279px) {
		.ft {
			transform: scale(.8);
			max-height: calc(258px * .8);
			flex-wrap: nowrap
		}
	}

	@media screen and (max-width: 1024px) {
		.ft {
			transform: scale(.58);
			max-height: calc(258px * .58);
			flex-wrap: nowrap
		}
	}

	@media screen and (max-width: 732px) {
		.ft {
			flex-wrap: wrap;
			max-height: calc(2 * 258px * .58)
		}
	}

	@media screen and (max-width: 420px) {
		.ft {
			transform: scale(.5);
			max-height: calc(2 * 258px * .5)
		}
	}

	.ft-row {
		display: flex
	}

	.ft-row div {
		margin: 4px;
		display: flex
	}

	.sidebar+.main-container .ft {
		flex-wrap: nowrap;
		transform: scale(.9);
		max-height: calc(258px * .8);
		margin-bottom: 20px
	}

	@media screen and (max-width: 1343px) {
		.sidebar+.main-container .ft {
			transform: scale(.8);
			max-height: calc(258px * .8);
			flex-wrap: nowrap
		}
	}

	@media screen and (max-width: 1280px) {
		.sidebar+.main-container .ft {
			transform: scale(.7);
			max-height: calc(258px * .7);
			flex-wrap: nowrap
		}
	}

	@media screen and (max-width: 1150px) {
		.sidebar+.main-container .ft {
			transform: scale(.58);
			max-height: calc(258px * .58);
			flex-wrap: nowrap
		}
	}

	@media screen and (max-width: 732px) {
		.sidebar+.main-container .ft {
			flex-wrap: wrap;
			max-height: calc(2 * 258px * .58)
		}
	}

	@media screen and (max-width: 420px) {
		.sidebar+.main-container .ft {
			transform: scale(.5);
			max-height: calc(2 * 258px * .5)
		}
	}

	#s-suggesters,
	.partial-header {
		margin-top: 15px;
		width: 100%
	}

	#s-suggesters .s-header,
	.partial-header .s-header {
		display: flex;
		align-items: center;
		justify-content: space-between
	}

	#s-suggesters .s-title,
	.partial-header .s-title {
		font-weight: 600;
		font-size: 18px;
		line-height: 20px;
		color: #fff
	}

	@media screen and (max-width: 420px) {

		#s-suggesters .s-title,
		.partial-header .s-title {
			font-size: 16px
		}
	}

	#s-suggesters .s-arrows,
	.partial-header .s-arrows {
		display: none
	}

	#s-suggesters .s-arrows button,
	.partial-header .s-arrows button {
		display: flex;
		background: none;
		border: none;
		align-items: center;
		justify-content: center;
		color: #fff;
		font-size: 0px
	}

	#s-suggesters .s-arrows button:disabled,
	.partial-header .s-arrows button:disabled {
		opacity: .3
	}

	@media screen and (max-width: 1040px) {

		#s-suggesters .s-arrows,
		.partial-header .s-arrows {
			display: flex
		}
	}

	#s-suggesters .s-container,
	.partial-header .s-container {
		width: 100%;
		margin-top: 10px;
		overflow-x: scroll;
		display: flex
	}

	#s-suggesters .s-container::-webkit-scrollbar,
	.partial-header .s-container::-webkit-scrollbar {
		display: none
	}

	#s-suggesters .s-list,
	.partial-header .s-list {
		display: flex;
		margin: 0 auto
	}

	#s-suggesters .s-list>div,
	.partial-header .s-list>div {
		flex-shrink: 0;
		margin: 0 5px;
		width: calc(300px * .9);
		height: calc(250px * .9);
		overflow: hidden
	}

	#s-suggesters .s-list>div:first-of-type,
	.partial-header .s-list>div:first-of-type {
		margin-left: 0
	}

	#s-suggesters .s-list>div:last-of-type,
	.partial-header .s-list>div:last-of-type {
		margin-right: 0
	}

	/* #s-suggesters .s-list>div>*,
	.partial-header .s-list>div>* {
	  transform: scale(0.9);
	  transform-origin: top left
	} */

	.s-list img,
	.s-list iframe {
		width: 100%;
		height: 100%;
		object-fit: contain;
	}

	@media screen and (max-width: 1420px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .8);
			height: calc(250px * .8);
			margin: 0 2px
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.8)
	  } */
	}

	@media screen and (max-width: 1260px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .7);
			height: calc(250px * .7)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.7)
	  } */
	}

	@media screen and (max-width: 1110px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .65);
			height: calc(250px * .65)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.65)
	  } */
	}

	@media screen and (max-width: 1040px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .9);
			height: calc(250px * .9)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.9)
	  } */
	}

	@media screen and (max-width: 840px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .8);
			height: calc(250px * .8)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.8)
	  } */
	}

	@media screen and (max-width: 768px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .75);
			height: calc(250px * .75)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.75)
	  } */
	}

	@media screen and (max-width: 480px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .65);
			height: calc(250px * .65)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.65)
	  } */
	}

	@media screen and (max-width: 420px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .55);
			height: calc(250px * .55)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.55)
	  } */
	}

	@media screen and (max-width: 360px) {

		#s-suggesters .s-list>div,
		.partial-header .s-list>div {
			width: calc(300px * .48);
			height: calc(250px * .48)
		}

		/* #s-suggesters .s-list>div>*,
	  .partial-header .s-list>div>* {
	  transform: scale(0.48)
	  } */
	}

	.partial-header {
		margin-top: 0
	}

	.partial-header .s-container {
		margin-top: 0
	}

	@media screen and (max-width: 1024px) {
		.partial-header .s-list>div {
			width: calc(300px * .5);
			height: calc(250px * .5)
		}

		/* .partial-header .s-list>div>* {
	  transform: scale(0.5)
	  } */
	}

	@media screen and (max-width: 480px) {
		.partial-header .s-list>div {
			width: calc(300px * .4);
			height: calc(250px * .4)
		}

		/* .partial-header .s-list>div>* {
	  transform: scale(0.4)
	  } */
	}

	@media screen and (max-width: 420px) {
		.partial-header .s-list>div {
			width: calc(300px * .35);
			height: calc(250px * .35)
		}

		/* .partial-header .s-list>div>* {
	  transform: scale(0.35)
	  } */
	}

	@media screen and (max-width: 360px) {
		.partial-header .s-list>div {
			width: calc(300px * .3);
			height: calc(250px * .3)
		}

		/* .partial-header .s-list iframe {
	  transform: scale(0.8)
	  } */
	}

	.xplepele {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		background: rgba(0, 0, 0, 0.5);
		display: flex;
		align-items: center;
		justify-content: center;
		z-index: 1
	}

	div.XunD6 {
		font-size: 10px;
		color: #fff;
		position: relative
	}

	.jw-breakpoint-4 div.XunD6 {
		transform: scale(0.9);
		margin-top: -50px
	}

	.jw-breakpoint-3 div.XunD6 {
		transform: scale(0.7);
		margin-top: -40px
	}

	.jw-breakpoint-2 div.XunD6 {
		transform: scale(0.6);
		margin-top: -40px
	}

	div.XunD6 button {
		border: none;
		color: inherit;
		font-size: inherit
	}

	div.XunD6-close {
		position: absolute;
		top: -13px;
		right: -13px
	}

	div.XunD6-close button {
		background: #fff;
		width: 26px;
		height: 26px;
		border-radius: 50%;
		color: #000;
		display: flex;
		justify-content: center;
		align-items: center;
		line-height: 1;
		cursor: pointer
	}

	@media (min-width: 1025px) {
		div.XunD6-close button:hover {
			box-shadow: 0 0 10px 0px #333
		}
	}



	div.XunD6-middle div {
		width: 300px;
		height: 250px;
		background: #fff
	}

	div.XunD6-bottom {
		margin-top: 20px;
		text-align: center
	}

	div.XunD6-bottom button {
		background: #8ab4f8;
		padding: 0 45px;
		height: 40px;
		cursor: pointer
	}

	div.XunD6-bottom button svg {
		margin-right: 8px;
		vertical-align: bottom
	}

	@media (min-width: 1025px) {
		div.XunD6-bottom button:hover {
			box-shadow: 0 0 10px 0px #8ab4f8
		}
	}

	.block-video {
		display: flex;
		flex-wrap: wrap;
		-webkit-box-align: start;
		-ms-flex-align: start;
		align-items: flex-start;
		width: 100%;
		margin-top: 10px
	}

	@media screen and (max-width: 420px) {
		.block-video {
			margin-top: 0
		}
	}

	@media (max-width: 767px) {
		.block-video {
			flex-direction: column;
			align-items: center
		}
	}

	.block-video .sponsor__info {
		display: flex;
		margin-left: 28px;
		height: fit-content;
		align-items: center;
		min-height: 60px;
		float: right
	}

	@media (max-width: 767px) {
		.block-video .sponsor__info {
			float: none;
			margin-left: 0;
			margin-bottom: 12px
		}
	}

	.block-video .sponsor__info .img {
		min-width: 108px;
		max-width: 108px;
		margin-right: 16px;
		min-height: 60px;
		position: relative;
		background-color: #303038
	}

	.block-video .sponsor__info .img img {
		width: 100%
	}

	.block-video .sponsor__info .item {
		display: flex;
		flex-direction: column
	}

	.block-video .right {
		max-width: fit-content;
		margin-left: 10px;
		height: auto;
	}

	@media (max-width:767px) {
		.block-video .right {
			margin-left: 0
		}
	}

	.block-video .right div {
		margin-bottom: 10px;
		display: flex
	}

	.block-video .right .text {
		text-align: center;
		font-size: 12px;
		line-height: 20px;
		margin-bottom: 0;
		justify-content: center
	}

	.block-video .right .text a {
		color: rgba(255, 255, 255, 0.47);
	}

	.block-video .video-holder {
		overflow: hidden;
		-webkit-box-flex: 1;
		-ms-flex: 1 1;
		flex: 1 1
	}

	@media (max-width: 1024px) {
		.block-video .video-holder {
			max-width: calc(100% - 220px);
			min-width: calc(100% - 220px)
		}
	}

	@media (max-width: 767px) {
		.block-video .video-holder {
			max-width: 100%
		}
	}

	@media screen and (max-width: 420px) {
		.block-video .video-holder {
			margin-right: 0;
			max-width: 100%;
			min-width: 100%
		}
	}

	.block-video .player .embed-wrap {
		position: relative;
		padding-bottom: 56.25%;
		height: 0
	}

	.player-wrap:last-child {
		z-index: 0 !important
	}

	.block-video .player .player-wrap {
		width: 100%;
		height: auto;
		position: relative
	}

	.block-video .player .player-wrap__wrap {
		position: relative;
		width: 100%;
		height: 0;
		padding-bottom: 56.25%;
		cursor: pointer;
	}

	@media (max-width: 767px) {
		.block-video .player .player-wrap__wrap {
			padding-bottom: 56.25% !important;
		}
	}


	@media (min-width: 1025px) {
		.block-video .player .player-wrap__wrap:hover .player-wrap__btn {
			background-color: #8ab4f8;
		}
	}


	.block-video .player .player-wrap__pic {
		position: absolute;
		width: 100%;
		height: 100%;
		object-fit: cover;
	}

	.block-video .player .player-wrap__btn {
		position: absolute;
		top: 50%;
		left: 50%;
		transform: translate(-50%, -50%);
		width: 100px;
		height: 100px;
		background-color: rgba(0, 0, 0, 0.295);
		display: flex;
		align-items: center;
		justify-content: center;
		border-radius: 50%;
		transition: background-color 0.3s ease-in-out;
	}


	.block-video .player .player-wrap__btn-wrap {
		position: relative;
		width: 100%;
		height: 100%;
	}

	.block-video .player .player-wrap__btn img {
		position: absolute;
		top: 50%;
		left: 28%;
		transform: translateY(-50%);
		width: 60px;
		height: 60px;
		color: white;
	}

	@media (max-width:767px) {
		.block-video .player .player-wrap__btn {
			width: 50px;
			height: 50px;
		}

		.block-video .player .player-wrap__btn img {
			width: 30px;
			height: 30px;
		}
	}

	.block-video .player .player-wrap .poster {
		width: 100%;
		height: auto
	}

	.block-video .player .embed-wrap iframe,
	.block-video .player .player-wrap #kt_player,
	.block-video .player .player-wrap #kt_player_internal {
		position: absolute !important;
		left: 0 !important;
		top: 0 !important;
		width: 100% !important;
		height: 100% !important
	}

	.block-video .player .player-wrap #kt_player.is-fullscreen {
		position: fixed !important
	}

	.block-video .player .loading {
		display: block;
		text-align: center;
		font-size: 20px;
		font-weight: bold;
		line-height: 25px;
		color: #444444;
		padding: 50px 20px
	}

	.block-video .no-player {
		display: block;
		position: relative;
		overflow: hidden;
		background-color: #000
	}

	.block-video .no-player img {
		position: absolute;
		left: 0;
		top: 0;
		width: 100%;
		height: 100%;
		opacity: 0.2
	}

	.block-video .no-player .message {
		position: absolute;
		text-align: center;
		width: 95%;
		left: 50%;
		top: 50%;
		color: #fff;
		font-size: 2.4rem;
		font-weight: 500;
		line-height: 3.6rem;
		-webkit-transform: translate(-50%, -50%);
		transform: translate(-50%, -50%)
	}

	.block-video .no-player .message em {
		font-weight: bold
	}

	.block-video .no-player .message a {
		color: #276fdb;
		text-decoration: underline;
		-webkit-transition: color 0.3s;
		transition: color 0.3s
	}

	@media (min-width: 1025px) {
		.block-video .no-player .message a:hover {
			color: #fff
		}
	}

	.block-video .no-player .message form {
		display: block;
		padding: 20px 0 0 0
	}

	.block-video .no-player .btn-play {
		position: absolute;
		width: 100%;
		height: 100%;
		background: url("/player/skin/img/play_white.png") 50% 50% no-repeat
	}

	.block-video .sponsor {
		margin: 10px auto;
		max-width: 730px;
		text-align: center
	}

	.block-video .sponsor__und {
		width: calc(300px * 0.75);
		height: calc(250px * 0.75);
		overflow: hidden;
		margin: 0 auto
	}

	.block-video .sponsor__und iframe {
		transform: scale(0.75);
		transform-origin: top left
	}

	.block-video .sponsor #und_ban {
		min-height: 90px;
		background: #1a1a1a;
		border-radius: 4px
	}

	.block-video .sponsor .text {
		align-items: center;
		padding-top: 10px;
		text-align: center;
		font-size: 12px;
		line-height: 20px;
		margin-bottom: 0;
		justify-content: center;
	}

	.block-video .sponsor .text a {
		font-size: 12px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
		text-align: center;
		margin-top: 4px
	}

	.vote-wrapper {
		display: flex;
		align-items: center;
	}

	.sponsor a {
		display: block
	}

	.info-buttons {
		width: 100%;
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		-ms-flex-wrap: wrap;
		flex-wrap: wrap;
		padding: 0 24px;
		margin-bottom: 4px;
		background: #1a1a1a;
		min-height: 40px;
		padding-top: 5px;
		padding-bottom: 5px;
		justify-content: space-between
	}

	.info-buttons__download {
		color: #8ab4f8;
		transition: color 0.3s ease-in-out;
	}

	@media (min-width: 1025px) {
		.info-buttons__download:hover {
			color: white;
		}
	}


	.info-buttons #download-button {
		cursor: pointer;
		display: flex;
		align-items: center
	}

	.info-buttons #download-button .download-label {
		margin-left: 8px
	}

	@media screen and (max-width: 420px) {
		.info-buttons #download-button .download-label {
			display: none
		}
	}

	@media screen and (max-width: 1024px) {
		.info-buttons {
			padding-right: 16px;
			padding-left: 16px
		}
	}

	@media screen and (max-width: 420px) {
		.info-buttons {
			padding-right: 8px;
			padding-left: 8px
		}
	}

	@media (min-width: 1025px) {
		#download-button:hover {
			color: #fff
		}

		#download-button:hover .download-icon path {
			fill: #fff
		}
	}



	.tab-content {
		background: transparent
	}

	.tab-content .headline {
		padding: 0;
		margin: 0 0 12px
	}
	.block-details .item a {
		display: inline-block;
		color: #8ab4f8;
		font-size: 14px;
		line-height: 20px;
		margin: 0 4px 4px 0;
		transition: color 0.3s ease-in-out;
		background: #1a1a1a;
		padding: 0 8px;
		border-radius: 4px;
		align-items: center;
		font-weight: 600;
		font-size: 14px;
		line-height: 24px;
		color: rgba(255, 255, 255, 0.47);
		transition: color 0.3s ease-in-out;
		position: relative;
		top: 2px;
	}
	@media (max-width: 767px) {
		.block-details .item a {
			font-size: 15px;
		}
	}

	.block-details .item a.open {
		background: #353535;
		display: none;
	}

	@media (min-width: 1025px) {
		.block-details .item a:hover {
			color: #fff
		}
	}

	.block-details .hidden_tags {
		max-height: 30px;
		overflow: hidden;
	}

	@media (max-width: 767px) {
		.block-details .hidden_tags {
			max-height: 58px;
		}
	}

	.block-details .hidden_tags.show {
		max-height: 999px;
	}

	.block-details .hidden_tags.show a {
		display: inline-block !important;
	}


	.block-details .item {
		color: rgba(255, 255, 255, 0.47);
		margin-bottom: 8px;
		display: block;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		display: flex;
		align-items: center;
		justify-content: flex-start;
		flex-wrap: wrap;
	}

	.block-details .item span {
		color: rgba(255, 255, 255, 1);
		font-weight: 600;
		font-size: 14px;
		line-height: 1.2;
		margin: 0 5px 0 0;
		position: relative
	}

	.block-details .item span em {
		color: rgba(255, 255, 255, 0.7);
		font-weight: 600;
		font-size: 14px;
		margin-left: 3px;
		padding: 0
	}

	.block-details .item:last-child {
		{{* margin: 0 *}}
	}

	.list-sort {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		-ms-flex-wrap: wrap;
		flex-wrap: wrap;
		margin: 0 0 2rem
	}

	.list-sort li {
		font-weight: 600;
		font-size: 20px;
		line-height: 20px
	}

	.list-sort li:last-child {
		margin: 0
	}

	.related-videos {
		width: 100%;
		margin-bottom: 40px;
		margin-top: 20px;
		/* padding-bottom: 40px; */
		position: relative;
	}

	/* .related-videos .pagination {
	  position: absolute;
	  bottom: 0;
	  left: 0;
	  width: 100%;
	} */

	@media screen and (max-width: 420px) {
		.related-videos .margin-fix {
			margin: -10px 0 0 -10px
		}
	}

	@media screen and (max-width: 420px) {
		.related-videos .list-videos .item {
			margin: 10px 0 0 10px;
			width: calc(50% - 10px)
		}
	}

	.related-videos .list-sort a,
	.related-albums .list-sort a,
	.related-videos .list-sort span,
	.related-albums .list-sort span {
		display: block;
		position: relative
	}

	.related-videos .list-sort span,
	.related-albums .list-sort span {
		color: #fff
	}

	@media (min-width: 1025px) {

		.related-videos .list-sort a:hover,
		.related-albums .list-sort a:hover {
			color: #fff;
		}

		.related-videos .list-sort a:hover::before,
		.related-albums .list-sort a:hover::before {
			width: 100%
		}
	}



	.rating-container {
		display: -webkit-box;
		display: -ms-flexbox;
		display: flex;
		-webkit-box-align: center;
		-ms-flex-align: center;
		align-items: center;
		margin-right: 32px
	}

	@media screen and (max-width: 1024px) {
		.rating-container {
			margin-right: 8px
		}
	}

	.rating-container .views {
		margin-left: 32px;
		position: relative
	}

	@media screen and (max-width: 420px) {
		.rating-container .views {
			margin-left: 14px;
			padding-left: 20px
		}

		.rating-container .views span {
			display: none
		}

		.rating-container .views:before {
			font-family: "icon" !important;
			position: absolute;
			top: calc(50% + 1px);
			left: 0;
			-webkit-transform: translateY(-50%);
			transform: translateY(-50%);
			line-height: 1;
			z-index: 1;
			font-size: 14px;
			color: rgba(255, 255, 255, 0.47);
			content: "\e901";
			font-weight: normal;
			-webkit-transition: color 0.3s;
			transition: color 0.3s
		}
	}

	.rate-dislike,
	.rate-like {
		font-size: 0;
		line-height: 0;
		overflow: hidden;
		width: 20px;
		height: 20px;
		font-family: "icon" !important;
		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		position: relative
	}

	@media screen and (max-width: 420px) {

		.rate-dislike,
		.rate-like {
			width: 14px
		}
	}

	.rate-like {
		margin: 0 8px 0 0
	}

	@media screen and (max-width: 420px) {
		.rate-like {
			margin: 0 4px 0 0
		}
	}

	.rate-dislike {
		margin: 0 8px 0 20px
	}

	@media screen and (max-width: 420px) {
		.rate-dislike {
			margin: 0 4px 0 14px
		}
	}

	.rate-dislike:before,
	.rate-like:before {
		position: absolute;
		top: 50%;
		left: 50%;
		-webkit-transform: translate(-50%, -50%);
		transform: translate(-50%, -50%);
		z-index: 1;
		font-size: 14px;
		color: rgba(255, 255, 255, 0.47);
		content: "\e900";
		-webkit-transition: color 0.3s;
		transition: color 0.3s
	}

	.rate-dislike:before {
		-webkit-transform: translate(-50%, -50%) rotate(180deg);
		transform: translate(-50%, -50%) rotate(180deg)
	}

	.rate-like.disabled,
	.rate-dislike.voted,
	.rate-dislike.disabled,
	.rate-like.voted {
		pointer-events: none
	}

	@media (min-width: 1025px) {
		.rate-dislike:hover::before {
			color: red;
		}

		.rate-like:hover::before {
			color: #4ca34c;
		}
	}



	/* .video-header {
	  display: none
	} */

	.video-header {
		display: flex;
		flex-direction: column;
		align-items: center;
		width: 100%
	}

	.video-header .text {
		text-align: center;
		font-weight: 600;
		font-size: 12px;
		line-height: 20px;
		margin: 4px 0;
		justify-content: center
	}

	.video-header .text a {
		color: rgba(255, 255, 255, 0.47);
	}

	.block-video {
		flex-wrap: wrap
	}

	.block-video .video-holder {
		max-width: 100%
	}

	div.V0jEx {
		position: fixed;
		top: 0;
		left: 0;
		width: 100%;
		height: 100vh;
		background: rgba(0, 0, 0, 0.66)
	}

	.jwplayer .jw-wrapper .jw-controls .jw-icon:after {
		content: "";
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%
	}

	.video-slider-wrap {
		max-width: 100%;
		width: 100%;
		position: relative
	}

	@media (max-width: 1040px) {
		.video-slider-wrap {
			margin-top: 5px
		}
	}

	.videos-slider {
		width: 100%;
		overflow-x: scroll;
		display: flex;
		height: min-content;
		position: relative;
		z-index: 10;
		padding-bottom: 10px
	}

	.videos-slider {
		padding-bottom: 0
	}

	@media (max-width: 1040px) {
		.videos-slider__nav {
			position: absolute;
			top: -45px;
			right: 0;
			display: flex
		}
	}

	.videos-slider__btn {
		display: flex;
		position: relative;
		z-index: 10;
		display: flex;
		background: none;
		border: none;
		align-items: center;
		justify-content: center;
		color: #fff;
		font-size: 0px;
		cursor: pointer
	}

	@media (min-width: 1040px) {
		.videos-slider__btn {
			position: absolute;
			top: 50%;
			transform: translateY(-40px);
			padding: 0;
			background: rgba(0, 0, 0, 0.66);
			border-radius: 4px
		}
	}

	@media (min-width: 1040px) {
		.videos-slider__btn:first-child {
			margin-left: 5px
		}

		.videos-slider__btn:last-child {
			right: 0;
			margin-right: 5px
		}
	}

	.videos-slider__btn:disabled {
		opacity: .3;
		cursor: not-allowed
	}

	.videos-slider .item {
		margin-right: 10px
	}

	.videos-slider .item:last-child {
		width: calc(100% / 4 - 10px);
		margin-right: 0;
	}

	.videos-slider.is-loaded .item {
		opacity: 1
	}

	.videos-slider__more {
		display: block;
		width: 100%;
		padding-bottom: 56.25%;
		background: #1a1a1a;
		border-radius: 5px;
		position: relative
	}

	.videos-slider__more SPAN {
		position: absolute;
		top: 50%;
		transform: translateY(-50%);
		color: #FFF;
		text-align: center;
		display: block;
		width: 100%;
		font-weight: bold
	}

	.videos-slider::-webkit-scrollbar {
		height: 5px
	}

	.videos-slider::-webkit-scrollbar-track {
		border-radius: 5px
	}

	.videos-slider::-webkit-scrollbar-thumb {
		background: #8ab4f8;
		border-radius: 5px
	}

	.videos-slider {
		scrollbar-width: none
	}

	.videos-slider::-webkit-scrollbar {
		display: none
	}

	.scrollbar {
		width: 200px;
		height: 6px;
		margin: 10px auto 0 auto;
		padding-right: 15px;
		background: #202020;
		display: none
	}

	.scrollbar {
		display: block
	}

	.scrollbar-thumb {
		width: 15px;
		height: 100%;
		position: relative;
		cursor: pointer
	}

	.scrollbar-thumb:before {
		content: "";
		height: 3px;
		width: 100%;
		position: absolute;
		top: 50%;
		transform: translateY(-50%);
		background: #8ab4f8;
		border-radius: 5px
	}

	:root {
		--player-color: #1a1a1a;
		--swiper-theme-color: #1a1a1a;
	}

	.jwplayer .jw-controlbar .jw-controls-logo {
		width: 38px !important;
		max-height: 20px !important
	}

	.jwplayer .jw-controlbar .jw-controls-logo .jw-icon {
		max-height: 20px
	}

	.thumb-404 {
		padding-bottom: calc(56.26% + 35px);
		position: relative
	}

	.thumb-404__wrapper {
		position: absolute;
		align-items: center;
		justify-content: center;
		display: flex;
		flex-direction: column;
		width: 100%;
		height: 100%
	}

	.thumb-404__code {
		min-height: 59px;
		max-height: 59px;
		margin-bottom: 4px;
		margin-top: 35px
	}

	@media (max-width: 420px) {
		.thumb-404__code {
			margin-top: 0
		}
	}

	.thumb-404__desc {
		display: flex;
		flex-direction: column
	}

	@media (max-width: 420px) {
		.thumb-404__desc {
			max-width: none;
			margin: 0;
			align-items: center
		}
	}

	.thumb-404__desc h1 {
		font-size: 20px;
		line-height: 32px;
		color: rgba(255, 255, 255, 0.9);
		margin-bottom: 16px
	}

	.thumb-404 .btn-accent {
		justify-content: center;
		min-height: 40px
	}

	.list-categories {
		display: flex;
		flex-direction: column
	}

	.list-categories__row {
		display: flex;
		margin-bottom: 20px
	}

	.list-categories__row--letter {
		min-width: 40px;
		max-width: 40px;
		height: 40px;
		display: flex;
		align-items: center;
		justify-content: center;
		border: 1px solid #313131;
		margin-right: 20px;
		color: white;
		text-transform: capitalize
	}

	@media screen and (max-width: 1024px) {
		.list-categories__row--letter {
			margin-right: 12px
		}
	}

	.list-categories__row--list {
		display: flex;
		flex-wrap: wrap;
		padding-top: 8px
	}

	.list-categories .item {
		background: #1a1a1a;
		padding: 0 8px;
		margin: 0 8px 8px 0;
		height: 24px;
		border-radius: 4px;
		display: flex;
		align-items: center;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
		transition: color 0.3s ease-in-out;
	}

	@media (min-width: 1025px) {
		.list-categories .item:hover {
			color: #fff
		}
	}



	.headline-categories {
		justify-content: flex-start;
		margin-bottom: 30px
	}

	.headline-categories #categories-search {
		background: white;
		color: black;
	}

	#categories-search::placeholder {
		transition: color 0.3s ease-in-out;
	}

	#categories-search:hover::placeholder {
		color: black;
	}

	.headline-categories .search {
		max-width: 240px;
		margin-left: 15px
	}

	.list-models .margin-fix {
		margin: -10px 0 0 -10px
	}

	.list-models.image-slider1 .margin-fix {
		margin-left: 0;
	}

	@media (min-width: 861px) {
		.list-models .item {
			width: calc(100%/5 - 10px);
		}

		.list-models.image-slider1 .item {
			width: calc(100%/5 - 10px) !important;
		}
	}

	@media (max-width: 860px) {
		.list-models .item {
			width: calc(100%/3 - 10px);
		}

		.list-models.image-slider1 .item {
			width: calc(100%/3 - 10px) !important;
		}
	}

	@media (max-width: 580px) {
		.list-models .item {
			width: calc(100%/2.5 - 10px);
			width: calc(50% - 10px);
		}

		.list-models.image-slider1 .item {
			width: calc(100%/2.5 - 10px) !important;
			min-width: calc(100%/2.5 - 10px) !important;
		}
	}


	@media (max-width: 450px) {
		.list-models .item {
			width: calc(50% - 10px);
			width: calc(100% - 10px);
			margin: 10px 0 0 10px !important;
		}
	}

	.list-models .img {
		padding-bottom: 118%
	}

	.static-page {
		padding-top: 32px
	}

	.static-page__title {
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		color: #fff;
		margin-bottom: 12px
	}

	.static-page p {
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
	}

	.static-page h2 {
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		margin-bottom: 8px;
		color: #fff;
		margin-top: 12px
	}

	.static-page h3 {
		font-weight: 600;
		font-size: 16px;
		line-height: 20px;
		color: #fff;
		margin-top: 12px
	}

	.static-page ul {
		list-style: unset;
		padding-left: 16px;
		margin: 8px
	}

	.static-page ul li {
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(255, 255, 255, 0.47);
	}

	.static-page a {
		color: #8ab4f8;
		transition: color 0.3s ease-in-out;
	}

	@media (min-width: 1025px) {
		.static-page a:hover {
			color: white;
		}
	}


	.block-model {
		padding: 12px 0;
		border-bottom: 1px solid #393939;
		display: flex
	}

	.block-model .country {
		width: 40px;
		margin-left: 20px;
		display: flex;
		align-items: center
	}

	.block-model .country img {
		max-width: 100%;
		min-width: 100%;
		max-height: 30px
	}

	.block-model__info {
		display: flex;
		justify-content: center;
		flex-direction: column
	}

	.block-model__info h2 {
		color: #fff;
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		margin-bottom: 4px
	}

	.block-model .img {
		display: block;
		margin-right: 20px;
		height: 100px;
		width: 100%;
		max-width: 85px;
		position: relative;
		border-radius: 4px;
		overflow: hidden;
	}

	.block-model .img a {
		display: block;
		width: 100%;
		position: absolute;
		top: 0;
		left: 0;
		bottom: 0;
		right: 0;
		width: 100%;
		height: 100%;
		z-index: 1
	}

	.block-model .img span,
	.block-model .img img {
		position: absolute;
		top: 0;
		left: 0;
		bottom: 0;
		right: 0;
		width: 100%;
		height: 100%;
		z-index: 1
	}

	.block-model .img a img {
		position: inherit;
		left: inherit;
		right: inherit;
		top: inherit;
		bottom: inherit;
		display: block;
		width: 100%
	}

	.block-model .img .no-thumb {
		font-size: 0;
		line-height: 0;
		background-size: 6rem;
		width: 100%;
		padding-bottom: 71.42%;
		display: block;
		position: inherit;
		position: absolute;
		height: 100%;
		padding: 0;
		font-size: 12px;
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.block-channel {
		padding: 12px 0;
		border-bottom: 1px solid rgba(255, 255, 255, 0.05);
		display: flex
	}

	.block-channel .channel-link {
		color: #8ab4f8;
		display: flex;
		align-items: center;
		margin-left: 12px;
		font-size: 16px
	}

	.block-channel .img {
		position: relative;
		min-width: 252px;
		max-width: 252px;
		margin-right: 20px;
		display: flex;
		min-height: 140px;
		max-height: 140px;
		float: left;
		background-color: #303038
	}

	.block-channel .img a {
		display: inline-block;
		width: 100%
	}

	.block-channel .img img {
		display: block;
		width: 100%
	}

	.block-channel .img .no-thumb {
		display: flex;
		width: 100%;
		height: 100px;
		color: white;
		align-items: center;
		justify-content: center
	}

	.block-channel .channel-info {
		display: flex;
		justify-content: center;
		flex-direction: column
	}

	.block-channel .channel-info h2 {
		color: #fff;
		font-weight: 600;
		font-size: 20px;
		line-height: 20px;
		margin-bottom: 4px
	}

	.page-upload {
		padding-bottom: 80px
	}

	.page-upload .form-upload-holder {
		max-width: 652px;
		margin: auto;
		width: 100%
	}

	.page-upload .form-upload-holder .icon-upload {
		height: 216px;
		width: 100%;
	}

	@font-face {
		font-family: 'icon';
		src: url('/img/fonts/icon.eot?5c9w2k');
		src: url('/img/fonts/icon.eot?5c9w2k#iefix') format('embedded-opentype'),
			url('/img/fonts/icon.ttf?5c9w2k') format('truetype'),
			url('/img/fonts/icon.woff?5c9w2k') format('woff'),
			url('/img/fonts/icon.svg?5c9w2k#icon') format('svg');
		font-weight: normal;
		font-style: normal;
		font-display: block;
	}

	[class^="icon-"],
	[class*=" icon-"] {
		/* use !important to prevent issues with browser extensions that change fonts */
		font-family: 'icon' !important;
		speak: never;
		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;

		/* Better Font Rendering =========== */
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
	}

	.icon-upload::before {
		content: "\e905";
	}

	.icon-filter:before {
		content: "\e904";
	}

	.icon-camera:before {
		content: "\e902";
	}

	.icon-down:before {
		content: "\e903";
	}

	.icon-like:before {
		content: "\e900";
	}

	.icon-eye:before {
		content: "\e901";
	}

	.lock {
		overflow-y: hidden;
	}

	.center-spot {
		display: none;
	}

	.video-header {
		display: none;
		padding-top: 10px;
	}

	@media (max-width: 767px) {

		.s-list.custom,
		.sponsor-advertisement {
			display: none;
		}

		.s-container.custom {
			justify-content: center;
		}

		.video-header,
		.center-spot {
			display: flex;
			justify-content: center;
		}

	}

	#dl25q span {
		cursor: pointer
	}

	#dl25q a {
		color: #EF39A7;
		margin-left: 10px;
		font-weight: bold
	}

	#dl25q.is-active {
		color: #0de779;
		cursor: pointer;
		font-weight: bold;
	}

	#login_wrap {
		position: fixed;
		top: 0;
		left: 0;
		z-index: 2;
		width: 100%;
		height: 100%;
		background: #00000080;
		font-size: 13px;
		text-align: right;
		color: #ccc
	}

	#login_form {
		position: absolute;
		top: 50%;
		left: 50%;
		transform: translate(-50%, -50%);
		background: #28282f;
		border-radius: 4px;
		padding: 10px;
		border: 2px outset #EF39A7
	}

	#login_form input {
		background: #141417;
		border: 0;
		color: #fff;
		border-radius: 4px;
		padding: 5px 16px;
		margin-bottom: 5px;
		font-size: 14px;
		height: 30px;
	}

	#login_form button {
		background: #EF39A7;
		align-items: center;
		height: 30px;
		padding: 0 14px;
		font-weight: 600;
		color: #fff;
		border-radius: 4px;
		outline: none;
		-webkit-appearance: none;
		-moz-appearance: none;
		border: none;
		cursor: pointer;
	}

	#login_form button:hover {
		background: #b80c74;
	}

	#login_form b {
		color: #EF39A7
	}

	#login_form img {
		width: 32px;
		height: 32px;
		margin: 0 5px 5px 0;
	}

	#login_form .pwcb {
		display: block;
		text-align: center
	}

	iframe {
		border: 0;
	}

	.video-holder .player {
		position: relative;
	}

	.player-slider {
		position: absolute;
		bottom: 0;
		left: 0;
		width: 100%;
	}



	.player-card {
		position: relative;
		display: block;
		min-height: 100px;
		min-width: 175px;
		width: 100%;
		height: 100%;
		background-color: grey;
	}

	.player-card.more {
		display: flex;
		align-items: center;
		justify-content: center;
	}

	.player-card:hover .player-card__title,
	.player-card:hover .player-card__time,
	.player-card:hover .player-card__effect {
		opacity: 1;
	}

	.player-card__more {
		display: flex;
		font-size: 14px;
		color: white;
	}

	.player-card__more svg {
		width: 20px;
		margin-left: 10px;
	}

	.player-card__pic {
		position: relative;
		width: 100%;
		height: 100%;
		min-height: 100px;
		min-width: 175px;
		padding-bottom: calc((216px/384px)*100%);
	}

	.player-card__img {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		object-fit: cover;
	}

	.player-card__title {
		position: absolute;
		top: 10px;
		left: 10px;
		font-size: 12px;
		max-width: 155px;
		height: 30px;
		color: white;
		display: -webkit-box;
		-webkit-line-clamp: 2;
		-webkit-box-orient: vertical;
		overflow: hidden;
		text-overflow: ellipsis;
		opacity: 0;
		transition: opacity 0.2s linear;
		z-index: 2;
	}

	.player-card__time {
		display: inline-block;
		position: absolute;
		padding: 2px 4px;
		bottom: 10px;
		right: 10px;
		background-color: black;
		color: white;
		font-size: 10px;
		border-radius: 2px;
		max-width: min-content;
		width: 100%;
		opacity: 0;
		transition: opacity 0.2s linear;
		z-index: 2;
	}

	.player-card__effect {
		position: absolute;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
		min-height: 100px;
		min-width: 175px;
		background: linear-gradient(black, transparent);
		opacity: 0;
		transition: opacity 0.2s linear;
		z-index: 1;
	}

	.player-slider {
		background-color: #1a1a1a;
		z-index: -3;
		opacity: 0;
	}

	.player-slider.show {
		opacity: 1;
		z-index: 2;
	}

	@media (max-width:560px) {
		.player-slider {
			display: none;
		}
	}

	.slider {
		position: relative;
		padding: 0 30px;

	}

	.slider-head {
		padding: 5px 0;
		display: flex;
		align-items: center;
		justify-content: space-between;
	}

	.slider-head__title {
		color: white;
		font-size: 14px;
	}

	.slider-head__close {
		padding: 5px 0 5px 5px;
		background-color: transparent;
		border: 0;
		cursor: pointer;
	}

	.slider-head__close svg {
		width: 15px;
		height: 15px;
	}

	.swiper-button-next.swiper-button-disabled,
	.swiper-button-prev.swiper-button-disabled {
		opacity: 0;
		cursor: auto;
		pointer-events: none;
	}

	.swiper-button-next::after,
	.swiper-button-prev::after {
		content: '';
	}

	.swiper-button-next,
	.swiper-button-prev {
		width: 40px;
		height: 40px;
		border-radius: 50%;
		color: white;
		top: 56%;
		/* transform: translateY(-50%); */
		color: white;
		font-size: 12px;
		background-color: #1a1a1a;
		box-shadow: 10px 10px 24px rgba(0, 0, 0, 0.06);
		transition: all 0.3s ease-in-out;
		z-index: 20;

		@media (max-width: 1550px) {
			display: none;
		}
	}

	.list-models .swiper-button-next,
	.list-models .swiper-button-prev {
		top: calc(50% + 7px);
		transform: translateY(-50%);
	}

	.swiper-button-next {
		right: 20px;
		left: auto;
	}

	.swiper-button-prev {
		left: 20px;
		right: auto;
	}

	.swiper-scrollbar {
		border-radius: 0;
		height: 50px;
		width: 400px;
		background: rgb(255, 255, 255, 0.47);
	}

	.swiper-horizontal>.swiper-scrollbar {
		position: absolute;
		left: 0;
		bottom: 10px;
		z-index: 50;
		height: 5px;
		width: 100%;
	}

	.swiper-scrollbar-drag {
		background: rgb(255, 255, 255);
	}

	@media (min-width: 1025px) {

		.swiper-button-next:hover,
		.swiper-button-prev:hover {
			background-color: #8ab4f8;
		}
	}

	.image-slider .swiper {
		padding-bottom: 0;
	}

	.image-slider__wrapper {
		padding-bottom: 30px;
	}

	.primary ul li a:hover {
		color: rgba(255, 255, 255, 0.6) !important;
	}

	.noty_layout_mixin,
	#noty_layout__topRight {
		position: fixed;
		margin: 0;
		padding: 0;
		z-index: 9999999;
		transform: translateZ(0) scale(1, 1);
		backface-visibility: hidden;
		-webkit-font-smoothing: subpixel-antialiased;
		filter: blur(0);
		-webkit-filter: blur(0);
		max-width: 90%;
	}

	#noty_layout__topRight {
		top: 20px;
		right: 20px;
		width: 280px;
		transform: translateX(300px);
		opacity: 0;
		visibility: hidden;
		transition: transform .3s, opacity .3s, visibility .3s;
	}

	#noty_layout__topRight.show {
		transform: translateX(0);
		opacity: 1;
		visibility: visible;
	}

	.noty_bar {
		-webkit-backface-visibility: hidden;
		-webkit-transform: translate(0, 0) translateZ(0) scale(1, 1);
		transform: translate(0, 0) scale(1, 1);
		-webkit-font-smoothing: subpixel-antialiased;
		overflow: hidden;
	}

	.noty_close_with_click {
		cursor: pointer;
	}

	.noty_theme__mint.noty_bar {
		margin: 4px 0;
		overflow: hidden;
		border-radius: 2px;
		position: relative;
	}

	.noty_theme__mint.noty_type__error,
	.noty_theme__mint.noty_type__info,
	.noty_theme__mint.noty_type__information,
	.noty_theme__mint.noty_type__success {
		background-color: #202020;
		color: #fff;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
	}

	.noty_theme__mint.noty_bar .noty_body {
		padding: 0 20px;
		font-size: 14px;
		height: 58px;
		display: flex;
		align-items: center;
	}

	.video-js {
		position: absolute !important;
		top: 0;
		left: 0;
		width: 100%;
		height: 100%;
	}

	.video-js .vjs-big-play-button {
		position: absolute !important;
		top: 50% !important;
		left: 50% !important;
		transform: translate(-50%, -50%) !important;
		width: 100px !important;
		height: 100px !important;
		background: rgba(50, 50, 50, 0.3) !important;
		display: flex !important;
		align-items: center !important;
		justify-content: center !important;
		border-radius: 50% !important;
		border: none !important;
		transition: background-color 0.3s ease-in-out !important;
	}

	.video-js:hover .vjs-big-play-button {
		background-color: #8ab4f8 !important;
	}

	.video-js .vjs-big-play-button span {
		background: url(/img/play.png);
		width: 60px;
		height: 60px;
		background-size: 60px;
		background-repeat: no-repeat;
		background-position: center;
		transform: translateX(5px);
	}

	.vjs-error .vjs-big-play-button,
	.vjs-error .vjs-loading-spinner {
		display: none !important;
	}

	.video-js .vjs-big-play-button span::before {
		display: none;
	}

	.fancybox-inner {
		background-color: #1a1a1a;
		padding: 15px;
		color: #fff;
	}

	.video-js.vjs-playing .vjs-big-play-button {
		display: none !important;
	}

	.empty-content {
		color: #fff;
		font-size: 14px;
		line-height: 1.2;
		margin: 10px;
	}

	.related-videos .box {
		margin: 0 0 10px;
	}

	.related-video-models+.related-video-cs .margin-fix .item:nth-child(n+9) {
		display: none;
	}

	.field-error {
		font-size: 12px;
		margin: 0 0 5px;
		color: red;
	}

	@media screen and (max-width: 1024px) {
		.navigation .primary a.link_img {
			position: relative;
		}

		.navigation .primary a.link_img img {
			position: absolute;
			left: -28px;
			top: 50%;
			transform: translateY(-50%);
		}
	}

	.vjs-poster {
		left: 50% !important;
		right: auto !important;
		transform: translateX(-50%) !important;
	}

	.video-js .vjs-menu-button-inline.vjs-slider-active,
	.video-js .vjs-menu-button-inline:focus,
	.video-js .vjs-menu-button-inline:hover,
	.video-js.vjs-no-flex .vjs-menu-button-inline {
		width: 10em
	}

	.video-js .vjs-controls-disabled .vjs-big-play-button {
		display: none !important
	}

	.video-js .vjs-control {
		width: 3em
	}

	.video-js .vjs-menu-button-inline:before {
		width: 1.5em
	}

	.vjs-menu-button-inline .vjs-menu {
		left: 3em
	}

	.vjs-paused.vjs-has-started.video-js .vjs-big-play-button,
	.video-js.vjs-ended .vjs-big-play-button,
	.video-js.vjs-paused .vjs-big-play-button {
		display: block
	}

	.video-js .vjs-load-progress div,
	.vjs-seeking .vjs-big-play-button,
	.vjs-waiting .vjs-big-play-button {
		display: none !important
	}

	.video-js .vjs-load-progress {
		background: rgba(255, 255, 255, 0.4) !important;
	}

	.video-js .vjs-mouse-display:after,
	.video-js .vjs-play-progress:after {
		padding: 0 .4em .3em !important
	}

	.video-js.vjs-ended .vjs-loading-spinner {
		display: none;
	}

	.video-js.vjs-ended .vjs-big-play-button {
		display: block !important;
	}

	.video-js *,
	.video-js:after,
	.video-js:before {
		box-sizing: inherit;
		font-size: inherit;
		color: inherit;
		line-height: inherit
	}

	.video-js.vjs-fullscreen,
	.video-js.vjs-fullscreen .vjs-tech {
		width: 100% !important;
		height: 100% !important
	}

	.video-js {
		font-size: 14px;
		overflow: hidden
	}

	.video-js .vjs-control {
		color: inherit
	}

	.video-js .vjs-menu-button-inline:hover,
	.video-js.vjs-no-flex .vjs-menu-button-inline {
		width: 8.35em
	}

	.video-js .vjs-volume-menu-button.vjs-volume-menu-button-horizontal:hover .vjs-menu .vjs-menu-content {
		height: 3em;
		width: 6.35em
	}

	.video-js .vjs-control:focus:before,
	.video-js .vjs-control:hover:before {
		text-shadow: 0 0 1em #fff, 0 0 1em #fff, 0 0 1em #fff
	}

	.video-js .vjs-spacer,
	.video-js .vjs-time-control {
		display: -webkit-box;
		display: -moz-box;
		display: -ms-flexbox;
		display: -webkit-flex;
		display: flex;
		-webkit-box-flex: 1 1 auto;
		-moz-box-flex: 1 1 auto;
		-webkit-flex: 1 1 auto;
		-ms-flex: 1 1 auto;
		flex: 1 1 auto
	}

	.video-js .vjs-time-control {
		-webkit-box-flex: 0 1 auto;
		-moz-box-flex: 0 1 auto;
		-webkit-flex: 0 1 auto;
		-ms-flex: 0 1 auto;
		flex: 0 1 auto;
		width: auto
	}

	.video-js .vjs-time-control.vjs-time-divider {
		padding: 0;
		width: 0;
		min-width: 5px;
	}

	.video-js .vjs-time-control.vjs-time-divider div {
		width: 100%;
		text-align: center
	}

	.video-js .vjs-time-control.vjs-current-time {
		margin-left: 10px;
		padding-left: 0;
	}

	.video-js .vjs-time-control .vjs-current-time-display,
	.video-js .vjs-time-control .vjs-duration-display {
		width: 100%
	}

	.video-js .vjs-time-control .vjs-current-time-display {
		text-align: right
	}

	.video-js .vjs-time-control .vjs-duration-display {
		text-align: left
	}

	.video-js .vjs-play-progress:before,
	.video-js .vjs-progress-control .vjs-play-progress:before,
	.video-js .vjs-remaining-time,
	.video-js .vjs-volume-level:after,
	.video-js .vjs-volume-level:before,
	.video-js.vjs-live .vjs-time-control.vjs-current-time,
	.video-js.vjs-live .vjs-time-control.vjs-duration,
	.video-js.vjs-live .vjs-time-control.vjs-time-divider,
	.video-js.vjs-no-flex .vjs-time-control.vjs-remaining-time {
		display: none
	}

	.video-js.vjs-no-flex .vjs-time-control {
		display: table-cell;
		width: 4em
	}

	.video-js .vjs-progress-control {
		position: absolute;
		left: 0;
		right: 0;
		width: 100%;
		padding: 7px 12px;
		height: 17px;
		top: -17px;
	}

	.video-js .vjs-progress-control .vjs-load-progress,
	.video-js .vjs-progress-control .vjs-play-progress,
	.video-js .vjs-progress-control .vjs-progress-holder {
		height: 100%
	}

	.video-js .vjs-progress-control .vjs-progress-holder {
		margin: 0;
		background-color: rgba(255, 255, 255, 0.2) !important;
	}

	.video-js .vjs-control-bar {
		-webkit-transition: -webkit-transform .1s ease 0s;
		-moz-transition: -moz-transform .1s ease 0s;
		-ms-transition: -ms-transform .1s ease 0s;
		-o-transition: -o-transform .1s ease 0s;
		transition: transform .1s ease 0s;
		height: 42px;
		padding-top: 4px;
	}

	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-active .vjs-control-bar,
	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-inactive .vjs-control-bar,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-active .vjs-control-bar,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-inactive .vjs-control-bar,
	.video-js.vjs-has-started.vjs-playing.vjs-user-inactive .vjs-control-bar {
		visibility: visible;
		opacity: 1;
		-webkit-backface-visibility: hidden;
		-webkit-transform: translateY(3em);
		-moz-transform: translateY(3em);
		-ms-transform: translateY(3em);
		-o-transform: translateY(3em);
		transform: translateY(3em);
		-webkit-transition: -webkit-transform 1s ease 0s;
		-moz-transition: -moz-transform 1s ease 0s;
		-ms-transition: -ms-transform 1s ease 0s;
		-o-transition: -o-transform 1s ease 0s;
		transition: transform 1s ease 0s
	}

	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-active .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-inactive .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-active .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-inactive .vjs-progress-control,
	.video-js.vjs-has-started.vjs-playing.vjs-user-inactive .vjs-progress-control {
		height: .25em;
		top: -.25em;
		pointer-events: none;
		-webkit-transition: height 1s, top 1s;
		-moz-transition: height 1s, top 1s;
		-ms-transition: height 1s, top 1s;
		-o-transition: height 1s, top 1s;
		transition: height 1s, top 1s
	}

	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-active.vjs-fullscreen .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-paused.vjs-user-inactive.vjs-fullscreen .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-active.vjs-fullscreen .vjs-progress-control,
	.video-js.not-hover.vjs-has-started.vjs-playing.vjs-user-inactive.vjs-fullscreen .vjs-progress-control,
	.video-js.vjs-has-started.vjs-playing.vjs-user-inactive.vjs-fullscreen .vjs-progress-control {
		opacity: 0;
		-webkit-transition: opacity 1s ease 1s;
		-moz-transition: opacity 1s ease 1s;
		-ms-transition: opacity 1s ease 1s;
		-o-transition: opacity 1s ease 1s;
		transition: opacity 1s ease 1s
	}

	.video-js.vjs-live .vjs-live-control {
		margin-left: 1em
	}

	.video-js .vjs-big-play-button {
		border: none;
		border-radius: 50%;
		background-color: rgba(0, 0, 0, .45);
		color: #fff;
		-webkit-transition: border-color .4s, outline .4s, background-color .4s;
		-moz-transition: border-color .4s, outline .4s, background-color .4s;
		-ms-transition: border-color .4s, outline .4s, background-color .4s;
		-o-transition: border-color .4s, outline .4s, background-color .4s;
		transition: border-color .4s, outline .4s, background-color .4s
	}

	.video-js .vjs-menu-button-popup .vjs-menu {
		left: -3em
	}

	.video-js .vjs-menu-button-popup .vjs-menu .vjs-menu-content {
		background-color: transparent;
		width: 160px;
		left: auto;
		padding-bottom: 39px;
		right: 14px;
		bottom: 0;
	}

	.video-js .vjs-menu-button-popup .vjs-menu .vjs-menu-item,
	.video-js .vjs-menu-button-popup .vjs-menu .vjs-menu-title {
		background-color: #151b17;
		margin: .3em 0;
		padding: .5em;
		border-radius: .3em;
		padding: 10px !important;
		font-weight: 600;
		font-size: 14px !important;
		line-height: 1;
		margin: 0;
		border-radius: 0;
		text-align: left;
		left: auto;
		right: 68px;
		background: rgb(26 33 50);
		background: #313131;
		color: rgba(255, 255, 255, 0.8);
	}

	.video-js .vjs-menu-button-popup .vjs-menu .vjs-menu-item.vjs-selected {
		background-color: #8ab4f8 !important;
		color: #fff !important;
	}

	.video-js .vjs-menu-button-popup .vjs-menu .vjs-menu-item.vjs-selected:nth-child(2) {
		/*background: rgb(26 33 50);
		color: rgba(255, 255, 255, 0.8);*/
	}

	.video-js .vjs-big-play-button {
		background-color: rgba(0, 0, 0, 0.45);
		font-size: 3.5em;
		border-radius: 50%;
	}

	.video-js:hover .vjs-big-play-button,
	.video-js .vjs-big-play-button:focus,
	.video-js .vjs-big-play-button:active {
		background-color: rgba(36, 131, 213, 0.9)
	}

	.video-js .vjs-loading-spinner {
		border-color: rgba(36, 131, 213, 0.8)
	}

	.video-js .vjs-control-bar2 {
		background-color: #000000
	}

	.video-js .vjs-control-bar {
		background-color: transparent !important;
		color: #ffffff;
		padding: 2px 12px;
		order: 2;
		font-size: 14px
	}

	.video-js .vjs-play-progress,
	.video-js .vjs-volume-level {
		background-color: #8ab4f8
	}

	.video-js .vjs-control {
		order: 0;
	}

	.video-js .vjs-fullscreen-control {
		order: 1;
	}

	.video-js .vjs-volume-panel.vjs-volume-panel-vertical {
		width: 42px;
		z-index: 99999;
	}

	.video-js .vjs-volume-panel .vjs-volume-control.vjs-volume-vertical {
		transition: visibility 0s, opacity 0s, height 0s 0s, width 0s 0s, left 0s 0s, top 0s 0s;
	}

	.video-js .vjs-volume-panel:hover .vjs-volume-control.vjs-volume-vertical,
	.video-js .vjs-volume-panel:active .vjs-volume-control.vjs-volume-vertical,
	.video-js .vjs-volume-panel:focus .vjs-volume-control.vjs-volume-vertical,
	.video-js .vjs-volume-panel .vjs-volume-control:hover.vjs-volume-vertical,
	.video-js .vjs-volume-panel .vjs-volume-control:active.vjs-volume-vertical,
	.video-js .vjs-volume-panel .vjs-mute-control:hover~.vjs-volume-control.vjs-volume-vertical,
	.video-js .vjs-volume-panel .vjs-volume-control.vjs-slider-active.vjs-volume-vertical {
		left: -39px;
		z-index: 999999;
		background: transparent;
	}

	.vjs-volume-bar.vjs-slider-vertical {
		margin-top: 20px;
		margin-bottom: 0;
		height: calc(100% - 20px);
	}

	.more-pagination {
		display: none;
		padding: 10px 15px;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: rgba(0, 0, 0, 0.99);
		background-color: #8ab4f8;
		border-radius: 4px;
		margin: 2px 0 2px 3px;
		transition: box-shadow 0.2s linear;
		text-align: center;
	}

	.more-pagination i {
		transform: rotate(-90deg);
		display: inline-block;
		font-size: 7px;
		position: relative;
		top: -1px;
	}

	@media (max-width: 580px) {
		.item .img .duration {
			line-height: 18px;
		}

		.new_page .headline .more {
			display: none;
		}

		.new_page .more-pagination {
			display: block;
			margin: -10px auto 20px;
			max-width: 70%;
		}

		.new_page .hidden_thumbs .margin-fix .item:nth-child(n+9) {
			display: none;
		}

		.search_seo {
			padding: 20px 0;
		}
	}

	.search_seo {
		display: flex;
		flex-direction: column-reverse;
	}

	.search_seo .tags {
		margin-bottom: 0;
	}

	.content .content {
		padding-left: 0;
		padding-right: 0;
	}

	@media (max-width: 580px) {
		.item .models {
			display: none;
		}
	}

	.preview-progress {
		position: absolute;
		bottom: 0;
		left: 0;
		right: 0;
		height: 2px;
		background: #8ab4f8;
		z-index: 10;
		width: 0;
		transition: width 1.2s;
	}

	.preview-progress.full {
		width: 100%;
	}

	.img__swipe {
		display: none;
	}

	@media only screen and (max-width: 768px) {
		.img__swipe {
			display: block;
			background: url(/img/swipe-to-preview.png) no-repeat;
			width: 124px;
			height: 42px;
			background-size: 124px 42px;
			position: absolute;
			top: 50%;
			left: 50%;
			z-index: 2;
			transform: translate(-50%, -50%);
		}
	}

	.vjs-thumbnail {
		transform: scale(0.5);
		bottom: -47px;
	}

	@media only screen and (max-width: 768px) {
	.vjs-thumbnail {
		transform: scale(0.3);
		bottom: -65px;
	}

	}

	.swiper-slide .no-thumb.btn {
		color: #fff;
		background-color: #353535;
	}

	.swiper-slide .no-thumb.btn i {
		transform: rotate(-90deg);
		display: inline-block;
		font-size: 7px;
		position: relative;
		margin: 0 0 0 5px;
	}

	.lang-holder {
		position: relative;
	}

	.drop_lang {
		position: absolute;
		right: 0;
		top: 100%;
		background:#2d2c39;
		border:1px solid #2d2c39;
		padding: 3px 0;
		opacity: 0;
		overflow: hidden;
		visibility: hidden;
		transition: opacity 0.2s linear, visibility 0.2s linear;
	}

	@media screen and (max-width: 1024px) {
		.drop_lang {
			top: auto;
			bottom: 100%;
			z-index: 99999;
			right: 50%;
			transform: translateX(50%);
		}
	}

	.lang-holder.open .drop_lang {
		opacity: 1;
		visibility: visible;
	}

	.navigation .primary .drop_lang a {
		padding: 5px 5px 5px 10px;
		display: flex;
		align-items: center;
		justify-content: flex-start;
	}

	@media screen and (max-width: 1024px) {
		.navigation .primary .drop_lang a {
			padding: 2px 5px 2px 10px;
			display: flex;
			align-items: center;
			justify-content: flex-start;
		}
	}

	.navigation .primary .drop_lang a img {
		width: 20px;
		height: auto;
	}

	.open-lang {
		display: flex !important;
		align-items: center;
		justify-content: center;
		flex-wrap: nowrap;
		position: relative;
		text-transform: uppercase;
	}

	.open-lang .text {
		font-size: 15px;
	}

	.open-lang svg {
		width: 20px;
		height: 20px;
		fill: #fff;
		margin: 0 10px 0 0;
	}

	.open-lang img {
		width: 16px;
		position: absolute;
		left: 14px;
		top: 11px;
		top: 15px;
		margin-right: 0;
	}

	@media screen and (max-width: 1024px) {
		.open-lang img {
			left: 50%;
			transform: translateX(-23px);
		}
	}

	.open-lang i {
		font-size: 6px;
		margin: 0 0 0 5px;
		display: inline-block;
		position: relative;
		top: -1px;
		transform: rotate(0deg);
		transition: transform .3s;
	}

	.lang-holder.open .open-lang i {
		transform: rotate(180deg);
	}

	.cookiesBanner.hidden {
		display: none;
	}

	.cookiesBanner {
		background: rgb(18 18 18 / 90%);
		position: fixed;
		bottom: 0;
		left: 0;
		right: 0;
		height: 2.5rem;
		text-align: center;
		z-index: 1000;
		display: flex;
		justify-content: center;
		align-items: center;
	}

	.cookiesBanner .wrapper-cookies {
		display: flex;
		align-items: center;
	}

	.cookiesBanner .wrapper-cookies .description {
		max-width: 760px;
		color: #fff;
		margin-right: 0.5rem;
	}

	.orangeButton {
		border: 0;
		background: #8ab4f8;
		color: #000;
		border-radius: 5px;
		-moz-border-radius: 5px;
		-webkit-border-radius: 5px;
		-ms-border-radius: 5px;
		-o-border-radius: 5px;
		display: inline-block;
		font-family: inherit;
		margin: 0;
		padding: 5px 15px;
		cursor: pointer;
		position: relative;
		outline: 0 none;
		text-align: center;
		-webkit-appearance: none;
		-moz-appearance: none;
		-ms-appearance: none;
		-o-appearance: none;
		appearance: none;
		vertical-align: top;
		text-decoration: none;
		font-weight: 700;
	}

	.cookiesBanner .wrapper-cookies .okButton {
		margin-left: 1rem;
	}

	.cookiesBanner .wrapper-cookies .closeButton {
		margin-left: 2rem;
		background: 0 0;
		border: none;
		color: #b3b3b3;
		font-size: 24px;
		cursor: pointer;
	}

	.description a {
		color: #8ab4f8;
		text-decoration: underline;
	}

	@media screen and (max-width: 550px) {
		.cookiesBanner {
			height: 5rem;
		}

		.cookiesBanner .wrapper-cookies .closeButton {
			background: 0 0;
			border: none;
			color: #b3b3b3;
			opacity: .9;
			font-size: 24px;
			position: absolute;
			right: 0.5rem;
			bottom: 8rem;
		}

		.cookiesBanner .wrapper-cookies {
			display: flex;
			align-items: center;
			width: 92%;
		}
	}

	.load-more {
		text-align: center;
	}

	.load-more a {
		max-width: 300px;
		padding: 7px 15px;
		font-weight: 600;
		font-size: 14px;
		line-height: 20px;
		color: #000;
		background-color: #8ab4f8;
		border-radius: 4px;
		margin: 0 auto;
		transition: color 0.2s, background-color .2s;
		text-align: center;
		display: flex;
		align-items: center;
		justify-content: center;
		flex-wrap: nowrap;
	}

	@media screen and (min-width: 1024px) {
		.load-more a:hover {
			background-color: #1a1a1a;
			color: #fff;
		}
	}

	.load-more a i {
		font-size: 7px;
		margin: 0 0 0 7px;
		position: relative;
		top: 1px;
	}

	.list-sponsors>.margin-fix {
		margin: 0;
	}
	.icon {
		display: inline-block;
		width: 1em;
		height: 1em;
		stroke-width: 0;
		stroke: currentColor;
		fill: currentColor;
	}

	.list-models .item .title,
	.sidebar .list li a,
	.list-categories .item {
		display: flex;
		align-items: center;
		justify-items: flex-start;
		flex-wrap: nowrap;
	}

	.list-models .item .title svg,
	.sidebar .list li a svg,
	.list-categories .item svg {
		font-size: 15px;
		margin: 0 5px 0 0;
		color: #e68cec;
		transition: color 0.3s ease-in-out;
	}

	.list-models .item .title svg {
		margin: 0 0 0 5px;
	}

	@media (min-width: 1025px) {
		.list-categories .item:hover svg {
			color: #fff;
		}

		.sidebar .list li a:hover svg
		{
			color: rgba(255, 255, 255, 0.6);;
		}
	}

	.item .wrap div.shemale {
		line-height: 1;
		color: #e68cec;
		font-size: 15px;
	}

	.tags__item.all_network {
		background: #8ab4f8;
		color: #000;
		transition: box-shadow .3s;
	}
	@media (min-width: 1025px) {
		.tags__item.all_network:hover {
			box-shadow: 0 0 4px #8ab4f8;
		}
	}

	.block-model1 .item .wrap .videos::before {
		font-family: "icon" !important;
		content: "\e902";
		font-style: normal;
		font-weight: normal;
		font-variant: normal;
		text-transform: none;
		line-height: 1;
		-webkit-font-smoothing: antialiased;
		-moz-osx-font-smoothing: grayscale;
		position: absolute;
		left: 4px;
		top: 50%;
		-webkit-transform: translateY(-50%);
		transform: translateY(-50%);
		z-index: 1;
		font-size: 14px;
	}

	.block-model1 .item .wrap .videos {
		margin-right: 8px;
		padding-left: 24px;
	}

	.vjs-text-track-display:after {
		position: absolute;
		content: '';
		top: 0;
		left: 0;
		background: -webkit-gradient(linear,left top,left bottom,from(rgba(0,0,0,.4)),color-stop(33%,transparent),color-stop(77%,transparent),to(rgba(0,0,0,.4)));
		background: linear-gradient(180deg,rgba(0,0,0,.4) 0,transparent 33%,transparent 77%,rgba(0,0,0,.4));
		width: 100%;
		display: block;
		bottom: -3em;
		opacity: 0;
		transition: opacity .3s;
	}  

	.vjs-controls-enabled .vjs-text-track-display:after {
		opacity: 1;
	}

	.vjs-user-inactive .vjs-text-track-display:after {
		opacity: 0;
	}

	.header.top-fixed {
		position: absolute;
	}

	.theme-holder {
		margin: 0 -20px 0 40px;
	}

	@media screen and (max-width: 1400px) {
		.theme-holder {
			margin: 0 0 0 10px;
		}
	}

	.theme-holder .text {
		display: none;
	}

	@media screen and (max-width: 1024px) {
		.theme-holder .theme-light,
		.theme-holder .theme-dark {
			display: flex;
			align-items: center;
			justify-content: center;
			flex-wrap: nowrap;
		}

		.theme-holder .text {
			display: inline-block;
		}

		.theme-holder svg {
			margin: 0 10px 0 0;
		}
	}

	body.light .theme-holder .theme-dark,
	body.dark .theme-holder .theme-light {
		display: none;
	}
	.top_player_sponsor {
		display: flex;
		align-items: center;
		justify-content: center;
		flex-direction: column;
		width: 100%;
		margin: 20px 0 10px !important;
	}
	@media (min-width: 1025px) {
		.top_player_sponsor {
			display: none !important;
		}
	}
	.box.bottom-adv {
		padding: 0 10px;
		display: flex;
		align-items: flex-start;
		position: relative;
	}

	.box.bottom-adv .spot {
		position: absolute;
		top: 0;
		left: 0;
	}

	.box.bottom-adv .spot:nth-child(1) {
		right: auto !important;
	}

	.box.bottom-adv .spot:nth-child(2) {
		left: auto;
		right: 0;
	}

	.ft {
		padding: 12px 0;
		margin-top: -30px;
		margin-bottom: 30px;
		display: flex;
		justify-content: center;
		flex-wrap: wrap;
		transform-origin: center top;
	}

	@media screen and (max-width: 1279px) {
		.ft {
			transform: scale(.8);
			max-height: calc(258px * .8);
			flex-wrap: nowrap;
		}
	}

	@media screen and (max-width: 1023px) {
		.ft {
			transform: scale(.58);
			max-height: calc(258px * .58);
			flex-wrap: nowrap;
		}
	}

	@media screen and (max-width: 732px) {
		.ft {
			flex-wrap: wrap;
			max-height: calc(2 * 258px * .58);
		}
	}

	@media screen and (max-width: 420px) {
		.ft {
			transform: scale(.5);
			max-height: calc(2 * 258px * .5);
		}
	}

	.ft-row {
		display: flex;
	}

	.ft-row div {
		margin: 4px;
		display: flex;
	}
	
</style>
{{/strip}}