Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659964;
	b=oZ9JeQl5hZePVhbJBWIwf+81GYkgfMGoXkMWL4BBWkrAsyXraMsCFKlBA+B+sgB+be0x
	 wOK5Nq6H9Jn+NBmh7V5mbcdif6BdiTvUwrbmWFpIS1Nw+Q/PTQRJMdKeB5XHvwEh7OKpI
	 2yIfelmza/OAv/Kpp68+g+b1dOgJh4RenQbu+D1ffCXp/OogNARmZGLEMQmWAeAoa1LT3
	 3Ksm4MPS6Zi4Hht9oXvfBINIcsm6ExH7W2gtzb5wC8dht29PCKTQHCWXQaVM5UfobIOed
	 y2xvotxz6xfiE+uDBh80ByMteDWOHqu9Hm/EGRp+cnaeJDef7DeUQDz8oSBVxMWJd6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659964;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=KE1ccXOK8nK0C9k4RTqrgNt43zJ9dWyalX0ieDh0K+Y=;
	b=J5UETntXhTL4ZmCebQmr3KG+Ny68WT5VbK4vGYM/H1fAtH+ilyUdi1F3+MU+CLpr04ji
	 HQUzPvmQuoJ6eQXD9VWMlqUi6svzxSgXW3crrM4YrgEpWHY5WN4ePLA2GDMIlRyVh5czK
	 wtYNnykc/3xL42pPm31lIUpi3xVJ/Cn1i7oI4tif2p5czb1xRBSCNiTxh6grFfRGxT8+1
	 NpgHr+jKbw5wXFKCKd3KzvW8XuotCe/i7dJxLMrazgDf71leZNt4KPEhFN6/nL9mBBNMy
	 U6GLWsZPXt1cg0HmnPW0q6/hMJwJ5L14VqaH662C02eZPJ4HUYQCrqTsVILpsFqWqUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=IDYk2pHd;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E2C0606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 05:59:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E2C0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=IDYk2pHd
Received: (qmail 6358 invoked by uid 106); 19 Dec 2026 05:59:16 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=z3j78wLl135WPRx4HUywkSjCri4WX6i+xZlq/a7vjtE=; b=IDYk2pHdzwB5sudaVfvBO5YtWWJ5G149DsxrtM+vmX2zxpLRgz2vQ3HsGvVAVtlkhkO7xDyBg+V4Ebw7IB//ou/bQJnCrfDL8CZREYPlY8BLJZTY1NtMxak18EzMo99DgIPVHKdUPGen5NHOZw9J0FXzchtpOHdbMEDMb5SB90eRjEDffSO3imywHVrLgc7w2utG47q+U8bdnQO5uEejmad3yO0rWwgj5H1Hb25BNJfKsicLARveo/9gWhWmCt0zRNzFFJIGXYxupzqbAiKdyFxnA56Ewl74YMmltfTIWzFLSV1s8FaTTuoZyc3/zQKvBjAtxSGCwGQ7X2Eq4yKHNw==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sat, 19 Dec 2026 05:59:15 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 61481 invoked by uid 103); 19 Dec 2026 05:59:15 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sat, 19 Dec 2026 00:59:15 -0500
Authentication-Results: peff.net; auth=none
Date: Sat, 19 Dec 2026 00:59:15 -0500
From: Jeff King <peff@peff.net>
To: Junio C Hamano <gitster@pobox.com>
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>,
	Git mailing list <git@vger.kernel.org>
Subject: Re: [PATCH 1/2] t0000: move EXPENSIVE lock setup into its own test
Message-ID: <20261219055915.GA1759170@coredump.intra.peff.net>
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
 <20261218-ks-expensive-lock-setup-test-v1-1-1e93d4638f24@gmail.com>
 <xmqqld5lltg6.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <xmqqld5lltg6.fsf@gitster.g>

On Sat, Dec 19, 2026 at 02:39:53PM +0900, Junio C Hamano wrote:

> > -	mkdir -p "$TEST_RESULTS_DIR" &&
> > -	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> > -	echo $$ >"$TEST_RESULTS_DIR/pid"
> > +	test_expect_success "setup" "
> > +		mkdir -p \"$TEST_RESULTS_DIR\" &&
> > +		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
> > +		echo $$ >\"$TEST_RESULTS_DIR/pid\"
> > +	"
> >  	test_expect_success EXPENSIVE "takes the lock" "true"
> >  	test_done
> >  	EOF
> 
> This is tricky to read, as we usually strongly discourage enclosing the
> executable body of test_expect_* blocks inside anything but a pair of
> single quotes, as the variable expansion has surprising effect.
> 
> Because the outer heredoc uses <<-\EOF, nothing is expanded when the
> subtest script is written.  When the subtest runs, test-lib.sh
> initializes TEST_RESULTS_DIR first, and then the shell expands
> $TEST_RESULTS_DIR and $$ while parsing the double-quoted body passed to
> test_expect_success, preserving the inner quotes via \"...\" when
> test_eval_() later evaluates it.  That matches the quoting pattern used
> by the neighboring expensive-lock-dead and expensive-lock-exit subtests.

If TEST_RESULTS_DIR has any metachars in it, that can cause a problem.
For example, running:

  TEST_OUTPUT_DIRECTORY='/tmp/$I_AM_A_HORRIBLE_PERSON' ./t0000-basic.sh

will fail (both this test, and the adjacent existing ones). Possibly not
worth worrying about, but if I may plug the here-doc snippet feature,
this just works and is IMHO easier to read and understand:

diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
index cfaf3666f2..74bbe7e5ca 100755
--- a/t/t0000-basic.sh
+++ b/t/t0000-basic.sh
@@ -769,13 +769,13 @@ test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
 	test_path_is_missing expensive-lock-dead/test-results/expensive.lock
 '
 
-test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
+test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
 	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
-	test_expect_success "setup" "
-		mkdir -p \"$TEST_RESULTS_DIR\" &&
-		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
-		echo $$ >\"$TEST_RESULTS_DIR/pid\"
-	"
+	test_expect_success 'setup' '
+		mkdir -p "$TEST_RESULTS_DIR" &&
+		echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
+		echo $$ >"$TEST_RESULTS_DIR/pid"
+	'
 	test_expect_success EXPENSIVE "takes the lock" "true"
 	test_done
 	EOF
@@ -791,7 +791,7 @@ test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over'
 	> # removed stale EXPENSIVE lock left by PID $pid
 	EOF_ERR
 	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
-'
+EOT
 
 test_expect_success 'subtest: EXPENSIVE lock is released when exiting mid-test' '
 	write_sub_test_lib_test expensive-lock-exit <<-\EOF &&


It expands $$ inside the snippet, too, but that's OK; we run snippets in
the same process.

-Peff
