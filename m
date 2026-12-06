Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598284;
	b=05RX+5QJMIGfxYysy6aBOJw+fn08zspPg2CU0F9NMXW9e8PIz+JpBIG9NyZjj8uq/h+1
	 V2lFGHkF+oIqvVzJC/R6iQq/QA/ziu076CDfIziuUPoC0ivRsS7M7S9yMGXC9szlwSm0B
	 vlSCA5N6lVCaDr0/+Eomuks3//UFB6iAjxLqORDPJbo5E4LuUvXpHutLEgoGeSkrwxk/K
	 T3JpNqTbBIJI64L5yEbaMZ4z0y1/JT1Medldr757AR3gmzHRx23Vt6AlXm/gIDqX2YGWI
	 z9i8GOf2E5C8hWrhaVq7bKmT2+zmDQ7pVyOyVKGmPNVDY6M7ESCQPyE62NMao1liqrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598284;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KwGWAnMEOca7hUcy5nct/1f6PDeaZNxeZLgAyHEtSbE=;
	b=zTtkKxiTx15+vr5vT0n4YDk1ABKZtobDuiw5PIJD0fpZprQ0IaMhHM0lW/mJDNi2ZG82
	 YmtLi4cNqwGLRzkKKhgyz0kbmEJ6yYZ1mxWvCFcDt/CesDjAIUUR1UumrSXdu5Zl20cWY
	 GkYn7j9dqQ/h4wfeYGP3hGPst/EH3jEM0mJ1HQl3NEyPJ9lehFV9Jm03tuDoPfgCHGm+Z
	 nCVd09hQbw2x3CEUq62hcm3eCRsEohLi+V4WKdqeJLPs/zzl78WPcZapnasqBp0p+qB2W
	 dfk/h++ZXE6Tnsn1xAsNLSJIhNqMIQhJ22XLxy3hVz95t/0UYLUcgvqjriomi3V+Log==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eV1vQY4O;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gQdPi3Gd;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907D8606A681
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:04:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 907D8606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=eV1vQY4O;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gQdPi3Gd
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C3ECD14000E9
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:04:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 18:04:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598282; x=1796684682; bh=KwGWAnMEOc
	a7hUcy5nct/1f6PDeaZNxeZLgAyHEtSbE=; b=eV1vQY4OB5bA8UdgmA43XHihrP
	y/yMZUJLeykFFeh2ZxzYdM9qt41/aiKu+9oCIuFskxzaZrfFZsSjWblgaHFTtXxG
	EhIRAkBWV9Le2Jwg3NwAW82AZX5LmjQ35Ug91YMm5ffCFGQxK5GYz6tbmEQFNsiC
	Ugu3mgBa9acEu7FsjXFbmC+BHz5PblxMNjiUTxe+X/7nRish9zwhz4Oe1Vc+IIyZ
	8/xLUaFkOu2IxpeseXuP4kDEyLpPA4P1u8Di5oVoxGYfOe98T6Ucrzfpb7UQ/B+C
	bvtwsnOly573jn7mwXW2nw0r4g+4Ejc7pVZWLE+KOnuDR5w37CrJ4AgHeblw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598282; x=1796684682; bh=KwGWAnMEOca7hUcy5nct/1f6PDeaZNxeZLg
	AyHEtSbE=; b=gQdPi3Gdi7BE2KhDUP+pZ/wRhNZlzktnaZLV09zA/4w/LeIu54V
	fPw5SHDJ7WL4J83WCj8SZceI8arD+A8NF8L1aclcOnXSRKyQtuIOKUK7h+kliuul
	tNFDPkFDqXMAmZ0HrmrGlV2Nj2LMS8D5nDAVfJsTUplWs7iGCdyyvVi85oyG6nJc
	h+NvgRtfPp6rZq5CIrcGhpx4F2mJxpPZRfcVxDwCwvtP4YKRtlVayx5QYGGTlV2J
	5qtlHQ3CkfrSX8z9zYQUpmBVnI1RdIzXTlPGIc+bmUyhrYMs4++fMuwr4QuHD+X8
	fcjFbWcisRtBHCaO10vJgOPs6kl8GmEa5aw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598282; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DUslN7CBRxddHO7V+2LJ1PJEz2KKvnSmH4mWSwK4WjC6Yz1
	1iEpm61UyqnxfsfSLayfJ6jbRZhFnZOePzeVvRNtudkVBM0mSkkKAoCiTmKoAlzH
	RtIM4dpwQGPkK37UKzfC8K2RrEGg0k9vKUHyIPxZHD5lXR7MjO61RxD+w0QlHP8F
	EX+mErIjmig6GY2CYbGHyBjSJbTk0+zlQoBK9aKzt7cYRI0oVCZ8AqAD4EB/9bqC
	C8oo8VUe2avk4azAkh0V4VIBI1ll5A4qFwGykFFp7QmTL0jviqf4DRQL4JyfT4h4
	ZNSdk1f3gKHAYDTS5p9Re0bsBChJfqxoamDOm1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:zNAUr0ME6CmyKSQZ/dmAM6HtBJyWfAAJDJOYApFfd/4=:bVUuJZ9ZZ4+TyuWKXb+DNmZpaZ+XvSj7Y4QBldxPCwY=;
X-ME-Sender: <xms:CuoVaxb9uSJ0RevyHZpoAS_AiLvt6EkyOzUsKxpyYP4RoXYTx-Tm4w>
    <xme:CuoVa_ZGCar8FnnEchGUhY8kepmBpMTybL2y9jokc5-eR7-wtmlZQsSE6nnvFPY6g
    -LRl-h7qJ4ZivM2gMvwl0kBWXxiHPcrf8DyPLbJPFdSfDPA08WZCZk>
X-ME-Received: <xmr:CuoVa49IZuidUol3n7PXZXSegM1ipSagVvVwlVE9D05bVvJFk9ILEm1WLh4eRhbaOG9b8GNPyp8S7cbh-TnTlEpfM00U1VsJ6KLN>
X-ME-Proxy-Cause: dmFkZTEYe/bqfATCHAi6brAE0quOBLKADfyOdZUMI68lxi+zPscfSixmk18S55P+gxI4T0
    bLGogK+NMlG+00B4W5S+KSxDm3TCk0EbIfpgIozV10bk2K3yt4QEmpvHj15+93FVBjJFXL
    h8J1dVVnlNWXTP4WWurbDCZAxxL3SnrtFB1JLjfhK0yqlGhaTgelswmF4UxZ92ooNqyd/8
    C6o8Ob+pnmgOFGV/tHoXRswd4jQqa3Q0dmix8XZZ0AXsEdOGngcbLWjweUT+kVtwiiZj15
    9zQEzqlSY6v92yWJVUC98X9dZ2os5BrAuDd/nZyPRgNkprMHY9/4Tc4LBnj0ebtkcwOqRB
    +5MX0RbcKM9jvVvTN4OCn/yYy+oU/pVMfM/tbnCGOHfWkpzOazlpL97xiqkKg84kqUjhb2
    25xIg189hl9+i/5nhSrnpqKT3wix/iNHnBog+XY0VxruZSIcMdRjTQ02DhSXKMsmG4eszt
    8XuiaWZlIKKlaIuy4XWuHXX3D2p8tcAc/y+i1tIXQJ7mxdlRNrF8NHLSL/h5ADTrV8qF9Q
    264i0RlP3QnlArYP8JEkW8p8MFhdT1ihiUn2H6GlJHNqYx0QJH7ldkPGGspYt6FLOZrReF
    Rr6XuC5ar07b52h9a66RebtpvtVrwe/ZX+QwLq1C3jVYN2AzKhTXZfdVfn+Q
X-ME-Proxy: <xmx:CuoVa-hssZdi-pB4Iu2LmoZqm2sHUMe_WUPUxlNclKSuowCe6bN_JQ>
    <xmx:CuoVa4cEhUGN7_LU9jCmEbFjyC14RB0eK2vRs78_IcZe0qlWmQEmMw>
    <xmx:CuoVa1qFvvRGvJ2qfb8ORFddiT0lLYU6PDjGxEQv0f2xclZENJapWA>
    <xmx:CuoVa9C20OPBa24_g8Yu3zoGeZ9teGm0qMwDgD2XyKZrGmE3ZB5UEg>
    <xmx:CuoVa4cXlQabeFL7okTe5GY_Q_38yrDEczxHBlWOIFO4q_HaTkzeL15w>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:04:41 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
In-Reply-To: <20261204225641.12294-1-amanganapathy@gmail.com> (Aman
	Ganapathy's message of "Fri, 4 Dec 2026 14:56:41 -0800")
References: <20261204225641.12294-1-amanganapathy@gmail.com>
Date: Mon, 07 Dec 2026 08:04:41 +0900
Message-ID: <xmqqwlpmf1ti.fsf@gitster.g>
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

> When core.fsync is set, the expected result is that whatever components
> it lists get synced to disk, no matter which command writes them.
> Implementation wise, core.fsync is only parsed when a command loads the
> default config with git_default_config(). "git mktree", "git bisect"
> and "git remote" never do this, so they keep the built-in default,
> which doesn't sync loose objects or refs. What this means is that even
> with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
> and "remote rename" don't sync the refs they write.
>
> mktree is where this hurts the most. A script that builds a commit with
> hash-object, mktree, commit-tree and update-ref would expect all of it
> to be synced, but the tree isn't. On XFS and ext4, a crash shortly
> after can leave the branch pointing at a commit whose tree is an empty
> file, and "git status" then fails with "loose object ... is corrupt".
>
> Fix this by loading the default config in all three, like 29c83fc23f
> (interpret-trailers: load default config, 2019-06-19) did.

Hmph, I wonder where one-day difference came from.

    $ git log -1 --pretty=reference 29c83fc23f
    29c83fc23f (interpret-trailers: load default config, 2019-06-18)

Is it timezone dependent or something?

> These were the only three I found, but I only traced a dozen or so
> commands, so there could be others. I can also split this into one
> patch per command if that's preferred!

Since all three commands share the exact same root cause and fix,
keeping them in a single patch is fine.  While checking other built-ins
that write objects or refs, I noticed that there are two more that do
not load git_default_config().

 - cmd_replay() in builtin/replay.c
 - cmd_reflog_write() in builtin/reflog.c

There is no need to expand this patch to cover them, just mentioning it
for completeness.  It is OK to leave them for others to fix.  Even more
challenging #leftoverbits would be to find others, not necessarily
limited to the ones that touches refs.  Any command that works in a
repository, unless there is a strong reason not to, should at least read
the default set of configuration variables and that is the point of
git_default_config callback.

>  builtin/bisect.c            |  4 ++++
>  builtin/mktree.c            |  3 +++
>  builtin/remote.c            |  2 ++
>  t/t1010-mktree.sh           | 11 +++++++++++
>  t/t5505-remote.sh           | 13 +++++++++++++
>  t/t6030-bisect-porcelain.sh | 10 ++++++++++
>  6 files changed, 43 insertions(+)
>
> diff --git a/builtin/bisect.c b/builtin/bisect.c
> index 1cfb8a794b..9bb886a9bf 100644
> --- a/builtin/bisect.c
> +++ b/builtin/bisect.c
> @@ -2,6 +2,7 @@
>  #define DISABLE_SIGN_COMPARE_WARNINGS
>  
>  #include "builtin.h"
> +#include "config.h"
>  #include "copy.h"
>  #include "environment.h"
>  #include "gettext.h"
> @@ -1615,6 +1616,9 @@ int cmd_bisect(int argc,
>  		OPT_SUBCOMMAND("run", &fn, cmd_bisect__run),
>  		OPT_END()
>  	};
> +
> +	repo_config(repo, git_default_config, NULL);
> +
>  	argc = parse_options(argc, argv, prefix, options, git_bisect_usage,
>  			     PARSE_OPT_SUBCOMMAND_OPTIONAL);
>  

Calling repo_config() with git_default_config() before parse_options()
in cmd_bisect(), cmd_mktree(), and cmd_remote() matches what other
plumbing and porcelain commands such as commit-tree, write-tree, and
update-ref already do.

> diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
> index 8b4c7006ec..745687a74b 100755
> --- a/t/t5505-remote.sh
> +++ b/t/t5505-remote.sh
> @@ -1883,4 +1883,17 @@ test_expect_success 'rename moves around the reflog' '
>  	test_cmp expect reflog-entries-new
>  '
>  
> +test_expect_success 'remote rename syncs the renamed refs' '
> +	test_when_finished "rm -rf fsync trace2.txt" &&
> +	git init fsync &&
> +	test_commit -C fsync one &&
> +	git -C fsync remote add origin ../nowhere &&
> +	git -C fsync update-ref refs/remotes/origin/main HEAD &&
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
> +		remote rename origin upstream &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
> +'

Does asserting '"count":1' here always the right thing to do?  If you
run with GIT_TEST_DEFAULT_REF_STORAGE_FORMAT=reftable (which the
reftable CI jobs enable), you would still want hardware flushes, but
there can be more than one, no?

Checking that the hardware-flush counter is at least 1 (for example,
matching '"name":"hardware-flush","count":[1-9]' or extracting the count
and checking 'test "$count" -ge 1') would keep the test working across
both ref backends.

> diff --git a/t/t6030-bisect-porcelain.sh b/t/t6030-bisect-porcelain.sh
> index d5e7987f56..1e25b5d493 100755
> --- a/t/t6030-bisect-porcelain.sh
> +++ b/t/t6030-bisect-porcelain.sh
> @@ -1392,4 +1392,14 @@ test_expect_success 'verify correct error message' '
>  	test_grep "git bisect good.*exited with error code" error
>  '
>  
> +test_expect_success 'bisect syncs its refs' '
> +	test_when_finished "git bisect reset && rm -f trace2.txt" &&
> +	git bisect start &&
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=reference -c core.fsyncMethod=fsync \
> +		bisect bad &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":1}" trace2.txt
> +'

The same reftable comment applies here.  "git bisect bad" updates
refs/bisect/bad via bisect_write() and refs_update_ref(), which commits
through the same reftable transaction path and emits 2 or more
hardware-flush events under reftable.

