Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625118;
	b=HudhrbfyAxxKI/2wiP+adcrW60E7F1hg1jwatFOASEn9KfhMTcsptoVTfR2Om3vYwje+
	 /1ibGGibbhKKMaAz7G9CQYCPauDmuzMCyS6ETxKLjICcQRaNpvd3S92sLGgtMLjG5/Cx2
	 KzXJisY/PVDSQPLPztDIEqYxWIv+AZNWrQpQ3dTSSqniL99Q7BdVTRBN0SJjY66pnlSIH
	 ysAx2KhEjmw1cIIHogeedZpUeb+gnCoOCauUGMOu5S9KWumewtDULJu1TKqaJ90gt/p3i
	 6UVMBWLi5orY7q0bjfvTjf0y016lLFUKAFGnFja79SJGVSP4KFxhvkTc4VlUxXjCGfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625118;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=sy+/yzYir4Kp88aI8fk8Yxv/Yiq+/sevukC6IcqLfAw=;
	b=OVT1ClGVDDNd0KMc5IJGkrXCXV1//2YuwVPMaJEj/c1sGjGvghyFqsmzNUnqfK7Qa40q
	 pxRohTXAQ2cmyZQhIH4tuDP6nrLc8URa5TVyMaQOCslcs1PO39EDJtYNZVcD7at3RSJrC
	 GwN55nCSqKj1IK2TtQELFxQi4OvJ/G/hhzVbhmw1fqhQyTNflD1zdKmSemJLol2stZxlB
	 Bz6VqztrgnliTwA6igsEeruGIJXBwUcIFVpZg4dnQ/2NvHux5rpM8ORmOOlrTuDKm8oQS
	 ZxR/GPT5HX4E+IE6cHE/6YbxpZD98HUxh2ydEj23FpnkwjwZnc1wZrGPmESeRC0owLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ft3ERqAY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EjSQbdSz;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA84C606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:31:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA84C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Ft3ERqAY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=EjSQbdSz
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id D783DEC02E0
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:31:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 01:31:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796625116; x=1796711516; bh=sy+/yzYir4
	Kp88aI8fk8Yxv/Yiq+/sevukC6IcqLfAw=; b=Ft3ERqAYbwvTfl4a5D/p+6qmdo
	gQLk4tLjFUmpT6X/P9ZYC6a502unf6V/2Z8/MCBkp1stY6zrtSgUuLcazMxzgiAK
	DdgkLGbcc7T/ACa9XgwgGDC+E97622cdduA/jOZMipHwFMr9AeFbq+rpu1p306gx
	J4ZaIEbw0heFPxmqhlnqESl1MhJtBFQ6Bi/bp4DjyyxI4v+3cL/GG9mRCTH6wLEr
	nKB6tmNpOhbg5lUAleJ408UO96C3Q48o5llQ2NJ20C5IzLq1ZIFHzF0F2xPTGZIa
	EtF/mUHUsvCAViph2IayVZofGAjNpIApXEUKagfxC6j/tWktKu5R0TQ+MH1w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796625116; x=1796711516; bh=sy+/yzYir4Kp88aI8fk8Yxv/Yiq+/sevukC
	6IcqLfAw=; b=EjSQbdSzbYd/OP5UP4TGxF1rbSBhEi471jjKYxkNPKbRXBEoNUz
	hw35yl3VmrN1yvZRb1ODzlj16wnlI3Sl97Ss/dqeA/i9WusR2LLorXKp+7K5CuIw
	ZdWh9PbNmoa22lnknthkXGqSaq5+Zl5GtKKLL6yJajYCcWDxX6xTOMhDDl/j6ufj
	fEE6ELcPYbtvI7urjr/1G24D5dkajlWG9CXsN2+ExfTK+y23OW2fclHKeVI+L3HI
	rLStb+gyy9xWmzizTATkgSMAzzUc0jjGSuq3RDFRe2rsFIs8v1UAazV0NtQqpH73
	QU9YxaUrJzXhuOnhhX0m4JQbkvNXym32wbg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625116; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EVliPkT9+FrYmEfhtymzc31cKeJgFiBjhrUgPpQpxnXBtZD
	3HVFehztund3vXTitdc4Efr/51AtC8YF/2es9cbyFvOacGbkMZ7JTJ5/yxV8KALR
	RKK26jiVqOhZhR/7hMeirswaZamgZfSPBwcvsVX/RXaK4CUARMCrGz5Gu/Fjcg5q
	m0aSchNiuhzWi+GI20h8jRt0w9roArPcmof46Wv6DeUo3/yemL3yzBdtKyupESAZ
	nQbDGC6uniCLKM8mKIDvI3/tmzx2dMNXShMOwV/7QB2Rt7rFgNHNdKc3RDT6acqW
	WpBGB3MfNP/nzDZdgWwoD3v6pgB/D2Nl5VAUdow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:LMdMNpXuoZ9okj/+VieSEHnac3Gp4L/QCvIABVxrgn0=:xEsF12AdXse5FUg1/ga5U7WArfSEhY2lj+NSLNQp+fs=;
X-ME-Sender: <xms:3FIWazCvYswMi_FIryUUi9iRTWWeSYBcXC8FVl_m-MCahAEJ2sPyoA>
    <xme:3FIWawh42DJ1GIuTGcSp9mBLzd52Zm7VY6o-01tEh5nsc58hNwmWghrxZJ-Xvv26y
    OeeY7L6w0AA783yXmTvjgNMWqEdcWCSwGxxlxw_FNUGl6v3FiWWOxOO>
X-ME-Received: <xmr:3FIWazlZTCeasz3qpeR2ClmJkz8Z-TIGIjFuthEKZl3rrJ_WMVIG0IHo13yP0JAsGePATScwgI_s8yOOEt0dc1qNL9tYquL-bDag>
X-ME-Proxy-Cause: dmFkZTFTG1JgGJANQO2jWEDAO8pHS+xS77VMpX+V+E2y5sJ+s3UDnhGD7RKSbbhakRoqHD
    N6kGIVAhNF5SngTm0UOpIN9esLX4Z0hXKdf3L6DsSgvcmSV+ASipQKKz66e34U80dBOzBP
    PRnECMLbzc809Ts6pEKBEc+N9W0x7MeikrhbaNln9AnQPM3qaedSr5eNwSDyjZTE7bIeMj
    Zr+vwRhyHN0SU1Kh21/tWQVxRxcP5Lq6pGQY4iLjsnOtFLallUd5drF/coB3qb0/UU7dog
    eBQFphFgTSl1bCAdvGHk9kO5oBSW6bYsBmYkI8n7aK7GJlWCYS4jam1MYwCcXIwpG+6ckh
    t6mNIe4L3z+bcbQRXlQagoYiksa30ReZTmZWd37hs4qatnH+8cvvCxH+5sGKRZcpIVTKDa
    13r7zcIyvSSd+ixfUqOzs/IaXY8c0zvyAebi8Ba6pwpRKkDq5BVKsydrBkoV6s3+Hk0kc9
    V6t/6LXF5lIePzuiqdbMXwkL+3lxMPueurqExZymaGhsdE1gacBXr/U+SPTVpedCAuavMF
    eVmdgtktC/3GVckHlHM5MPCE+wl2uyiZKdWfOabMGzTv1oNrF4WoZhJQHjBEfEA49S4X1j
    wHg9Hlj25flXmf7QOXEWGNSMEpUa+TNHCyKoySU5pOspMAWDaOwDHgJzCfsw
X-ME-Proxy: <xmx:3FIWa0pBV9vbnI-xW4XsNkZfnyk9d28WUqh6BVSUO8Zl2z9vdmnDHw>
    <xmx:3FIWa0F-SNL35RREcrY95p30gjt6I9CaoVPAICaIcqbVtZ56Uv05Ow>
    <xmx:3FIWa4x1zroqlXY0jQY_T1baMe4M-msnct0KnBshfdK1dJAdXY1eqg>
    <xmx:3FIWaxroflQ9rJGWxdglK4JTI0IuW7wrm7p-Eb0NFZZM5NQCY1f0pw>
    <xmx:3FIWa7HgjAz8C_7E1nSHZJyTc_oggv8ULERWOXtrsM_yF23t09Ufz5-4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:31:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 4/4] submodule init: copy submodule.<name>.gitdir to
 config.worktree
In-Reply-To: <cfee53fc4435f6c2a512b761985121aaea55aff7.1796245612.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Wed, 02 Dec 2026
	21:06:52 +0000")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<cfee53fc4435f6c2a512b761985121aaea55aff7.1796245612.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:31:55 +0900
Message-ID: <xmqqa4mh7g9w.fsf@gitster.g>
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

> +	if (!strbuf_realpath_forgiving(&submodule, submodule.buf, 0)) {
> +		strbuf_release(&submodule);
> +		return false;
> +	}
> +
> +	super = real_pathdup(repo_get_git_dir(the_repository), 1);
> +	matches = starts_with(relative_path(submodule.buf, super, &tmp),
> +			      "modules/");

Using strbuf_realpath_forgiving() on submodule alongside real_pathdup()
on super resolves the symlink asymmetry from v3 even when the target
gitdir does not exist yet.  strbuf_realpath_forgiving() copies the input
before resetting the destination strbuf, so aliasing &submodule and
submodule.buf is safe, and all temporary buffers are released on every
exit path.

> +static const char submodule_mismatch_warning[] = N_(
> +"config '%s' exists but was not copied to the worktree config because "
> +"it does not point to a gitdir for the current worktree."
> +);
> +

Dropping the trailing sentence makes the message clearer.  It is now a
single sentence.  Documentation/CodingGuidelines prefers omitting the
trailing period.

> @@ -491,18 +525,65 @@ static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
>  
>  	key = xstrfmt("submodule.%s.gitdir", submodule_name);
>  
> -	/* Nothing to do if the config already exists. */
> -	if (!repo_config_get_string_tmp(the_repository, key, &value)) {
> -		free(key);
> -		return 0;
> +	if (the_repository->repository_format_worktree_config) {
> +		struct config_set cs = { 0 };
> +		const char *filename = worktree_git_path(wt, "config.worktree");

Shouldn't the reference to the_repository here replaced with wt->repo?

If we were to liberally add references to the_repository, then we didn't
have to add "wt" parameter to this function, and instead used
repo_git_path(the_repository, "config.worktree"), which
repo_config_set_worktree_gently() already uses internally.

Adding the wt parameter to validate_and_set_submodule_gitdir() and
updating all seven callers in create_default_gitdir_config() is a
sensible thing to do.  

> +		char *tmp;
> +
> +		git_configset_init(&cs);
> +		git_configset_add_file(&cs, filename);
> +
> +		/*
> +		 * Nothing to do if the config already exists in the config set
> +		 * for the current worktree.
> +		 */
> +		if (!git_configset_get(&cs, key)) {
> +			git_configset_clear(&cs);
> +			free(key);
> +			return 0;
> +		}

When config.worktree does not exist yet, git_configset_add_file()
silently returns -1 on ENOENT, leaving cs empty, so git_configset_get()
returns 1 and we proceed to inspect lower-priority config scopes.  Good.

> +		git_configset_clear(&cs);
> +
> +		/*
> +		 * If the worktree config does not have this key, check the
> +		 * effective value from lower-priority config scopes and copy
> +		 * it to the worktree config if it belongs to the current
> +		 * worktree.
> +		 */
> +		if (!repo_config_get_string(the_repository, key, &tmp)) {
> +			bool matches =
> +			  submodule_git_dir_matches_current_worktree(tmp);
> +
> +			if (!matches ||
> +			    validate_submodule_git_dir(tmp, submodule_name)) {
> +				if (!matches)
> +					warning(_(submodule_mismatch_warning),
> +						key);
> +				free(tmp);
> +			} else {

Wrapping warning(_(submodule_mismatch_warning), key) fixes the missing
translation markup from v3.
