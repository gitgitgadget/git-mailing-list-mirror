Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241567;
	b=G+UnyS0tx5FMZsALgI6B2LmEKA5j6y+aHOxuyws5D2sbSG4xA6bbIaXYYTwsE1GmZMNy
	 y2ysUcl9dlKr5hlQP+q0tOIoTA4siXqyqtaZHr89orM3iQh2VxYuWmoCBcp3pA5d8BxnT
	 ikb0Nvpfjcili2OJTVpXufuW8kGdj1reGa8Kwrsm7JSHu0HzuN4e+i+lrnjLs+ECeG1ZO
	 bgfgdQ/Ui2RW6NZs1pqJEuIK9cyxYvdVN5bFH+X8P7TGY7QFO1y5pLrb/EUwrerNwWAhN
	 7RI5V7UojWuJw05PHCVMLjwBdMG1SPUANxBO/ELl2N6QDs72AFKm1C7csdVqqG4AuMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241567;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=eIsGz4S0pamBrsM7yBO9r/My1j+YOcPXENr8Fe0IwhM=;
	b=YJJiQXjlpZq/oMA1vEcGIGWqRj0nJt7t950XjS24ujmoU2/Uo1oa0C8IAigbcipbcmkk
	 J6AYabisU5eYW3AszzEUm5S5cEDA8Uy8mg5uBSs5iK7u9KI5V5nu6CWY6T/uWI96N1sJa
	 fVglaNSn5SMrervJtl5HeLPVOLlf7o3jYXSWZMibe5n9OVOmfel7Ee2/C0X0Wjp7ZW+/0
	 MirX+U/r81+epbFD/C6SQDn0ZyPcYpCIrA8akc++OFLRQC5gGCCqjn8un3cZOdQDjS/HN
	 LR0ryzedCSe40rPwWpUAN2In+hWRnZe8ZVHmzU3Ekt1rQSWlJYL7oUA8IcwyU2gxo5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UtCbQhKE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YxxlLKZJ;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78960606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:46:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78960606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UtCbQhKE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=YxxlLKZJ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id B8468EC0270
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:46:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 04:46:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241566; x=1797327966; bh=eIsGz4S0pa
	mBrsM7yBO9r/My1j+YOcPXENr8Fe0IwhM=; b=UtCbQhKENA99vYXhx58ahMWxyl
	xd29JI2bCwTIJdL6BA0fwKXk/JJhqreaa4BWZoU3KxRMEjpfzVw/uikQeu40ckDL
	V0BPAt2C3mkrAhZfOMZ0gjsPK0WrzpypesapVIDOM7DieMMoqDgWBZPuTJYSUwxa
	vBuoZi+3CTpUIZKMyx3GkZImp1pQMPsu5KbwS3TNRCKH0FCDrVdM0DpkiNQJEt7r
	ftwfYq4Tjqyz0ScpJ2tWCIVJdCeBSJ+zzKRM1pS0g3+dw3oF8v3T1EiGwQCy/l6L
	MEBEBNJN8Kg4LzyS6E8IS8/IPt1WBtVntawzyxUiddbSZZr085h54jzAeH8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241566; x=1797327966; bh=eIsGz4S0pamBrsM7yBO9r/My1j+YOcPXENr
	8Fe0IwhM=; b=YxxlLKZJPPkoNSNnXkMjvYOulsyqz3AuCClWVMMnll6MxNbPEux
	AdOXXZBODdNJDI+Zrf6vMK3pfMNd4xmZ0C7oYS2aE3xe8iMK3lbDy3impsvnr2zC
	IdZmncXv/j7SUKEsQwmeoQKRiyfs8E269nJYey3ULJTVfNnWn9vFdKs7FEDOSGFB
	Y8Y0dR/YuiQaJjx4SsFxilXTpjqWJN0tjOe2TvGgRXkASe7fb8vCTVzqAx7/gkKk
	nl/2E8JqOUAfpSy2fgmKgYbwD33A6WxK81hksG2T0sybNj1SpOyCU64UxJHSy/e+
	ocqORBOiqVCOx82m1BpmC+JlA4uTGW9CZZA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241566; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jkEZ0tGjFX9YPFUo6Z4W4P/5XL8YxMNjltwylZZnO02pXJf
	ob9Q7MprJqrYcU+vzwNplCiWVsqJdVF5jm5QpZqHFjc7dzLy+Mj9dFM5Of2Z14QW
	cX27XR9G/I5vw7n8x4OGVZJI4JA40R+TaMGQiwWtYIqmaD0Gq7t2ZTyqfn0Cg6eB
	sG8KVy6lW9OdH+ej7mMj6FijEfX2LLlki8jWswaGsQaacGBWsN1KdmvaAUUTL6n/
	H4McGK8Ub00zXhii+r2udY5003pJIFCgmW6/C/oPBeeMDl9kzvNeYtMDFUs+Y81g
	Rcu40+PjIt64HeBw+T166wGQC/SB+8WIhhfhKqA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6005bsJPqexZOPIQ58vA/Oi4SjD0uDOQMnRnSthqb6E=:Yx/v6Vs/Ey0nUIFo0p28NwuLt0Hv7W3NwkKr5fKKoyA=;
X-ME-Sender: <xms:3rofa-QE-nG8nPYZ8TT947pHvem34M95xVa65o02WLU3C1ZwpPBzsQ>
    <xme:3rofa2XNvJRS9zFLIPhG02XpjX1kyL7xkOhpafTW_od2MXmZk5Hcad3P73yBXh5SY
    XtCRHeoxOHqVRTcUJsbJbymxDW3ej7EJ3ShVpqX6xOeEOqWVqvB3So>
X-ME-Received: <xmr:3rofa_cGJmv2wl8BUwFJL3TpkxuDm7jvFkVTzxX8VNzMsRwoNHThMw>
X-ME-Proxy-Cause: dmFkZTEWoDSNT2QIT7zF0XaEZWqdY5syYPA8ppTacqUjsRDEoVrMGc2Z5ApcLsDvIpL3Jb
    aTeLjF4qpIPqqZHGnexv9tnby0m7nZj1RC4nRyK9DevT5KvLWTzP30pMohMDmURNUeC7hm
    aT/zIuBBEpbZ9HbjaCK9SdNb3+aaOgyXDI6G6lvuMAHcaRxvULARK1p2N1pVM7DyyspqKZ
    60RPdJp8QdDmAqN40RSsD1C4N0MkYQrLV9OIsD0vnLEjTfiE8swLwKnByHOomY7pm1DkeL
    v3/nXAg96h9TW1sGrdjbb6zHUC5SFI6WoT7FuGaxl4veiqAAqZ4wCqbkctnMKn4OY2Ihfd
    qblWz5mD0/pSspGYVzajkUqg49ZC08n3Kn7axiJwaMDbqV0zwixYzOox5yAxMWpB9bPLZk
    DMMaTHlO5+CnJj+9hK0dBxEKdHjQ7H3qKfkRs+3h87/hzybAaaZRSo+tQ36WrXEdqxDsba
    y9gjTFkcf85jsXj2XBZaUL7rPpOTUa4HEkupNPhy6kH1xju5VCY/TDXNX/WxExXeq1tGdy
    jz4bbJzyJCbBqALrCC95aG6MkGaPTVPmxzAgWVBikf1pCmNcH4Hulr8MgAU8jNpn5z01rz
    mNm28wKm4X5tm80T0oxgEP2wUGhhY074xxpXx55TaqNv3sh8MQCVePh7kW/Q
X-ME-Proxy: <xmx:3rofa6KWs3Ql5uHxhOXhYM2hPoWitf_bfw1QGlXIjs3dqhlMB2jmIw>
    <xmx:3rofa8zepORHKXHSC7MBJNymH97x9Jb7oScaW9N7kqpGlkFyV6mU0g>
    <xmx:3rofawvbD9gl92FiMHqdeTPZVigUIueYy8WNk5XgB8I74WVVkbvHGw>
    <xmx:3rofa_Aht350D1V_OA9tlEA6iwXX3BdEFo6MfcGBq67Y-gHtRt4efQ>
    <xmx:3rofa1V3m1aLG82Cx-Hp1qNBXXpbVTr273FazOx1I0yPlVwe6Z2X3phT>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:46:05 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 124ba50d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:46:03 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:45:59 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 10/10] loose: move loading the loose object map to
 "odb/source-loose.c"
Message-ID: <ax-61687wITOADnv@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-22-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-22-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:12PM +0100, Christian Couder wrote:
> diff --git a/loose.h b/loose.h
> index 4b9cb4de71..822b99b051 100644
> --- a/loose.h
> +++ b/loose.h
> @@ -5,7 +5,6 @@
>  
>  struct oidtree;
>  struct repository;
> -struct odb_source_loose;
>  
>  struct loose_object_map {
>  	const struct git_hash_algo *storage_algo;
> @@ -30,8 +29,6 @@ int loose_object_map_read(struct loose_object_map *map,
>  			  const char *path,
>  			  struct oidtree *cache);
>  
> -int loose_object_map_load(struct odb_source_loose *loose);
> -
>  /*
>   * Look up the mapping of `src` into the algorithm `to`, which must be
>   * either the storage or the compatibility algorithm of the map. If

Nice. I think the end result of this series is a lot cleaner, thanks!

Patrick
