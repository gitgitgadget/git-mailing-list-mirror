Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980303;
	b=n2be3iDCjoHhQ6iXVOnfWgtZMGEU+FsVY7yh4iD62ZAae20Efjo6R3UXpEp1vKZm45sl
	 2pJf4q7eC0tcv+KuVoa8T1s7BX9sQD8fexrAISZeoUVs+jroxP5zqvpPU2xIGqNXgapXX
	 4iRKr3IRffnsnnjnzwySQv83HiRFA/bDTj0j8NChNuYCpWcn+vvw56BE6TxELMYvHEdSF
	 vWppqVr/7evihzKznRMWozSVbd1b8qDeVeM2R11xT86egb4C7TJr0A03TySu1CtVg/Wqo
	 vN17XwQk7ey6O7DNwfi3hbGSuHEMs9kWqpKB60CSxAEsq+EGl1hQHbJ/4+rqU90MhOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980303;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=VQPSWuJz6nqXe3vCY13xx9i7ftDwVTgx2xpRwUjB+N0=;
	b=rD6IsYrAweArhONA/RFOdKWsIUE/AeUOqnguLJN50RycIs+oMaieuuRUNiDtt3+7KBFz
	 T1TQLE7eouzWkZK55WC2OizeJcZCFejF+VICs3Wbby4+m3GYbwtto9kSRZNS8CkTsAUcC
	 3xrbheuZWRrz8PRxShv2n9CODCdnbElfvDLl8w8VtHnXW8hHXedu7BTps4HCHqlb+Tqn1
	 suV9bV9cYE0hBBUBNrr64OKYDWWIic7XIGn2ZJ0RbTCHT8dJtwC7L9BsDF7a0R9RuoKF3
	 nOKb1oqnsvEdb9wDR2VdD94BkbSlqPy59Y8tYZq5LSYejZg+/T2rfceErCPTIZ+Crrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Avwr0PJ6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mUlGRsWx;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89341606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89341606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Avwr0PJ6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mUlGRsWx
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id A66071D00259
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 17:58:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 17:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797980301; x=1798066701; bh=VQPSWuJz6n
	qXe3vCY13xx9i7ftDwVTgx2xpRwUjB+N0=; b=Avwr0PJ6UOltLj3dun9RbnADV3
	QjoIkThC6uxGS412ufdITIZxM9MQibhmtvwv3d55+a9XAZapSKO2V9BOt75wv76e
	4aRrAKFMU23hTUhD6wVAtYWMzP7XQtbQ4kFA9U2v69t4qgbevjQGxg1r6PBkwIPE
	XXuAzNRdk+KfL9llgf4B/ULZ8u7Qh0eJZmIVbwnzAmD8Xc2Glo3e0i6HoISJYvG6
	vZwQRWYQTe3S0kgYn4rxSwF5NyhIh1WCF5f4yqb7zOO9RDPw6Y2gw+/2jr2L00eJ
	oUBnkSNm3zzSwRCFvIKkSVnjVun4auTk688g5AMiHXGQR/ep6bM6Px4tTv6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797980301; x=1798066701; bh=VQPSWuJz6nqXe3vCY13xx9i7ftDwVTgx2xp
	RwUjB+N0=; b=mUlGRsWxGZwfxnDvZvJ4HL2YnoE33cHIJaa2IzevyFHOKcgsBgi
	3SGZmaLi9Iuxqluueptke2S+k23uaYIFQseNFv4BOji6ULuYaOG2e0wFqlnfLXPg
	HZqFLG0i5m3UfX/9E63nW5lGTLTJVAWKbBX+u+y1OydJCSVngHPJ3nDybEcsI8t6
	zgKwPtt+OycJmt8awK3lOemRTe0WgLOEKuPyw34f3K7evFWGi5Ixjlqd7G6tYn85
	1Z/d/qZER1Xo/FRKF/mzT6WbBvH1mOC6RJE6mxsRrkt6OSm8Rsp7jhJqAB5j8opt
	qcAgRIubfhx2CRkPaxY2lVd3cB2gMGPQ1Pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797980301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eCUvCQaQ4feoj4FCP1M7HxL4n7DuXq6zwzjRIA0e8EYiIaR
	tRLFIpg08HxnFpQ+xY4l+RQMFIkbHZvRjokiciGzPqcMa8Z1LtZBMhwIejO0ASvd
	tGo0JFNyqQmrvrj1mm1tTiKQ9hKEt0/E3Vl+gEo8LIDkuryPzfnF8//fk2uj304I
	RkeJusN/8weyI8e3vs/mu1wEGz1b+/ZaMal9f8HcHhO7O41ZDWcHE4GLkgcLaKwj
	soHtKoJ4kBI6T+x5EUw3q8TC0S4ZhVFbku7dwTsNHSV4k49+8o9HrsQu7Wo+rBh7
	CMcGyWjo43+ArdZsoz954dfCLj8Rj/x0KzeI5zw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BmqkR0A7az5ojD4Z/rgOirJEypiRZG/H1Cd7yOw2IAA=:af/sYgm77FPlkCaP4MRO5mV0xi7r5H9sVc72J7yFnZ0=;
X-ME-Sender: <xms:jQAraz8v9GrCOQbEZG2Im2FOVPdLjsRso0BADHWrQw0ctDZcScUq2w>
    <xme:jQArax-8TBtb5-HkC0B-fLlQw67F_UzDiu_6GGYBpVI2pxxIFHDK9AW6K6oEn7D90
    naeTxY-SvNC_-_f5RAVtp5kpGjogs_GMDiCLNDMC67ydKjcvAGAi4Yy>
X-ME-Received: <xmr:jQArazTPh8olWfmhulBz2i4wGWlA6ZGh3AIThPjRYcnIHtZtVfbYEfHNm0wP1o5HitAF-ILBK0sgaWbmNPfK4lMs0JTUsw0C2w>
X-ME-Proxy-Cause: dmFkZTF6Cwfk8cjpQ/5zQ0nOcWAY7P6orznHoHeTH2AVesbiiU2TTDRNaPDcYOOAHAvH16
    wFTFGuNyIjDw/DU6xuNLYooJSJaUKMzc+wQkeJjqEHNCqmnxhSGs3NGD5P3WP17uz6jO7T
    JU+h2t6/Y96ajmm9hMVmVUvyq45yhpZjLOvFj4i1ytn8tNV2nfVgyxtpoGrXSQitqbz7hS
    uehzwmCXiz+nODPUE00ll6VhQd9L1lZ9BuqiKo+g7yhRMI+EiyNhOagKubo5bZykFanENd
    k1Dkn7wmUuO52A5JFZ7zHi6P8RCX5s8znuageb4jjdlznS4jES93J1TrdQVi8P7hQEXeNU
    IbW/QSLKSM/1Li7nsUXO7ZwTanolLJ7VOfdUPWkX7FyS7knsgqqZHILKhNQw87n9nUnJJn
    5Am8yjrFo/n6wDWRFc+3P+CI8OSAEzRdT3aRVr4LMA9mFmLY6J0/kd1GtnOh1xBM9CAqda
    qMB2/e+EeO7iiG67d6NfRgdvj6cFU0eDF4kmYN4Q4z1IuU9qF9z3+dRSQupS+4GXjUeP64
    /fQWfRD3qR2X/z+oXLQ/EP3Sp8IRS1oBVoReg3GHHOG3hd2bgZmX8qz6lmbAdlCSS/l8zb
    WzLQOayIwz8EOyCS9IVnEmcCqFHAZz42QNcMkGzMTjFa5fak4MCoEGg0voSA
X-ME-Proxy: <xmx:jQAra1dfm-pEFdRT2uFJrRSpGtQLisQUcidd8eSyprqFbPvwFrq2LA>
    <xmx:jQAra3CWuBliX782oKhGQKoWALFXP969xF0fWvCCLUObXrod_8zvhA>
    <xmx:jQAra3kNTuzRZNSnTvd_ojaiwgvCKVG_T0jZdrgA35kRhPSzLgGZJw>
    <xmx:jQArayfOvIqhmBKFr1yiSHkM4vBMn2G94A6U243-SUB4eAXm4KD7Hw>
    <xmx:jQAra2YjCatEsIYAGLT34lEE5gv2VcBL9rFxAf61Tx0iutmkz9R0r9X_>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 17:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Nyan Helsing via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Haihua Yang <yanghh@gmail.com>,
  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
  Adrian Ratiu <adrian.ratiu@collabora.com>,
  Nyan Helsing <me@nyanhelsing.io>
Subject: Re: [PATCH] submodule: respect worktree config when updating
 core.worktree
In-Reply-To: <pull.2386.git.1797913158736.gitgitgadget@gmail.com> (Nyan
	Helsing via GitGitGadget's message of "Tue, 22 Dec 2026 04:19:18
	+0000")
References: <pull.2386.git.1797913158736.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 07:58:19 +0900
Message-ID: <xmqqh5g4sz1w.fsf@gitster.g>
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

Good explanation of both the trigger and the failure mode.  When the
main submodule's gitdir is main/.git/modules/sub and a linked worktree
has gitdir main/.git/modules/sub/worktrees/sub, writing ../../../sub
into the shared config makes the linked worktree resolve that path
relative to its own gitdir and land on main/.git/modules/sub.

You have Yoichi on Cc: so I imagine that you are already aware of it,
but there is another topic yn/submodule-worktree-config [*] in flight
and it touches builtin/submodule--helper.c and
t/t2405-worktree-submodule.sh, which this patch touches.

 * https://lore.kernel.org/git/pull.2306.v5.git.1796827838.gitgitgadget@gmail.com/
  
It addresses related area but I do not think it fixes the same issue as
this patch fixes, so they can co-exist, but I wonder if I can ask you
two to join forces to solve these related issues in a single joint
topic, or are they pretty much independent issues that mixing them
together is a bad idea?

> Use repo_config_set_worktree_gently() on the submodule repository
> so the updated path stays in config.worktree when enabled. This
> keeps the existing shared config behavior for other submodules.
>
> Signed-off-by: Nyan Helsing <me@nyanhelsing.io>
> ---
>     submodule: respect worktree config when updating core.worktree
>     
>     Related earlier patch:
>     https://lore.kernel.org/git/pull.2035.git.git.1756397539285.gitgitgadget@gmail.com/
>     
>     This patch selects the config file based on extensions.worktreeConfig
>     via repo_config_set_worktree_gently() and includes a regression test
>     covering the linked submodule worktree.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2386%2FNyanHelsing%2Ffix%2Fsubmodule-update-worktree-config-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2386/NyanHelsing/fix/submodule-update-worktree-config-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2386
>
>  builtin/submodule--helper.c   |  8 +++-----
>  t/t2405-worktree-submodule.sh | 14 ++++++++++++++
>  2 files changed, 17 insertions(+), 5 deletions(-)
>
> diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> index e06a724ad9..244d6ef916 100644
> --- a/builtin/submodule--helper.c
> +++ b/builtin/submodule--helper.c
> @@ -2751,18 +2751,16 @@ static int ensure_core_worktree(const char *path)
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
> +			die(_("could not set '%s' to '%s'"), "core.worktree", rel_path);

Earlier in ensure_core_worktree(), repo_submodule_init() calls
repo_init(), which reads the repository format from subrepo's commondir
and populates the '.repository_format_worktree_config' member (and
extensions.worktreeConfig is recognized for both v0 and v1
repositories).

When the '.repository_format_worktree_config' member is set,
repo_config_set_worktree_gently() writes to config.worktree under
subrepo.gitdir instead of the shared config under subrepo.commondir.
When it is not set, repo_config_set_worktree_gently() falls back to
repo_config_set_multivar_gently() and updates the shared config,
preserving existing behavior.  If update_submodules() runs inside a
linked submodule worktree that does not have core.worktree set,
repo_config_get_string_tmp() finds no value and this block is skipped.

A minor comment on error handling.  When repo_submodule_init() fails
just above, ensure_core_worktree() returns die_message() so its caller
in update_submodules() can handle the return code.  Calling die() here
preserves the behavior of repo_config_set_in_file(), though cleaning up
abs_path, sb, and subrepo and returning die_message() may match the rest
of the function better.

Thanks.
