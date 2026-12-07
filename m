Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601810;
	b=h8NPyOoAiVnNu8OWrAYQrE2pYBPzx/UgQhoafs1ByVaLEwp0glgxH+4OGGrnkuZw7QJN
	 ECMddF+YS0Ys9mKNcY0ttP7lma+LebHWBKHNRZ3K/w72dNTlJDL/gwZLLXTsZYtmIWmqu
	 qi/tSQkc5WmTZ+VYYtMDVKSTbFDYlNRSIfdLNAHvBmZsnACMU4LaCJY74bcYPW/tWiAgz
	 5nmvqLXbvXFmfQyucMFL7+9gn9NFWzrZ0ugGj0keJ1nVeXHXxRh+95FwcJeT40bC2uQ2v
	 LP/3/Zf05SI5c3jVJOUUSFo4JsCn4nZhkfLO1TjDQmceXdIKGUDnNQrP3uGquN2yYfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601810;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZIzqrVU60tu0u21cvg/Fmml2Tyra67xAVmyHiSVD5uU=;
	b=zPjsMwzJ5jnc1TWhjYwOkRruiykmtpFlaW1Ckc7vkzIEyMaSDLLNSwlVtrVytH0dJ4MO
	 SxyGWzZmTePIAKFQytmlGuzbeGF3RjXF4gtCHurFTMr3KwDMwmORO52/aVfd1XlXsoggA
	 vR4reWU93VKct+X8CindKwXN1jo+VW9QmDp8AdaE+QSSkMuPTTvTFDB08h2czw1HJf1L5
	 VM1v9DgHZ+ZnO4HNXPNWRadMwDn0fKmIBbebQhwVhwt0HTQIKVobjr0YUUB8Ag6eLOedN
	 Y3yB+TPWZt3Qbn1YCzwnYU6vF/0c2xPDbybkWiULM7KvlV1ebWZ+dupHm4ISRDKiDqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=KgUUJHIy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AYCBPtvk;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A02C6606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A02C6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=KgUUJHIy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AYCBPtvk
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id E8E741D0013C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:03:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 19:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796601808; x=1796688208; bh=ZIzqrVU60t
	u0u21cvg/Fmml2Tyra67xAVmyHiSVD5uU=; b=KgUUJHIygfSqI1n1BKQpBWdQHz
	gc3A76IwdqFEGp9Qa56JI7v8gR6YoT7xYJGbBISc0HDPbH9LaMdtIAHU/c/vRbJJ
	nkir/u0MINrdt44ROyOxSfIwVfOFFYCX68vK8CielFKUKkEakHL7fYMKsGbthrEn
	28S8yO6mL8DHjvnTLlkd39+eosvIhYxt0iFSNq9pdiUFTa6wzz0GiMBLtUf7Ptka
	gXoPmjqVTd086w/XdwJ4fo26CsV4BnhhX5b5jPjzKq4j+Oj+wwk0Zf8YAhBhoWdc
	WjDURLGs7kGF3D1g8RefzPz/u+viJ0tHj+OD/rfgl+BdqpX017aTooHktj5w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796601808; x=1796688208; bh=ZIzqrVU60tu0u21cvg/Fmml2Tyra67xAVmy
	HiSVD5uU=; b=AYCBPtvkeeLkbVV41+J0PQrxL54FyImJFBOD9+MnuG0uWdPQr31
	FP0SeDHkjDggJ2Y35qgz16eU4gwyzrDX+/VEquQ8wAldAYDIbuabhSDL5L35IrMU
	sIQ1emi+k9by2UTYXEai1KB8wgEcDG/ib5F8oMSelipIbbcQcv2/Kn58u92yYlrX
	QMFgSal/jJZIgC99g0fSVVFWgLMaoQQAmoGDK0LgTxgQzyYssPW/2bW7zbod93Jk
	761bmRGUF7it/AImZBWlQ4tNoEYgN36c6Ur9Nu5RTU9o17+RcUZDjd3Ckj1FEK3b
	qwk75EkolfZ+W0OprmejPzLatkEORqsBNBA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796601808; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IehLtlnmi7ndoVmO33Kxq9ugXr/ZE4uF/v7Qy4tRwm31try
	/aCYhHxRQiZS1u/i/8OvUNgt+fwm/UNLo0qhau87dxNa364fTMek2Sw8Vp3EwOLQ
	UjWxIFPrt3z2YaH2PEOIeMIPPUmD2H6euU2LFMjHqXJEKurhyaCDVp4FvZL9dhyq
	5g5c4hAkaoQIBg3L91UNzGdlA+eTwE6cJ3O5KDGcPP7Vaf9m6jxPx9ENKlIOh5rI
	UpK/g3EWkAv5/ePJYuVMsaMLLESKvwlX2NKkt0jEfBrKGcAzJ8zvgPHzCx439ql8
	af4S7uONnzOOytn/HXvQKHJhyRr5ZWwBaC8xUzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:4OmrJaD+9bPhefJuQVexayrNh/Uc7TUwDY4EcWSMm7w=:loRMpwlw92NKK9d3EdAd0iXsdUnIYW4fQ1I00auBZag=;
X-ME-Sender: <xms:0PcVa8o1O0AVnd5qp-s6qH8Iz8wjf98Rnx-NVjNdfhOXT7yndHOL5A>
    <xme:0PcVa2WkMkW6ep3ss6fnTGmOX8eGKwkONcJYA5Y_-ukJk-oA4Kce6yy1jDgIlVAxk
    ccXmxr-kJHX2uUK3GO1cH1inicj6WtYKFE-QsOnLQzl2G4Yhj5Zhik>
X-ME-Received: <xmr:0PcVa7AXImKSwpMclW0X3ZrbO-BJ8Yb9nZQg_h6GO-iU3y8Qb7bQylCFiBnWSBTw96492uVmovMU6ZysE8qhhuXs0FD9TqBWb3jy>
X-ME-Proxy-Cause: dmFkZTFKjYDDJm4+trSvMRZpRStkd2NnkR//KBs2Ka3J6kiGJStEXdaMyt8mGtyFS6mzWB
    H0yKG8HyFsq+U/VenVjSBUstuflu7sswteU9RUunA7yrD5c4nh1aUpLxWQ8kG89T26O+/g
    Z/YMQI1ELDxdq5Vflmv/4oq3jQAPrIkgdn2dg/e8yli6Wd+7rhWpdixGgDKaQ8iO8FK4xH
    EaKOTawrty/+GwAFPpW43cBf5I4DmnNULOKot4kjKAvL7wGV0apZlsCKXG4QPczYl+l9h0
    kkx38h5kHIegDsr/mIqIUwrM5PO21Te5U+6Icz/tfNIHuLLnJX6gQ6B2W/LOa/SdvObRHk
    iO4v50Slep8KeT+++pbl8/5mMxtAy8UGyndrIkOl2BjqVCnHQkkdRGCVT/EORFkbLb5PVo
    YXbSuVNfReaDcrCReTRy4VHaq0CZ2BtOdLqFU/GdshVSRF9FNgz1OowX0wY02M7J6/MZYQ
    QLHUSxFk1XliWA2OhVqho14R5fK7LAKlTPUO/giB7sy15JBpjb0Rrfn4+wHGBMZUAIU5Tf
    WnFdawhcTgMl8VBNovxd0nJhUGUTZoUcPNsxivQedAAaucmiqqPGQTjJzFJEHIrQlZ69fX
    rhcGc3BoXJk0P6i6P/PrNswp2zZzOeOxXFdkxzV2iB6WhI4CpMqppdkwGjpQ
X-ME-Proxy: <xmx:0PcVa62l-cPOgQN9KgA87m3OrFrlI37Os8XGeqcGZAErUnmHaKUUwQ>
    <xmx:0PcVa93HFuQYqjLqkHPBQQITUDqi6RxtfYSpSlbnB2BMpHke0fohSQ>
    <xmx:0PcVa_DFLwpH08RRHz0eMMznJiRiuOMWdHSkf4el-riHNkCaapgr7w>
    <xmx:0PcVa85ddekuUB-qISWD1MpokSG-e9jCrAYnNxQdp0u-m9uxj7VOSw>
    <xmx:0PcVa0MCOcL1G_C7ld-FbKPdOiXAXAwGiVajL0dq5-ShlXN_DN4rvrWe>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:03:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Christian Couder
 <christian.couder@gmail.com>,  Harald Nordgren <haraldnordgren@gmail.com>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v6] test-lib: run EXPENSIVE tests one at a time
In-Reply-To: <20261204-ks-ci-long-test-hang-fix-v6-1-7f771dd6c9b0@gmail.com>
	(Kaartic Sivaraam's message of "Fri, 04 Dec 2026 16:11:31 +0530")
References: <20261119-ks-ci-long-test-hang-fix-v1-1-45c2fff6d9f0@gmail.com>
	<20261204-ks-ci-long-test-hang-fix-v6-1-7f771dd6c9b0@gmail.com>
Date: Mon, 07 Dec 2026 09:03:26 +0900
Message-ID: <xmqqo6ayare9.fsf@gitster.g>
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

> Recently, we've acquired quite a few expensive tests in our test suite.
> For instance, these commits add several tests that require
> ...
> So, I thought of suggesting this patch to serialize the expensive tests
> at least to avoid the putting the CI runners under memory pressure.
>
> The GitHub CI runners also observed the same behaviour.
>
> Both CI runners are happy with this change.
>
> GitHub: https://github.com/sivaraam/git/actions/runs/47295514313
> GitLab: https://gitlab.com/gitlab-org/git/-/pipelines/3152420127
>
> (note: The GitLab and GitLab CI run are with the current patch and the
>  following fix included to make CI green:
>  https://lore.kernel.org/git/pull.2342.git.1796049772272.gitgitgadget@gmail.com/ )

Thanks.

> diff --git a/t/t0000-basic.sh b/t/t0000-basic.sh
> ...
> +test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
> +	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
> +	mkdir -p "$TEST_RESULTS_DIR" &&
> +	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
> +	echo $$ >"$TEST_RESULTS_DIR/pid"
> +	test_expect_success EXPENSIVE "takes the lock" "true"
> +	test_done
> +	EOF
> +	run_sub_test_lib_test expensive-lock-own-pid --long &&
> +	pid=$(cat expensive-lock-own-pid/test-results/pid) &&
> +	check_sub_test_lib_test_err expensive-lock-own-pid \
> +		<<-\EOF_OUT 3<<-EOF_ERR &&
> +	> ok 1 - takes the lock
> +	> # passed all 1 test(s)
> +	> 1..1
> +	EOF_OUT
> +	> # removed stale EXPENSIVE lock left by PID $pid
> +	EOF_ERR
> +	test_path_is_missing expensive-lock-own-pid/test-results/expensive.lock
> +'

Because the subtest helper overrides TEST_OUTPUT_DIRECTORY_OVERRIDE to
the subtest's own working directory, these new subtests isolate their
expensive.lock from parallel test scripts.  Tricky, but correct.

Is the &&-chain broken at tne end of the second "echo $$", or is this
how subtests are to be written?

> diff --git a/t/test-lib.sh b/t/test-lib.sh
> index c56654b7c5..96b0498272 100644
> --- a/t/test-lib.sh
> +++ b/t/test-lib.sh
> @@ -778,12 +778,28 @@ test_missing_prereq=
>  
>  test_external_has_tap=0
>  
> +remove_expensive_lock_owned_by_ () {
> +	test "$(cat "$expensive_lock_" 2>/dev/null)" = "$1" &&
> +	rm -f "$expensive_lock_"
> +}
> +
> +# This function takes care of cleaning up the lock we
> +# acquire in acquire_expensive_lock_. It is defined
> +# up here as we refer to it in die().
> +release_expensive_lock_ () {
> +	test -n "$have_expensive_lock_" || return 0
> +	remove_expensive_lock_owned_by_ $$
> +	have_expensive_lock_=
> +}
> +
>  die () {
>  	code=$?
>  	# This is responsible for running the atexit commands even when a
>  	# test script run with '--immediate' fails, or when the user hits
>  	# ctrl-C, i.e. when 'test_done' is not invoked at all.
>  	test_atexit_handler || code=$?
> +	release_expensive_lock_
> +	test -z "$expensive_lock_" || rm -f "$expensive_lock_.$$"
>  	if test -n "$GIT_EXIT_OK"
>  	then
>  		exit $code

Defining release_expensive_lock_() above die() and guarding both the
have_expensive_lock_ check and the "$expensive_lock_.$$" cleanup with
test -z "$expensive_lock_" makes sure early exits before the lock
variables are initialized remain safe.

There is a minor defensive nit on release_expensive_lock_().  Because
test-lib.sh enables "set -e" on Bash 5 and newer (and never disables
it), an unguarded non-zero exit from remove_expensive_lock_owned_by_()
inside die() from the EXIT trap would abort die() before cleaning up
"$expensive_lock_.$$" or reporting the unexpected exit (unlike inside
test_run_(), where "set -e" is suppressed by the caller's "if").  In
normal runs nothing removes another live script's lock, so this is just
a minor safety margin, though adding "|| :" after
remove_expensive_lock_owned_by_() would close it.

> +acquire_expensive_lock_ () {
> +	local owner waited= tmp="$expensive_lock_.$$" misses=0
> +
> +	mkdir -p "$TEST_RESULTS_DIR" ||
> +	{ expensive_lock_unavailable_; return 0; }
> +
> +	# The lock is a hard link to a file that already holds our PID, so
> +	# it never exists without its owner recorded in it. Remove any
> +	# $tmp left by a dead process with our PID first: it may still be
> +	# linked to that process's lock, which writing to it would empty.
> +	rm -f "$tmp"
> +	echo $$ >"$tmp" ||
> +	{ expensive_lock_unavailable_; return 0; }
> +
> +	while ! ln "$tmp" "$expensive_lock_" 2>/dev/null
> +	do
> +		if ! test -f "$expensive_lock_"
> +		then
> +			# Nobody holds the lock, yet we cannot create it (no
> +			# hard links, disk full, ...). Retry in case it was
> +			# just released, then run anyway rather than wait
> +			# forever.
> +			misses=$((misses + 1))
> +			test $misses -lt 3 && continue
> +			expensive_lock_unavailable_
> +			return 0
> +		fi

Unlinking any leftover "$tmp" before writing "$$" prevents truncating a
stale lock inode from an earlier holder whose PID was reused.  All lock
creation failure paths funnel through expensive_lock_unavailable_() and
return 0, so a read-only, full, or hard-link-less filesystem runs the
test instead of hanging.

>  test_run_ () {
>  	test_cleanup=:
>  	expecting_failure=$2
> @@ -1103,6 +1195,12 @@ test_run_ () {
>  		fi
>  	fi
>  


> +	case ",$test_prereq," in
> +	*,EXPENSIVE,*)
> +		acquire_expensive_lock_
> +		;;
> +	esac
> +

As this is a part of the low-level test framework, it probably is OK to
open code the above, bit I may have written it using an existing helper,
e.g.,

	if test_declared_prereq EXPENSIVE
	then
		acquire_expensive_lock_
	fi

In test_expect_success() and test_expect_failure(), test_skip() runs
before test_run_(), and inside test_run_() the chainlint dry-run runs
above this block.  So skipped EXPENSIVE tests never take the lock,
EXPENSIVE_ON_WINDOWS is unaffected, and the release at the end of
test_run_() keeps test_cleanup serialized as well.  Good.
