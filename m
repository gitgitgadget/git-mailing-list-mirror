Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797570405;
	b=eG5iJ8AQ8g05oA+zrbWZFMYPfEqJvYwXxp+TRys/z/XilsRuj+sQL9q4hroooq4j2BrB
	 D4cGp6dONWRooE/UCI5AXZYW5V1j0NEh6bT/mM5+wIXxQJxVCmipymSy84L6VysFN8WAl
	 l7iUxdb+BmHPdSiyZ3iBBL95Wr08JGdWZwXfo1dVBVJ1Ke8HtTlf4WlCs5vP7nvT9LXpc
	 oavdtGYjBrHso3d5F+hW1Ov4pF/yDuN9jzwnRJObEUsOCsV7weAbcFmQwUsy/TzWf2IQP
	 bjtNLcNPZwQxhlGV7iFDtMZbeCwvHcvMry6wXiYh9Zr4FpWZ6RvP2cfV2h9uvNg42ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797570405;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=q6liBnKWZnXcZ80S13S+oWu3vjxPHRXXrTxny0b2iNE=;
	b=ne1awhwIzZ1QtRrSJIQnM0waSE7s+928wd8jO48oLJiO8YYjUY9uEVz5lbNxiGnpd010
	 wgv6wEn3A0MsJB2SvhBdbRKGAKSavdxbXXSjpAv7wBVojFCqpcbPouyLfVTwNMyAWFHZN
	 D2MRkLmR8G0XUjFpg3uSM3BtaO5tIl6am6cFxcJVCggFsSyNg66VbryRU2BuKYj22+ZzH
	 bDvPGY/FVJjjaoO1CAyXAZenpN8BWeslEbH/Kmn9vrJ2yoZVjbwvrCkc34jPGYSLwo6UN
	 XXx0AQ0wNnG13lm53WS5bsQYSIbWEedJ/oR/S3jEAGmkKlORwbU51CyWJfLVS3RK5GQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=aarAW6Xq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SfDEdWSQ;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FC0606A31D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 05:06:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FC0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=aarAW6Xq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SfDEdWSQ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0117D14001F3
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:06:44 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 00:06:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797570403; x=1797656803; bh=q6liBnKWZn
	XcZ80S13S+oWu3vjxPHRXXrTxny0b2iNE=; b=aarAW6XqFNI6v3YLf/LZ+Wo4wm
	Y6ROzRia1udqyMMdHfWEzt30cTkKSbJElKwLKNKK0Ql4Yt+yL5Z7ST2yj3DasL7T
	FLEobqcRJxnlorPGui+EuEOK1dJRU48PYanF0BHOtjIYey0TOaLnec2cMGi6tCNn
	2giaA8GU7ty8Jyh198BXRZZItFI0ufqFVWzzHOFTu5y94D9bEXuxlPMlWOPJ3Hk8
	P6LLAAxlizjoM6vJ79FoODwiq6+Tel+NSp21o9BR70NRItt00Us0bCHzzZTzY5re
	gBrjGNwrc2fE35nhiV6IEFnklvuGBFycbCumx491bVYHIRhOalu7+pbexveQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797570403; x=1797656803; bh=q6liBnKWZnXcZ80S13S+oWu3vjxPHRXXrTx
	ny0b2iNE=; b=SfDEdWSQEQwSu8WBELBJmlw24llRwpeQohoVI1s4chKwML7Y0GC
	w2QCe6xUxTKDJrSywtexxsRwNH/85tZOaW09bFFx0X5O/6Dpwrmk5jmVsL8xpbc0
	k/Rhh+U9cBJKOfOkLyvs5pR3xWB5jBtL9ZTFs4w8KMxZVbeEL5xhH8LfrOw6sEea
	cbT+24qQrEXRF79yRZbfEPndYSrD+X7DBRQCB1i6qV6ut9mGkOaj2f6LGUyui6gk
	cWVoqFdjuIV3eX/PxGjQh3ReUkhk1ON6Yofrk9tHPbZhz7TbyYwQFCVuj/VgExfW
	hkom6YGBZ7IYhOwhj90mIbQsupOQrhwkNgA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797570403; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Za783g8Nan09KbpA5TKrcQRtCRB9cpK8TDU6KGZ6BMXxAwi
	poZyPks/puqsy+VIbbsY2CgL1YH9eIfXge90zLE84tU+5OJPIJh51hqSVlrSavan
	xkgJFjW15WGYJV3Y/4ECetJXgEITE53G8fnSnEx1nCFDBhHzn3L+vbBcO0g8GypZ
	EfCOY9ThM0t7DQ3cYn8jaOp+ejTWdvORf7m/War8d4f8RcBpyTpVs6rsM9LmvqJv
	G79HSMI1hq4dcD0dhzdI1MIyBRR81wTfQ1Ky445MsL2MgM5chWvSumPpHji+/9H7
	1aGf/xAU8s/XF9M5Y10PMJbG4E6aLl+GW7No+tQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:7UFYleqKmpu0Gu8w+2HA/apztKdGF1KODDCjFyx38+E=:2T/8dZHSlII/3IwvmGh2S6gLq5tYrh8+KO9sWeXxs9Q=;
X-ME-Sender: <xms:Y78ka0BScTAprFOGH-MCkghqdzgbXXsth1UaVqEm0tzQ2XQoS6RqUw>
    <xme:Y78ka6PGlrrWcLpmWCi8g_Ob0N9PHeO932twNHfw-Ckjv8nYfbLIMQTamsaIufqgv
    qQJbhIqJOQTepoZddRKCYrsVUj3WduFkTXMByFftfSyY_ml1xtrwnpb>
X-ME-Received: <xmr:Y78kaxZgsKnT7iTP8SEpSkLwXKlLeemNKNHLFyjLp37aZNm5TyEH-EYQ2mvzJfw9n6mCXWWJHmJHV2EPfcGi_P3hfCLySjUURA>
X-ME-Proxy-Cause: dmFkZTGfeSstJmpnGtMyr0NcKGG3ipvwB5gbfEJkt/YJEaYi6A7jJVli6Y0yimnPuCHlxg
    fd4PcrljwaZNStIYeupSetEpd+heMAdKSGQsYMiBgvUQFxxIKIf4hmV6sG3WlRZ/Q0GNyN
    3dMh2lS29mOreF66mByYbgZl48rpYvl43ZmGPugwOOINKb+jx3KnCrSc3teBO7dxmC2Q8n
    s9qTGNRni2aUlDvOWJgXxjq3NHnhJvhhA4dWfLlsmH6zURtrz9xIBUp0Gc9X85YleZHXRS
    Nsl/anhqEz9g03qrnrkATKV4I6YjlldIhqyD9r2k8battzglXTxy1s6dZMc+syvUGDlwJM
    +qR6s60y1SFCtI66BlRxpGAXK5rWsVPv3xs7rCUxPrUu1Hr8P9HgB1wUKOh280KX8EWreR
    WlXOWG8nWEliB9VuqKl8HcnG4CvWzYrhsA5SWBwqibLyLatdvhMBQhLz7i6RnE8Z5ar2AX
    VcD2X5nIx9vCBNCNtBpu3JiABvlTZvmMSHNHe9kmJqMYXVDQXKH1OORYzUSGjsO5X1RZxc
    e3nyyXvn4w4VqJsMlQEkZlF8F0pVBuSGfN3HgG5DuJ/NkIghCslxYEy2cO8q544L3QDst4
    HZhjW7QJDRJe3P1AKKzfTZvHc7XZUrJIicFa8Ht5xnUBcOTwSHoVi+5hMTQQ
X-ME-Proxy: <xmx:Y78kaxsdokLKCisvYLFTGRwXFeTpMmvfXwNGUEgx-yvvZ216naI5Ug>
    <xmx:Y78ka7N1hqqSxzsh19hoPWvkNGJOea-Ff6EFY0q9dcZZ6LQ2KI2oJg>
    <xmx:Y78kaw4OM7O83-jVQsAee1bucdA_ux5aUHETz5CeBWGKdGrS_lacHg>
    <xmx:Y78ka5QGTlKTZwkh8V_hXJ5k7PDTs3hezG2vT-8frEQ0-hiOwNM6nQ>
    <xmx:Y78ka5kXRtBZyDROZ_rvHKAAfmjD1m6x32PNoznlwQSmgnUPgCE2wDKA>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 00:06:43 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Tanga Joris
 <tangajoris@gmail.com>,  Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 1/3] notes-merge: use size_t in write_buf_to_worktree()
In-Reply-To: <20261215130518.2584405-6-christian.couder@gmail.com> (Christian
	Couder's message of "Tue, 15 Dec 2026 14:05:20 +0100")
References: <20261214165047.2377520-4-christian.couder@gmail.com>
	<20261215130518.2584405-5-christian.couder@gmail.com>
	<20261215130518.2584405-6-christian.couder@gmail.com>
Date: Fri, 18 Dec 2026 14:06:42 +0900
Message-ID: <xmqqqzfftbx9.fsf@gitster.g>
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

Christian Couder <christian.couder@gmail.com> writes:

> The second caller passes the size of the ll_merge() result, which is a
> `size_t` since 81db32ddce (Merge branch 'jk/xdiff-size_t', 2026-10-15).
> That size cannot be truncated as since 1c93cc03ea (Merge branch
> 'kn/safer-mem-arithmetic-in-xdiff', 2026-10-16), xdl_do_merge() errors
> out if it is greater than LONG_MAX.

"cannot be truncated as since ..." reads slightly awkwardly; dropping
"as" ("cannot be truncated, since ...") would read smoother.

> diff --git a/notes-merge.c b/notes-merge.c
> index d361e70a48..4b010bcfc0 100644
> --- a/notes-merge.c
> +++ b/notes-merge.c
> @@ -310,7 +310,7 @@ static void check_notes_merge_worktree(struct notes_merge_options *o)
>  }
>  
>  static void write_buf_to_worktree(const struct object_id *obj,
> -				  const char *buf, unsigned long size)
> +				  const char *buf, size_t size)
>  {
>  	int fd;
>  	char *path = repo_git_path(the_repository, NOTES_MERGE_WORKTREE "/%s", oid_to_hex(obj));

So obviously correct.  It is lovely to have a static function that is
called by very few callers, so that we can audit all possible code
paths with ease ;-)

While having to deal with multi-gigabyte notes smells more like
hardening than filling practical needs, doing the right thing here
is of course the "right thing" ;-).
