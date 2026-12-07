Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648150;
	b=S8+WqqUpUcqvdsMTe9q3f1lpa3KOX9q5UmwnH7RwiZTrDMm1wBBteptzk/jYtJPnHhi1
	 APHgUO+ic/62PFPgXd2Wfu08m57rQpTKuaKOj5WO+m2DCJfvNvL2LINGORvjOlCZfbPK/
	 zNQRS4Lrd4JSIEvPYBECjT/syMWr2k50xuZziPw1loRsG0qz8Yb0vTRhIGr0DL4s31EOq
	 NnMC/6jL3V3chkvR0QGHe7afJlOsNf9RCiaeWNNyslkAX6n2iRaJDqtq41kxF1MjHrIFG
	 sMdUgbYiBw8oIcskSM7JcDRn+xjNV4IyxjMZW/7uhxb74dGvr1BxPd4hnA0zva+u0vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648150;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=n4cJ4KJOttoP7arqNvNJa+BS+lv2GF694eZ4Ef2FUxA=;
	b=GuqaNokQ6EUjjDgXJGCCPvhyPQQ0iniDOXC9nq5dnaB5oMMfvKcFpa2T/SKsvWu011dI
	 aXqXCDE/Qmyny9G2y1807kwfFrD5Fg7WtCKOut6dEAKkYmgh0GO8aAUEv2rl/gOXuVw2J
	 rgjBdqBZrSs89n+s/A4YtVXqPn1fxjmY99nZ2STuALukpaGELYaU0hZ4iK85RbCGFRQ7J
	 AnO1LQj15eOr9DPhtcMiVjNwxDoe97vcJRBPZcCJbhSka3BOup/Qq5jI0huaMP05qTHa5
	 KLZMpem2l8BCU1hTvEyC+bz1OaRPeTNjUYe4pdvYDj/wPgahdy48ch3IRXbLISGKPAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ma6PMG0x;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hLwElSwx;
	arc=none smtp.remote-ip=103.168.172.148
Received: from fout-a5-smtp.messagingengine.com (fout-a5-smtp.messagingengine.com [103.168.172.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B51E606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 12:55:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B51E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ma6PMG0x;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hLwElSwx
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id C0331EC0370
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:55:48 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 07:55:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796648148; x=1796734548; bh=n4cJ4KJOtt
	oP7arqNvNJa+BS+lv2GF694eZ4Ef2FUxA=; b=Ma6PMG0x/SU2i3g36CM8uSsdI1
	YMg/ciK0bfOntgZeqc1hI4YETwopzPn1kyqPbkoWdgS51FmXHeRP5LHOjWrRH5gr
	vAURB0OGRPkdyFkVR3vawWOwsfzIL9DvmF0W/sCbZj+HeWOPGqkngiiJofjY0fhj
	+At28iShChJA8Ltr7bQ3laXrAYEeTXSrDdNNZFXElIfEad6gy3F15QDpHyRLFa/1
	L9DKTktEtKyWLRlMU9BVp55XT5AGZ3BTffHRkbbFuyxnCH0RGo2eFhYJXevBRB5s
	kduiJbPN59w+CIuzuW3kB0AH2xWy2wJ+CAilVZDlwtlW7U9U9MXZHLJo4SHw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796648148; x=1796734548; bh=n4cJ4KJOttoP7arqNvNJa+BS+lv2GF694eZ
	4Ef2FUxA=; b=hLwElSwxHF2VZzMUxVQcVOKoEzS9QnO097zzv2ljcaYE3sGw2+M
	MbBru+Al1WJgdyk07T/YUtXHFAiZjLVGbKQirxBYNv7kcxkEdkDtSNwiKDqkAa5S
	woNgBccnzVxnNxEzRzGthSY2P1kBVGieNaWJnzqaSzJrymN7XtsK+tnxhji1UWP8
	vVY7mAY7jIPN0P07Bm3QO11ZKBTMddhZK8hnxy+ZFw471gIMJNwMFUM6sUUZMW3X
	UHNId1DIJA6pTSINtyigjd/DvdmaPnF42haqGvrCezHOrgxmUzMPCWwJ/qcju7r6
	AchnehQynH3RETznU2mIIznSeuR4JBQ6jVg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796648148; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NaKiZQdrpGI3JyMvxRtLt5kEYxKZR5Wb8gZYZ4QsOGYdw2V
	9B2/mH1vcdkfFsvT9HBOAK70J1aKTKPUb7gcY9z4kXUDHkUrKLC2/A73I/N4ur+G
	Z9VL4ijKGzvq9v+tORyfXFsKHkOH2ch3r+z+L7eR4LbDFF4KUnZbxKYwKrbUTrD+
	nEd4YwRgVNLpwVR4JCA5rfLLAAIxO83xT0MkLQiSVTkexJIfb3mAEVJP+VhT3q4L
	ku6+ABt0nyQyB2MyJQAi9DDbalFfY5raeezFLE/lc/WskhRdTqqc4px2HP6oROrY
	6a5PfKw8wmVEHUVK8YXgcLeeVfwqlB2gVYBiVNA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SWeY2/JAuVhr/fil5iUqipINKcaHYeiTw0Q3+WWj3Wk=:SjnXtDfzTBaCdz2nFYueYq9mkrexl7OBj2uXHxKEGNc=;
X-ME-Sender: <xms:1KwWa5WYTe5DzzWTYaxp3gItusCTU4JegM_8kkMmc44WO5rVrYKTzQ>
    <xme:1KwWa73ZSQzcwOq3LUAJuk5sHOutPuZ6G_8-5xRPBATE_YqsPMw7fBg80W7p9W8R3
    RJIkkWVf0wJUu1dNmNbS35cO4hxa3cZZoxP_DvyHCTpJEzCbNsfhBES>
X-ME-Received: <xmr:1KwWa3pfkSB2jnqXjkl70vPbfm-j2pHVc19ozmFGOOVBxX6Ocrm1Rw>
X-ME-Proxy-Cause: dmFkZTF5gLTMAAYG31XswqqE89XLCvU4V09Oj4QvFhT8offE7Z1KRS7tTAQ53b7pLFadYU
    GuIDVfZ5dNkKG7XYJ/mv/FgPDLDsdS7lW+ZQhg9kA5HzWjMsvxayUOEJpmXTnV/Y5Bn3uJ
    4i8W6QrPaGiDv+DYLfDjk0I43/oJVFr7AZwTdVjjg5FoM+WQFdvRuf5TgyDM+1xaqk6Rk8
    1Gc3YDjU1GtyXB+zr/9oHmh4LcBoN1zUHu6J9+NoTc9PNPqXGXMK/Ji0RV2O8H9Flm1Wvq
    xA+/WNQLwHKCdphaDdpl5jCoVJIaVzZkviTYimymQDbhnzfzDORzYoWaGo9cQuFqcqyphA
    7RiiLvP7/eBRCUOsfSKe/AusNaYgr1HPt1FehWfcmaUuyZ3UpVVdyzsAfL58kbHsXk3p4V
    1Ff1B/YI/0GyqPu7MyLhjbepcHuQX393EAGNfAIxl+gJk5SQHL5UURk+J+SAM7ylk2+qpd
    PsjR/vEk0oa9JhNhNOvRyEaHajABMfNfSeGXHb2l8acXjedjkDJ+dCgSOnlFNWgzz0Jy/u
    pittaNWTF9OupFVDlGZxMC7OYD4KWC8P3Kef7GHU3w7KdMQxviw1x2hklzRsds66xp9re/
    3ky0uwYYH2hGLwsGSwO2hAOjAkzxA+OAvE4XGCcBLr1MNZdMjzvS1jcYKSuw
X-ME-Proxy: <xmx:1KwWayWx1NjF1IUNyj27TmpyfXZyDRitHkDnisTZ2x700vY-B7eqDQ>
    <xmx:1KwWayZ_hxWdSaDXFdfeT9cAa3C8RwfzQudN42IgrzKMlMeI28bPPw>
    <xmx:1KwWa_emQmQDrW8iu8eTBNPXcA0A3gR5jVyW0oljQfWT7-m5FT3B8w>
    <xmx:1KwWa81c8SPUYHQrQk4tKS1ZbWOfvLfgf3inEpIcUHFXk8Y-kAIBtw>
    <xmx:1KwWa7RBt0JHpi8f3JlA6WxUF5BDauRu4MJWkKIrRHdaOWrUZIBkLwY2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 07:55:47 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 9e6cb534 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 12:55:46 +0000 (UTC)
Date: Mon, 7 Dec 2026 13:55:38 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>
Subject: Re: [PATCH v2 02/13] loose: rename repo_add_loose_object_map
Message-ID: <axasynbCYlbXHi4z@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-3-christian.couder@gmail.com>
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
In-Reply-To: <20261023072559.3204273-3-christian.couder@gmail.com>

On Fri, Oct 23, 2026 at 09:25:47AM +0200, Christian Couder wrote:
> diff --git a/loose.c b/loose.c
> index fe8f540979..8d7ea27448 100644
> --- a/loose.c
> +++ b/loose.c
> @@ -210,9 +210,9 @@ static int write_one_object(struct odb_source_loose *loose,
>  	return -1;
>  }
>  
> -int repo_add_loose_object_map(struct odb_source_loose *loose,
> -			      const struct object_id *oid,
> -			      const struct object_id *compat_oid)
> +int source_add_loose_object_map(struct odb_source_loose *loose,
> +				const struct object_id *oid,
> +				const struct object_id *compat_oid)
>  {
>  	int inserted = 0;
>  

So same remark here, should we also adapt it to work on the map directly
and then call it `loose_object_map_add()`?

Patrick
