Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797192097;
	b=x4OrrLFloc6ANwL7Mk/QCR9Ad/5Q32/Ntw4mIX5aqUv8Rn+PrPdKqAIwBCyDgbs6vtnQ
	 7cxx9Jh/Lxsbjxx8zsFBDwfKinN70WJ7vEKh0hyHr56s8JpdwFtcsN1cHDKZbbDTEWsdk
	 sxy5fuID0G7YE8eEc96I/wqslI++TvuECWm8y+8Fq6MXE2daI8IUX9eByPI7PQS44jrHv
	 on4LSxQ8y8We9fmLqZlLcBFc4MZzFf4QmUqyanJ8aw1WQ9EWbtYZBeE9U8NISs6G7oOrk
	 20nxsp9nllVkr9PxwrgB16Pk54m+ZqluDFmgxCPSI0i1zGO/3vFr+RX+9e68fPa4JPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797192097;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vr+PF6UVXfsFQ70uN5P1mnU+n+q00+AxyG6fAVcQtqE=;
	b=b6BebzYA19GudwA/yu64vqG57Isv6sXVpvMrFErL0awfahy4EJjxwf/2QKDqwDyVIZw4
	 Fgj6fZamBUjMZaJKuX5lwfwe0UdKd0rVMKA4DAMKafUv4aLDRrHHNuPnM/TrEkXs+SG9j
	 bTscn/GjMMQI83SY4qy5O1/MVnJUuCz78ixjqGN5xFO8h91CfcWetdVWBaoWE6rVInFol
	 GkBH2s0DRJyyv/Rc4+k4cKiohAnQ9AWpomMrOEwrCwi+D6CEN16h6lPAOPj7IIOSDZHu4
	 tqMCg+uFqZ68F7v1r3dZx02pyo/eg2UOR/NwqjQ8nVn4OCP+hoqiwpf9NTzhF09uUyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="bc/AGpGX";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0wcYtgX2;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48040606A327
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 20:01:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48040606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=bc/AGpGX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=0wcYtgX2
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 7A0437A0157
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 15:01:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 13 Dec 2026 15:01:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797192095; x=1797278495; bh=vr+PF6UVXf
	sFQ70uN5P1mnU+n+q00+AxyG6fAVcQtqE=; b=bc/AGpGXeosNoNSixZJ0S+a2E0
	mMtqRHVg2J+DVR0d6cOm2itnkqpu66J1z++Ltx/WtAR4Vqxq3Vh6IusxwtSVCCge
	ncIYbD0cZakYPnUki1AxMV3xmXn6PQcUiuhbUt87N6IBDN31JpfY8Can20a2RY7x
	yA557HhDyKHpvQLTiF43QEtdl8J+ZFDUusMUX2LixCh2nLDoPuvL02iAXMkWAmOc
	cvbANSR/GpIv4pDB/AicFWoTeCASSzGPjtK/Jq5Hw1JjySXINZFRL3he7xlLPN1O
	yV34SR9AK1uOZ+bzZmKV0qboWW0y5aadwCsPxamFzoYqe6SFAfj3RFzzdjTw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797192095; x=1797278495; bh=vr+PF6UVXfsFQ70uN5P1mnU+n+q00+AxyG6
	fAVcQtqE=; b=0wcYtgX250wgBV7zbppzGFuGDUPg/hbRI3JAFhB0i2y9jHi+fxK
	kUSAwygOyYCRZ5ek1gYtCT9qVE3Gvnif6ns6/TyKeLG/DjaoU80rfS9BxGqNXwx4
	qhz0/UzeQfAxq9HmxdWvB6Yl015BiB5qqVSq600nlCOUGreGaB5OU3kaSzApAIZK
	8op97ZhkV0v8y0Z76F5/hAaWkxTSUeNCrYCdkEX4awDs3Aw8W1o3lWfH+fpK7Tul
	SlRVYTPiyOHwNoL6GW71b3DkauFeUmNxCQHnyxaI5emBEhekr9QSGcHV8SK/UTMs
	+JxxILfioGMT1p84aYHhZK1TyfslyjSpaeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797192095; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Be8lIXOViCvrJK0VghLCxyXZdMNL2VKjxG5WUzLLr8B8B4H
	nG9ko0WpDBPkzFE4xmdr/e39RiGoW//00NPlj59QjBz+9qm8M6jby+RWQvj1LM4h
	zhuF+xU4ELBvx0OI8YllENc+MiCoHwfIgJN2JqoQR4J/CUekXvmLpX9qCK4N2vx8
	T1uJ2gv0X734MhjWvOhwr/3YsRCFXUUazmx3O5MdSO8hPIp9NDflbl+t1YP2nRxP
	lkWOI4EsUJqr+CttCh+NDJcjkhyTat7WBljVbEzMv6OLr/Ii7cUce+aKrafD5xJx
	6EO+gfGHn2BSxL4IOwA5AfYYXWP1eK1pAT+whAQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:6FYk0YYs9frGymd7MDiufyZbkNpF8VoPEHfY2EP7+Lg=:WbMIRpQtN3U5Y+Oy+04bxc2rdrJE1LfWkgJejTzzFa0=;
X-ME-Sender: <xms:nvkea9yIRHiRcfu3m7oCrDmp3Tf1Vy9-OOz9sIC23G_yYqUPZRuAtA>
    <xme:nvkeaw8vZbJwUhWiM4HfCeVWmrwhxcNYvInViivmEDgr60Vj_Ll6m_6GDzTu_kyFl
    1obWetn0uHFBrxd2FCfFTGlyr_hIcqBq6s6qMfTcCI7zr3FY6tW5Us>
X-ME-Received: <xmr:nvkeaxLe84nmd94_Irf7dLZIXEJIk-N_Gl_x5GdOO-ZOqsWzn2AWSh_qw8Y7OJTtIEhLrwKfURR0yjJx-J0Bp7pqc4fRcBPoEA>
X-ME-Proxy-Cause: dmFkZTFic97O1Rq2f2saJQxBXb93xw+wxwou3lKnz8MRS6eNcSY6LEjrqJzK+T9qwk1jGL
    /SaUpnOIZp3Ao04X6SV1ofaOwJvhcJrxhlsIhAG0rs4BxO0ZbsbifV+ch9No87XS9Ppdwp
    Pq5GV4vL5zprqFShDWaCs34xTe8O7sq98C4q2WepCFtw5063tZYPh85+ZQjH8NIxJoXQXX
    ZpkK1lIWiKa0LrBoUqy6Vs4bdbLOy8x+5EJKAyA5Ho4857spDIGNGLFq9Ns+HxUJI1n4jc
    PmqutfFYBRXpSkKLNjr9KHd8VfMGyXsl09oY1xAjrw50fmLfGJ//EYaJPkiOZsp0EZtKjP
    2SkBQm1eHF5fNoVdkHtfphIG3zui0aHvnZf0Jj6EabjVKLmeb2l6gao9G0xTMNTSQPwKUl
    js+YDu8LiAXtmkjpIezAHz4YG7DBVFYnQur7Guz5lxen6M+4T6WiQysKI9juBPvaoe1m63
    NyXlFoJRsnqGjt4Xb2b4qCY5j7EpDcOSh+0g+W4gufu5OlhJHD/rSkEUxdZrLcUKgAZD8+
    aqXM9qBITuXKFtLjczAAc0Myc34qR5SSAmgBgydy5RAicyjEQhdlQyCKJW2BZ7wcfjE8+4
    DnUefFGxZ2foGZEQN+A7WOlg5o5N/Ev9G2D5V5dpzPqjp7RV3Pvw13sv/hpA
X-ME-Proxy: <xmx:nvkea2cp3w70lBzS60iJ--BG_Ree78_RrSZ8C2NgsnsUvDjd_MZ16w>
    <xmx:nvkeaw_6oLdIxsOXzmQCcqeVVzVArYuvO70KLgWQli5-Z3PyyUCJRA>
    <xmx:nvkeazoROOdjW_PBeW0L3negkTdTKJosl-4LVNEQz9JK0yUO0a0euA>
    <xmx:nvkea1Do2Q0tPOaHK4o6fkGjzgWSYTvLBzC4Uga6aUo9Y-IkQ7v8Cg>
    <xmx:n_kea8MDoUVW0P0tbzyrMiMZfZUeEWRkIP2LNwRxPqNLYlCnBiK82uZN>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 15:01:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Jacob Keller
 <jacob.keller@gmail.com>,  Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v3 2/4] clone: reject a negative --jobs before cloning
In-Reply-To: <20261212115016.213564-3-agab0323@gmail.com> (Abhishek Agarwal's
	message of "Sat, 12 Dec 2026 17:20:14 +0530")
References: <20261202171328.805150-1-agab0323@gmail.com>
	<20261212115016.213564-1-agab0323@gmail.com>
	<20261212115016.213564-3-agab0323@gmail.com>
Date: Mon, 14 Dec 2026 05:01:33 +0900
Message-ID: <xmqqecblj6g2.fsf@gitster.g>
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

Abhishek Agarwal <agab0323@gmail.com> writes:

> "git clone --recurse-submodules --jobs=<n>" passes "--jobs=<n>" on to
> "git submodule update", but only when <n> is not -1, because max_jobs
> starts at -1 to mean that the option was not given. So "--jobs=-1" is
> dropped without a word and the submodules are fetched with the default
> number of jobs, while "--jobs=-2" is passed on and rejected by
> "submodule update". That happens only after the superproject has been
> cloned, so the user waits for the whole clone and is left with one
> whose submodules are not checked out.
>
> Parse the option with OPT__JOBS(), which rejects a negative value, like
> "git submodule update --jobs" and "submodule.fetchJobs" already do.
> The error now comes before anything is cloned, and -1 can again only
> mean that the option was not given.
>
> Two other things change as well. "--no-jobs" now means one job. It
> used to be passed on as "--jobs=0". Since 5d6ad3960b (submodule--helper:
> check 'update --jobs' like submodule.fetchJobs, 2026-11-20),
> "git submodule update" takes that as one job per CPU; from v2.39 until
> then, it failed with a BUG(). And a value with a 'k', 'm' or 'g'
> suffix is now rejected like any other value that is not a plain
> number, with the "invalid value for" message that other options
> already use. Say what "--no-jobs" does in git-clone(1).

None of the above may be wrong per se, but it reads as if a random facts
of different significance thrown together to form an incoherent mix.

Here is my attempt to rewrite it into a bit more readable form ...

    "git clone --recurse-submodules" uses -1 as the unset sentinel for
    --jobs, so --jobs=-1 is silently ignored and other negative values
    fail in "git submodule update" only after cloning the superproject.

    Parse --jobs with OPT__JOBS() to reject negative values (and unit
    suffixes) up front and make --no-jobs mean one job instead of passing
    --jobs=0 (one job per CPU).  Document --no-jobs in git-clone(1).

... without losing vital bits.

> Reported-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
> ---
>  Documentation/git-clone.adoc |  2 ++
>  builtin/clone.c              |  4 ++--
>  t/t7406-submodule-update.sh  | 17 +++++++++++++++++
>  3 files changed, 21 insertions(+), 2 deletions(-)
>
> diff --git a/Documentation/git-clone.adoc b/Documentation/git-clone.adoc
> index eba60b8333..4d52cdaad1 100644
> --- a/Documentation/git-clone.adoc
> +++ b/Documentation/git-clone.adoc
> @@ -373,9 +373,11 @@ repository uses a non-default object storage.
>  
>  `-j<n>`::
>  `--jobs=<n>`::
> +`--no-jobs`::
>  	The number of submodules fetched at the same time.
>  	Defaults to the `submodule.fetchJobs` option.
>  	A value of 0 will use some reasonable default.
> +	`--no-jobs` is the same as `--jobs=1`.

The SYNOPSIS still says "[--jobs <n>]".  Perhaps it should be updated to
read "[--no-jobs | --jobs <n>]" or something is needed?


>  _<repository>_::
>  	The (possibly remote) _<repository>_ to clone from.  See the
> diff --git a/builtin/clone.c b/builtin/clone.c
> index 4b9929b980..7bc6fbe260 100644
> --- a/builtin/clone.c
> +++ b/builtin/clone.c
> @@ -999,8 +999,8 @@ int cmd_clone(int argc,
>  			.defval = (intptr_t)".",
>  		},
>  		OPT_ALIAS(0, "recursive", "recurse-submodules"),
> -		OPT_INTEGER('j', "jobs", &max_jobs,
> -			    N_("number of submodules cloned in parallel")),
> +		OPT__JOBS(&max_jobs,
> +			  N_("number of submodules cloned in parallel")),

In cmd_clone(), parse_options() runs before worktree and repository
creation, so both --jobs=-1 and --jobs=-2 are now rejected up front
instead of --jobs=-1 being silently dropped or --jobs=-2 failing only
after the superproject clone finishes.  With --no-jobs, max_jobs is set
to 1 (no longer -1), so checkout() passes --jobs=1 to "git submodule
update" and overrides submodule.fetchJobs as intended.

All of which is a very nice improvement.
