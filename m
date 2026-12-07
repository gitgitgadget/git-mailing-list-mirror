Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624609;
	b=qb3/LLKaIUDm4+EXSiXRV/ofeiyPgbe9qnjn/X8oHhN73WS9WGCPWS097CbcvI1J94L0
	 9iDZe/OTwJsjlXi9hZQZngDAtVdX2w7XR0NOx+4QoFquQXvoM34P+OpELGrD/IJBD4Yl4
	 u1OYcrATuillGfBw0YQ0m6W0FBPKhI51lT+8fwI7s99k4f0Xr7wUma7lT67y4Mq7+vkYU
	 FYL0/uHTi+upgib1vL8VN64xcSS9bmbE6UwU00WOgJd/yIjfYx+XVd5DsxGrmCfHsV6So
	 gkF7ZmU8mDQ7qwnlxBpLnvix3HGmqzHoVouRsxVJHKp0X8qzvBI+0kxA1fUtSVNgxsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624609;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=7aMsidRj0Q+p6toU1H1MNCCYnGTDvv7npX+EcQVOYAo=;
	b=Cf4A0irtPiYp1otKrW0aIxkt57ynRXu6aZUVbGh5w+2sx46vVauo8wXokxMkY/Rw6T4w
	 wg3TICKPIwapHAfio0xI6Udb5ig80oB1hiiZiFhv7alBKDlQmkgfdc4skokVql/QoGpK5
	 GlONqXts2OKQkYYQ8DLiIrmw3SwGx3A9JDbzE3c4aPDGy4vOmqrkCUX989k4uMyO3uTs0
	 K/KcWXmVfvp6ZzaDirzOwKRRW8vurYNyv0NsoqKK6EHCtl52jYq9paM58GxvM86a56MnA
	 pZmgg7xUuew0sFfesatmDnjNLaPi7eSU6UOjd6pxec5slCg1v4jiDnSM74FoOAb1W3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ALgH5N9D;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rhwA093W;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D40A606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:23:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D40A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ALgH5N9D;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rhwA093W
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 91A8EEC01CB
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:23:28 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Mon, 07 Dec 2026 01:23:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796624608; x=1796711008; bh=7aMsidRj0Q
	+p6toU1H1MNCCYnGTDvv7npX+EcQVOYAo=; b=ALgH5N9DYaqnk6Zo3u/kmXRg/N
	8joU32DbpKVBFZ1MJYFmvvkBqoqxxplfKxwVda15nnDGlAprHCEZBspXY1lPeirK
	NHvaCmcN79wGDP+LOXNKZEaMakatRIBXVqG6PVh6sKYlNVdXZhccWZNM83NY7Rhn
	fPs9uxRICmcgF7PcFYZB5zPoxC1Hz7GSrgw6zlaupF43fZfJgBpUbJSndx88Pq2E
	QhHz14rWcT4nEeq06VOlMp19w7W2ep49UT6nK2QCof+54Mh2VnBK7a3ZRWGaSLnb
	eT6lIAUybLQy5z+PyeIBlihys0+WuMyf7i68DJNXkKqjnhvOFvfWaU+q+oRg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796624608; x=1796711008; bh=7aMsidRj0Q+p6toU1H1MNCCYnGTDvv7npX+
	EcQVOYAo=; b=rhwA093WAw6oajl0ybGH6tNUcgulrlN6T+d4b5ILRHhJZ+9UozR
	190i7dOtMVY71I+2mr7eZ6W3sHdLva+WUeWkb5fvo/ON+fhD25Aw/EllMwOgL5Ex
	F4LC6RClicLjY3oDMwlHhwD0rpRkc5cqjdxFI1QqiuSX5F7P8MkjjjMkns0UIRIf
	su7gon3N/ZhzXmrw4EIhkDN8O4kZDvsc6Qs0KQJxCexc9na4FnCCfZHzzQhKtOaJ
	gBmxXgrJWzKamqZOsfoHu2TPcYWCOSQ9s0o++qgtY/ExymkNhjykexloufsujPHU
	2XHvXonDWEPNdZz5+sq4KZjDgTiotuug5BA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796624608; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MHqsb7KTV/HDNVo6cp9JClochMaA/MJfy/lrHg6ZmfSKqGk
	oTIvjzZ24nthgH1orfToRDlIOyIQr6JatEXR6g1Pn6GD55DKm99w7lbz4BAJ4uVA
	c+O4d4poyV/aLUnxPzLLEF63JU2FQEoIOitd29NUHv9TEkPBUHeonyS/ACtpDKXr
	XFE2dTtDXpjrxg0rHIANTETHTque1h/IbzKRqpy8pMP4uw9X1E1HaWD9mIZyaLk9
	fUM8yhlJlyo0apICSnh2+eVDcmFgjYFlG9pdRpLvOia3viF++22oHut5JtlIY6PD
	+SoODYdjPOGRBX4FSgVZ+N2QQYbTywFF9ZJIUoQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bsLmWc+oUI3MwwBM8rfbxftTm+PBeSDFhD9hUSuUWuk=:A5A0cbARHPQkczX44iu1j2hK5VOo4DuK0qdRR8Y0lqc=;
X-ME-Sender: <xms:4FAWa53zUy4tN-HqBK8VTGq0AopDdwuBkV-jC0KObSCH2cX1YvnxTw>
    <xme:4FAWa3GIiERx4Dp5sXiD-58_71qfIcNqVtj_CEsDiv5uMRr4WT1eWXDMBIeiQ8tU6
    LGiGa8ZNX6v0RUJ5eFL0Z8jqDq3dLDx_EvPD9IfU3T0wBbSpb5w1w>
X-ME-Received: <xmr:4FAWa-6rzQwarqX71EgfFEvfm9VxvuB4kyoQbLrB-KZtJXD7tHhipkr1lDdGoMkAi89ldR4adkkbiaSYDSRUDN0KzHiTaCnxe_iI>
X-ME-Proxy-Cause: dmFkZTEhUKFZGVR/hBWTyVtE6F96IAKMiH805RjaSoaG2pIcfpKjswYg4hAgw9q8lpOG4j
    jRS0thRilDaWtymJBeVx1lYVFGC46ig58TVlgsoMgALlH5CUraAKEu0aLa7kfapno84SwV
    ratv6v7eNRZYoAcc/6dCENnoC/zgnih5cs4gGwihJl9bZIQhySr900uAeZZFnKY1WAh08f
    eLq4WlO27mTqVfUtFm3sC4v78NYbi/+R/0dxULtxFnIekczHrH9S/q2SdoTUKJn9Qz7v5I
    SunQUlyGAHJD6zfhAQnA+EBtPThIqRoWhNII+UOLRXWq1GWKlySUsqNw1fiQcHKBIfV9rk
    PQvd414j2pDOg3h67yE1MnnxldIb89UwLhKRVqclczCwZxZ1Z8G51Nw5WeFs3A2EZO19JQ
    R+7UGwflw4KdZ/fQYeWA5QKOTic52Csqz9+oOILpuhkSleEqbLTdigtakR7+vAPFLvO/dT
    O/qIk/ekwB7gnydaFE/vAneVtcs2hzoACTbTiMkaUEr/haNFeDwjFOxqlGJz3Y3yzJ6L+A
    Wx6eU0v1pYHTaCZSbojE830PiuTEOyULo3bo/wmMToBrkPHSmWfFebxF/Nhjrh1OBNtoKE
    HiSFTdd7X0zBBqGlgBBFvQJl5J7TfclGOo1cN0Igmi7Dj5K9n6z8SXcG9mpw
X-ME-Proxy: <xmx:4FAWa1sWkvh1IjZL_5SISzKeLAdqP5drOc8V5uxcw9yy3H4-huid9Q>
    <xmx:4FAWa358bklyCpgKsSBY0wJTyKCp4dKRZgG-zTCTowcXjY6tPQ71aA>
    <xmx:4FAWa4WDot67soQFYQa5sC-sZdf9l9P-Abfr5U-0X5Rx8Ufw4KSkmA>
    <xmx:4FAWax-R4umLtX_naW92Mf4Ae7FGKwEAxlGT3QkagUQnCDWIUqIdKg>
    <xmx:4FAWa6bHFxS_zAWk0aobBmc-1PyoCK-T8-PPwKb2b2-BZVRMHY5M7CW0>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:23:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 3/4] submodule: store settings in worktree config
 when enabled
In-Reply-To: <f5d3f717488009846965f5e759bc40115e15053b.1796245612.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Wed, 02 Dec 2026
	21:06:51 +0000")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<f5d3f717488009846965f5e759bc40115e15053b.1796245612.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:23:26 +0900
Message-ID: <xmqqecbt7go1.fsf@gitster.g>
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

> diff --git a/Documentation/config/submodule.adoc b/Documentation/config/submodule.adoc
> index 4c424017b4..6931888b71 100644
> --- a/Documentation/config/submodule.adoc
> +++ b/Documentation/config/submodule.adoc
> @@ -6,6 +6,9 @@ submodule.<name>.url::
>  	set, the presence of this variable is used as a fallback to indicate
>  	whether the submodule is of interest to git commands.
>  	See linkgit:git-submodule[1] and linkgit:gitmodules[5] for details.
> +	When `extensions.worktreeConfig` is enabled, 'git submodule init' and
> +	'git submodule sync' store this setting in each worktree's config.
> +	See linkgit:git-config[1] for details.

'git submodule add' also stores this in config.worktree because
configure_added_submodule() uses repo_config_set_worktree_gently().
There may be other variables that are sent to config.worktree by 'git
submodule add' that this patch has missed, but I wasn't being
particularly careful.

> @@ -1671,17 +1666,31 @@ static void deinit_submodule(const char *path, const char *prefix,
>  
>  	/* remove the .git/config entries (unless the user already did it) */
>  	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
> +		char *file = the_repository->repository_format_worktree_config ?
> +		  repo_git_path(the_repository, "config.worktree") :
> +		  repo_git_path(the_repository, "config");
>  		char *sub_key = xstrfmt("submodule.%s", sub->name);
>  
>  		/*
>  		 * remove the whole section so we have a clean state when
>  		 * the user later decides to init this submodule again
>  		 */
> -		repo_config_rename_section_in_file(the_repository, NULL, sub_key, NULL);
> +		repo_config_rename_section_in_file(the_repository, file, sub_key, NULL);
>  		if (!(flags & OPT_QUIET))
>  			printf(_("Submodule '%s' (%s) unregistered for path '%s'\n"),
>  				 sub->name, sub->url, displaypath);
> +		free(file);
>  		free(sub_key);
> +
> +		if (the_repository->repository_format_worktree_config) {
> +			char *key = xstrfmt("submodule.%s.active", sub->name);
> +
> +			repo_config_clear(the_repository);
> +			if (is_submodule_active(the_repository, path))
> +				repo_config_set_worktree_gently(the_repository,
> +								key, "false");
> +			free(key);
> +		}
>  	}

Calling repo_config_clear() here is needed because
repo_config_rename_section_in_file() does not invalidate the cached
repository config set, while is_submodule_active() reads from it.

Passing path rather than sub->name fixes the name != path bug from v2.

One minor edge case to note.  When submodule.<name>.url lives in the
shared repository config, running "git submodule deinit" a second time
in a worktree still matches that shared entry in "git config
--get-regexp", so it strips the section from config.worktree, prints
the "unregistered" message again, and re-writes active = false.  That
is harmless, just slightly noisier than without worktreeConfig.

> @@ -386,6 +389,26 @@ static void copy_filtered_worktree_config(const char *worktree_git_dir)
>  			error(_("failed to unset '%s' in '%s'"),
>  				"core.worktree", to_file);
>  
> +		/* unset "submodule.*.gitdir" */
> +		for (i = 0; i < cs.list.nr; i++) {
> +			const char *var = cs.list.items[i].e->key;
> +			const char *subsection, *key;
> +			size_t subsection_len;
> +
> +			if (!parse_config_key(var, "submodule",
> +					      &subsection, &subsection_len, &key) &&
> +			    subsection && !strcmp(key, "gitdir"))
> +				string_list_insert(&keys, var);
> +		}
> +		for_each_string_list_item(item, &keys) {
> +			if (repo_config_set_multivar_in_file_gently(
> +				the_repository, to_file, item->string,
> +				NULL, NULL, NULL, CONFIG_FLAGS_MULTI_REPLACE))
> +				error(_("failed to unset '%s' in '%s'"),
> +				      item->string, to_file);
> +		}
> +		string_list_clear(&keys, 0);

In copy_filtered_worktree_config(), string_list_insert() deduplicates
repeated keys and CONFIG_FLAGS_MULTI_REPLACE removes all occurrences in
the copied config.worktree.  Minor style nit, 'i' could be unsigned int
(matching '.nr' of cs.list), though this file defines
DISABLE_SIGN_COMPARE_WARNINGS.

The new tests in t2405 and t7425 cover the new behavior well, including
name != path and filtering on "git worktree add".

Looking good.
