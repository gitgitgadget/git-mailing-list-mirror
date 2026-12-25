Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798210103;
	b=AVzqSYOMDWbU3HZltZ4mzuwI36MPt1WjB1+PjGDNcayYG9JcBW2+eppkiK2XjUADeNRj
	 //1VTdmgiVUYIR397t4JkFXsEtVB9Q+r1cXWs8GZNji095oBk9pZDfYj6B/vzf3mXHO4N
	 HTNRFJQa2ZHoswaKslbohPvRxQxcQ1gGWeiXxHYF/fU0oz/HwtEe/qPBs8cLojCjXR5BQ
	 Au8y6yIHIUJqp3W5smWOxjFtw+Rs6wrrQuSnX/mfd9QKe7XHecA8EsNqCZdyGYNqae2dL
	 kCPygQ2KWQbb7vp4OymsIMzjuIipb1tU+EKy321F11XQofu8Wp0rDAnWQXZ82RtalGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798210103;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jUd7eFljPbMdCvsNPu8bjHeUcg/sjUrdRDfWbPJU8KA=;
	b=dOouMUD7MglTAO2B+V88xpoghfEz0ALRpyYkCQBgG4QMa2vOcibKA41mUgvxhPsF6Xf2
	 bllQzkgLoKI33C2JCnjP/X4aqQS6DXmyzLACYlaoovjQbeyfl08lcZOLh8bF+lluKPWt6
	 LclQ5p0oiAs4Cp/ICLxpqbFOilJaT5iKiAv8676kCzY29K9svNrCamrszyt+2qrTfU+Wn
	 cIRifyN0H6ZtrMikKS58RjRnHpYNdpCeLeu68807s/9yCBtPl+FaOpJiEWrfq6V8MhQ99
	 qrtjUecb0iNh0XuVj0ZNrAVcNIY+2CY4Mx3Vbl1u3LEcSC5saJnxUdP+Lb0/iM8AoDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="czhM0EV/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kkq0Io4f;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C19A3606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C19A3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=czhM0EV/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Kkq0Io4f
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id BD475EC0303
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 09:48:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Fri, 25 Dec 2026 09:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798210101; x=1798296501; bh=jUd7eFljPb
	MdCvsNPu8bjHeUcg/sjUrdRDfWbPJU8KA=; b=czhM0EV//KvJD0qU0HtaVCOagN
	f3us9yD1NGD9aPl1doR1RnHiUD9Arcj1r/De1f0RkRYPRRPb2SY1vnXgd8Q4Hsfa
	HSk7heFrqpaocVe8NmEVEaOkIVB3MFN4X6W5NY+C2Yr20YUqr9wnpFPr5NzODKSo
	0WGk1YGtrlQRTQ8ORv6XgVTGmk4qHpSyc7ZBxMDKbImPV2VCDFiHc7z2narWZnWs
	yk5ob2lCJwhx3ZDU01+t+HnAiEpDgV38RbxkwUdO/fiKm58I79WdjgfpzgYXzxwU
	KKq2KdEsZWVocsUoJEwaO+e1oQY7jwxS0edQI7WNvA0+PZTPuPW10NHWDIow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798210101; x=1798296501; bh=jUd7eFljPbMdCvsNPu8bjHeUcg/sjUrdRDf
	WbPJU8KA=; b=Kkq0Io4fST2AODhHxN1UW6wFZuSHuvN+PTvwIH3qDog+nE30VSK
	5PSt7srn76Z2h7Ij72PM+7kSqXNalq0NzpnN/cJWWSI9XqDn9OtmXlY+l4o9ACcq
	Fn22ELvVXWpEwi4EfL67OG4otbW4dQrUSNYeBcGO+EFFzI1XKTyS0/2pt9CWrJt5
	4Hj0VGqNq0QNUyDJwAiCGkfVnU5eAwRXHpBmdlph2urPrCeoJaocTORxXIggVz47
	/H0ycaKrY+41S300ChbDB8FAVR2EKKVMCrfeGIkGEAiHkdR8Qq2rKZwwXjtEwOK0
	zY4ImZGuCfrZAZiLs4XQcMwO3ba3sZSXnmw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798210101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bYkTWdU+fMlvhSx0FIYiBHqFLfzx00elqUJJEBkut1xX52c
	qrHnJJYDnOElZ83a7lwWVHezKgwAvEf/ru1htDRt4aTaus7UzFOouHzAthQ98hiT
	hba3hCSsjiQ+4IN7DNcMmC88dcDUOB8zOVGSoehLn1lHipjF5djQJ0KykpITs6CO
	tVGXSxFB4uguETJgM4CDfQAkRAK4ZpUz6dyRCGNtJuT0DQjVPp3swa1sQ1RCX/gD
	2Wx/ewhfmYZAZODKwUcKTm1gExoSahJ+vuvfYdvViWOA2L5LbysHUc/FERtwYBs0
	VFsjJeAxp2lICiLgmaWKROD7dJ5t0QVttKfv6XQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:pUVn5+mEc4x8J0Psin3i3NIG/jly30DFkfkzXgC6aos=:DQXA7U9t8oFXXKsxEHIb1+thHv/mK5X/POWDMSmYtGk=;
X-ME-Sender: <xms:NYIua2Hhf2BhV1l5MQ5bYS9GiS12TOPKZZjrJoYYp6gYdzvXER8SgA>
    <xme:NYIua5kgKt2U9deBTcSbgTKKldpl8M7KntBVvmokmKfLk_J_4MJ063OCDzh33EWDx
    uSsiQos3FUcbdmvjns_dmtyQygerXpddhzieOTe2LsLOYNI6CsY-A>
X-ME-Received: <xmr:NYIuayYziao7s18nkBhkHsuP2H2BbkNPNAiAMcnsuLZDBgqFjC_N4sN52f8PK6tB7bmJHAtAO9CqXA5CFf38dj2mRDuWQTi5Yw>
X-ME-Proxy-Cause: dmFkZTFyqvIxTuP5ymrjNSEWXsetGvvBobUegR7bsU5XQTg4ogEjhUm2iSX17jX0Mlv/Ha
    /cr8jsSSN0c6/CUxIu7orIuA7iczvkEch2Ik7kTmCI+DzckhHLfE6VamOrBnS1Y7qWW+Jf
    ktc7hLks14C3VBkYc1bw+HxjtiP7ZWGK41/WTyFW9DAROB6TA1zKkkWm68mQw/Yg2pUPgV
    R75Fxu45Es6JOEpDdu17E6qO+Q1QbTr8s5T8r1FPw0/2CdsfjhFTY8tIOi++HxVIjdJ+Sz
    g/9ZYKh8521kgT6Wn92NacFDfbSCU9kLtVwvX1NMk13+749zdOd94XOsvK2iRF9EBZxqjv
    xdG7YvXQyqk1vzk7E9js1acoPFgAlUdvPQLkERgAK3iIysnyHhqzACSZq3c0oolT6ow05P
    z7ZOMGi5IhkBWiUzRMskr9mFQ/7m64MVfnlmzKIVy8FqCcfTlQw2zFipp8YfIiZuVdNvTZ
    rM9m+Pam61O73gOrmyYW6/yyxIZFscnLo07z/OyuzhecTuMQLFUmBtG9DnbUF6UAsL3IOt
    9pTItWbrIEDMSl24sdzjI6n9Oe1iyIpbjwWiWPGL5Wi9ZKkdGTwi7ZAgZsOtFjeiNyjqdV
    vKyBBBMyO3N2u0Hd20rQnyq40An2JaF3vmeVvV9FmNefJ1D3t5pRZ3WNvrjg
X-ME-Proxy: <xmx:NYIua2FZFopKoVrnBP-XpFww6J6mavjPSXSkYRPStkU1KCyq809o3Q>
    <xmx:NYIua7II8qr1desu7IJF0Y8nAbNFP5-3oA36vemcjVA4CdqTy8h8qA>
    <xmx:NYIua5P_Qu_mMZwf_8MjU3Zv2S_wa9JfLjwO3UZBZzRMNVUoywgNYg>
    <xmx:NYIuazk_g5oXa_GoEVCx1bnJtJNY5QvJxCWtlJUbFYkvLH9-6CiF1A>
    <xmx:NYIua_BaHUarX5RGtza1egXKT65VUK6UeBNUb3K1n0zyUnQiOwQvSWYl>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 09:48:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Nyan Helsing via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Haihua Yang <yanghh@gmail.com>,  Yoichi NAKAYAMA
 <yoichi.nakayama@gmail.com>,  Adrian Ratiu <adrian.ratiu@collabora.com>,
  Nyan Helsing <me@nyanhelsing.io>
Subject: Re: [PATCH v2] submodule: respect worktree config when updating
 core.worktree
In-Reply-To: <pull.2386.v2.git.1798167074196.gitgitgadget@gmail.com> (Nyan
	Helsing via GitGitGadget's message of "Fri, 25 Dec 2026 02:51:14
	+0000")
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
	<pull.2386.v2.git.1798167074196.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 23:48:19 +0900
Message-ID: <xmqq5wwhzaa4.fsf@gitster.g>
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

"Nyan Helsing via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Nyan Helsing <me@nyanhelsing.io>
>
> When a submodule has extensions.worktreeConfig enabled, updating
> the submodule writes core.worktree back into the shared config.
> Linked worktrees then resolve the relative path against their own
> Git directories and can end up treating repository metadata as
> their working tree.
>
> Use repo_config_set_worktree_gently() on the submodule repository
> so the updated path stays in config.worktree when enabled. This
> keeps the existing shared config behavior for other submodules.
>
> Signed-off-by: Nyan Helsing <me@nyanhelsing.io>
> ---

Now ensure_core_worktree() cleans up and returns die_message() on error
as suggested, and repo_config_set_worktree_gently() writes to
config.worktree when extensions.worktreeConfig is enabled on subrepo,
while falling back to the shared config when it is not.

The new test checks both that the linked worktree stays unaffected and
that core.worktree is written only to config.worktree. 

By the way, is "Nyan Helsing" a name that is in line with the sections
[[dco]] and [[real-name]] in Documentation/SubmittingPatches?  Just
trying to make sure.

Thanks.

>  builtin/submodule--helper.c   | 12 ++++++------
>  t/t2405-worktree-submodule.sh | 14 ++++++++++++++
>  2 files changed, 20 insertions(+), 6 deletions(-)
>
> diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> index e06a724ad9..a8c6481a53 100644
> --- a/builtin/submodule--helper.c
> +++ b/builtin/submodule--helper.c
> @@ -2745,30 +2745,30 @@ static int ensure_core_worktree(const char *path)
>  {
>  	const char *cw;
>  	struct repository subrepo;
> +	int ret = 0;
>  
>  	if (repo_submodule_init(&subrepo, the_repository, path, null_oid(the_hash_algo)))
>  		return die_message(_("could not get a repository handle for submodule '%s'"),
>  				   path);
>  
>  	if (!repo_config_get_string_tmp(&subrepo, "core.worktree", &cw)) {
> -		char *cfg_file, *abs_path;
> +		char *abs_path;
>  		const char *rel_path;
>  		struct strbuf sb = STRBUF_INIT;
>  
> -		cfg_file = repo_git_path(&subrepo, "config");
> -
>  		abs_path = absolute_pathdup(path);
>  		rel_path = relative_path(abs_path, subrepo.gitdir, &sb);
>  
> -		repo_config_set_in_file(the_repository, cfg_file, "core.worktree", rel_path);
> +		if (repo_config_set_worktree_gently(&subrepo, "core.worktree", rel_path))
> +			ret = die_message(_("could not set '%s' to '%s'"),
> +					  "core.worktree", rel_path);
>  
> -		free(cfg_file);
>  		free(abs_path);
>  		strbuf_release(&sb);
>  	}
>  
>  	repo_clear(&subrepo);
> -	return 0;
> +	return ret;
>  }
