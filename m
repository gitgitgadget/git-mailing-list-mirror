Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797658798;
	b=5jyzhGNbPmb/vyEkITeU+7xYbpD6IhTM2ijVM2rgbiKTxLkHi7GEtLubC41aXKcMPsIW
	 sqVAYzWuYwd4UAjHhQrLUT5bbwQY3VBMyRr2KR2P1I4uGGAloEubrS/YwNL7i2ARGRhPk
	 zp+OVPZijLlg8Ci607vf/qZ7frskvl7dAQwgZon1aCUD1qhMk7sGoa3+MDzQTjWurt6xm
	 sSeWY2ncGvnPNr9pWawD1dIeHVSnZ0buaBJCZdFhmGUWPU9YrLL8cupKL6PUKqvZp2ZPv
	 ZKPUBedzLvBwK/y2VJGF/Y4XJ9ROw8RQNirdozvW5tM7WM7qwarBCPOuUW38Uph5WsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797658798;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=oL6K3o2U4yIVhmgAHx5WK6Eajo70vp9W2MCFDXZZTtA=;
	b=YIW99I3C6KQsppyVzSfKhh529f08M9SLkILHWYppRKb3MuHBh+F+Ar1fSvHe5fOB6Sqm
	 u2+kmrrWUHtS2bVgc9C/w10gXtAusir5bATlQHjXqBSBnhNa4GvoP49OLgnNFNkn5tbU7
	 /ZpWdfmPpReZcqe8x4BX4AA4xZQDd41AJOopZ9NbH84ckFFO02ipzXCDQthoExjjyZTkW
	 Yx0k6H0brYLY4RR2jI4Ol8HQ8lv7Fn8Uhl/UxqpA9L++GN/N6PvsdG0NL5LD06VHfeT+W
	 T2PCwIGCwJTOiVoaijbBDsRkHGd8PBeWrmBGylXxZa4y61mI2TonYR85Otckv3TQ3ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="SUy/Ivsk";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZqVvuIel;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9690F606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 05:39:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9690F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SUy/Ivsk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ZqVvuIel
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 06DEC1D000ED
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 00:39:57 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Sat, 19 Dec 2026 00:39:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797658796; x=1797745196; bh=oL6K3o2U4y
	IVhmgAHx5WK6Eajo70vp9W2MCFDXZZTtA=; b=SUy/IvskYrW8FFfBkG2BJVKCkU
	bWEEY4aChfL6WXyTRHMUzagexMZZxtXzQYEQc71Q0utvrOpsqEiYW1rIJssYO38h
	M1nM4RxjtahW0qlA2XrqrwlmnCl6x+0ZkIxrJnVGSPEisTNh1W8rzIwZCTrDArBx
	hghR1ewGXImN6gUoaUEl7CkQaqGOCLhksvV0iWGRvahHSkPfR34cN+vtJF1FOdRG
	12yCvQSHbqtNKENGAnFGGjlkpMHsNNOyQB6CVt+URuUieOelB1bGnVqk059k0WT/
	6vz7hI79XaxhMw9MquK205/IV76uUNk9mgSeQyOO+ss+uoBXQzIKnNZo/j/A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797658796; x=1797745196; bh=oL6K3o2U4yIVhmgAHx5WK6Eajo70vp9W2MC
	FDXZZTtA=; b=ZqVvuIelVSGAnlQXEJwZeyFnYg5A/ZNtPHmviuSYD9/C3bdUg2i
	/oP05/5hNzwLyNG1twWL7ljOXZ/zouMUsOW+PtaKobweSkoPGlQEvkjjWlSkRBnU
	edFc+TQ/rgFebhPKLyBmy5wHejfQzR1IimibIuwQEcSnMjcahJhjj154/eNeVojB
	vmZUoaQsZrJzHvWf8ykYyWnrWkzLW+D1oJx1cuItofMSIjv1hTAmQp8/bsfAhRCc
	WeafMCLSmZWTW28GP3D3n45X2rGY5Jr0OFOtiHkGfHtImXbmhrtL73sfSt+0Ar3m
	ZgWTgUtwkV4ZTeVbCwvDBotQpUoik8Jwr2w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797658796; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:P7T9/fbkFENbMXyHOORxES4V7DaxC3k28A2HzX0hjAX28EO
	oUj+8Z+GTHc07YWVXaevI9fUvetitl1eZVB7orWFJDJjqkYQ1+JUatpma22xQnxN
	rHb/GysJ024MDBWLxr5ONfzhFJrtHnj4QCPger/0Dtn8V79zL00BvIVUVNqpe4eD
	tzoBIOzs43YUKvdjtJRdq4c/oKHmOzWDJW7zbA6E8UJLS2SXTangDTpgnOJyHyc+
	LlS0R7GOOr+Km4vRVOV6CZmTDTd3EHkOE2RGEzXOZn5zGY/FEE06zzJ/j13fEnEJ
	9Y7WnMa5ucH2VB1BEBYvN/MrTHB97kFiDXRkdEA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Ci4lrcRdTAmryipzUa4yp2dH5134QWBB+MEwqHQjlsE=:TlZOnIzSe5z+EZ8p7babj5v+Faa/AI2QD7jmiG1UTS8=;
X-ME-Sender: <xms:rBgma0z8f8g2pVTcxPGHVV0vDIz8s9tZmqIfALWI7eqGxGW-0KZosA>
    <xme:rBgma_urDIvKcnvo1VZY8NfGwg69Mff1oTL5_NlhGHKhmYtDKRf8Xn6vDuUE-nUqX
    1ESQUHzi78yMZ_GQ-2N921qEHG4kTZuJzQJv1e7-UtR_aPuxE3I2Qg>
X-ME-Received: <xmr:rBgmazvEygB3vH6ZUNC-pIOcrgN-880OHMAAL4tf-F2icN7CDQJqT-Pgl5u5RkW97iz9zZ3xMRudJhl21uCKxq-yl9LTS9WS3A>
X-ME-Proxy-Cause: dmFkZTFWm5V9CSYr700N1wBeCPfT0pxlJ6le7xXNTfh6hdu2287/7O/YIL1diP3UUT27Uk
    bjYbhIb55rRdliZQwsB7cBrozC3pZZM7xnvnykBzI0c8NChKNd69txZtXTD6mUWd7HRgyU
    GyA/lhsCvum7e073lB0B71mUJ5pYSQDyU3WbdD4/g5/M2Ej5560MOJeGbUMAUK/7RDJBzd
    2JOmb2Un3N6/omKbsTp2/rxNcHLfsVmWsnzilJtGzMivSfFuCjt6LnDYC+u7Dks7J5ktyt
    IesufiEnYbfHvH8Z71bG+F6dhk3Bx4rz3LHdW+mXnhOnxi72j+D+FUdarVsSSF/NZZ3wOH
    8sqa96k+7Dnr1lCr3QvebDCMu9uQqliuuqgJcx//HjAUBRUK0eFv4tABGnJYdYhby5yz8m
    GvUDd36wNy/zXkWFHcykfw6+ynLzdPLu0vXhRW8lLWD+JBTpTfP2mCl6qDwWyp6FxqMHqi
    Zs5vVFUpjBlCzrrVPiQVj+1P+ytccmDSrjJBVte29nVh+JfDhw56nJ81KImBxLUPmQTwxT
    o2Pa17y+Ug7x6VRhE6zCchMLJopUJDgnuW5gspnC70XNP/TTwwKXHqHv2ON2qFVs8ju7te
    5bb36DtgGLqGdxJbxKnJCplc2e+kxGZwO9DLAhyu9zzbFEywZdqg/op3Be7g
X-ME-Proxy: <xmx:rBgma8MS0XtyJzZ5CLZIf0N1jNqp8CRAisi40tuAnEBtRHHlvvL78w>
    <xmx:rBgma52qBV8XoYh7WusZ4m9cibsvheUlNR0iR-8pQCri7LbTt2pBQg>
    <xmx:rBgmawM0AAbIBcUZaKBaqahmUGx9aTLuCRek0aGre_aQpbsma-X0FA>
    <xmx:rBgmax3hZ7e1-8AX_Pdze3NGnxYebS0sB9JaIVDlsPh5lHd1ioOipQ>
    <xmx:rBgma4Ww7fEBnKPVx-KRqursMFLOBVFETuBo0gq0efqEmLfP8Irp7X8E>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 00:39:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>
Subject: Re: [PATCH 1/2] t0000: move EXPENSIVE lock setup into its own test
In-Reply-To: <20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
	(Kaartic Sivaraam's message of "Fri, 18 Dec 2026 20:35:49 +0530")
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
	<20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
Date: Sat, 19 Dec 2026 14:39:53 +0900
Message-ID: <xmqqld5lltg6.fsf@gitster.g>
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

Correct.  It may have been a valid shell script, but the trend in the
past 10 years or so is to do as little outside test_expect_* blocks as
possible.

> Do the setup in a "setup" test of its own instead.  It still runs
> before the EXPENSIVE test takes the lock, and a failure now shows up
> as a failed test.
>  test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
>  	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
> -	mkdir -p "$TEST_RESULTS_DIR" &&
> -	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> -	echo $$ >"$TEST_RESULTS_DIR/pid"
> +	test_expect_success "setup" "
> +		mkdir -p \"$TEST_RESULTS_DIR\" &&
> +		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
> +		echo $$ >\"$TEST_RESULTS_DIR/pid\"
> +	"
>  	test_expect_success EXPENSIVE "takes the lock" "true"
>  	test_done
>  	EOF

This is tricky to read, as we usually strongly discourage enclosing the
executable body of test_expect_* blocks inside anything but a pair of
single quotes, as the variable expansion has surprising effect.

Because the outer heredoc uses <<-\EOF, nothing is expanded when the
subtest script is written.  When the subtest runs, test-lib.sh
initializes TEST_RESULTS_DIR first, and then the shell expands
$TEST_RESULTS_DIR and $$ while parsing the double-quoted body passed to
test_expect_success, preserving the inner quotes via \"...\" when
test_eval_() later evaluates it.  That matches the quoting pattern used
by the neighboring expensive-lock-dead and expensive-lock-exit subtests.

Here, '$$' is the PID of the subtest process, matching the $$ that
acquire_expensive_lock_() checks against the lock file.  Since the
"setup" test does not declare EXPENSIVE, it plants the stale lock
without invoking acquire_expensive_lock_(), leaving it in place for test
2.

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

Looking good.
