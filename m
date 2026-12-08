Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712136;
	b=lJAJE9qDD7e65VUmEkavn1vtSVxr7c9FdzpolWNpY/INSmD2/SC4xhVhqczT0PRbfDKW
	 1eC1dywjmAt972jNBtXEun5sK3Ddak392h1IlRI/lGPXvqE+czhWrci15dRw0Em/Viw9B
	 llFJ+2PdNsU9R93NHHSdBnGdYAzHtzqm/WCuVo9uKiOhA3n8C9T+crFaMl4ESsQrvTab9
	 tbvEKDDRquMEb8s7ETSdTeghkDeUyr4U8vlnj93F14j9EP+Br0lyAGVIK79Iavj0IkWA5
	 epiqrodUyDVy2QNPKQMtZMdnUcXUr/ViA5NW+SJIigYjdvb/FgrKgEUYXOdCD+wpddQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712136;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=gYxDFDzH+P1h30zIR7pvqw++V2Ce7bTUjgJJnpQTYeM=;
	b=jeaA5bHV8ScFyF1bRYk+WUI4chWpmnnB7eDdOHvUAjVr3Hp426A3lRI9vQLcW340x4Y9
	 PJ3OBJhb98zsOgxZXRUtUFBAbOPjj5ag9u64RWYDSYqyZm86EPuESskJrNm31Uh+jh/9s
	 pwHqynMbadxVfDtEoxFgOSt4pz9CX3l7REl6ry9BurhVVj/rNpHWQMDuNy80fuYOLNvZ7
	 0mOAmhqWqwzFw0WnBqP3pzgjLjEOz3aKS9/1scVyP3k5IgU/T1Ih6jjXdXXUAxedXAyIQ
	 iA+LePXMdL5o08CDcvSlFymEUVJoQRibZYpx1tQxxPFygrvRjZnRrWr3CMjFkkOO9xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kVcg9yEj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D9avyowd;
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFB16606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 06:42:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFB16606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=kVcg9yEj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D9avyowd
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 1263E1D00166
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 01:42:15 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-11.internal (MEProxy); Tue, 08 Dec 2026 01:42:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796712134; x=1796798534; bh=gYxDFDzH+P
	1h30zIR7pvqw++V2Ce7bTUjgJJnpQTYeM=; b=kVcg9yEjR8ZCvT3ZlDf4QQnTod
	S1u9qF0TVf+1avoJavsJUcZR84AtCsIM2bE30AR9V4DhfP7Cct6ZzPlGrus8M4ng
	62zfRlvFN3rQjvUGs0lB0VdALxp0W8gayJ1CH3YLgH0V1p1AiVR5WCk2+w6fJdKm
	JgtD1pmfeNEYDrqM08+WeuV4t01euPjMWFPAPXxXxuEGvBrhNtf3NB3/U1UrIJgT
	MFT29hAng8pgOUQN/9/Vc+nrYSG5e4C5C35lCpCKGugUjkNkEBvpBr8Kra83yf6H
	qQAm/g41YBvelndwRNg4vhntfsnern9W9HzUqznBep12jRpwn01PkemUlK/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796712134; x=1796798534; bh=gYxDFDzH+P1h30zIR7pvqw++V2Ce7bTUjgJ
	JnpQTYeM=; b=D9avyowd2ZrymueAfs/mqEUv5gqX1JvzbeL8htCavOA2rRcwOGt
	BLjXk3SdmdBGpkyHsBDmixHEevZp61Ss+shYK1Gw8jNaNCzpY3ID6QMPhoXpCcV5
	lKpJnaD0+VNqK48V91tLOYfSWA3PrOslWSYVEHXk6rpR9ZRIq71ulsMQ4l32liRy
	3edPcqW4oB6tbZ6g2FzFwlAiLS8XEbOnXmyqvuavSf8/SI0V/hYdXzMiTuF6+m8C
	NTxXNjVuQbAkmAQY1bOg56zkWXE1NfqFGw1cCTzQR1ghiA/26rUhlHQi4YPDnDZ4
	5iAa7OYOGUkYI5Bp1n2uEdh3OlJ7E65lCUQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796712134; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ilEu/raWTmRcHET14VjDSJ0pwn55Mg3QFewqAUAcX990uqE
	sVyGirLmFnqSt1WgHKc/bi7SvtDYRIoydMXg9jRuKjo6PqRDJpD/c/0iUPYbIZLh
	I5UiK/+yq0hJLwdieCRm3TR2tfyaGeiJrvanm+IOSiY3mItC6VOllVuLw9OfTLGt
	0c0b2Ae0WT/pOX4FqsYWMGN/ESEDHPIMD8JitxxIAhs1TcEC8biOwubF3CWdlyAP
	KfydIWZfuzJMZRywkA+hE1Wqeyy0RiZf9txFlxIMqFciBjeRD6VpYOrPH2n0kopE
	/x9n98BWG1Tl61dJrLhgIaoO/w7DDUrJMp3aWcw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IUx5kvnxy/4zw6edBmNBrOO9kYMHW34RBvsPTo1qUB4=:tDEpB6ez1J15mrBmgv0YREr1SId7TLdH5cIkgb8PwkI=;
X-ME-Sender: <xms:xqYXaxNQjy2IXrmlpC5ZxF3-H3A6T3VQyPBnzc4r8jwpjICtwjgclQ>
    <xme:xqYXa7YhTCWqk3rjGLJF9Kgo_y26lizbVkD9SXX8a0lHYmn4tuHp_oDLBJNG3lEq1
    Gp9DKkXDtoLd4vZfjlu4UOcfc7ya4Og8lhKo820AGQMDhB2VF0-pg>
X-ME-Received: <xmr:xqYXa9rm-WPl9KlbXc0S26hNNT2c5JBz-KqNNx8zw4E_IZhT3ROabA>
X-ME-Proxy-Cause: dmFkZTE0db/b8/epCw96ZGsKNEs8Uo0M27LVAPuLMpmeq6KXi3VzDxxeAd9f7DwQxAgnkF
    gnX51iFEASiJoODvcONUjyJK4C3LaD9XAcyewds9KNF1gY9mEkvYeGVu4XeUM2iMjUedkD
    u7wFQrTdnNHkjD0UScwVoNnk+NnH5hzUUTZgWRZbyifYU9pLyr7MJH4KHXSFQkoSyHakh5
    qrJtI3RzHbWHiY5S4rHPyxnng5MYq6wMeIq/aIxYQL7pTE2OMyLE9Ih5Y8J1VUCg2NOui2
    RnUcOc0jHOQOp2vIRyQynThz1egDCv+gv5dAxC3IKLWuQOPNuEN8e9oMS5Mj8QA3SdXZE2
    UttvnJby44m85NE1d3hrz0r8xaI07kmjHi4NMozNkcmHc9o/BqYMhSkamCL/yPQm3HyEVS
    75YkGKfRok147QuEZdwZzpPKBy8e4DkAFigT53qavIQF+NSecPwbmt14CU0hxhiSj7Ai42
    xAJbaNL+C3cHWC4HxkuNnRoNUEcy06jNiv53ENHEpnwYmflL3xWW1e0EZJSp7DauUuo6kM
    zQITtTlD9DoOM+r6imFZXJVn51ATIMzWEY/jh3niVI56riam8W3a6dOM+afIkXvpS9JjWK
    NDTXJNP6p4Tu7oRwe7GNJ2fJ8qf6SZuEIchfhjrmZr+ZVIInWSD9ilsY1FEQ
X-ME-Proxy: <xmx:xqYXa3aqkdx_3Z-rcowI4_4AjZqxjLsd3S91DhNYaYV3kp5Pkpy7Jw>
    <xmx:xqYXa9QTVaxTIbPqdJL1iNGAKRSvZNsryc_w_skgNwssQ3SIwF3xtQ>
    <xmx:xqYXa25qC_qmiwbjRzC_4DAcyxN8afrNO64GwKgk77jO_3QGNY7n2A>
    <xmx:xqYXa6wutqfeEh30MKX9ppb3hI5GwmDk02fRi1CPZAZy9rLEktq5XQ>
    <xmx:xqYXa3bL2iPN2XcFyRZ-sP_FbX2smH3PqozRUFSSCqtaN5RVjk47Seko>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 01:42:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6fc043c7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 8 Dec 2026 06:42:12 +0000 (UTC)
Date: Tue, 8 Dec 2026 07:42:08 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3 1/3] t: add test_trace2_counter() and use it for fsync
 checks
Message-ID: <axemwAe-L-Q6hbfC@pks.im>
References: <20261207050325.23756-1-amanganapathy@gmail.com>
 <20261207180319.75257-1-amanganapathy@gmail.com>
 <20261207180319.75257-2-amanganapathy@gmail.com>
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
In-Reply-To: <20261207180319.75257-2-amanganapathy@gmail.com>

On Mon, Dec 07, 2026 at 10:03:17AM -0800, Aman Ganapathy wrote:
> t0610 and t5351 check how many times a command flushes to disk by
> reading the fsync counters from its trace2 log. Implementation wise,
> each of them has its own copy of check_fsync_events(), which does this
> with a sed script. test_trace2_data() would be the natural fit, but it
> only matches data events, which have a "key" and a "value". Counters
> have a "name" and a "count" instead, so it never finds them.
> 
> Add test_trace2_counter(), which works like test_trace2_data() but for
> counters, and use it in place of both copies.
> 
> Suggested-by: Patrick Steinhardt <ps@pks.im>
> Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
> ---
>  t/t0610-reftable-basics.sh      | 23 ++---------------------
>  t/t5351-unpack-large-objects.sh | 21 ++-------------------
>  t/test-lib-functions.sh         | 14 ++++++++++++++
>  3 files changed, 18 insertions(+), 40 deletions(-)

Nice.

> diff --git a/t/test-lib-functions.sh b/t/test-lib-functions.sh
> index d091e10aa3..da3b095115 100644
> --- a/t/test-lib-functions.sh
> +++ b/t/test-lib-functions.sh
> @@ -2006,6 +2006,20 @@ test_trace2_data () {
>  	grep -e '"category":"'"$1"'","key":"'"$2"'","value":"'"$3"'"'
>  }
>  
> +# Check that the given trace2 counter was included with the given
> +# count as part of the trace2-format trace on stdin.
> +#
> +#	test_trace2_counter <category> <name> <count>
> +#
> +# For example, to check that "git update-ref" did one hardware flush:
> +#
> +#	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" GIT_TEST_FSYNC=true \
> +#		git -c core.fsync=reference update-ref ... &&
> +#	test_trace2_counter fsync hardware-flush 1 <trace2.txt

The example is a bit on the verbose side if you ask me, but it just
follows what `test_trace2_data ()` already has as comment.

> +test_trace2_counter () {
> +	grep -e '"category":"'"$1"'","name":"'"$2"'","count":'"$3"'}'
> +}

And the code matches that other function, as well.

Patrick
