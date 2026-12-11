Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796970491;
	b=SpCjkI7n/2xVbTsLWBxDfr3GETA3KVobJFN5xfRI5nHJxGUkGEJQhGqjRsS9cBlPp+HL
	 fio+vBzXJGgqnLnHrhbr0yI+oWu84nB3yEVh9CeD5TYAqeniW2DrBJo4Sg1Mx3NE4yrNt
	 S6QfgJPjRZgYTUOqMnPJf+NfGeChllq4VI1ytwaOQTPxAZfaWdBA98MHKHxfqLqiJznn/
	 8B2UccZrv4XXrN9HkNctds/MbwGe2YVqUm0auXAuqkrrygyeTAm+cWWHt17GgwsdwYnKr
	 JPdc0lgpAMiF9yGODvqTPQrusZ/3ARZzHN9zia/waGgvBjHhpphtsfsOynSB1p0WqaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796970491;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Wtbtyj1O3O49VbtbaDDc8jHT+mWEMmkmZ+D6OpdQgmY=;
	b=1XlM/iLV6fRRMJr1Sto9Nz1QyUopcAuupOYDBAkL/cnm4yypntknxL8jKTYaSe3Dnaqc
	 ZZ9BA8qcAYS7p1s84VEnbkz1qunJYTFR8gfK8sBSzRBouxSyFZYaQ+oAiZi+wknxbqSIL
	 BlB72dO69VkCLUy7Q2XzysKDrUJCowcYhJosavrV5BF1XjAZS8McB+0jwlKw36X3WAcCX
	 L44PMsom2/4a6YT36sH8lUdB1pZJdeQOEC4aT5b1wRmyAewxKp7a4YKqzXq6F3KGTpgl3
	 RcwKm1HcYPet1Uj1Zx2v0MyJI3rUS6MDrjfvf1kehbZT78QbaKxqvzpuQ+LJBBmB+UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XA9P9RCy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vSIgl5Gy;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32F33606A329
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32F33606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=XA9P9RCy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vSIgl5Gy
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 454C714001D9
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 01:28:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Fri, 11 Dec 2026 01:28:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796970484; x=1797056884; bh=Wtbtyj1O3O
	49VbtbaDDc8jHT+mWEMmkmZ+D6OpdQgmY=; b=XA9P9RCyq61m40Va2e52PyQ+ce
	Z9JH8IDFYV3gedaQPd/mVHbiGHXjizs/k8DG7+KXAoww/cP3oblXqGzd364E/XUl
	RiHb34hvMF3oLZsh0cCiw4R2YSph5l9VfTtnwL+UqtpobNCc2a0HkKK8GlevcKf6
	he11fygTnU10b0OZMlzwjOcAdqCvWHwsIxo36dYizXyQWC1AU3hE7K7/2mgY2e/H
	GlnpwbnzXjJcM/ei6cP2YNyShEY9u0uCpMEgcc/Qoxgi3aHf0fyyrDu1/ODnDuLC
	mZ2V+2cs89Rz8JzTEat8wzoJKvLjhY+hwWfhz54JU9MYBeqiAfCEyZd63pYQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796970484; x=1797056884; bh=Wtbtyj1O3O49VbtbaDDc8jHT+mWEMmkmZ+D
	6OpdQgmY=; b=vSIgl5Gy8IhvjSdMndHepEGM+HkoWsusWqEQrvzrGUP7zQpkB3y
	fRDDnrKxBk3tqwzv+UN0CxPyINHYsczWXZE7IZSgVIuqYfvcV77acoWfRBnqmE0J
	LQmoXdvbYoWhvyd8pmHjtNSUZBU01R+JRykCEE3hV2qmAylDMEocJOWH0FiEIsIM
	YP4c1lPnvqvVNjPsr6aAW2q2PVpVUH3tR3oBCBpU92tialg9cYIYNr0pN+jj1v6v
	gbQXRtxJJ1GLn0+3V+RRkmGdSMde0nORp9Eb2AVjzzfdoWA94pIzoUiaBsECfOvs
	g9gq9X/9BijpcKd7CgMhlV1jGrjgBPk2hrA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796970484; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LBi7mVOfVHab9Se3X010x8/3j7v+whhKJrblDYiAC7jcLR2
	TUejx0ASybPVSZMw5Z2k5Re2/6SgIejuPjbPFNLz5ZUAMbRxh1mrtVgX9Ti8yl22
	ir7xobyOaZYFk+tVXKVoIKoK2+FVJ4GeDodOrKErNJHxL6oWBP58vg81DwQDhenQ
	oW71vWSGB6Mj0xce7wPGaEei4+0g9JmHz0WiAm7DSBs2YXO+sY78nzTx1L9SSTTr
	JCNJJH1ufsg7oo24hXjaH4H4ZHqzNSKKzd/m7XNbOZcw/YQWKbMHL0VNlMVow0nE
	ao3NznvwvBLa4rd/+rrluIrq4eLV4vrEbTU8Cww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mM6eeXYGlQw1RmiRl9y42P6X3Zrtawb0e23FfUFhaXQ=:1HtXkSxMNr323GWjYi/dFxShcGhSAjD9fzdJ28Bxm24=;
X-ME-Sender: <xms:9Jcba1ShqTlWlo1cPUVNPAKkOOZuLLlKHeOQHYU1vs92f2tJ8AOlQA>
    <xme:9Jcba2MgbTd8eTRY4bBPX37keZ-aSkjwuII6poV-5NRqAauUzb5UvIqyBdL_gbeTq
    SBQtl1uqZDC2sp1_U5m_pdhL6xMyEKZzdyPaWeAc-lGzPRMSFiEutE>
X-ME-Received: <xmr:9Jcba4PEUY7sqjoSn1P3SkXK1ZlClhv5nBMMKbRMvtToP-_LhahFog>
X-ME-Proxy-Cause: dmFkZTE1QekoOWJlfaWBmDxfbh0yPodXRUbR5h0agGxvjWbCV6QfrFic+UhNJRP9Pbp+bs
    6Revcf/MU3494kDRKNIXLXN7RovsW9iFiSRRBAuaGChh1OoySN428uefvqtaW3lhe1HGUP
    CocvjPkEN0JMb9a8bVBLx1iZuY/Ui9xTgy/ke2lV+LiJqYOpSAj/cWzV3OPt7SdgIhyiuu
    se03UW7qAtRuWvy/EgfxOulD4TxtSDh7jP1STUIGD55PSjVPhSjIaRvcO6jKxwu5OSh7+u
    O2JFFMsF+edIT//Z/HjdU8S2LsMDE/hgRCYJ1RAm1TaBcVNvICgztKoRDf3hxp4jGFF9XW
    f4bVb/f9vShfyFqXm1f8OahkAy03rXZ+94oCnnEwdc2bF9zcSlNN7bRTNGTXm90FOTEEAW
    DtFf+vtT3Oy8pOf8utDHR9NfwYGCWm7VC112Ev4V3txMsze/S8XBsLij5k010qkWdRqers
    rzUdoEcWkNVbftUV8ybVoE7d1akBL0BploKnRnBjc53P7mBKXQHhoE8grXXzTSm0gEZ6DY
    oJj7lEwZSYp4hhHR5tB03Ai9O5I9xZLH8lEKu5Jperi79AFv/N441y9fyhCpWHRKXe92by
    FMqQjEmV6vYrXV8EFeY0roSMENllcS5JHvZAg7t0y7GFmwBiTITEhzBqzPWA
X-ME-Proxy: <xmx:9Jcba2vh7LrHihmpeg9EBNmexCzYZAuQrXdNhJt5ckC3skVKqYnXdg>
    <xmx:9JcbayWYZ2y4zpLVyBTLYBijo2rhzSjIgHWsPRDYUL9SyPHXydFfhw>
    <xmx:9Jcba-uGep1oi_AbHR2YV5dwEvLehletjVtQi75kAj8R3biCp8ccKg>
    <xmx:9Jcba-Wd2bop3aLvbgQjyDS4dT1943u90N-g662AQwwM1Of6dX_ukQ>
    <xmx:9Jcba2ME32Q7US58LmFBKk8U5U-bwiFqIga3qLy2hMKs7ZRdlKwTOZe1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 01:28:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8e16aa3d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 11 Dec 2026 06:28:00 +0000 (UTC)
Date: Fri, 11 Dec 2026 07:27:55 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v4] mktree, bisect, remote: load the default config
Message-ID: <axuX6_eUyg1xmE1u@pks.im>
References: <20261208222001.99718-1-amanganapathy@gmail.com>
 <20261210181652.48062-1-amanganapathy@gmail.com>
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
In-Reply-To: <20261210181652.48062-1-amanganapathy@gmail.com>

On Thu, Dec 10, 2026 at 10:16:52AM -0800, Aman Ganapathy wrote:
> git mktree, git bisect, and git remote don't call git_default_config()
> when they run, so they ignore the core.fsync setting. They use the
> built-in default, which doesn't sync loose objects or refs.
> 
> After a crash, the objects and refs these commands wrote can end up
> empty despite a user specifying with core.fsync=all that they would
> like everything synced. In particular, with git mktree, "git status"
> can fail with "loose object ... is corrupt", and with git bisect,
> "git bisect reset" can fail with "fatal: bad object refs/bisect/bad".
> 
> Fix this by having these three commands call git_default_config().

Short and sweet. I like this version much better, thanks.

> diff --git a/t/t1010-mktree.sh b/t/t1010-mktree.sh
> index cecba55d45..1ff9df6787 100755
> --- a/t/t1010-mktree.sh
> +++ b/t/t1010-mktree.sh
> @@ -117,4 +117,21 @@ test_expect_success PIPE 'mktree --batch survives a concurrent repack retiring a
>  	)
>  '
>  
> +test_expect_success 'mktree syncs the tree' '
> +	test_when_finished "rm -f input before.txt after.txt" &&
> +	blob=$(echo sync | git hash-object -w --stdin) &&
> +	printf "100644 blob %s\tbefore\n" "$blob" >input &&
> +	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=none -c core.fsyncMethod=fsync \
> +		mktree <input &&
> +	printf "100644 blob %s\tafter\n" "$blob" >input &&
> +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
> +		mktree <input &&
> +	test_grep ! hardware-flush before.txt &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
> +'

Okay. Here we now verify that we don't fsync at all with
core.fsync=none, and that we do fsync at least once with
core.fsync=loose-object. That trivially demonstrates that this is
working.

With pluggable object databases in mind it might have been a good idea
to instead verify with "core.fsync=objects", as an alternative backend
may not even have loose objects.

> diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
> index 8b4c7006ec..4b80c3f014 100755
> --- a/t/t5505-remote.sh
> +++ b/t/t5505-remote.sh
> @@ -1883,4 +1883,22 @@ test_expect_success 'rename moves around the reflog' '
>  	test_cmp expect reflog-entries-new
>  '
>  
> +test_expect_success 'remote rename syncs the renamed refs' '
> +	test_when_finished "rm -rf fsync before.txt after.txt" &&
> +	git init fsync &&
> +	test_commit -C fsync one &&
> +	git -C fsync remote add origin ../nowhere &&
> +	git -C fsync update-ref refs/remotes/origin/main HEAD &&
> +	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -C fsync -c core.fsync=none -c core.fsyncMethod=fsync \
> +		remote rename origin upstream &&
> +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -C fsync -c core.fsync=reference -c core.fsyncMethod=fsync \
> +		remote rename upstream origin &&
> +	test_grep ! hardware-flush before.txt &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
> +'

Same here, previously we didn't fsync at all, now we do. And here the
implementation is also mostly backend-agnostic because we specify
"reference", which is independent of the backend.

> diff --git a/t/t6030-bisect-porcelain.sh b/t/t6030-bisect-porcelain.sh
> index d5e7987f56..3c44c86827 100755
> --- a/t/t6030-bisect-porcelain.sh
> +++ b/t/t6030-bisect-porcelain.sh
> @@ -1392,4 +1392,21 @@ test_expect_success 'verify correct error message' '
>  	test_grep "git bisect good.*exited with error code" error
>  '
>  
> +test_expect_success 'bisect syncs its refs' '
> +	test_when_finished "git bisect reset && rm -f before.txt after.txt" &&
> +	git bisect start &&
> +	GIT_TRACE2_EVENT="$(pwd)/before.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=none -c core.fsyncMethod=fsync \
> +		bisect bad &&
> +	git bisect reset &&
> +	git bisect start &&
> +	GIT_TRACE2_EVENT="$(pwd)/after.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=reference -c core.fsyncMethod=fsync \
> +		bisect bad &&
> +	test_grep ! hardware-flush before.txt &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" after.txt
> +'

Likewise, looks good to me.

You may want to reroll to make t1010 independent of the object backend,
but other than that I'm happy with this patch. Thanks!

Patrick
