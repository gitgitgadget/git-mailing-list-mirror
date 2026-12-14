Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797255474;
	b=VftQHwdGcQbgTiXLb+P8ghX8JZc7qRZyhnKnMFN+ydjG3iPoRfJWUSLPtGlIZJkhzVJW
	 RrsQyFSnSCPL67rBxbb5TuXTapj2Pf7AeiKsaWO5l92lQWNfBU3OGSRrBuRfc2w/Ti6qi
	 WLcROPK7181RrCvpY9+dOSX/sBetBrTUT726wp9bri9l2TgdQz60e60YWtMLUvABDSAPv
	 OG0bQnNEcUqBajCsafojWH1vuZqdktk/N8eAhXmrWeyGm1wOmekj4Zd+2YYg4ZcaA0MrJ
	 VkNQ22b+vm1wyOVuMUP+l+p2sXId8QDT2LJUylUwDRnV2ZTj3kuVEnpdPGV+bxYC6Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797255474;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:Content-Language:To:Cc:References:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=rquCAel+Qg2M2uTBY5TBxS3CxfjtwpugNBJgPukWJBo=;
	b=uR0rfVS9ykmmAZR+g3nD/US4mRUfTCECeiUVI2I5RqOtuBETRbI4cybTqulx283Kh+wM
	 aCDgKx2NobEPZcU3CFXyMNIo0nEkMK8bAmt9FMz+idjHZ+xtcmg0DfQ+9SPp9MDrcKgfz
	 TQBWjeSIOcFUoVvUDgzzKjNZ+q0Rwy4gwC1/DBZSLxP7YenT7hbdKdWOy+Mmd037oV2Vz
	 O4YNfTqEb888mS6u2iy7mjO5pyuUN1KSeY0UhkgLw5WVZcqRRAFLuBdO8SmzLzLtYNBwx
	 oWSGuTs/wxhAanB7a98r/Il6tRiY7QeYx8OLeei8HU44aa9MKQqI1AEIZbK8dCX53Vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.17
Received: from bsmtp3.bon.at (bsmtp3.bon.at [213.33.87.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C525E606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 13:37:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C525E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp3.bon.at (Postfix) with ESMTPSA id 4jp1T32YTtzRq1S;
	Mon, 14 Dec 2026 14:37:42 +0100 (CET)
Message-ID: <dbbe83ac-42b3-43f8-8a9f-d873cacbb12e@kdbg.org>
Date: Mon, 14 Dec 2026 14:37:42 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/3] git-gui: run auto maintenance on commit
Content-Language: en-US
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
 Birger Skogeng Pedersen <birger.sp@gmail.com>,
 Pratyush Yadav <me@yadavpratyush.com>, Marc Branchaud
 <marcnarc@xiplink.com>, Patrick Steinhardt <ps@pks.im>,
 Derrick Stolee <stolee@gmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 11.12.26 um 22:50 schrieb Wolfgang Faust:
> This implements the same behavior as seen in builtin/commit.c:
> run auto maintenance between rerere and the post-commit hook.

OK.

> 
> Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
> ---
>  git-gui/lib/commit.tcl | 31 +++++++++++++++++++++++++++++++
>  1 file changed, 31 insertions(+)
> 
> diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
> index 89eb8c7b73..2fb39e5996 100644
> --- a/git-gui/lib/commit.tcl
> +++ b/git-gui/lib/commit.tcl
> @@ -362,6 +362,24 @@ A good commit message has the following format:
>  		[list commit_committree $fd_wt $curHEAD $msg_p]
>  }
>  
> +proc prepare_auto_maintenance {} {
> +	global repo_config
> +
> +	# Mirror prepare_auto_maintenance() in run-command.c
> +	if {[info exists repo_config(maintenance.auto)]} {
> +		if {[is_config_false maintenance.auto]} {
> +			return [list]
> +		}
> +	} elseif {[info exists repo_config(gc.auto)]} {
> +		if {![catch {git config --type=int --get gc.auto} threshold]
> +			&& $threshold <= 0} {

I would have prefered to not call an external process here. We only want
to know whether the value is positive or not. That should be doable with
a regular expression or a glob (that takes into account a potential
scaling suffix).

> +			return [list]

[list] is just the empty string {}. Since the caller checks the return
value for {} and not [list], I think we can just use the literal {} in
these two return statements.

> +		}
> +	}
> +
> +	return [list $::_git maintenance run --auto --quiet --detach]

git maintenance was introduced in git 2.29, but we already require 2.36.
So we are good. However, --detach is only available since 2.47. But see
below.

> +}
> +
>  proc commit_committree {fd_wt curHEAD msg_p} {
>  	global HEAD PARENT MERGE_HEAD commit_type commit_author
>  	global current_branch
> @@ -477,6 +495,19 @@ A rescan will be automatically started now.
>  		catch {git rerere}
>  	}
>  
> +	# -- Run auto maintenance (e.g. garbage collection).
> +	#
> +	#    gui.gcwarning=false used to suppress a dialog prompting the user to
> +	#    do_gc, so we take it as a sign that the user does not want git-gui
> +	#    cleaning their repository.
> +	#
> +	if {![is_config_false gui.gcwarning]} {
> +		set maint [prepare_auto_maintenance]

My first reaction was: why isn't the check for gui.gcwarning part of
prepare_auto_maintenance? But on second though I agree that this
implementation of prepare_auto_maintenance follows the version in
run-command.c and that the check for gui.gcwarning should be outside of it.

> +		if {$maint ne {}} {
> +			catch {safe_exec_bg $maint}

Why should we run the command in the background *and* use --detach? `git
maintenance --detach` still runs all tasks in the foregrond on Windows
because --detach is implemented in terms of daemonize(), that is an
always-failing no-op on Windows. Therefore, we need safe_exec_bg here,
and if we drop --detach from the command, we can also avoid a version trap.

> +		}
> +	}
> +
>  	# -- Run the post-commit hook.
>  	#
>  	set fd_ph [githook_read post-commit]

-- Hannes

