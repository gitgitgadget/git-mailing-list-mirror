Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796624009;
	b=z7tc3HQdIH6znLZKqCBADFKc7eMlIU9ZDurPclDRxvjzDk/qNhdXV2BUoHbSKZuEaoy3
	 Y1xl40NXufwPpqPF11cDA0RunCA9or8yerlUdPRhv74BYIWR4WfB0SQTOJwZAP2G2jie7
	 fIUIdscLcbEP52V/AZZICmpj58wZ1BuldgBqDXO8hI4tuigk1gIhEzUARtRLjuEQAHP+w
	 rnmNrxD68UPNuXiQorRatktbuuXJm2nCvAHRqF+hYLAFn12Kb7Wwxratlbk0NRfnfj/bN
	 waFw61KeBg13WeQZnyHgwFa/Oj6Higl8ltx2V2bAEHSdRvjBptFBAUH48iTb2QGUrWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796624009;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=6KY+yV3nBMRe/i+KQJmGawDi7SnGyROPCm87WKkE9so=;
	b=Uaxkylm5GA9E4S68boZjbpJ42LwpGViQivH1f77MWVYX99U7ce9IdieJOI1HnnqlCFU2
	 3oNxjRY80vGWBNhVIM8GfkjEAEg5vmXfiure0MSNInj8dzMg5MP3LtnG0eERiPHlOOj5U
	 PhlSuQxkXJoX+iiPZwtqm2wigCKlfag9KYEAb2UAJHaVy5vQgbFL6jIt1W8lOgwRhfOgV
	 5GRRFKAGicxSNuu0Vzdyc3+3af8R77YpGGQe18wisbDz5rKcnQvMXJkT9qQYO+RJ218GJ
	 jNE5sZgil1zKkDhn4jNzsOOPbxPwXJeKdv67xBi3l1YDjueEaYF3E1Lel0QdtR75Uhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jSFybZFh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VCqCtXIC;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43E00606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:13:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43E00606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jSFybZFh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=VCqCtXIC
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 6784714000DE
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:13:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 01:13:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796624008; x=1796710408; bh=6KY+yV3nBM
	Re/i+KQJmGawDi7SnGyROPCm87WKkE9so=; b=jSFybZFhhul02XRJ4CYj298xJx
	D2Or0KjL6BUsuEM0QEriqxeQUDs+0ImnVbXWG6VGPyHu27SmbwmXy0J+eRLDSv2r
	YTvqmrymeQc0PVWAx/Ku5Qz1Dfl0SGMcalt62ryca1Dpnd2xBPdsdq1o3TxJ9hwP
	pZp1FvC8jHBhHSNb6XS7J5r77fh6er3LckW7oEAvPSaQFa6jCLju0Yi3C5HYIR/s
	Q5ugZV7ZMuEmFAA300Hi8DJmwX8xaz3nzLCgbA+tCoznqRoCTcBxmHZ/Bx6is/mO
	ocnUNc+5C6B/3OXCi8p2EGREEDOTrejMe00gAehZAe9T6T5cWOLNzorW0Alw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796624008; x=1796710408; bh=6KY+yV3nBMRe/i+KQJmGawDi7SnGyROPCm8
	7WKkE9so=; b=VCqCtXIC89hiYTnvUN+fT9A0TpYOvXcFcYfANj5/avEyLYQyhNB
	7RCH4JYKeld12iZIqBHqnmQZ5SGbtsfXdMjJV9R83ZLrviU9tSjTj9UjkvlCdxXq
	77zVMm852dUDtkYGHTFuVrWS1D11lOpUjPM0iDLQZNN2nyRK3I7cZbu8lo5/CjYR
	7ZDcTxH8hb36dUmXqdKjRkXcvKRUvHKHarw+B/pgUeanZ9lM9P7nbPBtgrlqOOea
	oqHap568/m67/uYVtfAtaJJkuRg+dw1tgXgmqPwWihqVBCvS1Jiel6uth/0tJboJ
	YMBvsfn6Wor29wTsthoLtegCzTj42FqiUjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796624008; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:kADuw6JpckUf+SZbWm7sYtGEfkRZO5lhW6rjdSkTg/jEAZm
	bWky4F/7Qq0cplipHXvTd0AxukyHxMyDP4LMYQiOOEuZMj5zvFGvStGpgbsuQH8U
	oYaiYXs1oqFqDeaoznwhO+/NKm2/1Xd7IwbdHM4QWtmIBD76851NQbfS+FtieJGL
	UDb54gAX5Qno3+gCRHw9xTuVjHJ5PFmNw1MNAZB5ucI3/1/EL/3xMNhiZE7arYDY
	x4Ri9u4BQjpLZ66UdNmljvWoPI+x4OyYLrIsfDet0mVOSAOj8JNEiyU8MMv+j811
	c7crZGBKY5oLN1yZjsJZVM9G9mN5mpMgdYv1JhA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:diHRntSyPSMXDCpYifd4HNOKvNQlseGWq4UKsPXzAYE=:kgInwgVQAe7yRB0RKXaXqzEkG/f//j/rG9MUY73HGEk=;
X-ME-Sender: <xms:iE4WaywIjW-HrS5555aCvySZaG3CO-CaJ1kR2tiFL5XWBt6UgIQXoQ>
    <xme:iE4Wa1TDIkjvpqCZ3f8YSp00LNqIuml9VMtv8WOxQu0Oda4XjHaZYTQaG6FA_jCwE
    zQ9UNwS6cWnjLfSDviDNbiR3DIspgR9m1pbmsopqAfRi5hnLpazWc0>
X-ME-Received: <xmr:iE4Wa5WwpEn1RgzWGyQ9aXxsokS5diRugSdm2-K3S7jljjO_kJXjiV9Vpt-Bnx0rHPHWJ28ywnweEbJh3zhFdtua6O1BwRGLkPVB>
X-ME-Proxy-Cause: dmFkZTFG+MUcd1bxX8p+j02F1POLcD/+TSmwWJpiMJZMalINWSEnZDrl/VDW5UuOEU4goo
    19wSRxtumA7bnwIe+Lc3kfVnXNV+BiHVjBui60L/kkdunrzmjg1rNcM5PizuzpDfODwoLh
    wXhubwDVGF9cBNtgiNpUdaafAqQM3HCni0kT13tovDl9/1GNXUMOGn88zB1yam9DFD/maY
    DeKuOp2+mV1RBV4KZgfjKo4dkUJEcx1h3RAMy5oRLFJ5tbEcQxtug+6d1vmFD3LLlQQqyp
    pZcu4WkG5HH09sh4vezsx6dj/s8CncKhW8r9Gft3v3e3IS+A7bwBrELpLh7ke2/o8hQXEJ
    fjvJo9nt43UqC1jxKTxHN3BKjaaBPwVbzF+pRIXP2i53PtiaIwE7kz046SZN/8f1rFWYd2
    LYnGPSNdinst0EbLsP43Wq3kSHUxBOYPfE0ZU3Sj0LUgLMnVp18OR1bPsPYkedCPNmxu3U
    7E6TzRD9KcxVbr5pZEwc9a8zWGuVVs5wUrl7PrqeT3QdNMJELbcWKVcmaIaiSkBoTJjOLh
    P+G3EDrnrxCZI+V2pga1ly9Z9jzVSznNiunZeTeAGjdlvuEqGNHp2DFUCO3abO73UyiVKQ
    QSfuHtbRjQigLQrIHYdlk2jIAvarqliV3MHctFdN9R2qi2LTcqenUlvcFtMA
X-ME-Proxy: <xmx:iE4Wa3YbQSrE9upvCvUiuR7TFg2UgUk_KsKhMuDfbpSHXOuqvrUPcA>
    <xmx:iE4Wa_3qbc7hf_5MjsBGwrOOmKhSb-N5ZyUoBmgSAvLDtAjjmcDLmA>
    <xmx:iE4Wa5ipvvuM4toTHtUSlOgu49ee2UgwecqXx4DoI_D8dW5WFtOyKQ>
    <xmx:iE4WazbZlyzENEVZ2D3BW508BSrx3zFThNCye-3jJDjKt6maRDiSig>
    <xmx:iE4Waw2DHUcGL4BTa6PI-sV1fTRUMx5WYP1vLgjX5_lKc7ahKTFLbhsy>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:13:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 2/4] submodule init: resolve symlinks in
 submodule.<name>.gitdir
In-Reply-To: <594eefeceb153141b84585b7a0aa318631fa6dba.1796245612.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Wed, 02 Dec 2026
	21:06:50 +0000")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<594eefeceb153141b84585b7a0aa318631fa6dba.1796245612.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:13:26 +0900
Message-ID: <xmqqik157h4p.fsf@gitster.g>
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
> When GIT_DIR is specified with a path containing symbolic links,
> 'git submodule init' generates a non-canonical path for
> `submodule.<name>.gitdir`. Use strbuf_realpath_forgiving to
> resolve the symlinks.

So does 'git submodule add' and this patch fixes that subcommand the
same way (which is what the new test checks).  I do not know retitling
the patch to "submodule init/add: ..." would be helpful.

> Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
> ---
>  builtin/submodule--helper.c                | 15 +++++++--------
>  t/t7425-submodule-gitdir-path-extension.sh | 14 ++++++++++++--
>  2 files changed, 19 insertions(+), 10 deletions(-)
>
> diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> index c20540497b..9faa532854 100644
> --- a/builtin/submodule--helper.c
> +++ b/builtin/submodule--helper.c
> @@ -509,20 +509,18 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
> ...  
> -	raw_modules_dir = worktree_git_path(wt, "modules/");
> -	modules_dir = xstrdup(is_absolute_path(raw_modules_dir) ?
> -			      relative_path(raw_modules_dir, wt->path, &tmp) :
> -			      raw_modules_dir);
> -	strbuf_release(&tmp);
> +	strbuf_realpath_forgiving(&raw_modules_dir, worktree_git_path(wt, "modules"), 1);

Overlong line?  Perhaps wrap at ',' before worktree_git_path() call?

> +	strbuf_addch(&raw_modules_dir, '/');
> +	modules_dir = relative_path(raw_modules_dir.buf, wt->path, &tmp);

Resolving symlinks with strbuf_realpath_forgiving() handles the case
where the modules directory does not exist yet, and unconditionally
calling relative_path() also cleans up relative GIT_DIR paths.

On the other side of relative_path(), repo_set_worktree() already
canonicalizes repo->worktree with real_pathdup(), so wt->path has
symlinks resolved in normal and linked worktrees.

Because relative_path() may return a pointer into raw_modules_dir.buf,
into tmp.buf, or to "./", keeping both strbufs alive until cleanup is
safe and avoids an extra xstrdup().

> @@ -74,7 +74,17 @@ test_expect_success 'gitdir config path is relative for both absolute and relati
>  		git submodule add ../new-sub sub-rel &&
>  		git config submodule.sub-rel.gitdir >actual &&
>  		echo ".git/modules/sub-rel" >expect &&
> -		test_cmp expect actual
> +		test_cmp expect actual &&
> +
> +		# Test with GIT_DIR containing symlink
> +		if test_have_prereq SYMLINKS
> +		then
> +			ln -s relative-cfg-path-test ../relative-cfg-path-test-link &&
> +			GIT_DIR=../relative-cfg-path-test-link/.git git submodule add ../new-sub sub-sym &&
> +			git config submodule.sub-sym.gitdir >actual &&
> +			echo ".git/modules/sub-sym" >expect &&
> +			test_cmp expect actual
> +		fi
>  	)
>  '
