Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797317322;
	b=oJmEi5WfFxMgu0mRfIIfjmMpSg+kyR2N+uHMznjrlq8wfdbjYwGqHYk3vNXDsiP+0OQI
	 nmZUMy8cb+9Q4xToqaYpvmvU3MAraMrN1bbhQCTXrW2mJ1LjBkA+acLOdBKsZe7vfeOJF
	 Un6t+0mFvEsgrY3t3/Y43LYLb7yQ9UjBwfNM89X0FfRDL5yDClfYnIPFT6T+a/CMumtsE
	 nZ3L/jB6uUiqfS9kxPz9I58Yaoqu3VcaaJ921rtuYFEhw3SfJK0RXO43Ho6OIAcAA2kgs
	 2azXRhCl6PBHDDtzGsvpQCbH173FxZjwTdOh/L4U7D1UiPF39/ho7yw9i8WN2pTJCpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797317322;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=V6FwtQDIZYb4EgnvBuB5f2Vxfi0ho9zu4aRNVRofJqc=;
	b=jTdVR/PT1u+hlm+n9NjadVTfvrHYM/dKL7eUkNmJryQ1Xm4+S6ivSTInCdzDVWGZ33eQ
	 BsbwhH/9Do9O17dxCt3Q1CKwgRjFKtiiYBY8bDPhgn2lAv9XUjOLAS1TqUuOq45tEGmqB
	 ywVKrWlKXPHS3uon1C7fmDU9t1Vc8O3NEA2S/200Lw9v1fRu33piHR+1vWSAsuzlweoA/
	 tGAH3GysI53gqrO6sZmJLfakKPHeFW8NRKoIVLT9uwYvYQAbOJ7fHUNrEItKkUuz5t5GT
	 /Y3esF5Tnl2ws2JSgPPqLEQspJ2Bwq0cxIMuQd2n4EEodZeykcJtbqXTnbUYD+3y6ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Zo2lZwL1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hOoYfzBi;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC2F7606A322
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:48:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC2F7606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Zo2lZwL1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hOoYfzBi
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id E502CEC0139
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 01:48:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 01:48:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797317320; x=1797403720; bh=V6FwtQDIZY
	b4EgnvBuB5f2Vxfi0ho9zu4aRNVRofJqc=; b=Zo2lZwL16guDEda29SylEr0l02
	z2VO6nUlWWWzwzJo324l7LOfilEp94dPf5Y+uPbKqO7OwceFFIIBHmYyZ3giJpKQ
	CuA8xLiERZbwnJ+LqBJbUPpe2himpyaiGvjLJezLflcfpkmjBcaC6aFilfRD6m0k
	atbXg1xpkL9goesJ7LcsWTJjlusLU7qII2OY67rWe8eGlFl9lJaAtb0ku9GexZM0
	+3w8HZlCsoP8HtS/x0/V8yEEm0dfQUNi5KQ/A4a928Cw/wHrIWSAM5sC8hsHPiQn
	ViwjAKSgk+9C4eyLNjL3RNKLu2IvP6Ky6xvW91w22CjHHgsUaKv8lkd/JAyQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797317320; x=1797403720; bh=V6FwtQDIZYb4EgnvBuB5f2Vxfi0ho9zu4aR
	NVRofJqc=; b=hOoYfzBiPaW1QhSGWF+QScXHilH7DUpBeTBzon5aeB7moDjKU32
	FaUJ77K3oj4n6AAjA4wOkRgoAqb5IDCVgR1tWM8gwEBZJq8KJIH4BcUqQTclJlVK
	ITjYaYGcqR1f6pomhrTMj9kR8ydoc6JVThsFW4GYYb0G6sAkaGM8MFC53iSujyzz
	3guMwdPjZWKgvBWtWJSuxK1Q9zu5CL6XB1+az2Y2SMmxXuBxpmIhXPT4P+nd07nH
	nh2gNgdkKHsCPgsNW9DrhJgPnmwmexcX1bpwfcVtOejQFIBCDpFFNzVISEdKgqzC
	azv96s4aeiFO9ox2QrYNZMsD9nIZ2x8hfaw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797317320; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:VAJ4PrHVcAowFu51pKJ2yt9l+se2P/4MhOUPtkyverNeuTW
	n+KRMRrX+7XYnm51vuRDxE8tqqcaVnYNNG7jzizv0jyrbq2Iz2Z7im3tvEMhdHyd
	m6fHdxV+/odxo3VilGzscFBB12dMNWg2DCYHEz6RTd0NdLXR3PQs4SmzShNctYV3
	Jp3sauDy659x/UUn0q2xqIj2CCtF8azVwMBHlCw+jF9pADtuKtjVLq3jZvp872o+
	MVLar6CCuHmTqrHmItLbIbSRrRtLka8RowrlNRi59DOh0aULxe+MqwmHXA/fiCfc
	2iCIJ74JV7bR7Od2+5YVMNvklm8t3SwMahy0M/w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Cf6r5yDs7gP0oV3vekdQKe+bAn/dpl53TByhcJYKCVw=:eh/6HHIJYPaqh33ZuCvYbO2QZwMoH4fitNxIkWKwuKk=;
X-ME-Sender: <xms:yOIga8IvWZs1e2otyS6XWhQVu4zwpOv7iU4IOi22WFny0FHUG3gTNg>
    <xme:yOIgazCI5qMXiLv1uvH9GcDyblA2UriD_d-Lo6QPZQQysU61zIzQ3sJuyU8R2Um2_
    WQjVtKG0d3w3xce2zO3zIv4-qneGrmwI7741aa3X6oXF48uCucADnc>
X-ME-Received: <xmr:yOIga1Cv1bYwcYiq7YxdBiWvpamkSOr_N-QGq0Q-20h9x4bh0b64B8LAkBV8jxu2DF_z-Do>
X-ME-Proxy-Cause: dmFkZTECCZvth+IxpHkV2YStw1l75Ez6RNAW8mH6vZ5JuZxXW/9P3rHsLX5gm3qV5zJJmj
    4yLN1EOtxG7ziL/dz1nCsRqfpspCMqIeaZ4W9/gyPs/Q0Dx4GroSIug9+9+MEnFMPXBEOT
    chrBL8jO9lUC4c12Z0Wn0Pqtuy+1WTJyhb3X3IPt4TH4tfD6gkJv6fmp24sGMP2aiU1h6u
    BfXUtoZLl31dYLWrt73TGs3FDcsM+krxqZTshEFzmiRnrdG4G+zsskPpk/mHgMOcPKGAZx
    I2uK14bovarmxXtTcRyjlYe1JApfZPOlu96mv4LnNap8JTb3Ty7wYZ426L6NeC6EbPf8RY
    abdVgmEyPsHCQ9PVz+i4Ee+z8V2LWConbgUta32CHtJmxdXiUjMVwB4JasGtJ0OKY8izug
    kKG2z+PFJgAh7/9n3onzFKVMbfZZ9AzAvAnsZ1rn9Pji22KApd7PFX/U3k6OwEevF86XJx
    pGzZhEYDHJrnGU1R6sQmbPoD/j9mSw5/+w1zsPjZ+JNm5W+yDyYF15JuVdjpLvMiuIswVq
    5LgoskD3ue6zvz6Yi695y1MPNF3Vm8So3txDP/fllU0lJNdzO03q9/NZPhf5ai6rLQorzt
    9mG+V1IrSf0gM58zCZLUeW+42xNDfLUXyq1iRE724g6fE9D7PA9+RVWv8/yA
X-ME-Proxy: <xmx:yOIga1Cv3lcB_kkOdU0CqmbDceK9btK359VVYYJGNb8tgbKzDK-G1A>
    <xmx:yOIgawpCKK6ASeD3_X1kH67rBAW8_wLpy_qEY19nc7SJsY9EVO0TzQ>
    <xmx:yOIga_lzreNTb_JIukIcAf0DdUwrz8e7gFcB-XBkO1iDxggmYVZNug>
    <xmx:yOIgawxf0fSwFfxfrirgtzrXVdnU85hNp7rMCiWiDr9BXnWoUSU6XQ>
    <xmx:yOIga4RVIzl8oL4hCYFW5T0eoPm7KMG_ZEa2A6OGLBvFN6azgCbF1yIL>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 01:48:39 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9ba846b1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 06:48:38 +0000 (UTC)
Date: Tue, 15 Dec 2026 07:48:33 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v2 1/2] notes-merge: use size_t in write_buf_to_worktree()
Message-ID: <ayDiwS3DFPgRHThg@pks.im>
References: <20261117174353.1158905-5-christian.couder@gmail.com>
 <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261214165047.2377520-5-christian.couder@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214165047.2377520-5-christian.couder@gmail.com>

On Mon, Dec 14, 2026 at 05:50:49PM +0100, Christian Couder wrote:
> diff --git a/notes-merge.c b/notes-merge.c
> index d361e70a48..4b010bcfc0 100644
> --- a/notes-merge.c
> +++ b/notes-merge.c
> @@ -310,7 +310,7 @@ static void check_notes_merge_worktree(struct notes_merge_options *o)
>  }
>  
>  static void write_buf_to_worktree(const struct object_id *obj,
> -				  const char *buf, unsigned long size)
> +				  const char *buf, size_t size)
>  {
>  	int fd;
>  	char *path = repo_git_path(the_repository, NOTES_MERGE_WORKTREE "/%s", oid_to_hex(obj));

Yup, looks obviously good. We pass the size to `write_in_full()`, which
handles `size_t` just fine.

What's curious though... why do we even loop around `write_in_full()`
here? The whole purpose of the helper is that callers don't have to loop
at all.

And thinking about that a bit, doesn't this loop in fact cause a bug
now that we accept `size_t`? The return value of `write_in_full()` is an
`ssize_t`, so in case where the passed-in size is larger than SSIZE_MAX
we would overflow and return a negative value. The caller now thinks
that we have failed to write the data even though we were successful,
and consequently we'd now die. So the bug isn't even caused by the loop
itself, but all of this certainly looks quite fishy to me.

The funny thing is that `write_in_full()` cannot handle that scenario
with its current behaviour where it returns the written size, so there
may be other callers that have the same issue. Most callers only check
for a negative return value though, as there's not much of a point to
check whether the number of bytes written matches our exectation anyway.
Well, at least when not considering the above bug.

Patrick
