Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797241506;
	b=GZYKdXHxFApsEPHqurTG//CaDEOpLFOCOi9fT7KoX5C6HxjYwZRIpsMADFvE0Be2cG15
	 QcsDJui4CYvA6V2Ooo7qrnwW9XexV9Nq9SI1f5clSVZFhbKS74WUlm895r2jgkd/gK2Q2
	 ct9NhslmgQ93fEqKvRrMHXxuHVWMJETF3yBp0UAcee7cvWscV+kvH/4wWy5Sgbh94Etqw
	 tTq1iNicrWTUnYOjQyzLaII0eS1WVCcPK3oNmO/Ibuh79h/lRwYzgohLUDa8EV3y1f4Ib
	 VnGxw2GHwheHwf8tH6h+W9BIm39LuDB3dysanaNZa90QAVhGJe2Lp2W1wbPY+rbGVWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797241506;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=6Uk6ddXkLQlpneRtBF5UXR4wwcQHeN7rBVewxRDGqnc=;
	b=HiZSI60YZxM+VXCgPTFpGH3C921+y8ZOY0J6xe37wjQmhwk1Q374SiMfnA3SnrEwrV7C
	 t2g0pJgr0wTuG5y50qUrU3DLolqKNBELlalllxqPZhCfhm6F4tYeN0JFhCmjKVqg9bOnO
	 JOd3RX/mANOP+0GkSzvWpZhi7KuY3BOv3td6hXfJilecmDJ1Ck6h7cxcjS7YNUojzZcqP
	 56M7MeQJvfb4oVsyzNOHS/j80USW1cctsuH4xXLhkBGhbHLRtt6WAZ4xOOf9gOaUj8gOI
	 jvnl8P+vHLkZ2FzPzeGtgg256fgWP4xM+cNGwAM8HMaqfgG/nI3YUl9Qy4fTTQLSbKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="lFY1o/gq";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uPkjIIX6;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51FEC606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:45:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51FEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=lFY1o/gq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uPkjIIX6
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.phl.internal (Postfix) with ESMTP id 8D3BCEC025F
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:45:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 14 Dec 2026 04:45:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797241504; x=1797327904; bh=6Uk6ddXkLQ
	lpneRtBF5UXR4wwcQHeN7rBVewxRDGqnc=; b=lFY1o/gqrhSpToT1IBplffpfTX
	EObc7FiD50/LgowBWIzzloCDajlZm0B69dcRN0ZlLeEM4v8CwtY1oS5KPqz+1nD5
	FyplXHmyhDog3KaOsMRnritI9JWyJTtNBfS7pT0nJSrxvwGPeeBs3yedCibyguK1
	75u/O/k0gc+acLWk8GRH7k9VdxyopQEALilBJ0XjjvJHtBdOmhb4EytDFKf4rop0
	4wbbg3jCuWPvhtnhCca52+EHiEihCByGze6z0cAso4Cf+5n315s2RXct32tT7n3C
	sxf2CY2dYL6opAjvs6AX5qN4pVQDy6lvKRfJJEgU9WWRFALJuAjD/bwxtEwA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797241504; x=1797327904; bh=6Uk6ddXkLQlpneRtBF5UXR4wwcQHeN7rBVe
	wxRDGqnc=; b=uPkjIIX6x+fvN75uOvpMpe3dhUj3513qyyvhYpxlil0T5wvFV2Z
	0NOdQ8FFVa23A16GMBA1aeaTz97GJo4lKjJ7pt4HM+ifnyxQNMg99eca3Ch9VvwO
	UxVykGQ5PjxrI+0hrF0s7JmLS3PpPmv3z12YzRsXndJsqC9CL3z8/esjRS/RCbvD
	ZXBVsVv9DBPHuYbbHEIbosssfz3VFc+BT7eeLjBSqSD7Rvp9MA/IJ8I86Bv+Slrc
	CsVLGeMqxF7DftxD+bL9Isju7tA3OPZM0ieEI1KyWquDAPYqe2EUgT+S9P8rLP8J
	6NIUwFkZdaHzw/KDC5ye07+Y5vrmrZwl5tA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797241504; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SK7gYGQir1bF3a7Jnnx2Iz5TiVZ1jD897VoQcTCH+YqTqs6
	G6RSQInB6WLLktLmbEIo0DjP9G4lnsOWcz8989UI84OJq/LWOvDaRf0ZyUN1Ue1k
	n3nONg9Cb0PdBPLjD8Ye5W3gzGGs6Z7ivOXdPNDCbvgFMRBoU3XcVJHSgrplXUlG
	OfE18JpTGxp587ieeXtLij0e0wyfAwaimBQPVm5r+0mYU6ApNyb6pa7yBb3RiUJ6
	uaiWh03JLcIlV6ZvMbCe1csFdnMqxhTobUiimYHb4Xeq49QX/EqhbnhZcA6GrZv/
	qrrMmLmkkSxzXm6vp4tcUldLoIz7QhHCsM7ePIw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7YnMKWDcrakvyomfIL+01tVEEY5Sf9AG3SdN+LRkuwA=:OLn4UmDM5TtYid8k21lIka48O4JxNjEcDKn/GTanBCM=;
X-ME-Sender: <xms:oLofa1yBHDjafZlAePX1rrLVLAlXiU0apCvJhQdJoJcrnG69ouT2WA>
    <xme:oLofa32c37t6_uEMSs9J6oHqudj0XlugdlNYjpzVl3-H0HULZ_ByGdym3X76nRcnm
    JZv39U9870GsSAHMSbiQygcwT1lODosp1D6xsAprP54Xyg3meg3pI4>
X-ME-Received: <xmr:oLofay_EJxWr8MyB7NcPPykTRBz3_OTq8cfF5aLcaQC-sjAH2GNYbw>
X-ME-Proxy-Cause: dmFkZTGRRzXF4ypVoFrZbntYWotD+lE+cOYf61wiw99GMWnTitzPSUidPJASMoaEd52pyn
    RhFcGNpuiOIAicQT1xK0J01uB+TgPUlEPIpQjc1aORZY2XZfk5YDNY/leX2A3xeWpOG3NK
    Oh8xy5R7+AhKcdtBfIubHj4bLRnyUk2zyLIkSrkQQ3rsSujC9HST8e1tabUWMdNuJNc2XA
    1nzrR5eWupn21Ckbqp4zNKR+KghjpcfsJK3ZzlhuqInCDqMgyN1OYlkENi58cbxRTUGe/c
    yuIqU29ErCdQN8PeKzYe7uC+wHJs4VWZcb7Y0rbwdkzs3DC8MSJWtOip9s8rq8Z//FscJP
    l38scjyKiQIe8YTsu6gYuQ+PfFuNyLX+BB0XisriXPcS71+UeBiVSPRESuW/VvO5OphoMt
    O7obr2u4Z0KMttICEs/EBmiYxXwgWOzw5grUcVuyb6bmZqlB775B+FtNsJIcr7hTqwCgfM
    q3xqpgRI9hOqj0l16CYWRshYJIoP4aNyAqJ7K/2st70L8ym3gqgnednD0GzyfoMyVHaSDt
    v7BR+KwfTMvyzCeTDI6/U82s69f0dODLB/YPzngXokHbErcK0h31X33zVBXSpAJqIzcEkD
    rX6j1hqJTvrmdSOdbhogpTeOfSmXnGmX+dGOcwCIgdoU+qQQfWs/J6OAIkIg
X-ME-Proxy: <xmx:oLofa3p3EWcJDUQ0vNAUStdQt2ydt7N0ae3AdGhmZamST1hNjGMpRA>
    <xmx:oLofa8SqvwVbE8u4zWEoKuN_qtb3HRJMn8b8czQnUk1fzZ3TbAEsEw>
    <xmx:oLofa6ODWRxmC022oJ42m5m1PXhtTqyb8Qov3FNWCiPuE026e7VG0A>
    <xmx:oLofa6h6rPsIbfcYFHsEwlOlahMTxr-LxIrEopVpNbSS6EfSCMUnCw>
    <xmx:oLofa-3548ZmlwNwWiAtaY2ZEBSvGSFAp8nT0UqrtRD2I1FjUNGfXqAa>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:45:02 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f30adee2 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:45:01 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:44:57 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Elijah Newren <newren@gmail.com>, Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v3 04/10] loose: append a mapping to a loose object index
 given its path
Message-ID: <ax-6mQZ_peJhl6kY@pks.im>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
 <20261211145301.1583113-16-christian.couder@gmail.com>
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
In-Reply-To: <20261211145301.1583113-16-christian.couder@gmail.com>

On Fri, Dec 11, 2026 at 03:53:06PM +0100, Christian Couder wrote:
> diff --git a/loose.c b/loose.c
> index 9beeab92e0..fc71082d2c 100644
> --- a/loose.c
> +++ b/loose.c
> @@ -204,21 +204,20 @@ static int loose_object_map_write(const struct loose_object_map *loose_map, int
>  	return ret;
>  }
>  
> -static int write_one_object(struct odb_source_loose *loose,
> +int loose_object_map_append(struct repository *repo, const char *path,
>  			    const struct object_id *oid,
>  			    const struct object_id *compat_oid)

Would it maybe make sense to retain the "write" verb here? I wouldn't
necessarily come to the conclusion that "append" would write anything to
disk when seeing the function name.

So maybe `loose_object_map_write_mapping()`?

Patrick
