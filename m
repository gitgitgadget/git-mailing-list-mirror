Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.33.87.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797415288;
	b=ldGWWkk37mZG10kRSDNWNBlLCuV+j7AfmctduzcsFwq5tc8PZDthHAd44stv2HSlnZSD
	 rk/tC0JFwB625R3raM8M3yO27R2uLYUt3rZYdztoo3hV2RbwM1roqwrChbGDRPaS1yVCf
	 P5jHnd2TbGtJ0QzJSeK8SLwUsxx2vCtOP3ncdrmMekmRjClpLPYxB2yLLkTZyQ5n7CsU7
	 ZMJOQB+2fFEErL5IT1aY7Mu+XJVldKN6xU7oJ5Ea67g8uebq9tHu135gH5uD6hpFlqoe/
	 sAGgBHel22uz/ZN3b8HGssevXLfwtZVcr8Z8vijQhE48AFR2tvTb/2RGIsNd2ppUv3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797415288;
	h=DMARC-Filter:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=qk+POMzy+DxKjWsa0ECVwsL5hMOgmJII4Bi6ahR42yo=;
	b=MlnuZYHvpLV/Trh69aPA1Ew/iZ2xIhyNFN83a4awaXyVcsj8BmiTmmK/p98NJmKGUynQ
	 xHgZCu0Q8wiird1dI45DXyuwcZWsC0YmewtKJEi/rnzNV+fLyz4Yena13bed7ebr4hNUH
	 5JHbG4jPy5uYbnz5xn0F/XwGCUtmqb4SZkuGx96yjxLxIIHgv6L8YKOXb1ou4Dj3D/ZvJ
	 b5Jji97AUleLfxj8NCVCS9omcxGQm5VVSaekQO3KZjip85gHwOZ6CUyELKTjSyK7QcK1n
	 oJwln+lorGcPyZgQjoh3Os6RMTVVPvccTPPLW/VwJO/sKDiDICeklgXeHEzrZeXsqIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=kdbg.org;
	spf=pass smtp.mailfrom=kdbg.org;
	arc=none smtp.remote-ip=213.33.87.16
Received: from bsmtp2.bon.at (bsmtp2.bon.at [213.33.87.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FD1B606A326
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 10:01:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FD1B606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=kdbg.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kdbg.org
Received: from [192.168.0.111] (unknown [93.83.142.38])
	by bsmtp2.bon.at (Postfix) with ESMTPSA id 4jq8ZN3TzszRnld;
	Wed, 16 Dec 2026 11:01:15 +0100 (CET)
Message-ID: <96fd52d2-1f2a-45c3-b573-bca92c6e7501@kdbg.org>
Date: Wed, 16 Dec 2026 11:01:15 +0100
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
To: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Cc: Junio C Hamano <gitster@pobox.com>,
 Birger Skogeng Pedersen <birger.sp@gmail.com>,
 Pratyush Yadav <me@yadavpratyush.com>, Marc Branchaud
 <marcnarc@xiplink.com>, Patrick Steinhardt <ps@pks.im>,
 Derrick Stolee <stolee@gmail.com>, git@vger.kernel.org
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
 <dbbe83ac-42b3-43f8-8a9f-d873cacbb12e@kdbg.org>
 <149c4770-c664-49a2-abf2-fcfc714d36b0@app.fastmail.com>
Content-Language: en-US
From: Johannes Sixt <j6t@kdbg.org>
In-Reply-To: <149c4770-c664-49a2-abf2-fcfc714d36b0@app.fastmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Am 16.12.26 um 02:53 schrieb Wolfgang Faust:
> I noticed that Windows wouldn't detach, and fixed that by adding _bg
> without fully thinking it through. Removing --detach means that it will
> still detach unless `maintenance.autoDetach` is false. I *think* this
> is fine, but I'm not sure if there's some subtlety I'm missing.

There may be subtle differences, but I think they are irrelevant for our
purposes.

> ---
> diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
> index 2fb39e5996..84eb0fd528 100644
> --- a/git-gui/lib/commit.tcl
> +++ b/git-gui/lib/commit.tcl
> @@ -368,16 +368,16 @@ proc prepare_auto_maintenance {} {
>         # Mirror prepare_auto_maintenance() in run-command.c
>         if {[info exists repo_config(maintenance.auto)]} {
>                 if {[is_config_false maintenance.auto]} {
> -                       return [list]
> +                       return {}
>                 }
>         } elseif {[info exists repo_config(gc.auto)]} {
> -               if {![catch {git config --type=int --get gc.auto} threshold]
> -                       && $threshold <= 0} {
> -                       return [list]
> +               if {[regexp {^(-[0-9]+|\+?0+)[kKmMgG]?$} $repo_config(gc.auto)]} {
> +                       # negative value, or zero; disable auto maintenance
> +                       return {}

I stared at the condition and regular expression for quite some time and
I am now convicenced that they represent the same condition as the old
code. In particular, we want to enter the conditional branch only if we
find a syntactically valid value.

We could turn the condition into

		if {[regexp {^([+-]?[0-9]+)[kKmMgG]?$} $repo_config(gc.auto) _ threshold]
			&& $threshold <= 0} {

but I leave it on you to decide whether this is clearer or not.

>                 }
>         }
>  
> -       return [list $::_git maintenance run --auto --quiet --detach]
> +       return [list $::_git maintenance run --auto --quiet]
>  }
>  
>  proc commit_committree {fd_wt curHEAD msg_p} {

Good.

-- Hannes

