Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796200699;
	b=VXwOZLxZEzAxXj9CaKRD5dmAK+Uc/MyvAVtCD5fIibOuxLwAYvJKfOnTZDviG/VrOSc3
	 SfDJmbqlNWgqTbqo/opKVN4UrI6O0ZuISp//b1G2zbd3jhZsQwbSlMwdtc/lnFJXOB0SY
	 mg/rrOfv9f5mcsJu81htggmtg7fTKphtKyNOkVeIM1ZjRRcoolXx+WYiMtLqcVge9Nwib
	 EY0tfcwxsLCz83OvjTW6lzySPu8falG2Hnb/tMSaR+kp+ByztDTTokNd3zuRhhBWAC+rF
	 f9x55RuxbgNEA/UNSK2KGmnqk1PQKcV9XknDr88B1q66FQU7mGX9WPiWXyWCgHeahYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796200699;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UwbWftRKgzP/hnRRF6nT0/DdYSdtBgKLQ5atGGKdALc=;
	b=oP3UEkDia9jCMnuABaUFmNzPK1fJg2aC09n6wckMqb8berSMAzTY+FOPkikeVcA3O7uT
	 tfW69bw/g4kmNWupfghq2cuJS4ebt+eEVhcItMgau6d32eK/oPbL0oPik1szZtKl1rn/H
	 H0WqyoP/vWcseDP3k808Vxb5takE2Rm0Bm3Qjm46CadKTVQrwZfyGo67RhZ2N1pBZ+6Ie
	 h5PQhtBIgfHs3Ltc+KTh+XI8v1ami3lzKG0P1iT8Aqus6kumAQcu+BwIfjO9KVeAC9FsX
	 Pa5Jo/3LiZO7ZorIk35tTeCOQwj8UtyrkWMt3PFsYgzWGpdS1y3bYpb10VGOmnG1moQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=j6Xoqqi1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=E9K2fm6v;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158C6606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:38:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 158C6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=j6Xoqqi1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=E9K2fm6v
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 106B9140017E
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:38:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-03.internal (MEProxy); Wed, 02 Dec 2026 03:38:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796200698; x=1796287098; bh=UwbWftRKgz
	P/hnRRF6nT0/DdYSdtBgKLQ5atGGKdALc=; b=j6Xoqqi1eqowME/ynYFm7ZHajl
	oYcZa5qeAN3nhaxUYlkKXt81NW9P6A3D3ZNcol/MBMzAcF98WlANg1P67D4oYkcy
	96+QLRMHMpPWCGanyprcD3tIJiONzUMamhiwTpXBvhgS1xTwgezwhK7Ahb66hWHP
	+t2koz1weI8bGZM5B+ybYFtG/LytjtbmLvkys3Oi8Z7VhB7w003fimHF7t4do3Rm
	BuAmHr4YOmxCLKKRzT5bU/0AlBri2JTsc5shdF5X/YfGmZ4glC4RWxO5I6uuyf+/
	QmzSn1onNJZ4elJobredsX8uiF//ZuYvbgb5DHNHMPIGRJwLbek+WHV6dUNQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796200698; x=1796287098; bh=UwbWftRKgzP/hnRRF6nT0/DdYSdtBgKLQ5a
	tGGKdALc=; b=E9K2fm6vRJLA7bFzlBPJ5jtwTHFabfJzaUavBsT0lW6h3uz0cnF
	lDKK7X08jz1MwOBU5LgxwX/ENM7PtDC4/dzBdy3LVTxJi4tja4hF8QAoipvACPzp
	rmnrc1gDDJhL2iSHjw1GK1+qWRBqNKbdb9uNcRzSsF7vCJEtFnL8gn0lpb2L+qR3
	VcFEoJThLUUYOAeD2SUitSQggv71Hgu1PcnMnVdzj59W0EtG4n7iYXnlwtGEe1Tt
	P868uM+hMuw6uhnsR0Qf3m/RWIgBYDlCGdhNTCw45UqzbSkXCWOyGb7rcCsZaZTG
	B9eLE4RD1Ee3Uwpk7GCE0h3Rc7JVJWSYAqw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796200698; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:a+jBasyqrSyNeGrhboyeGndlhSXMuojEW/FjfapcYrbWqjY
	Uts1UhV0fhlOMqsE1ZHP0y2PRJTaa3ABb2rOQ/VpKwpcIKYSUwKtwp7aPnDlOuDE
	uMp3Xecm4KR5IgOPKA38m/nMCGrm9wm0W2dfqEs86uv/8zS8A5G3125klPfXDMya
	R1S3+zZWaO6YElAba+KrqghLyxti/uvk6iFqnXcHnjB7zRudH922OwTIKbke+sG7
	SNr3hg6UZU3EmMONDqW22hcbDqhUMMbHyz6mJtXxRknw3lVqpp6QWt0/sDUE1zNr
	PVZngLCtgbYEWoA1nUGRZKpgg+ssT2mCxiK7dAA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AZqLH6xC0p3atxDgG1/bvaXShDT6pOc85BUFtDyzOq8=:0Vx5EeZXnjGUDjVUP0XoJxuz0RbD6Uun+3DAQTS2zSs=;
X-ME-Sender: <xms:-dgPayZM_nKZjnTy5fLVTEWcgcTtIIcznYY1_lV7x97xhQPkVxSYPQ>
    <xme:-dgPa7YvTG6n7VBVArFnA1NWDzJv8dsdCCwaaKTwvbpCuKXMXabaMElbl6dEnRoS-
    0TPE7ZzZiywU5nH3-ZY8e7_BcDwxffrq370gGQ154UJcki0qt_u9g>
X-ME-Received: <xmr:-dgPa6nKXm1b20SyZ_YU2fMbl6fz4D140ZIfxla7rOgWIpvLpZHMvw>
X-ME-Proxy-Cause: dmFkZTGEGuto8L7jD4W7Bwrygu4nPmzJAw5lcpgW/ICG8DeKOUD8/9m6B49DsSMPBFhz6z
    OQ+n/DilHKb4x/CkLnKnWNTDUnLjjccDSirgFWpjKQIhzLMfQoC0bRVxUvo/jg+HfVD2mQ
    QnuAAMF9JN7Bq+Jnxcp0kIgVC4cFWxcwF35yWoZysS6CobIi63gLbGpubtod02jpEXcnJ3
    //lvFchhNvdLUHkkOR46hUQDDAg4YiSP86LebDoDwyv0TKko/AGi5e0EDCtqw1r8FjJDP+
    cYcKH9To8lKjzROI4FO4rpvX5ftzy2G9EbQigrhXrf1oA2gmguF6fYyqrU35ZrkpsyfHb4
    1X9jnUiKY3axryVEnbZPL8PkfSIw/3J3Ov2PKw6DpDQfgFQA5qMU9kgigd7FwAZKiQitXG
    dCpYpStVCWTactJeSE6mZqXxIeIvjRM/B9zxKk0x3m/IKp0BSzYSQhfKvtnlx2IdjaE1lQ
    dKq1FTw2TDRVIG16wWJhPrcmzlVdtF1C0cGtOpBxmlwEsqHJz0qN5JZNCf3o1x6BUkkWl6
    zRY/6uIXVE+awn9K8KVCXLi6Y0KSQpU/njkUzmZJlgx2G5JOhpT/aQcyvhzMhMQgmT/l7i
    NG5sF4ami671kjHBU8Jsk5P+LGdeCMVVt1ARgOxgMDtmJ8N4jXTkvyI+dzWQ
X-ME-Proxy: <xmx:-dgPa_xoFkXcGWK9CbJVDHOO-aHm8XSjqwbD3gkrzNG9U5dz7d8F2w>
    <xmx:-tgPawOZ88bARUokN1I03ja4gpypQ_fqnGLkXiniyS9bcwnNY31rtg>
    <xmx:-tgPa7TDjNept831BeMi8pziIErFh9KSC0SLkSVywzPJNLNGIUz7Pg>
    <xmx:-tgPa2a-R5wq3_WVoup6imnJZ2Oz99M3957s1VEoNM-OQt_3gbZquA>
    <xmx:-tgPa1xlmvH_OADqWDu3j8k0uAs-7COcyqZGQEohqTh1W-LlMDfOr0IR>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:38:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a6e53283 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:38:16 +0000 (UTC)
Date: Wed, 2 Dec 2026 09:38:13 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 3/6] packfile: inline `open_packed_git_1()`
Message-ID: <aw_Y9X4VFfipC693@pks.im>
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
 <20261120-pks-packfile-global-statistics-v1-3-19beb83b145f@pks.im>
 <xmqqwlq1lwdp.fsf@gitster.g>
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
In-Reply-To: <xmqqwlq1lwdp.fsf@gitster.g>

On Tue, Nov 24, 2026 at 02:04:02PM -0800, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > @@ -510,55 +509,81 @@ static int open_packed_git_1(struct packed_git *p)
> >  		; /* nothing */
> >  
> >  	p->pack_fd = git_open(p->pack_name);
> > -	if (p->pack_fd < 0 || fstat(p->pack_fd, &st))
> > -		return -1;
> > +	if (p->pack_fd < 0 || fstat(p->pack_fd, &st)) {
> > +		ret = -1;
> > +		goto out;
> > +	}
> >  	pack_open_fds++;
> 
> There may be a mismatch in pack_open_fds accounting.  If git_open()
> succeeds (so p->pack_fd >= 0) and fstat() fails, we jump to 'out:'
> before incrementing pack_open_fds.
> 
> > +out:
> > +	if (ret < 0)
> > +		packfile_close_fd(p);
> > +	return ret;
> >  }
> 
> close_pack_fd() (now called packfile_close_fd()) closes p->pack_fd
> whenever p->pack_fd >= 0 and decrements pack_open_fds, which may
> underflow to UINT_MAX if the ftat() failed because of this?
> 
> May not be a new bug (we used to leave the p->pack_fd open without
> nobody closing instead, so we may not have underflown but leaked file
> descriptor instead), but since you are touching around the area, we may
> want to fix it as well.

Ah, true indeed, good catch. I'll add a patch on top to fix this.

Patrick
