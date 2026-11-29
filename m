Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795971360;
	b=Mmfs8M/cV6ut9zqzn4Pljtta4d/ttoGy6o42QEpzRURm2weE3Q+S/VK+0qCOHSSEeIoS
	 EJPa+YFPqrB8Pt2ENhxNq5oG9FhcFnDeDUC1k6kfSWIOa/hIE66sbQ/Lg2z1xjLQoOWOw
	 uueOxpJs0dEWMcf7odpyGrAdtLiUf1n+GjJJ3h1EN9rMKE/wnUkdqLJp3NJMfk+Sk5FkA
	 be+Gx7duLkN7cCiT8Y6STw5T5/EKsycbSgIzPgzj0SyGS43cN09D/VMKjFFUrAY/7cH2h
	 kWiz/XLApu2e6GtAa3OW4jQK/7Ilf12I+z8jsYU7MtPweb3XIoz04Sj2ALbnpwuz28g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795971360;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ZTs0muHgqdJ8ZOeXZ20FEJ3RUXyy/KAIoSiwdFjtUX4=;
	b=O/cq9Gg2ckYZTA/s6eQtWGU3cdSs29GyHbwbTkKqwtF2jrZOBP7xedhuS0VUBntMpgAY
	 Wa/TQo5slFa20/56fkzw1MOlMuRx2P//vOLvvf8wLkLpz3ddk9nwKcRHPe4ikwTEOzGkQ
	 iWsTRuIf95gt3iNzS7mzRuRA6F4jYb3iQ6AThaxz8nJ+BMVZwk5uvSO6aKp87FAS/lT3h
	 LPxdexN911fIaaINr3qXuQzW/YLMIM+aoHO3MClPLrOU/UzgBiHbVLcPOgCeSIdV9Uu/1
	 mi5JfEI+mGzLWkF2mU64YYtNmwfQTrbB69RlQ9PNpb8DeI9CeFb9Gy2Zk0apmf2/M1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=Mdka6jop;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="BdD/siYT";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324BB606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 16:55:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324BB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=Mdka6jop;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=BdD/siYT
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 21246EC0939
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 11:55:58 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sun, 29 Nov 2026 11:55:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795971358; x=1796057758; bh=ZTs0muHgqd
	J8ZOeXZ20FEJ3RUXyy/KAIoSiwdFjtUX4=; b=Mdka6jopiAv+K+NOBUjWhaf5NZ
	LMXnDFq+2svjcYSGBc5MEvIGyuBBnVl0PTaoxDe/H4MTEZQmw9fahKPDG67f++Mk
	9Z6Fq6njSqGBhZ9dYExBa22PcLAqAhumJJrEOrjYWDMloFqvaFfn1PtNUMH/vWbZ
	1wTopVBLRTs6DEOJrqHtb/wMPtfzyyAmzxukueKe0HXxOFJtsI34HasRPhIJsbqp
	KqZuy2bCNmGdEIH/wUxXuiaKyovv8YNjqr6MBRGyZJMLj/mAWMQ8XtoMSnEpSMyA
	m4ntnoYq5cJrAPadzX9CMbnEkU3z4ai2pUhyVWxvX8uufDnWEBMwuzjhapEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795971358; x=1796057758; bh=ZTs0muHgqdJ8ZOeXZ20FEJ3RUXyy/KAIoSi
	wdFjtUX4=; b=BdD/siYT+R5VPS7g9/EWx/Ud/X5eWMxtiikfPQq0vSf1r9tXwbl
	3s/X6ESLwcWUPxjfJl2SnEVIZg9Dw9Th8FreNrjNszmYzvSvnZ4InF1DnrlgvUKO
	xoVHq4eUvPJktKvv1EttS9ycVxOq+kW4fT17paiTXhQ2Zc73IJ7FWlUzTzaHG6VP
	XXutmJtxz/REuQqiCGe/jj9U8cutIzE5Hx0AvtHAJvICD3k7sRaFaytgkSVjkN4U
	AYBpYrA5dfzXaZcqqF2V89xMdXnoRvk4n6HCiEJRJwT0tgHsTfz+9dYkqSZ6yBqK
	DmnOI1lis4Qp/G5eoxm0N/+A+rhgc6Gy5NQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795971358; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:nRvMjM/gHxgeV1EwqaLL6kn/DVuXBF3d8zxXpDeIg9pKIqK
	GMJO5VaQ8LkOjzvaBhyU8lu3MCQGcCQgbRyGlOkQ9wyhjUkum8Qqq2MKSXKkPjIn
	Wg7z4kBS0BSWdyJiIskPmMbApho/Ht/jwZMnecx2kF1XDS0LXVGb4lHmBHUv3hfS
	tt5ipakQ6qPeJxHvqRLGnA0Lo7aoNzndY1elk7a/8DKaJwQIS+qwtUVUalZ2VIhe
	wATp0g2HVwJ/HMvANjDn3GRYvznB8UzgzAtXWXUoJH/j/rpQXuuLbSpF0B+uT9c/
	TjwcAwaZjCbCTru+MXRLOrtFG15h6vQEjTYDNnA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BRjge2jHPmwx5zkqcs3gN3SWv/b9mRZ6cYgjmLAIwkw=:Mn4UJEjDF8MwSD2TVDVzaV5JsOGscwpY7Mg9x8rhDkQ=;
X-ME-Sender: <xms:HVkMa_6USGBrNl_zZnmKZ_a8JoiURQYai0a3mSZ1IIzxXatcnLRKfA>
    <xme:HVkMa7yKGO5LUtH5wPBQ3YDaHVMZf5pjbwpeOviIXMFiK47nBIR5OtkbVzUflHEtX
    VnlHaYef5w7dTyNdTycLNyqByoEXYIn-K3bS8FYuLb8zk-BClrQ>
X-ME-Received: <xmr:HVkMa-yMev3ss6zhRAkk8UCDeHDXK1VZLKbtAj4NYJ2Ky06g0ssfT923z2IcwqfApsv3XIGlxfritZxQSXh9fdxwXshJbw60rFnPngE>
X-ME-Proxy-Cause: dmFkZTE86r9G5EHIczfJqouSAKNpTiSuXsPfEri+FcC9cA7+K4K3Sl33Z9jgRE5yZTXWFH
    bfu7n5DoxL/nenjiRrl0Y1m9ESJWsithyO3T2S32H47K1S+hct8o/TqYzxCp2GeQF4z9hm
    La/oLaReauvuMpbXZJ/qDxpBVwBLBwe645kP/uXeoKnOPARZmckOcwDDibKuNbqVHFG2Gj
    dXPzBSsaZFBiLfQozfX1UCKF5c5Oq57ELfbZv6+ZyPrtpQ7WjEgfdOr7HptctbLIS9S69R
    HIi0djFVA1gNqBU9Z/mFQVatJin+et7jKOCXeBNj5zqYzWXV5AcFYxgDpsn4W9q4hJH9XY
    phwa33+djoXVuELa68LEtNf48B06BMts0LrJHKnrKbJx/xTV36bXf1se1VqDb85tfdrCUH
    3g8uQwN8sPWolImSb9g3Hw9XjoU6Ea38vKpsIXiJNn38IaqCDbt8f+VfZ1LZJO2wolPSxX
    jIEVyConk94xjnUKfLp+hlG6vi7dB4UQQevODnTlycnT0Y74Vryo1jg2+x2uc0w1p3Pdpq
    kFFN+1bZTNt6t2am1VJ7s3LkfmXQxc3MaxnGLCDumMRq3R7jXmXLTvX105PBL2rWhSEr2T
    ncc4A9GqcFGqKCRKy+uDdoVNL+SuzbU0yWBXEffxyjgFimQsIX8DtMw7ZYqw
X-ME-Proxy: <xmx:HVkMa7wy-x7HZjipzCSkjqI1nd6c1c1LDcHPZTDSakqSrB0sjMAqrw>
    <xmx:HVkMawY_7-LcyIZ7qASfIMAVFZo5Qwx72XsM4TOeZsLFGrgsuQF1HA>
    <xmx:HVkMa0WTAeR5XNVzk5_WX32WjkRys_zYakpnN8jHyHVnCMHeRT5Uhg>
    <xmx:HVkMa2j60G67GNh-GigPn6CWlMV9_pfTGTQAf9R9Cqu0l7IsrJ9Czg>
    <xmx:HlkMa_DX0VA6t5-orV54vXTEubOnfl9y-MkY5AxvWqriAERwPYuaeYpT>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 11:55:57 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>,  Harald Nordgren
 <haraldnordgren@gmail.com>,  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 1/2] test-lib: run EXPENSIVE tests one at a time
In-Reply-To: <20261128-ks-ci-long-test-hang-fix-v4-1-f117badd2e13@gmail.com>
	(Kaartic Sivaraam's message of "Sat, 28 Nov 2026 20:27:59 +0530")
References: <20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com>
	<20261128-ks-ci-long-test-hang-fix-v4-1-f117badd2e13@gmail.com>
Date: Sun, 29 Nov 2026 08:55:56 -0800
Message-ID: <xmqqa4mro9ur.fsf@gitster.g>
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

> +acquire_expensive_lock_ () {
> +	local owner waited= tmp="$expensive_lock_.$$" misses=0
> +	mkdir -p "$TEST_RESULTS_DIR" ||
> +	{ expensive_lock_unavailable_; return 0; }
> +	# The lock is a hard link to a file that already holds our PID, so
> +	# it never exists without its owner recorded in it. Remove any
> +	# $tmp left by a dead process with our PID first: it may still be
> +	# linked to that process's lock, which writing to it would empty.
> +	rm -f "$tmp"
> +	echo $$ >"$tmp" ||
> +	{ expensive_lock_unavailable_; return 0; }
> +	while ! ln "$tmp" "$expensive_lock_" 2>/dev/null
> +	do

Neat-o.  We can try to hardlink ours, fail, notice the owner is gone,
unlink it, and try again.  Another waiter may interfere while we are
doing so and take the lock, in which case we will fail to hardlink and
wait one more time, which isn't too bad.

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
> +		misses=0
> +		owner=$(cat "$expensive_lock_" 2>/dev/null)
> +		# A lock carrying our own PID was left by a dead holder whose
> +		# PID we were given again; we know we do not hold it.
> +		if test -n "$owner" &&
> +		   { test "$owner" = $$ || ! kill -0 "$owner" 2>/dev/null; }
> +		then
> +			# The holder was killed without releasing the lock.
> +			#
> +			# Another waiter may have taken it over since we
> +			# looked, so only remove it if it is still the same.
> +			if test "$(cat "$expensive_lock_" 2>/dev/null)" = "$owner"
> +			then
> +				rm -f "$expensive_lock_"
> +			fi
> +			continue
> +		fi
> +		if test -z "$waited"
> +		then
> +			say >&3 "waiting for another EXPENSIVE test to finish"
> +			waited=t
> +		fi
> +		sleep 1
> +	done
> +	have_expensive_lock_=t
> +	rm -f "$tmp"
> +}

Very nicely done.
