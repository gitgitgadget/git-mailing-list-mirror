Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393215;
	b=a4D2zeEej2cnU2zexWUrUoOsnAACqhzIdPqjGffoEqx2p6BHqnfJo9R2YEzsD1jRkoS2
	 zlT2VRFFpApbSv/4HWVG6g9C0llU7zjQWbsxMWwmUMcpMU/YP1AgEQnfur9mGqvEnX/fp
	 Hly0SQfzX9F5a/wQqbrnI2gJ0I/fMytZtBkDVidmkz7meeknFNtgOZSz7yy9hpr33raW7
	 urwqg4cUV0JiAjS/XG+EPUV5Wlc7kduE5lZrdE3lav56RKmQCU5wAHLXi1/KXCIcOml7L
	 6lGlRNf9Nal0Yp+w93NPSPOyX/mBfT+F8SrMxjvKEU7Sx4+CgHRMCwiV7xna9q5cWzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393215;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=x1SOESYe1XkK1c01FXPk5c5tQxTEamx7S1cql3xuX0E=;
	b=S+W5Msi+P3KuQsgI4GTWqZOeCtsD80PSrKMVJB8fvyaa5LsHc3jBuzNzTCZTWC5Dt+Jh
	 BYZPpo4DsZgTrUpIP9pm48KnGZF5ddNzKQoxDK9lRE/F7SuDR+yyU1Y1RdmoLuYI+ClwD
	 Q08ucCVV5nSsGxjIlPOwMUMFgoWhpI2y5XgNppjmd+W87r2/KPjUGwbHwOn7JEmAPP1ze
	 smtQjF3U5mDPOZrO3sbzs0v1vjWg0Y0bJHmg8gRVUtUE+Ws+LECds+nNvqB571GIBuQXS
	 POyYQBs9kc8c5rSh1mz+b5PYAz5odjUKz9L7w8Jkgb69kVrCR1n5IoH83YuaNyISHNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a7WGr2sk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="E5/NhtEu";
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46178606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 14:06:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46178606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=a7WGr2sk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=E5/NhtEu
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.phl.internal (Postfix) with ESMTP id 40F94EC036A
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 09:06:53 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Fri, 04 Dec 2026 09:06:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796393213; x=1796479613; bh=x1SOESYe1X
	kK1c01FXPk5c5tQxTEamx7S1cql3xuX0E=; b=a7WGr2skeJdkyfAlbk6iqlz1/X
	7NJLTSRngRlCSKfTDTQOTIzHcSGy/1nRAG5M7AChS6BHGD59v1FEJwC9OX4ikM60
	T4IarDF2l75lwRGkl8wYT34NKy3BDcbpxsEhLWREEkASanOOt4BwRez1sObkLfHN
	PsTtNoyhs+zuKBaYi6BkSyhPa9VmK9dSYf0wRyWKRLFDMUPSfhm7ZnGXeU294E1l
	ZXC3aVjH/64N/OWHZueZ/5QMm/pMDzjJVyQMUmD4cfLkwsgspyp8BI/dG7B1WuHA
	/mLL77zjJd1OQv0RwGGtOewO+niQVR4KOMKHt9q95cq+qXpEcNehQrspoFeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796393213; x=1796479613; bh=x1SOESYe1XkK1c01FXPk5c5tQxTEamx7S1c
	ql3xuX0E=; b=E5/NhtEuyQ5dPBUKVYq1eD0ZGKCa1tgfDQfuORLib+2GFkzLhsM
	yPsMd3Gm2nGTAOQNxybKhMMSlse7w84xjZHz/zbmvGRoJXHMy81c2zchvkB6hylo
	TK8jZW4fn7OG7mSDuCxKYOEEF0Pz3RcxjjLRSodxRIlqjiXRmDIR5We0HsrIrHqt
	4kstFII+hYlK66grdzA1FfpePoYRwDeO34n8NW9cQ+THd+l/c3xxXrcNW0vlujgX
	m2ahoUTmkqBbsDGyD+yz/wCl90qyxt/pvGXEJgwOsHgrrebOP/nNH3cY06ziK+LW
	Q5ZQhs/tR8V9awi/yMsqJYn76Tij4gVRgpw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796393213; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UteXLHvMyXJJbhE46kEzPwEkmPvnW6a9GCuqyLCLvnQrxtw
	+//7uKpMBisNL4FIAMKaeDXBnCl1pFzKH/JdqvKDZlW2Idect8gJS7dXj43UsIWv
	rodxs4H9fmFGQptiuSfFAlHkqXrAb5j5OPVEVVf2/ibXv2FtrHUN/7V9S0I172Oa
	4bqWGz+MdTnMgZFJLo48ya2ATc2WKALfU/X1UPYJoEO7tV/sonTHZyVHBQJRo5mz
	zyJSu4manjsHZq3yQCBo8PiMWe8UBS0XSrrSBQp6A9m5JG2xkM6mW4y4HJ8ex50f
	T2QGEwByAArjs4uhUuYAxFxFVWpK+eYYp3xKANg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sPT31wWfBwdeIlZqwvolyv3V08ElgXfxxd/WAhl9d5I=:nOULam0X+i49eUTzqALTxboMAruNZBSW5CfaWl4LiEs=;
X-ME-Sender: <xms:_MgSa4k-gt6rpvvDGNW0aoQkAmGpErpY_spZBz2ugz4Q2cnaUCSMzg>
    <xme:_MgSa_StwedFBkXFiz82iwKLAA6Zh7JCzJl-Db1YpYQ10N4tPh_UOmsn5FYu5f6Po
    rQCalx1EWw-L-TJoDjQ7RNOMFbLZjWNUik20ZAjpvyrRxEJ0-RZLb4>
X-ME-Received: <xmr:_MgSa0BRLtkQ32E2lhP4-djVkP912ZUYjjY6wJ2zpcBMlY1Ngkp7evqpIEEgGiu4ylTqdA>
X-ME-Proxy-Cause: dmFkZTFfpYkFggpD8X/yth6uUwRIpojZ3Es7TQBLDUc75DU0nSF5ROktoPdI6AUIPB47cE
    gdDDOwXqSquCNA6FQzCPv4VXxSYFD9E/ksS+8wUJbtPAZo9gwC3pdUKXsumwuQq4ceNAsb
    tUoLkDYs51em1CZzgQvbz8Aegg8dipoQMjSazW+xFyqmyla268utnMG4wr2JbvL73WVSh/
    02eSAw97VwEc9v07BNPoKsvdLdtHrdFG7RfHGZdwMuVYlsM6xWfa/32wFC4m1lbd+M0Cbs
    gfXY5pPZe83BPzwyRcTrQx8bVLKZVrKSU029jGp0cf0ySXQhBfqyMJnSADUGxXPvcOXAEJ
    YDfRCNKHmua/rbCeB3oDIOTHBvAK2Dig96ME3MFhEanFE/13k5Fef97p9ir2Zi269U2H6l
    AQrPbqFXmNbCpG7flNiDQtuObvbOZ32uYqz+FDUaPHhVJEg581U8yIh7JBIihZ+GixwhDi
    Rw27wmM4G6FshnguGig31x8B50imhLtxy9Yn9vsLwR59NDvc6HuwPDAHeLaS/+M5p3Dq95
    DEw12l9Mo6AUuBlY5DYKjHyXZdQQM8YBneG+cPgm9epKzyqW+oQdUh/0hpzHpThdmxJmMM
    Pw2U06sPvgGNSA0mO6/BsY9pp2uDvPSarOhJ2Oo+F1b286OBnulirl+8YY7w
X-ME-Proxy: <xmx:_MgSa-SbgmWRWRJnu7Q-Sah_B896JVVrhOpqTXaWkAnv4wPB6xky1w>
    <xmx:_MgSa6qzPGmiGAnW4-DZ3bJZ1Vv-gZCMp6jEK3fZZYDku88GLu_byg>
    <xmx:_MgSa4y8jG9JSHBjikJ1jlPUpryOA2w1b0KuNQlm0e9iQjJyOQhN4w>
    <xmx:_MgSa3IZNZfKxcfuMQmIi6gkVYEekTcjhWcJY3SuOr4xw-PuHBC6yw>
    <xmx:_cgSaw9oduUrYL7hS9zeNeP5iuAvHCITjSBUixcttZf2eu7dgJ--bRV2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 09:06:51 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 11ce4637 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 14:06:49 +0000 (UTC)
Date: Fri, 4 Dec 2026 15:06:46 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org, "brian m. carlson" <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2] setup: use SHA-256 when experimental features are
 enabled
Message-ID: <axLI9iGAQMBToMld@pks.im>
References: <20261201-toon-init-experimental-sha256-v1-1-eecd8454be9e@iotcl.com>
 <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>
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
In-Reply-To: <20261203-toon-init-experimental-sha256-v2-1-7b9490fbd397@iotcl.com>

On Thu, Dec 03, 2026 at 05:11:02PM +0100, Toon Claes wrote:
> diff --git a/t/t0001-init.sh b/t/t0001-init.sh
> index 58271c8fac..38f92a3b7c 100755
> --- a/t/t0001-init.sh
> +++ b/t/t0001-init.sh
> @@ -586,6 +586,72 @@ test_expect_success 'init warns about invalid init.defaultObjectFormat' '
[snip]
> +test_expect_success 're-init with feature.experimental=true keeps sha1' '
> +	test_when_finished "rm -rf repo" &&
> +	git init --object-format=sha1 repo &&
> +	test_commit -C repo initial &&
> +	test_config_global feature.experimental true &&
> +	(
> +		sane_unset GIT_DEFAULT_HASH &&
> +		git init repo
> +	) &&
> +	echo sha1 >expect &&
> +	git -C repo rev-parse --show-object-format >actual &&
> +	test_cmp expect actual &&
> +	git -C repo fsck
> +'
> +
> +test_expect_success 'clone of sha1 repository with feature.experimental=true' '
> +	test_when_finished "rm -rf src dst" &&
> +	git init --object-format=sha1 src &&
> +	test_commit -C src initial &&
> +	test_config_global feature.experimental true &&
> +	(
> +		sane_unset GIT_DEFAULT_HASH &&
> +		git clone --no-local src dst
> +	) &&
> +	echo sha1 >expect &&
> +	git -C dst rev-parse --show-object-format >actual &&
> +	test_cmp expect actual &&
> +	git -C src rev-parse HEAD >expect &&
> +	git -C dst rev-parse HEAD >actual &&
> +	test_cmp expect actual
> +'

Okay, these are the two new tests. We now verify that reinitialization
works as expected and doesn't just change the object format, and we do
the same for cloning a repository. Good.

Overall I'm happy with this version, thanks!

Patrick
