Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796623409;
	b=bBrO3ZEWcVX8Gor+QH4fCI6Q8zbqOw6ShlBVbHf8LkObuQtqcsyvuX47eQKN+dcAyygx
	 orVZLbFdn4JLA+EdIz8VET7M2c3dJ9TT/8681n93XTndN67y69hltQ/hTJcbmk93a7tGh
	 CPJ1gdwCbj/DljekQIXjUYK+hIQhzQXaI4HSeNpazbG9Nxu21PAC/EhHFHa3WRJjfYTzy
	 FYawmh2L9jyeT8SRJFbA1XT1SQIf6yjg/EDi0p9ge2b6Suur2vJ5YzXa1kEOSxGvEOsN3
	 ZrteWOP0HYvrV9i9nNCk/1GoqXTkuDgs7Y+ioccTSnvgvd8qgwT9shGEVaRhhVCPTAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796623409;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=s91Ks+yqyX0KIc1ylqZz4sUsEBfEAS205hhvIT2MAZQ=;
	b=f8QwLQtfMaThLrgDl2xt6mjNzXSNvC6EsSg6vNNEgKD9HFU4PykzRG5bWpgTPcfzeZXt
	 OBXpl4yiFoQoeBd/RDmBwsKMz45D8j5L32MXUX42Uvhy+oQ8evXEfahhkIRIVxnlym8Vh
	 3AizUQActOg4BAHwKI+pDGVA0ROJRAs1pFPdtexJ0GIqCf2GfcRBS2m0o8PX+55s0fFkL
	 T4IydXDIG7eDfJIqc6beCXIjinI41ibrJYbuxr7p+9FVM38MBESiC2So3v7+ApAEbI5zo
	 xBb7JS+6rh3Cb6Xq6B0vKbo98zkG1Br2wgBAHCw41djwTTiTIERbkabCdzMCLomw07g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=erdxMfb0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VhYMMzBg;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557E6606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557E6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=erdxMfb0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VhYMMzBg
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 87416EC01DA
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:03:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 01:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796623408; x=1796709808; bh=s91Ks+yqyX
	0KIc1ylqZz4sUsEBfEAS205hhvIT2MAZQ=; b=erdxMfb0nM8HIoemqmPxAvnGsR
	mg7D3/BvWKwViDM4LwB0gCGuRiOoV4QkHumXFH4NZe8eWV7C/kubnu71kaytojoL
	n1ip7iZgZDh+v5BmX7Osxzac7+FoL3mTlqcSLxPsenQoX5Y8G1XXWKwsSLXYbB+Y
	uw9sN7lhJJ8EL0JsQFPvz7Eki7eYwbtKk+Fx5PvNM4nkZUq8kQlCAEE4/pVW7cen
	2/aFjbcyqc41U7nOz4JIU69PzU0oejFDl4KJx5MOjxeFcvs02NAOWe2JzQoyrHip
	KJjNXbATaXMemFNr1Po17WIOa9yeqhJeZYfV2ZR49BDpuAZlTKCTt+Jf5h7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796623408; x=1796709808; bh=s91Ks+yqyX0KIc1ylqZz4sUsEBfEAS205hh
	vIT2MAZQ=; b=VhYMMzBgClb35hfLqkcYjWxwbBQfcyKzb8uUzLpwGi7JRL91sX3
	z9Bb+U41O0e1Q7xkcKUsvfI2ZrUrjc03EesmWHuOqsjjKjTuxvZf3OIdW4pS9TQH
	Fe/18NJCiMnFZlGn5Ms108ZiFE9Is1JZ2+XkZZNjkJS4xKOmqvEohY94Aion4lBZ
	h9GksGLakAP8C4DNRqHNvA9VWpVJjDighRpvwvPc6KWlZpbFYaCqmgTUcPgXT5Gl
	6BARkEsjia5tSQKMhesO6c5+LM+n5z7g82sWj2CD6IlAMTdvttw00Q+TGh7dv9g3
	fV7NwjSaSVwmhAHuutuPwMQjZZ+ekRpVxkg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796623408; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UCcIWMgcbALQQYNSYU+Fs831FA0aQegP4X/5njJ5ZYbrDIh
	FfxFa7FiIQuKTpkFqGZpIcue6hVIyUGme0BNunizBw07EBuzvXeTYpOUF+2dGX8D
	e3KfXVSy/WWe3dvkh3Mhfqf1VsFZlCjdEJj90EhwqCFhjh+4ocx1MMtOLjK60srN
	IUOyjRZPPya2j9OIii95+1xHsAc9ap24JM5bDTv0rNnKUHoPb3bNc1ImXg+1mJL0
	Elv8cS2oV/1n2y+1XMMjz7LYiuISZasq4kW+0n+X9+4OHWSZJ9wxseEVjhxHJR+f
	hcRL8/Ct1ZWGCsqT0seerL3WaUyebz7AANBGdcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:xmUzuwq0xjHM3QVhp26DGw1vXv1i711lUMoW6XbNukQ=:5y+9W3m75dKWZYhzf/7eUQ66KWIUrSRea8T0lRiBDDc=;
X-ME-Sender: <xms:MEwWa-VZYB1yKf-V3fhFhDRXJ9sYXhoXjmdgIDI5Up5pwEiEd0z_eQ>
    <xme:MEwWaxnFFOu9QqbcX05qyCKFGvQotik9ta3tRUzJL2rMJo9mTlarqIY-dRpW8cT1Z
    t-yklWhTSCydFNmhvBJ18kVEJvZaVYUKMi6SkekxjGUafgTmLqpefA>
X-ME-Received: <xmr:MEwWa3Zv4o__K7PR7XUSzO4OXeZM-pcnyX6NXiQzyCx2DZ-lT6yJ2RgLA7J7iaixW6jitnncHfWqD0SpfGFAexoOiSy_Y40c7ZrV>
X-ME-Proxy-Cause: dmFkZTFQbDWIbmEi50vaBDxVjs+75rY0J7jHkdEbbpIWLcjrZcJn0EQKSCVM03WcIV4yJN
    ZgKdyrm6QlK5tgb3/UBnYBMv624ANJkTJD7H1GGfqQ8LhAjS8MWOhbuBclRaDYT1CGaYFb
    wEeUgVoWc3Ft1qHX7qNKH13aJOMPgoKm6fLpWBdNhf2jUOMoHkp33UzWCyXJ5A+21FGXs7
    3Y7cbb4GQNWWOK35ESpS3HUbwxlyehFri3sA+YcNfGDI2k1iPN4vMKSXqeXDkHUJiv6Nn4
    twS0RQC6VDvp4UMgo+B1S/rvR2CA4KJTLcXFSmS4Yb26HoJ15+2sXdWOOzsV0WiB6uLJBz
    7MpTiMCAsTN6Hk21jWz18h5AB5uBfdRRuzELKBuOn94WmYX9SAj0V6uEyb//sMEpxl5BND
    2pYmnGxLPMza3pGBUmdg9HwK341osRGiD0f6ehIpnIaT5Dk7nzBT2sh5VZEl0GyCdQMnoS
    69411P0KWJOgD7ufEDwpjiu6t9BGkNKhlGMUAfcXkz4FvQLiT4LBTZrxEXQhQa3h+rIiQt
    YQHUMTtIISUprPNaM4/szxwuBKiU09e8ZHamfgmMLCiZdiKnCQCJ0cZrJuD8ASET1mIREm
    ML+FtP8r0j7nkHODA0N4sqLIXuPcD08TbsMLyDstJQ5mEIeY9GaXCX049fxg
X-ME-Proxy: <xmx:MEwWa0OHdaFlDRR4BJ_iVgHkfg15ZrfDoxXAisPFjff5NOCdJc4rAA>
    <xmx:MEwWa0b_lc_2YIrn6-EgO9ImWIdJA7RVqQT837fbjyvGuUDry4xHKQ>
    <xmx:MEwWa63iVH3Pvwzc8w9MdYOB9LQ3J4fRLiSAOHz4ae1Tk6pDs2xhDw>
    <xmx:MEwWaycFMyYJ32156eotPWVeY1O5C6h5fmTHeuqPKfP87GzWvZWHtQ>
    <xmx:MEwWay5F6W7wH_Ind444lTx3KE8YHudKImDoecuDHE8jSmgu5fKTvZMm>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:03:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 1/4] submodule init: make submodule.<name>.gitdir
 relative for worktrees
In-Reply-To: <6ed1297d8fcfa5627f679b9aa282977466b14c76.1796245612.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Wed, 02 Dec 2026
	21:06:49 +0000")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<6ed1297d8fcfa5627f679b9aa282977466b14c76.1796245612.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:03:26 +0900
Message-ID: <xmqqmrqh7hld.fsf@gitster.g>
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

"Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>
> Currently, repo_git_path_append() can produce an absolute path when
> running in a linked worktree or when GIT_DIR is set to an absolute
> path. As a result, `submodule.<name>.gitdir` can be stored as an
> absolute path.
>
> Always store `submodule.<name>.gitdir` as a relative path to ensure
> that it continues to work when the worktree is moved along with the
> main worktree. The worktree must also use relative paths for this
> benefit, which requires `worktree.useRelativePaths` to be set to true.

The create_default_gitdir_config() helper is used not just by
init_submodule(), but module_migrate() and module_add() also use it.
"git submodule add" and "git submodule--helper migrate-gitdir-configs"
are also affected.

>  static void create_default_gitdir_config(const char *submodule_name)
>  {
> +	struct worktree *wt = get_current_worktree(the_repository);
> +	const char *raw_modules_dir;
> +	struct strbuf tmp = STRBUF_INIT;
> +	char *modules_dir;
>  	struct strbuf gitdir_path = STRBUF_INIT;
>  	struct git_hash_ctx ctx;
>  	char hex_name_hash[GIT_MAX_HEXSZ + 1], header[128];
>  	unsigned char raw_name_hash[GIT_MAX_RAWSZ];
>  	int header_len;
>  
> +	raw_modules_dir = worktree_git_path(wt, "modules/");
> +	modules_dir = xstrdup(is_absolute_path(raw_modules_dir) ?
> +			      relative_path(raw_modules_dir, wt->path, &tmp) :
> +			      raw_modules_dir);
> +	strbuf_release(&tmp);
> +

Copying the result of relative_path() with xstrdup() avoids holding a
pointer into the 4-slot ring buffer behind worktree_git_path() across
subsequent calls.  Note that get_current_worktree() also calls
add_head_info() to resolve HEAD even though only '.path' and '.id' are
needed here, which is a bit of extra work but harmless.

>  	/* Case 1: try the plain module name */
> -	repo_git_path_append(the_repository, &gitdir_path, "modules/%s", submodule_name);
> -	if (!validate_and_set_submodule_gitdir(&gitdir_path, submodule_name)) {
> -		strbuf_release(&gitdir_path);
> -		return;
> -	}
> +	strbuf_addstr(&gitdir_path, modules_dir);
> +	strbuf_addstr(&gitdir_path, submodule_name);
> +	if (!validate_and_set_submodule_gitdir(&gitdir_path,
> +					       submodule_name))
> +		goto cleanup;
> ...
>  	/* Case 3: nothing worked, error out */
>  	die(_("failed to set a valid default config for 'submodule.%s.gitdir'. "
>  	      "Please ensure it is set, for example by running something like: "
> -	      "'git config submodule.%s.gitdir .git/modules/%s'"),
> -	    submodule_name, submodule_name, submodule_name);
> +	      "'git config submodule.%s.gitdir %s%s'"),
> +	    submodule_name, submodule_name, modules_dir, submodule_name);
> +
> +cleanup:
> +	strbuf_release(&gitdir_path);
> +	free(modules_dir);
> +	free_worktree(wt);
>  }

All the early returns in Case 1 and Case 2.X are now 'goto cleanup',
which means the pre-existing gitdir_path leaks in Cases 2.2 and 2.3 are
plugged, and both modules_dir and wt are freed.

Because worktree_git_path(wt, "modules/") passes a trailing '/' and
relative_path() preserves it (returning "./" when equal or the suffix
after the prefix), "%s%s" in the Case 3 message formats cleanly without
a double slash.  Good.
