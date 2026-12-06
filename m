Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598335;
	b=wg4twDKWnq5jt+AXOVrfuLTzEtRGIQ4KJFcXgKp8xPpAXxjYPXGF4m0e5YhaoIEV8JJM
	 TMsSlq7YqscqF+Pc0LCLE0xu8FVYnS2PXW1idpFnOUO8KFxXs4gcmh0tYfwbT+MZTgdet
	 NrtvcbKQn3h5hgp/iKjt6UWeKIbp6kCCusYokf4AG7FuiNVgM+XjAAuGekIWozMvp5FyP
	 0RgB8hoDmbUOCxQscVc1ub7Tj4cMjOe4Ld0/HMlH9Swonh9t+UTTok62QVbyE8vFyc1+1
	 J5gm9g6D0Lf+R4xAx7jdA6EHT1WfdWHgASKsK1SAoehGcokZTWXTiPULEXuP3AftysQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598335;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/yBwIiKPzXxLoL67RRNXtJRF7GoywtuNnoHS2px6JUc=;
	b=yb3iBw0TuP8A7joRznASBHmlPCMrHFnhIbNsUx1PO28z75kuhuQeLRP4iaa5PWxPxJwF
	 USe3fv20WOPHtkjfYEVOJxy94hZfcfwbpdCdCX4fg/a99XSYR1yogCdt+RCUTY7FxwZUr
	 FOfiZS4KxnjlyQFhxL4620XMYvwdW7yEZzfTMCqSB3M81tDyWXCZA2SOMg2RJgTvcJpmU
	 Lr/nzCdd1J7SbwsBiYXF76NSGpZLWxxDzvpBjvtmbbroUmUF6HVBh5LDCcAg3y0AKuHac
	 Yadtkon49j5kFB3zhKGO5+kB2Iq4UgYlqyHmTB2JAEPWOuXQnadlJxwrJUMuDP6E/3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Fk6t2gMA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kAOpuXHe;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B326606BF5B
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B326606BF5B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Fk6t2gMA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kAOpuXHe
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 7F0A0EC0311
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:33 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:05:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598333; x=1796684733; bh=/yBwIiKPzX
	xLoL67RRNXtJRF7GoywtuNnoHS2px6JUc=; b=Fk6t2gMAiz5jCGzBfpZrZS1Pbz
	mZeNfrvFYgeM8P86AGzkRaAZ0IGvVl40yzdnz7rIpvBpuKiOkaXFZULb9va2kghK
	TLS7XFM+fYshb6/gXXnCEy0j782RO2LC47iq39OOOZvl/Vqk1GD/QCSW4Vn/vkeU
	YeI25UAmwZ3tIbMPWkDHfrQmLaQJjcUzYw69Z1VPsLI3lVxir4HePTEill8WIj5l
	4bqThimOx0QEjFcUMm1WstJRGbYLyZWeYsvrSVil+aBuu4KWPPUF8r2GSnEK2Vhn
	BJ/EF3ZXy4P+71BeosPvRwz+Y33A+hODAzJHvaPd0auK8cBF2CkurI4K0GdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598333; x=1796684733; bh=/yBwIiKPzXxLoL67RRNXtJRF7GoywtuNnoH
	S2px6JUc=; b=kAOpuXHewS8Vcbex4BlBgbJTxasa1lf1ExBDhDHK7mgPC+h94rD
	xVA49+2WfEAOx+5SKAK1kPf/+YbC5JJpsvRT0E9hozTTJ+DJ1BZtg39c5dngP6zc
	dDuWMZ/LqScyhldGzq+TKaDdr9ZDEQs0B8gc8kfc/kyOvcD/W49D973Pi46ouvPN
	+sNgNgjB3fUgTu7c70zbeYr7I12j/7NW62o65Ip2rSepawzXAOTcKbFzUIg+pBrv
	YTQH32rhuGtDOt5JIqSjhHzn20NjCnFiQUuZzjqvIUA0LWV07s6ukVqDff+c65UV
	e1lKshBDR/abOknIk6J9YJYrci6O12boJjA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598333; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:U9gG25ywnBcqQDJUyu75dcAHj22Sb12KKCAGRJQhPK9E4SU
	nSZYzTiRTvGt7/2yMb4a74skXT5NzQoNXlz4xiMQzDDzPFgUsF5LlNa8lgRsO3ve
	oa3oUzc6UM1d8Y5kvWLC7P/bxe2mKfS/ZRTIItdNDe1HrE8BOiCNqS0kNoPe/8jD
	YYW4jhMRnbx4PeJTqDVgqU7dcCHj1xRVPnl73YhUTLVUyHac+tr05kHnGz3Kg8Nm
	hT8nVBGP50hTJRHiBo6Vv2PBs/84xneKCiGjEcGc1ScweTaUFP5YEB0Rg6Itw5AS
	g5VPRj++oYRwcVNkRcj7rJgFSEMunCSSJn9XBQA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:nvyeO6Yssdas+ph8E6V+PENx/jJSI0RS2JSd9MlOyw0=:gEhF4bW/ASE8WLTo5tLQzX/2TNOXt/0zRMzmJIfPoXk=;
X-ME-Sender: <xms:PeoVa4JIlgg7cRibrvBdqlYx8-60cSwWFqIQKzz1jsBrRJvxeiE_mQ>
    <xme:PeoVa_CRJlw-05obr14LWGXuQw-FJb7bwvPEp6xHlAHCuqMiTdDu8aPoU4nt3XlVP
    jbpQDieAYa47tYIHo_7u2qqx-vlX2DFUlPxs0SM6owMRccysb7y3is>
X-ME-Received: <xmr:PeoVaxBW3C9XsOluztL7srF0XluRzh5uodARXf8Bg9zgLJKy51heSwdvEsiW36MNJ2neBbRJb7nRMtnc2F4M_G3952QAbeQrpGjo>
X-ME-Proxy-Cause: dmFkZTGDwc3PRR0yoT4KaYEegAdHuiIvLMQvg9qiEios9Kq9/wuDr3p3hKaXPRuQ9cdlv7
    EsjaYUKKWri/XfXe2Mdy6rOpMRkZd0SUzu/fT0oo0ym207m4tpkwwaVTpqrgadchL1jGPB
    Qa6IvQz1DgVsXVVLTopD5kPpqa1EJRoRi+bFy0cRUhiFByp2WxCTAuoK1YerxYeSrWj/xs
    5VDgNvZOfe7ynPa+JjmFtacljTkq+U2p0eyGiLrFEWuyJM2XWbb3ae9XpjUANS1ihuX7l9
    p951gptKJyfGhRMB2fe27UTTI23G60a92pNVf9Z99HbrtW/uORnj0fNt4ShONz/PmIJ3UW
    z4iKJOlvfZIDlrJ+j22CNja1mkdNoGfoi1moAc/jNh+skCNdviT4Y+TSjKgms5FNvG1p3o
    Ijpkzt7qOqB7jTykBWcNG3D+F3j3OFgyC17J+GcW/gEblI8TwvFGUNbfDFJn0MN8StotuF
    U8wRgEbKDxpY7oXPyQakZWy6ofo/O0XXcTb2B8cnzQzTHZDcAeH/1eocb01vMeh0td4RYP
    Z41b6I9T5XpB5mJmO9q0wLmcwKYTHMqsHY02CDRp0xJHZwKM0cBCnCns90zIHB3Oe6s3yI
    3blYqfWzlx4lg4AWxBcCZ8QoMaJnbMACeOQwzB6GYDedmYVLw/Yzw4bN7Kdw
X-ME-Proxy: <xmx:PeoVaxAvhBL0Z_9LTvvD5tk8KPUwWx_dLs_NIGbly5Pq35nXrWiRCA>
    <xmx:PeoVa8omZhyMjQoQPXDZylQm5-JaTJH73TYu4RHt34g1GVj9XefKMw>
    <xmx:PeoVa7lZjNCgjb2taPnjG9tdjrzxQGgQhO-N7esdlm4mDisXOrO1QA>
    <xmx:PeoVa8yxI1_58aDmkC10-449a-LnK8R_p3sr14PzMahpxeSHvSVREA>
    <xmx:PeoVa0QF_tHq25QBv7imAHJ_tzghjrVLMIbaJThVEpklWUYbtmPG4XJl>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:32 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Karthik Nayak
 <karthik.188@gmail.com>
Subject: Re: [PATCH] refs/files: sync symbolic refs to disk
In-Reply-To: <20261204183132.82882-1-amanganapathy@gmail.com> (Aman
	Ganapathy's message of "Fri, 4 Dec 2026 10:31:32 -0800")
References: <20261204183132.82882-1-amanganapathy@gmail.com>
Date: Mon, 07 Dec 2026 08:05:32 +0900
Message-ID: <xmqqik16f1s3.fsf@gitster.g>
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

Aman Ganapathy <amanganapathy@gmail.com> writes:

> With core.fsync=reference, write_ref_to_lockfile() syncs a loose ref to
> disk before it is renamed into place. Symbolic refs like HEAD are
> written by create_symref_lock() instead, which never syncs them.
> gitglossary(7) describes a symbolic ref as a kind of ref, so a user who
> sets core.fsync=reference would expect them to be synced as well.
>
> On XFS, a crash shortly after "git checkout" or "git clone" with
> core.fsync=all can leave ".git/HEAD" empty. Git then no longer
> recognizes the repository and every command fails with "fatal: not a
> git repository", which is misleading since only HEAD is broken.

The motivation and user-visible failure mode are both clear.  When a
crash leaves .git/HEAD empty, validate_headref() in setup.c sees neither
a "ref:" prefix nor a valid object ID, so is_git_directory() rejects the
repository outright.

> diff --git a/refs/files-backend.c b/refs/files-backend.c
> index 1bdb16c0e7..394c85d9ad 100644
> --- a/refs/files-backend.c
> +++ b/refs/files-backend.c
> @@ -2204,7 +2204,9 @@ static int create_symref_lock(struct ref_lock *lock, const char *target,
>  		return -1;
>  	}
>  
> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
> +	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0 ||
> +	    fflush(get_lock_file_fp(&lock->lk)) ||
> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0) {
>  		strbuf_addf(err, "unable to write to %s: %s",
>  			     get_lock_file_path(&lock->lk), strerror(errno));
>  		return -1;

Because create_symref_lock() opens a stdio stream with
fdopen_lock_file() and writes via fprintf(), flushing that stream with
fflush() before calling fsync_component() on the underlying file
descriptor is necessary so buffered bytes reach disk before the rename,
matching write_with_updates() in refs/packed-backend.c.

Checking all symref write paths in refs/files-backend.c confirms this
covers every textual symref update.  create_symref_lock() is called from
lock_ref_for_update(), which handles normal symref transactions as well
as initial transactions via loose_transaction in
files_transaction_finish_initial().  files_copy_or_rename_ref() rejects
symrefs, and create_ref_symlink() creates a symlink(2) directly when the
deprecated core.preferSymlinkRefs option is enabled.

The lifecycle and error paths also look sound.  On success,
lock_ref_for_update() calls close_ref_gently() right after
create_symref_lock(), and files_transaction_finish() later commits the
lockfile with commit_ref().  On failure in fprintf(), fflush(), or
fsync_component(), git_fsync() records its trace2 counter before calling
fsync(2) or fcntl(2), so errno stays intact for strerror(errno).
Returning -1 makes lock_ref_for_update() return
REF_TRANSACTION_ERROR_GENERIC, and files_transaction_cleanup() calls
unlock_ref() to close and remove the lockfile.

Capturing "FILE *fp = fdopen_lock_file(...)"  would avoid repeating
get_lock_file_fp(&lock->lk) and trim the fsync_component() line a bit.

Totally outside the scope of this patch, but the fsync_component() call
in write_ref_to_lockfile() that matches what we see above looks awkward.
Perhaps we may want to fix both at the same time?  Here we can save by
having a local 'FILE *fp' variable on lock->lk and over there we can use
the variable 'fd' that we already know holds the result of
get_lock_file_fd(&lock->lk).

Other than that, looking good.
