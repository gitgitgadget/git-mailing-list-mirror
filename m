Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797894486;
	b=tqDbN53YzTlT5lTWrGzZAmdRsixnR/lLwDqYWc4OaXF0w0+95kcNHHKsA2iqqIzA30+g
	 490FSWXjR+zw35RjseNN6qnBzdsiQ/XVL/ejCYGiZiZ/TZevf/3WJTVkyTK6urOwpJG41
	 HxGfEfTbuwIjsL7m3zYh5mDVIV8pqaHpnP7CHAi7WUBGD8WLtCZH19jz1GUqM/oxJQmI8
	 5aXn3Ggsb7CPCgwro1PSdmSJwncResXw6eZLoIkXCtDA1kmBdzSpqm5xZV0VEi7naJQic
	 qtimRJMmVs85W4jFGU9gyVtyBXa/gJHowUVANkwuwZznSxWV49aeAJHQz07QS/KOdEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797894486;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XKVFwFhRTZx7RaePkG7XpGBtY4pyBvfeYVETS4nrIgw=;
	b=c35WGA+J7DEHqnCmxistLlF5qy2OiYdz8JtNPAIQ57kk1ROIVI2FmxJQafbO/K/3knDv
	 H2P70ip+fPmlmihuyv+Kc2TUXFuq4ltJvsdXc4/Vs+jzaH3LQGgb610PpFFTX5lRSn2tO
	 r6KBR93Ho4wrfFFIA3ZfSvuXiVP/fIXt25tRt6rglEON0HaqhmwK51iX7x6RKCgn3Jbfr
	 rQuwA2bcqmBDQbqfAwoY3H4gheyMuOAsoG2x/e4+u313+H05rKmRdNtN2A/TcNSkdFpbJ
	 r6+KIEzXOfquUNWiFqlejj8KH6zBA4qhrk5ts3sGM8egXZROqGLaY+dO7eW0PZc4/aQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ae4xjSIb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1nbCgbVA;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B15606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B15606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ae4xjSIb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1nbCgbVA
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 740441D00284
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:08:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 18:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797894485; x=1797980885; bh=XKVFwFhRTZ
	x7RaePkG7XpGBtY4pyBvfeYVETS4nrIgw=; b=ae4xjSIb4uEEOHIWC7mplaGq3h
	m/sE5hOzBglETwnlS3vxXg93VKsUt2qoR1m7YevXyrR5e4Z+omK5wBeq8TCucGXt
	ENHbkXSGyXIdu6+oFEVIObtIxKf9J6BkPi2Rb/IfRBwcTJJ9UmEC/4q5RVXXVF8M
	uYVyVHzBF8M8Ly3w3nFAhi220bq9cH9yVCsw094rxlFBU5KpxLPdM+Vg+pjQtXzf
	WrnysE5m1aOGu3HRuGpq0Rlc2S7jUzxB9lJeb32at5YEsP3lsWHJ+bvc89GMl/0E
	iu5NUKITL/MY5uL1XkOZFb9AYaTICZmCorOeAXCzDyPCoMkGkE4jc2kVIPbQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797894485; x=1797980885; bh=XKVFwFhRTZx7RaePkG7XpGBtY4pyBvfeYVE
	TS4nrIgw=; b=1nbCgbVAMAOEvrzJntwA+BlMK2v6SC4N/MXPsvo1WrVB0azGLXX
	G474IcE5h+p8MBHcu8cUMD512vf8r/y9KQviBGdipoKR8CKl7uuTepg0XPSvL0LR
	ZFedWlczCUAsasMXM3EbiMI3zyi463Gug2TrbII12P7ypGo4WfLJNCk+6BbtO0vI
	1Ss9ApHcczruiuo73mO4Dadn1Ek7AwgYt9WsRT0LDO6qnLsMBihLhraUgposZitQ
	bVU5+BZWBwHPVwX2ceoBGdYEtu2/AeYr2JLTcs6iLKOs00LL0vlrRk814vGenCrw
	w4EoZ2XLeZjvaKz8i8EjkZj/f6sFzqIbprw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797894485; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Qsz/FCZKQqgUp+w8+zIaZxEpppvS2YY9ZFrtX7qrZiggQK8
	DVkrtk8kmKIhr9FvRn3cx/ZkHbutTMklXgwP1vuvg/OR4MAwGvwcMkzxQkgz3Cs6
	pwnEczBvoZyiXuer1/9tbfYdf2OIeKWN7+vPOmX0EUFCeQHpcXUz7VVqA9rVjkRh
	j7cV8r8fELyhWbugiiGvqJiNIFg5/yAUOZgTa2B8roBuk5dtneOjbSjE4MpJ74Qz
	PTNU/pQlGgX4zOEsEOxtENK57ZoZSfos2bLqB4z0gEYnJqetGWiaFA2TOFFhK5+m
	88QsiCLgw4TMOAAMvlkM3QFV7OQhkVZsx0U7mMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Cw9DSHfBYWYXXZpzsm8LyVaVVzkuhECA/tXzUNqhcsA=:jjz+dDnvicsQLaiGAOqmUXhH/uhRDlZfopIuMEY0nxQ=;
X-ME-Sender: <xms:VbEpa29yHkHoc-zBnv9RahGNXsvhi6NdRcwkBLzZV57Jx_KZVvm3aA>
    <xme:VbEpa9szSTgL87kFXTd9CwaPfDO84Ynyk485gQLDgAyJlSkd9tk-tgearT5hvyKIn
    GyIstGfJjwbHVTh7t2os5A8Ey3UVpNH3RvNHma5LUNwmdssqV73HnRz>
X-ME-Received: <xmr:VbEpaxDkj-FzYAn0YBteFVtfwmCsHRWJq3XtGQaxRk-4knFighFFLcAbW1fIiWoC5BMVQZN4CRezr8oBmqxzbqn6w5eYBmn4hA>
X-ME-Proxy-Cause: dmFkZTEkRSYKGv581rBA2tj6mDpulhfyW8tWR/jFEf5SpMXWdzVPCcJ77cAAU2+InkE6Or
    5HgRCmVYbzg2idvW9RN1Hgic01NrQrpJDeb9WT1T7xMYQURCx3Bfh91WmoSLy8DBPDMdS4
    TRfTbeebuaP9KJw30QQd59e4r1uBcCXaQ6bPyYQ9BhuoW3/klnQcc37nMVX27YcbjCAhAP
    /JzoW19bNwwCiWtIPr4L/MoARfhmq8F7o4pRWR3egovqBCctufCQSC0TrkN/AkrQNCtrUQ
    jkWfbOYb+FEFgaw2f9wxI+PgQBv2CwYA3lQnBBqVR7d8Si5ZJi1bX7s9TeaNkKCrQxhbF7
    JAFWb3AFQg9yITXVCpKhMS/AszbcrngdM6CMSnAsovKjnV62Pp5Ph+a3CcZ0GEF/PYMBwZ
    ++xEvMC8e+nDCfLBonxeQl4ir4i1keF/12Slhbsqe8sy+5q6kUF0ggXnbVL0PHJUpJXY7S
    cCkeIrJvTyaKVfcPa67RfgrlXCGol76qFX51yH9ddKy5KHnpg9nAene6h3i+tvxuKJYQX1
    2shgzr4l6W8aeCUb8Ogrj6EDOMVgSUqh63b8GhlM5eyFAAWbokWZNzT7jvoCW3FbNHudh+
    6GwgyE/ZRyhSj+WHARK748PhNVnr95IwYp+HGv6eQAegTFkR7Q0D5J6sRT0A
X-ME-Proxy: <xmx:VbEpa9WICkmZMfrCdwGDyOf_yBLGgGen7eyYm9lOk50tE33GjU3X9Q>
    <xmx:VbEpa3DWCBgk4Q_Yd5AfIjHMME8eyKMke6Dtri1F9HecwMkMYsC6UA>
    <xmx:VbEpa487Qkp3DxVA5aXCQcIg_1EjwmQK0hbJC8VjrYBNxY4Mw-VYqQ>
    <xmx:VbEpa2HpdJGD1D2GtfvWVMM8pL_2AXSzYojHpnz9uneBNw-zkWtbUA>
    <xmx:VbEpa0-xrwlTBIDnbTNMmW7EiqE9O67Hy32Rnb4fcFd7vHX-JntEvzFX>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 18:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Jeff King <peff@peff.net>
Subject: Re: [PATCH v2 1/3] t0000: use here-doc snippets to improve
 readability of subtests
In-Reply-To: <20261221-ks-expensive-lock-setup-test-v2-1-1884aa0b429e@gmail.com>
	(Kaartic Sivaraam's message of "Mon, 21 Dec 2026 16:17:03 +0530")
References: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
	<20261221-ks-expensive-lock-setup-test-v2-1-1884aa0b429e@gmail.com>
Date: Tue, 22 Dec 2026 08:08:03 +0900
Message-ID: <xmqq33rq8c6k.fsf@gitster.g>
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

> The subtests in t0000 aimed at verifying the behaviour of expensive
> locks were a bit difficult to comprehend because they use double-quotes
> to wrap the sub-test body in place of the usually recommended
> single-quotes. Further, they also had the caveat that the tests would
> fail when TEST_RESULTS_DIR had any metachars in it. This is possible
> for instance when running the test using a command such as:
>
>   TEST_OUTPUT_DIRECTORY='/tmp/$I_AM_A_HORRIBLE_PERSON' ./t0000-basic.sh
>
> Improve this by using here-doc snippets for those tests. No change in
> behaviour intended.

That matches what happens in the subtests.  

As _run_sub_test_lib_test_common() sets
TEST_OUTPUT_DIRECTORY_OVERRIDE=$(pwd) inside the trash directory, the
subtest's TEST_RESULTS_DIR inherits the '$I_AM_A_HORRIBLE_PERSON'
component.  Nice.

> Suggested-by: Jeff King <peff@peff.net>
> Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
> ---
>  t/t0000-basic.sh | 24 ++++++++++++------------
>  1 file changed, 12 insertions(+), 12 deletions(-)
>
> diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
> index adc22efe17..ec9b0a2afc 100755
> --- a/t/t0000-basic.sh
> +++ b/t/t0000-basic.sh
> @@ -746,12 +746,12 @@ test_expect_success 'subtest: lazy prereqs do not turn off tracing' '
>  	test_grep "echo trace" lazy-prereq-and-tracing/err
>  '
>  
> -test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
> +test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' - <<\EOT
>  	write_sub_test_lib_test expensive-lock-dead <<-\EOF &&
> -	test_expect_success EXPENSIVE "holds the lock" "
> +	test_expect_success EXPENSIVE 'holds the lock' '
>  		echo $$ >expect &&
> -		test_cmp expect \"$TEST_RESULTS_DIR/expensive.lock\"
> -	"
> +		test_cmp expect "$TEST_RESULTS_DIR/expensive.lock"
> +	'

Previously, write_sub_test_lib_test() wrote $TEST_RESULTS_DIR literally
into the subtest script via <<-\EOF, so when the subtest called
test_expect_success(), the outer double quotes expanded
$TEST_RESULTS_DIR once, and eval "$*" in test_eval_inner_() expanded the
embedded "$I_AM_A_HORRIBLE_PERSON" a second time to an empty string.

Using a quoted '- <<\EOT' delimiter for the outer test preserves $pid,
$$, $TEST_RESULTS_DIR, and line continuations verbatim just like single
quotes did, while letting the inner test_expect_success() body use
single quotes so $TEST_RESULTS_DIR is expanded only once inside
test_eval_inner_().

Does chainlint handle nested heredocs inside '- <<\EOT' properly?

> -test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
> +test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
>  	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
>  	mkdir -p "$TEST_RESULTS_DIR" &&
>  	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> @@ -788,20 +788,20 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
>  	> # removed stale EXPENSIVE lock left by PID $pid
>  	EOF_ERR
>  	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
> -'
> +EOT

Wrapping this middle subtest in - <<\EOT keeps all three EXPENSIVE lock
tests consistent and prepares for the next patch.

Looking good.
