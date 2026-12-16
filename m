Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797411392;
	b=QeBF9hIwtm9RKsas2tpqM6sy9KQRvyvwJpuA3b/a1GLycOcrE68bIJ5aRicsP8kYhIls
	 toyFbi46AnqcqzNE93/DXf8PZQoDW/8YgZSMP+7Q68ggqtVARxaxuCyvv5QomuVSX8Q7c
	 mqSSUki8TrbHjuuvz5pdApswFkS/jTeDd5yZHZc2XvpvJQuLriVSX+v27I2axox9DRCtO
	 nxIkoTIBSfUragjIynVIUUYXGygANQKxeMOyXh02wV+4yVehE0Xn6UKz+9JYPkXM2vePO
	 T5vSgrkuVKdaoqsecUjE74P6idQ2Rl5Wr3nTRpKCihPpCJ2u4yf7lRhdD9YcSgsDA3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797411392;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=VkERe99vWWDPn+3KIwLr7qyOxq+f0woLYms6MPKg0kI=;
	b=UEivvv+BRlWjc+WvDYJOP4Gz/LB12mO/Imra89K+2+Nzy0hK0wea3fGhcdOzrJZNpQt0
	 OrJxs3H4SfcWu2Je9vxr4STMBfQAJ1he34wUFn+HDMqElJqPm+hPvuUHG+aIqklBpbmL0
	 ZpCbyxdmIY/9gErdn0Xzo9XxhEavqVOOehdm4QB39yY8YpknySQ2z6q5Uf9331oATWxd6
	 CY2AwIeJqy3HznpwN4Urh2RvhB16yns/ud+QCQmZqTGhU2g8Ah+cGWoEyZlnvL6RIiRR4
	 gLZvWeJm6tRkQo6o4ONWBmM0N58ivO2r0F66l6k/FGluo10iONeHx3AEHF0LNRFECqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TPSkQ3U2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dQRae9UV;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F39606A31F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:56:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F39606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=TPSkQ3U2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dQRae9UV
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9144F14000DF
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 03:56:31 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 03:56:31 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797411391;
	 x=1797497791; bh=VkERe99vWWDPn+3KIwLr7qyOxq+f0woLYms6MPKg0kI=; b=
	TPSkQ3U2Wtf4r9EoPlNV4BYWfBfWtXI+z3E8JnFtuQDGiS8wd+b6sOTIM5stp/Fj
	eGBbbPR9XwKj1fb+ER/Pn3AEg7SWpGRmeMY5FazQ8T2o1PDK4PoT17Bc6npYwddQ
	yUBwhl6dEx/hBk8XHJ77qlRVdG1XNPTvqWbxtQtjTMzX0PywhefmCrIY51/eej5S
	lAB/oIT4aZ3yofsAa6x+oXWfnBhIP4fPcV7W5wbXTN6EKppXCkNHm6JMSyVhceAo
	BKZUq1Nl+AnyFHP61bjRY8lWSuVmBblwsRwOVA6ilpXwzPCIcajymKFo5AV8I3oB
	qmECLr34uxOnpb+g9IxTRw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797411391; x=
	1797497791; bh=VkERe99vWWDPn+3KIwLr7qyOxq+f0woLYms6MPKg0kI=; b=d
	QRae9UV1VHEbuLobStEvqNu9NqDkhJU+haiDIbG3KsFXwO1rIZQghSWWzT9FGAjN
	O/v/DzHLucKVRL8S/PgK0gD41uiGTyD9sGgDq4ChWPvCq+gdFSxWhrRUa6OovW2X
	aOzMFOiU3BScU1XL4j8Vjf4q0PbtuZL9Lgq9JBo8eikSj7XLH8l3YUQPISiGliaB
	4Z3D62b2/UV/ttEH7PTbpiTFGRpjyee40B9KMXxLWIIn9bcH/5Gfrap8pXaGpafA
	3tZ/GGxRBuPXJoWmWdh1LZcr973ycH5yqm0JrAFSTx4UKbJ9TrTrgGMma9hjcCe5
	iXVKmxELEEPJNO0+9mGYg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797411391; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ASYsuG692FFv7GlM5cfLxEvSNT+AFRavOT+Bw4hbKDCt10l
	wNQM2OpAEp/LLZEEfpq5h8R7xFQPMNg+oTAoTBMET6QxjHswe8U0v0jljA+ojuN+
	nMjGKlU7InLZ25IBYXQGPMXSH+MRTnriUgcJ/mKXo3Udk6MCZ1qM6EY5oVqkNWgE
	0rJZh2tZSRZGTy7bHdpsPRQ3K1dvW9d8Wsrm2NWvM/om1Dt/QEt6NIfNSGmWcUAm
	tNe9qzfn4lv4gYQd75adCoIKDWlTkmeYVgTvJdTP00M8bkeJuwgS2S1Ur0D0+tQa
	tFWivS2nSjlUzskaeHmKbyj0XpRSuZOyaY/ROKw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5irlfugd1vPfuzGNLCvADSVquW9Q4Qs7nkFOEfGEVVM=:0Fax232bcqMInF++hJdWYoyBPk+hWcXbmARkV14/SHw=;
X-ME-Sender: <xms:P1Iiawzlf2P7ZNSJxUoy-Jn935nTduRh1wfftr-p1m4TaHVPn1WNjA>
    <xme:P1Iia3-PvsudgppOlq67WoAF6VCK6FucpLPsiBe4ReNNDBW2jbEm56sHLRNQyb6ah
    w3NatYrm0zg6cFfoPcwdDdcMG1rO8rz4ts8Xi7cIowGtXn6rnnyfJA>
X-ME-Received: <xmr:P1Iia8KN5qgANdIIke7U6g3MI4AHrMYbT4GLpb5U_A5oRVYPh9dp2FuorucauLTo75EkNKg>
X-ME-Proxy-Cause: dmFkZTFqSBkfL1WgWySxvV+ZDLzK7mA2N83U91cxX4qa447XDYvURS22uej1LD9ub1eNEJ
    K2WJuHbwmMWlpH+yfEOiDlFwMciwA33qzn7dbAD+XjHqas+LpFYrCHeCgCEMlzso1SeT4e
    a73292dRZscZgQn5F4hkGHZVZRLTMRX7oVl0zpudoo6koxBA7v1s4zTNVv00xoxJKQBx/1
    H71tFbXM3m1q/Vrq4nmKSF74dEBQCsGguqnp0pEircpSu9zg9npxWYw/Q6ien/e9BTupne
    8+RZ12YGF55nepy8lAXQwYaqe4u0v3ipe6ILMBXOZd1ys0MXAMQdKRXvxHkZfQTZ3Tggkm
    UWuyP168n5AQZCW6gE3ejL5N2gQC/dvNNPbzwjthF3nE/SDl0RttHYRr4EC+7luXS/Kk+8
    FmCetzpGM2HBeVswjkObs7VzYQYUeCpN424JwUYVKKXNlJpncasaFkIWheU30g3m9NfiHj
    4YKELb5TGOMqCCxnTr4Q6+nnW4CPkaE6QMQhoCJanvA+m8GgVOY90NTQuNDaVqcl7Koz0s
    xnYEgemhtQr1esNo3bA9lj2IzD1Cm1Cbjy9hEMwsE4P2gGhWG5T07Wc92jeqgU7G2ObdB/
    rjOJbmuqD4ZuNiiQjeJvGV41/qnJQdvpko+nrj+tUJvVS03G8btpp8Jmn7Yw
X-ME-Proxy: <xmx:P1Iia1cXTNyh-FtjfouWqqOt8b3_ivZePPOtD5y5SWVbuX_EXaT-rA>
    <xmx:P1Iiaz_pB4YFJxzPcb6k6bwwzuF4vb9o06lR5oPJBePCVeejBEz8Sg>
    <xmx:P1Iia6oIMWQvF2cDd8a5x5WjvjT1YLSKnHpmtQ0oVfkCbrz_JEB94w>
    <xmx:P1IiawDjaS0WBoV1AO1AUzYuWOmG39tlQD_6SS3Oq-tV77ceiL4-vA>
    <xmx:P1Iia7R4xtb-8qsrOz7N6BrXV0W7DlQK4w1H3-9K-c3lqoX8nHGW9wfv>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 03:56:30 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1eb0f02a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 16 Dec 2026 08:56:27 +0000 (UTC)
Date: Wed, 16 Dec 2026 09:56:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Subject: Re: [PATCH 1/3] commit-graph: die instead of BUG() on a missing
 parent
Message-ID: <ayJSNXnaHu23rkcO@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <394accc4c1d650241e135102814ea8a446733842.1797264867.git.gitgitgadget@gmail.com>
 <ayEFrQrnNOkaXrqi@pks.im>
 <0cdf2c62-f2fa-4dfb-9547-304fa11ff49a@luehne.de>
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
Content-Transfer-Encoding: 8bit
In-Reply-To: <0cdf2c62-f2fa-4dfb-9547-304fa11ff49a@luehne.de>

On Wed, Dec 16, 2026 at 12:38:43AM +0100, Patrick Lühne wrote:
> First of all, thanks for your detailed feedback, Patrick!
> 
> On 2026-12-15, Patrick Steinhardt wrote:
> > > +		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
> > > +		i=$((i + 1))
> >
> > I had to check what `sort -c` even does, I don't think we ever used this
> > anywhere else in our codebase. Essentially, what we want to do here is
> > to verify that X sorts lexicographically before Y, and if not we retry
> > and write another pair of commits.
> >
> > Instead of using sort(1), can't we simply use `test "$X" < "$Y"`?
> 
> I first thought of ‘test "$X" \< "$Y"’ as well but decided against it
> when I learned that the string comparison operators of test had only
> been standardized in POSIX.1-2024 [1]. Considering that Bash and dash
> have supported them for a long time, it may be fine to just use ‘test’
> here.
> 
> As another alternative, I considered ‘expr "x$X" \< "x$Y"’ but didn’t
> like the fact that I had to prefix the operands with a letter to avoid
> them being parsed as integers (unlikely though that is).
> 
> I couldn’t find precedent for comparing object IDs lexicographically in
> the codebase, which is why I ultimately settled on ‘sort -c’. I’m happy
> to switch to an alternative though; I don’t have a strong preference
> here.

Interesting, today I learned. And `sort -c` seems to be standardized in
POSIX for a longer time already, so let's stick with it and see what
breaks.

> > > +	done &&
> > > +	git update-ref HEAD $Y &&
> > > +	test_commit --no-tag Z &&
> > > +	git commit-graph write --reachable --split=no-merge
> > > +}
> >
> > The test setup feels rather fragile to me. Do we have a way to
> > explicitly test the property that we're after in the newly written
> > commit graph layer?
> 
> I’m not entirely sure if you’re referring to how I set up the
> preconditions or how I check that the newly written commit graph layer
> is correct. Or did the test that follows address the issue already? I’d
> appreciate it if you could clarify.

It's a bunch of assumptions that we put into the test setup itself, and
it would have been great if we could verify those assumptions in the
test setup already. But I guess with the tests it's okay-ish enough, so
I don't mind much if the answer is "no" here.

Patrick
