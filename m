Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797984602;
	b=d+IqVPK04NeZwH/VSuk4WyMZN1PBNTARkV5DVzkTJD97jtHfthJNyzkt6ZyiBBeJl/pP
	 uORzpdep+9FkS6P0U33PiAgLvNKgQALqqc4uoDomDAlHN6ThW4byQUatfvToP03qxT7Ox
	 EKlp7nxibBlRrZNoS2jSGanWo1wVrnOd0yI0ErYtqc4BwmC8uDNnUMej3+xKk0FxgYBdL
	 oY7VdHEbyovaG384Qhw5vX1N7LN3TlHU5qnn3OloELaC379gln88gX1pPTt2kZuYDY0Lo
	 /A5icI7X8b7Mdn3dIXONH93zJU63HrXKdnXdTXdNojHzWokjyGQtpwCIdOc516dw5gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797984602;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=DLgzZ6cyoGdFQ27wP0BBSxZcawKNnUjEig1EgtYjSfo=;
	b=Vk6wCWtfSAdSblsbIJAKwustw2FwWuEo2flvP/yGW0V89QfcMC/MMAuJGbZSUT9SoLQu
	 W/EwZobDwPiSd3QFKm8NiUe455LJIbt4znx2EwY7rX2Bm0tOEwm/Ro5GLiAoGUu9ON+8o
	 3XLsbsown+3IkOnGbU5K8TZantUOo0NMJZOonixBoyoIKKoKv9m+lhHP17iaLo3D+ygOq
	 4ADr2wnBkyZYtwf8YyRp6f6/GtNNwQNYOikYNWbHlNIPT1QK8tFbqdHSu/UPCH8nWcIAp
	 TIhgGNH2Da5cyaDwfnlbl3vsBb9ONpsvSiBtj1Jzl9yIaZFt7e2vZ7JpVkTsOxqBdUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VlsQ6iwd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=erOL5Dzw;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83EB7606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 00:10:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83EB7606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VlsQ6iwd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=erOL5Dzw
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id B190CEC03D2
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 19:10:00 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 19:10:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797984600; x=1798071000; bh=DLgzZ6cyoG
	dFQ27wP0BBSxZcawKNnUjEig1EgtYjSfo=; b=VlsQ6iwdbcDzefFOnElPUr/5O8
	SUlqt4Z1acYRjyyjRGe966LajNhUPNjVaiwnTyYEXEZ0noDi5c+3QOS39zcPd4WU
	G7vrsdxSpL/cCSy0ej8U0WmnQAsftcwhf6WRhjR4OYl3/j6dldu3nIAXBnTnEMyU
	tBhwGtPu8HfIKOaqYpEvDP9s3FFQHSoHM2nrQRnk8u7Lmn3BUDIOxjY6F3swtuKj
	M2csuuf2JGSlTtxlOWX4CnaA1aHLQ18D4thUMW1AXThYMxd95TbDZh74ETrh8pe6
	JyVH0dCLdH186NBe3H5QZDNnhSZCkA9OjKctwUt0M02Bgu/srNZ47pDi9WzQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797984600; x=1798071000; bh=DLgzZ6cyoGdFQ27wP0BBSxZcawKNnUjEig1
	EgtYjSfo=; b=erOL5DzwDMc7dTp8Pv03pbAV42Cw1AsHIHkiUmqQy4Ib6z2kg2U
	YsJ8rqnm2Gy1QC0wI3VWQUY6No6858xT6w4HL9O4pcXzKVLrmhzNcYqZ9pUgKgpZ
	3lTLTmpjz7JKZWgd43jawHIPC5gNbvsf5tZCYWpI46UwbiCWQnDdVuiNjm9ldb/7
	99+r6+n3brJT9reFmfW0DIM3vSNNQGu7UBht4FfhXoszXIH2iR51so3Gi0rWeQie
	VNlasZr+9mEurX9nDyeechYJ7c1sU4vBlmdele+qU7EawhfFyFXYb1ZWlyIoFP4t
	DgiN3hZ91jNxJfg5PT1GWCg0y8xNik0Q2lQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797984600; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qV3M9pX//vXqENE1C2rN0/ZFC6+O/LxbWOpfGeqA3CkclPN
	AMvlUfgrFKR5T+1k27ZdwPRKcJhe3GLUNMnaRRT+/OfUIabsv1dYce/sA1BgpRy+
	wbjrV3Ziw/LDL8hpKBdYtedwlkrlPezfqbLQeqj5x7eUi3adTSxkfc1FTqKDi37G
	XiUj6CAtMImvpPme6XodS/QuypQrrmfuAnhWGhTqdR7VoUbsvZls216XG22CLc0f
	GYKGpb8j4fqcOyucfxPT5PgAczOiXPumoaDnAbnnnhFWsVYuczMIg2EfDG7wjmlt
	gSkLwJYcfTkHlBuNlGoB06L167LMX9iFUGfzEwQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:17JS3P+SevbnVKscWy3sC//QWFoloIEI/RlOrYhL81w=:y3CxotLZ6UItHpRfiLVhvuoyA0o9mPCZycn8B6xOa8s=;
X-ME-Sender: <xms:WBEra1alJ9Ck1yvLnpTg21f6S6HVKHUTSClSic3yCoq0D2LbFG17Cw>
    <xme:WBEraz2hhvC4DN5NQWwRdQ76ywI02fEpuCjNG5rilJRmiP9jaJX1xIdKoDvqKEVZy
    pGM2SaO0Rk0elGR9EMlmovoLS3x-d3QOTjJKsxvtVdxf69QcLjh60E>
X-ME-Received: <xmr:WBEra1V96RwebMkrMpDm0WrW6ckUFzxhelYLHD0Wkkoo8TMpnDALaPyO0AEOzb186E0AVpcr-G7WzsyegDbuzWLYGNYW_tO8mg>
X-ME-Proxy-Cause: dmFkZTGSM4x+8dPh187PxOjoQNWm/AhWiUECYId44j4OJm8ZRVph/1bnPAkVETO7gUa6q/
    lPcGWRXI57YGVRzMnJz4K9/hx1FGoEVfWXVo7YJpsIbpb9Lai7gqWAsxsm+UF++RegOFC2
    4zfWXn1uJ7K/VYCwpuQNMy9WpIqv1Jr72oS3r1BEa6RUy1PvYEoNaX+Ny+aYWPlx00MIoJ
    Rfj4CWARC04MDL9VPnWyCeYmhY2L9br9/9lJWdw0MTpz2tcZHot7sjcgpC8D3TGjvO02z3
    XbkuXtYV3kquk8cxtGxbNsotRCrfGIHQzutIpqohbFYQFECotk5e7EJrt8NMyycQaMYVj6
    LqNrmgzdwS25uhfiR/G8ElLys4wXHZQDewHKHWvYYMJDhVjh/MZcc26rK4O1PMzEdHwsWA
    1t/vQyGXC64fOeTJajYSLb4Pk9EL5v5XS5pJ12uy1yx19VnJQKuIWK9qgxPTfkIBROLnbw
    0tVx0jVQPjIP3BIdoUTPGYOLdn84dEWVig8O6GX/rA9SAt/lxvzMpUR+26XnnIB1ChLCJG
    FPkiBzRBVCPI365e1/yQUYJdZqw8EL6/f2EtVUXyWfBxpXSH2ikWgzHnOOWyBq4+DYSRsg
    lMGA6HXIsiHtiThjiOen+2v72aHjAP+OER9crO/BqpQmmxrJwrHMp2knbNZA
X-ME-Proxy: <xmx:WBEra9U-Kz_B5Cs7hPKwj44oNWIG6hUfiiCCMsvHrOMh1nJEA-Uxeg>
    <xmx:WBEra0eamszplfgTAGkHawRUL_RDw-89aNtJWOD-EYS48SKGE2iX1Q>
    <xmx:WBEra2X7dNqc_DOQtFAj_lT51v3un3caltEa8vGao1Xc2o8Jk3867Q>
    <xmx:WBEra9fRmuILdg5OFa8Ay49JX010FsWhivLRIpic1mC3sdO2HOMM-w>
    <xmx:WBEra71Zdm9syIV9OGOFNvSVGbexpG-dlB33EDXsDC-SZT-hWA3PzwKi>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 19:10:00 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 2/2] ls-files: tailor --error-unmatch
 diagnostics to the listing
In-Reply-To: <xmqqv74krhyl.fsf@gitster.g> (Junio C. Hamano's message of "Wed,
	23 Dec 2026 08:52:50 +0900")
References: <CAFsHQ-YVrmrDqsCoY77q8K0mR3CF5rO7M7rkC9Rw3vJCLgbjSA@mail.gmail.com>
	<xmqqv74krhyl.fsf@gitster.g>
Date: Wed, 23 Dec 2026 09:09:58 +0900
Message-ID: <xmqq4ic4rh61.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

> When no single category describes the listing, refer to the selected
> files and suggest checking the options. This avoids guessing why a
> particular path failed to match or scanning the worktree again.

Nice.

> +static int report_unmatched_paths(const struct dir_struct *dir)
> +{
> +	int show_index = show_cached || show_stage;
> +	const char *fmt, *hint;
> +
> +	/* A combined listing need not describe just one class of files. */
> +	if (show_unmerged || show_killed || show_resolve_undo ||
> +	    (dir->flags & DIR_SHOW_IGNORED) ||
> +	    (show_others && (show_index || show_modified || show_deleted))) {
> +		fmt = _("pathspec '%s' did not match any selected files");
> +		hint = _("Check the path spelling and the file selection options.");
> +	} else if (show_others) {
> +		fmt = _("pathspec '%s' did not match any untracked files");
> +		hint = _("Use --cached instead of --others to list tracked files.");
> +	} else if (show_index) {
> +		fmt = _("pathspec '%s' did not match any tracked files");
> +		hint = _("Did you forget to 'git add'?");
> +	} else if (show_modified) {
> +		fmt = _("pathspec '%s' did not match any modified files");
> +		hint = _("Check the path spelling and look for unstaged changes.");
> +	} else {
> +		fmt = _("pathspec '%s' did not match any deleted files");
> +		hint = _("Check the path spelling and whether the deletion is already staged.");

This hint is overly long.  Can we shorten the message, or line-wrap it?
The advise API natively supports multi-line messages so

                hint = _("Check the path spelling and\n"
                         "whether the deletion is already staged.");	

would work when you really need to have such a long hint, but it would
be much better if you can come up with a more concise way to say the
same.

> +	}

We may find some corner cases we need to address later, but this
establishes the pattern to follow, which takes us to the place we want
to be in the longer term.  Good.

> +	if (!report_path_error_fmt(ps_matched, &pathspec, fmt))
> +		return 0;

> +	if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
> +		advise("%s", hint);

At this point, you do not do anything but call advise() once you
determine that the advice class is enabled, so you probably want to use
the advise_if_enabled() function instead here.  The same comment may
apply to [PATCH v2 1/2] as well.

> @@ -672,8 +679,7 @@ int report_path_error(const char *ps_matched,
>  		if (found_dup)
>  			continue;
>  
> -		error(_("pathspec '%s' did not match any file(s) known to git"),
> -		      pathspec->items[num].original);
> +		error(fmt, pathspec->items[num].original);
>  		errors++;
>  	}
>  	return errors;
> diff --git a/dir.h b/dir.h
> index 83e0f648a8..1aeb7ccd2b 100644
> --- a/dir.h
> +++ b/dir.h
> @@ -393,6 +393,9 @@ int simple_length(const char *match);
>  int no_wildcard(const char *string);
>  char *common_prefix(const struct pathspec *pathspec);
>  int report_path_error(const char *ps_matched, const struct pathspec *pathspec);
> +/* fmt takes a single %s for the original pathspec element. */
> +int report_path_error_fmt(const char *ps_matched, const struct pathspec *pathspec,
> +			  const char *fmt);

Annotate the "fmt" parameter with a printf format attribute to let the
compiler help authors of new callers catch their mistakes.  Then you may
not have to add an extra comment.

Other than that, looking very good.
