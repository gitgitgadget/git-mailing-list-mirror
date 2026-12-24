Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798130303;
	b=MW6Q29IDR4gi+iJOp+pHMcx4Nk1aRKBPd2SxvpcwRjD6wnTGg0B2XOKP2gqrsHlzZx5P
	 lAHD3V7XfQHTGHe9soyseg+NoAxk3K2WEULbevit/wUEo132tQBVANWfeTj0kWHIPh65l
	 JUuSAm2L1GmNfHRzM1prRJDDyYzForfgj/F/Latmq/ZobqKvNZK1yc/dN5wa31lYJtPCq
	 c3w+vXAuDoPbb8+SEhA1+rx4I4hkffTxfAkx0bE6hZcTTYGiQAyHhqzEA26utiAI2Ve5I
	 fw3zd2zNNym1Rht4rlj9tCHfrDnx71PxESG9+lINKV9wawyjtsw0PWRDh5+dG1VphvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798130303;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=kEWtaqJHLoeFzG6JfomN1vyMRp4+DfPaZrhlT3hgAZY=;
	b=aO7gjGdtiQaauO8oUUqsuSNNvbv61zlnWiAtmwlEWRweJYN2qEK0jAnDh47GtTqAX+Tq
	 foAPSUj4jpc0664ApBGyvlgm+2q4X/WpsrzWnYDsz1z5TPmonCgqNcEZhm2LgfdULRBdP
	 ADf8mwWrBmW4SwN1z8deSfC1bCImFWs68MYLL1JrEa7cbMAgwHg9c55eUWdje83JAbA5d
	 aLD6teukeD7qaRHNinR5KaEBtIGcelTVKC5tYvkII2xCAj3DOSizXfQ6OfXmz5bz2a7ES
	 mF7SiKaoniMH25ssxi32of40kmfpq34Z0u0voFkHcqXiC48gItLwfedVIFJIaW6qoMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Q/r6/ZTI";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f1PeunDn;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B86C4606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 16:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B86C4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Q/r6/ZTI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=f1PeunDn
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C491A7A0158
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 11:38:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Thu, 24 Dec 2026 11:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798130301; x=1798216701; bh=kEWtaqJHLo
	eFzG6JfomN1vyMRp4+DfPaZrhlT3hgAZY=; b=Q/r6/ZTI7Zs2eocxSk+mi6+qCA
	7/7liN5lUz9qycF9KmEZpnSALmETyBzzbdui3D+IB3t3n/bjL6JJ5rHfri2CaTWl
	BdXPWrS+h2PC9sxYgANZJPI4TtDWIBZ0Wx0t8dL2LPORMSMfnxjb/rjLRQ2QvvCU
	jUj1SFSWj0voR/Wf4U+UVDH4cZy4RmEs9Xa/nTPhUpT0AtdrUQmnaIxaXQXLgEda
	uwtqprHQMZ9oXe89FmVM48rQXr99yUTG+EfxAMsD8eQ9MhDe00UgIlfrFkep70/B
	uJkpQnNeXS5nfbrNKYxt9+qMOR+MyzE5cxLZeqVhhCsNzLWXUScuMoouDsIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798130301; x=1798216701; bh=kEWtaqJHLoeFzG6JfomN1vyMRp4+DfPaZrh
	lT3hgAZY=; b=f1PeunDnx9dCE0p6FtPW6u7FZcS9/hkI8otjL2wjhaNOjshZWOz
	5kUgAs9DTa0IylUPKARj4Ttqg1abg1VFGSf04LHvbP5UnnwnavxSgeRu1FYQHpSb
	sjKTjwUvhoR+YRiclLSBLNMRjW9zA9EldcG0sNcdFyRZ9kn/VAGMkbJvaTDRfbxE
	9N7q+LVWHKcY2VdqJ+invbjKqIgM3dIJGKVV81tHx6mNjIKY3xhvH91H4siIMtPT
	4QQvm7jX/BNJJvpkdlt4vSYOC6NrcjW95vqSRg6pF+Rd/XbelhIvkmLEOoTw6uO1
	/tmJaWt9PzK1xYFGxcYgJ6gM3a5KckgOy8Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798130301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nbmh6y/fEo8rEZqVbHTv8s2io+xdZ7StHYDDYPqdSOZmljK
	tuLxtC+f2RpOBmIcg/8k5xCBzMjXo9d+ARavIh68saVZsY19BNPdxJX4J/ilKBcW
	ehc+ajREEHYqXuvOOr5tp2SRv7lQgDEezv/XMgSUlooZiHKOFjozTIbDqFjS3aNj
	2bZN2MBIpxqFG4gvvvjgTWa6PALVLqbx7m++L/P/M6s3oq9VaRQZKM7aJe0oaOfY
	gHn/uGRupFX1UTZGQMyf/9M3oGwUSThG8Nef9oU9qYiyoGqHUNv6VEWxcz/UvusR
	J3yVSsL1DKIBz0LvoyhjNslHyTHIFq9Ak3INTxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:vVue263g8bUjmFrU8i3UzNrcPQ37phHOmPlkKgWR8gU=:4oFGGj/FF/Ay4I5Pv/MxwRFlRcxOvAxtZUjVVjhKTmU=;
X-ME-Sender: <xms:fUotayHG-OO56KLElWZz-_KqTbN49m2vWal3lVGEyBl5oxHTtLBMiw>
    <xme:fUota6PohvKDSIG5YIidDeEkRkzW0bDdKksobsNouQ6X286abIoTZLGr7uvUDur9f
    QrmqgRTY5-UkJPlkTEttC7KTL4X_40ndlleurMKbMSStrHvJhcbZyg>
X-ME-Received: <xmr:fUota0cSyusTUb8JZOaqtIdo7FSrnqaY6orfRuKHyNZgzanvxXb6vJ_40ri-i92dNGg5w_whcbX-r2PwYCLBwBA3E2qY0vcIhg>
X-ME-Proxy-Cause: dmFkZTEkDWou4iFubfVWwMfI7FysFV1cqDYnRCpL9EvXcBe8OY45f9wSyrp+9vWOkuZ7MW
    RYqoh8qA5vqtG+0Tz8dooAU7CFhE/q+BZi8WJhUKY/epmGtB4R6LgTIbNPxWRg57ZKsqjn
    mMesQ6yHysfWF/SvFFkh4JqTT3Si0ngLupMXeJyoZ1C+az+CJT938F9Slq1WV19Vfjo3ei
    OsfNgqeYYqg05XrtBxL6Zxnjl2SilPwmZg+cnsLXyjWD7bGkGZXD+rixlwdZIQrVQ5AfgU
    XwFkpqfCxLeOr+NYsa7kq4FMVCwaFFVgz4fmJ2zqECEXsuqhuKyBtbDuqadk8MLJLlt6sQ
    4oVLprMido7Jv476J4kmtF/Fh0Z/KMAfd0wxj2uC6Su/l5xB3FvHkzhr2wCIXKcxi/BX5U
    gxjjl8nBXpeQ3JgvkTz0hJSDuaz2TZySRauFxz0UR5Ah7KoApLJ3N67xnByHEX71x63hSg
    ooBsBcS5ZoVql0lDMAltWRV+6FwbVERcJL5N503cHTDh2OE3njSQTVcjj9vS/qkVrFWKem
    jJu15IZDULb2hJzXtkrCVPKA3dt6S1N3CsKdvPiGGe5iC4zsjhyxxWcoBzSJDmmDuDPPlT
    K4JM0n7nRaRm068V8d0dVHldK9rxkrZf5XRIR3SfBw2d/DUPoERwJqbvGVMA
X-ME-Proxy: <xmx:fUota3u8iuKfvbXA1tEjooX6X6dZ0YQaAFOY33p8X5DfGzLmDYPk2g>
    <xmx:fUota1l_4rpNgKYqc9uIM7CBZlOPUHizEP0VOWotVx326W1xnMRJ1w>
    <xmx:fUota5yI4qi9utTFtm4YOdX7ZZCUZC34XzG0Pg3V_70eVwn5SpN3OQ>
    <xmx:fUota3OaOf1Nmn6oNOSsAJfRdwbv3Js9IGxKp8HRtyYQ7pnYdfIwWQ>
    <xmx:fUota8rxlIT486-nFgOuNdNCY1azqqLjgEUxq0zsg29T6ieId6kxGqus>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 24 Dec 2026 11:38:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Abhishek Agarwal <agab0323@gmail.com>
Cc: git@vger.kernel.org,  Juri Berlanda <juriberlanda@hotmail.com>,  Patrick
 Steinhardt <ps@pks.im>
Subject: Re: [PATCH] shell: give custom commands their full path as argv[0]
 again
In-Reply-To: <20261221130808.787818-1-agab0323@gmail.com> (Abhishek Agarwal's
	message of "Mon, 21 Dec 2026 18:38:08 +0530")
References: <GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM>
	<20261221130808.787818-1-agab0323@gmail.com>
Date: Fri, 25 Dec 2026 01:38:19 +0900
Message-ID: <xmqq8q1e63d0.fsf@gitster.g>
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

> diff --git a/shell.c b/shell.c
> index 76333c8068..699b6a1b43 100644
> --- a/shell.c
> +++ b/shell.c
> @@ -218,6 +218,7 @@ int cmd_main(int argc, const char **argv)
>  	if (count >= 0) {
>  		if (is_valid_cmd_name(user_argv[0])) {
>  			char *cmd = make_cmd(user_argv[0]);
> +			user_argv[0] = cmd;
>  			execv(cmd, (char *const *) user_argv);
>  		}
>  		free(prog);

OK, Patrick's leakfix was about leaking "prog" that was overwritten by
the result of make_cmd().  The code around this location before the
leakfix used to look like this:

		if (is_valid_cmd_name(user_argv[0])) {
			prog = make_cmd(user_argv[0]);

This assignment lost the original "prog". user_argv[0], however, still
pointed at the same piece of memory.  But that is immediately lost.

			user_argv[0] = prog;
			execv(user_argv[0], (char *const *) user_argv);
		}

Patrick's leakfix was about preserving the contents of "prog", so
replacing it with a new variable "cmd" (which uglily masks a separate
"cmd" in the outer scope, though) was the only thing it should have
done.  I do not see a good reason why it stopped overwriting
user_argv[0] with the result of make_cmd().

If execv() returns on failure, cmd goes out of scope without free(cmd)
before die("unrecognized command '%s'", argv[2]), which is technically a
leak.  It is not nice to die with "unrecognized command" in the first
place, as the failure was to execv() the command we did recognize.

To fix them all, this block may need to become something like

	if (is_valid_cmd_name(user_argv[0])) {
		char *cmdname = make_cmd(user_argv[0]);
		user_argv[0] = cmdname;
		execv(user_argv[0], char *const *)user_argv);
		die_errno("execv failed: '%d'", cmdname);
	}

perhaps?

> diff --git a/t/t9850-shell.sh b/t/t9850-shell.sh
> index 27cc49bbd1..c18c6fb8e4 100755
> --- a/t/t9850-shell.sh
> +++ b/t/t9850-shell.sh
> @@ -35,4 +35,14 @@ test_expect_success 'shell complains of overlong commands' '
>  	test_grep "too long" err
>  '
>  
> +# A script sees its own path as $0, so let the shell binary print argv[0].
> +test_expect_success SYMLINKS 'custom command gets its path as argv[0]' '
> +	mkdir -p git-shell-commands &&
> +	# BusyBox runs the applet named in argv[0], so the link must be "sh".
> +	ln -s "$SHELL_PATH" git-shell-commands/sh &&
> +	echo git-shell-commands/sh >expect &&
> +	git shell -c "sh -c ${SQ}echo \$0${SQ}" >actual &&
> +	test_cmp expect actual
> +'
> +
>  test_done
>
> base-commit: 03b41523c576f26ad34085378717a0c1b287470f
