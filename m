Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895086;
	b=JY2tefb5dz2P0FUWtPyDR4X4b4o6I4+Z6SDaPwfY8Vmsz5LIIoLNhYo40qA8X17xTzeq
	 q7N6G4X/ymiqiZAeUpL1yEJ82czOIwOVBJBSD4nJqSuOj+lIrfLFHO8uCmINYG5MzC5qN
	 zsCs9sLyjGNbiGs/xIPgRZmCigaKdWSy/RZEkaWl8S3ZWygwRlt7/CZv2TCFL5dSpVpQR
	 t5b/gBGbZXAZcs+zSjjIjykcpJuAZHF+G4ju0cjQBCf88lALpHAlAvE0sVtZde1/ps3MW
	 de95TYQndWCODhEnx9SLiHR5b5p80qELAcGui6XwYWG2Rsw/t++da2VwCrFT1XM/0ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dhbR/NQNvFAAknup3vC162zBxz9UXOG61i3V+L7mjQI=;
	b=WgrGpvimvMZCsfPLOPcdf7KTrUH0RbGhNYwffN+8gDI2zAu/g7bo6PgcVxZkY7H0PAM4
	 Sd/tc47JA3lKy1Pi2462PIq5ELFChipHgC2OcjoPbgOpD8E/eQfHxZOkwhS6lfkH0lPZV
	 G/1wO4LiFq3RvXbaio0KXGup0/JYVyv6znFrnNAQMo5NryhVaBzMyuyiAY4D4bTqQu6KX
	 xOqmul80FBMVzXAncyOIkkemd2/3Yh+bjG+PSveeKee/MEtpleiH8Ed+aIdDKxCTucSiN
	 zBIl33oMY/KwNb7FCDzx8SxMqyu3FK/N2kTXwmor/OaV6J5zbdDB6nf8WJUT5STVklg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hYCCW6gJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZHx8LwwI;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CA71606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CA71606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hYCCW6gJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZHx8LwwI
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id B85DD1D00260
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:18:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 18:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797895085; x=1797981485; bh=dhbR/NQNvF
	AAknup3vC162zBxz9UXOG61i3V+L7mjQI=; b=hYCCW6gJfdfLFsnwSSvx0huSRc
	ht+dl+p6PbLpbzcw1LCyFFtAfnwyDo6U0p1qNp+ggkJcY3q0IB1t9lyXpuTHCCkg
	cNlLTio3Ye/fRxUYwkk7SXlXRMqfdRjgQ+oCauzZSYwjrmAG++SxjXvMY0sRXaZp
	O2hVo00VAFw90Hg50SZ0V3pZoADX4MsWFKmRNgWIwA9KUV3VpF0WRAyCCWFzbiRu
	rSdhfaQt9L9RD0RQxWXjLN6k0LKYXCANb3vw3x07UMbeML28Uq/K0HHAuQmo3Nyr
	fSydTfQVhX6e5CHQY4R74xsi6WviNeEUIkm++hBC4dHfTsZoLtVymR+Ir+jA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797895085; x=1797981485; bh=dhbR/NQNvFAAknup3vC162zBxz9UXOG61i3
	V+L7mjQI=; b=ZHx8LwwIn6xxcsdUDKoryIMDOczHL68eqDDv0GzpJs50nAvonBd
	EmcflghktwbG74hx130rGw44/j/J1yweDjeZ7bCWERtyRZK/m5KymruyY6rMYGsx
	CJYPFWkIWAGrKmCdGGoyCaICZwCxTw+GlpIiNtbD0Qifosf8ieSx2KfOrl3rxtP6
	T5nESxinLkPbbEYJ1HCMRcDAam3P08fdpJpGV4nsyJwSl3Zxr3/yuNqW2xoYeDYO
	RYOGYGbwQ3tMs8POw+Z+F4Yyr+HKybysCqrSxqR9QkaFl1E7MvbUmY17+vt9L6qM
	rIWM5X9aZFjSXgn4pv/nwuZEIYuJfUwBhHQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797895085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:OIH/3GxDEoPFkpVxtP/kAiqvHaDgWy1yF5P2gJBseR5Ig39
	aIdcpWJnphbbIoDr1efYBYsi8d7DkBmuEXfbTDYKiEQxJV+6N6q1H6Sz/nCqGHh8
	sSpl4p2MFfXafFs74LV+tS3zRnTYYVRe+PryLqNMzfq9qE4gC1IdLyKb7WUid0Wb
	kLPFvNMGO4ZKVH1zMNRy788IZl0ON6iEqkHMMaPuBN8VkOf2NKWmal8lUKNcVy/Z
	h6Pctu9BuUZ+OqrR5bEuxhQo5Jbtf3lFZYHmwIqdta1I6RIwFXzJwRjGwdySmPrX
	C3v8KfgeVE9KE0EanmptqxbLCgDU/lOc/+QVQgw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:K/1wFURSu9fvQptgJiTsci+HyZptUXPdJWjQwyWb3ns=:IBKfREWwj72iKhCOaxTcXb8OmoHe31qSJXC5GczFTnE=;
X-ME-Sender: <xms:rbMpa8DDhj9z-HqJITGGTlnYagmUMSKAU8PcYMSFN6I2-gGjNK-5tQ>
    <xme:rbMpa1iZbnjD7aogb7OKpwVDT9f7yf5pzEDxx9XsZHzVLmGPmsdWc3ZMsu-b5vFlH
    AubYvfe7XlDXbk5o6XXVHOp12yiJ6je1FyLl-Yku1KHl0Kw5M0tfdY>
X-ME-Received: <xmr:rbMpa0lo5r_1JYXFxq409PS1Hb037pKQfPPSE-5WuqXxmN4XPk0RAywb4lQ7yCPg9Lne6M1sUJo1I2Q8namXo0hiCxSk-dpsXQ>
X-ME-Proxy-Cause: dmFkZTGL5BKd4zxhVqNdgch9KKAbkHxGzG3By/ZDK/e/h3NsPi3/9tr6E5otlN6cFVLRiB
    KKwU8KGvG+r1rouIy7q+ymYT0q1H+voZu+tebZ3lAkUwhYXcrzwibHQkoK0SL6vkeh1lY7
    QSxKAfnVo8lJC9RYYQdSidJOrLh8wP5zwVKilDeYodfYQSCYHRVaXI/7amC3tyeXKmoisJ
    3NlaDDifnpbZaOG8tYPTsIijb7eXDhN35XziuUlVUm0J7f/+SGoRFHp0symfnsgn1AgUd+
    89O6RZBXm+m6ZbXeoQ1hpIeYsVBloCKTYFWEsjT6As8DhiT7nYe2zAm8GPmqTRhSY3inI8
    srChsrmoqY0ADDITf1B84eP/kyHIKAfS6PmiFqkHwN6+yFuxXIMqBL8FX06UWo9N40YVBd
    W63W55qKpuUbkTjDGvl2DzUI3IMirTvwZiaQwW+/bHeiGdUdjndVZQi4uMLO8gevtJyawP
    a4URyKMfWpzCtzj/BLuird0j9/hRMI7bba2NUoVPy+HjHXmcyE2hUhMT+ElJqqUSOd0kGH
    XTNX+EyxyExRW7/eBve/vqUyukusyK9bgh81gkrsEdND0RftkwVBvJ/4K/SWmDlwCxANjC
    YVLyv0qfaw9Bbr5hEu5ZbT0AgNDVv/RWIPClxclHZZLZqaYU8ogdvNfF2glg
X-ME-Proxy: <xmx:rbMpaxoLOAHnHEBO_wHsYr-YXH2pid6MTYTU4c6F0_yCB-Pd212N1Q>
    <xmx:rbMpa9FLD1TB_PNtbIQjZb2gmCSo7ui8sdWh35lGiTUIBJnOW8Dk_w>
    <xmx:rbMpa9xb4_k2ZlwtUfFq7IaaWM_e8QVY_MtFpzw0lRi74D3LZA5xNA>
    <xmx:rbMpayrYEKkP5MRCgrUeGQRBen7PW8KxFH8vr-xwm88SeMEF2XgJ2A>
    <xmx:rbMpa-gsH3Igdi59l4W_YDSOICd73KbKLoxaNjM6w3AnTNPlvJ5ysP-G>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 18:18:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Jeff King <peff@peff.net>
Subject: Re: [PATCH v2 2/3] t0000: move EXPENSIVE lock setup into its own test
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-2-1884aa0b429e@gmail.com>
	(Kaartic Sivaraam's message of "Mon, 21 Dec 2026 16:17:04 +0530")
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
	<20261221-ks-expensive-lock-setup-test-v2-2-1884aa0b429e@gmail.com>
Date: Tue, 22 Dec 2026 08:18:03 +0900
Message-ID: <xmqqy09i6x5g.fsf@gitster.g>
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

Kaartic Sivaraam <kaartic.sivaraam@gmail.com> writes:

> The subtest that plants a stale EXPENSIVE lock carrying its own PID
> did the planting at the top level of the generated script, with an
> &&-chain that stopped right before the test_expect_success.  That is
> valid shell, but it reads like a broken &&-chain. Further, if the
> setup failed there's no hint at the moment; only the outer test noticed
> it later, indirectly.
>
> Do the setup in a "setup" test of its own instead.  It still runs
> before the EXPENSIVE test takes the lock, and a failure now shows up
> as a failed test.
>
> Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
> ---
>  t/t0000-basic.sh | 15 +++++++++------
>  1 file changed, 9 insertions(+), 6 deletions(-)
>
> diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
> index ec9b0a2afc..f8954fbc0a 100755
> --- a/t/t0000-basic.sh
> +++ b/t/t0000-basic.sh
> @@ -771,9 +771,11 @@ EOT
>  
>  test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
>  	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
> -	mkdir -p "$TEST_RESULTS_DIR" &&
> -	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> -	echo $$ >"$TEST_RESULTS_DIR/pid"
> +	test_expect_success 'setup' '
> +		mkdir -p "$TEST_RESULTS_DIR" &&
> +		echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> +		echo $$ >"$TEST_RESULTS_DIR/pid"
> +	'
>  	test_expect_success EXPENSIVE "takes the lock" "true"
>  	test_done
>  	EOF

Moving the stale lock creation into its own 'setup' test keeps
top-level test script code clean and makes sure any setup failure is
reported as a failed TAP test case rather than silently aborting or
failing only in the outer test.

The PID invariant still holds here.  test_eval_inner_() evaluates each
test body in the subtest's main shell process rather than a subshell, so
$$ inside 'setup' matches $$ later checked by acquire_expensive_lock_()
in the second test.  Since 'setup' does not declare the EXPENSIVE
prerequisite, it plants the lock without triggering
acquire_expensive_lock_() itself.

Minor non-blocking nit.  Now that the outer test uses - <<\EOT and
'setup' uses single quotes, "takes the lock" "true" right below it could
also use single quotes for consistency, though there is no functional
difference.

> @@ -781,9 +783,10 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
>  	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
>  	check_sub_test_lib_test_err expensive-lock-own-pid \
>  		<<-\EOF_OUT 3<<-EOF_ERR &&
> -	> ok 1 - takes the lock
> -	> # passed all 1 test(s)
> -	> 1..1
> +	> ok 1 - setup
> +	> ok 2 - takes the lock
> +	> # passed all 2 test(s)
> +	> 1..2
>  	EOF_OUT
>  	> # removed stale EXPENSIVE lock left by PID $pid
>  	EOF_ERR

The updated TAP expectations match the two-test sequence, and stderr
still contains only the stale lock removal notice.

Looking good.

