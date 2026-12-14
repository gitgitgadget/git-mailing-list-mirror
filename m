Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244888;
	b=WKRcKm4y7+0buc78yt2DANBydvcLHdr83z5yt2Bln84blOqcGduXGw70Qcbi41cqRplI
	 6lZHigCNbatel/7t8BihA0YBLGqqxWJKIUOdDSyp2IvywqxMuQWgD2j8sE4eUE8H5vfu/
	 9dycIoA3sLB+ua0b/p1AqiG1CNTziHDurJhPKtJiI6GaOjRJP1pBzvHDwGcYfLdm3soIb
	 6z1EkFW6B550DtouGqs3JuxIG7d7zBfHokFxDGlfE+H1C6nR7Rubtt8kAjPTXy0eGnzlT
	 PaTwp1iBYRtFSn67W8P6TXDPfrbVZf7t7bwqDEPdPlxdmHWOlCxSAa2all1ddUy8IOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244888;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=PtMQgHui+pxFYAnbkVk5K8jt7xXAneXt5QS2Jc/uwms=;
	b=BZ3Lgkj3Rzmm2z62D4Jhp3b2UB3oEr0MMuK/dSldFqbPnuIyEbJAh/yf6vIDCva1Uims
	 0mTIhl3R9hVX+XyKIFwBsvOLWeW1mB3vb1yYTJM5DkjtCT4Ebq0AtbF3p9DuxlBEo8nHR
	 xycCwphB7kBITUtv96f9GqYPo7rAY7A7RrjsWqy05ZJAAyrcT3xQ/fY0osNCPwf2KHdMD
	 P27oV06Pg/EODla61urmV6wWAPsiHDTDQzYu+x3L3PzOoNjtZaCR/vTjo3kZPLkgItrNV
	 /pOu/aZCyJBrdIxKy0P7x/TzKIhOeNcNV+Ct10hJAgndI7dR50+EFaxD0ic8M4uI9fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UM2T8gqG;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PBm+n6YT;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CEC606A689
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 43CEC606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UM2T8gqG;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PBm+n6YT
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 763881400047
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:41:27 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 05:41:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797244887; x=1797331287; bh=PtMQgHui+p
	xFYAnbkVk5K8jt7xXAneXt5QS2Jc/uwms=; b=UM2T8gqG7WMMntsfEINDYlpcFX
	1dSPa4lO8mEqBqrL8m0reoR1m9Z+wOfEE9U5aDkqWL8v+zcVgNEM2WZLIfXJi7V4
	qa9rW0X6jsLrbl2/jcqos0tVYji6SMb4lFw7s9JlhT91DZ6/g5XQP/ZwfKRIl0PY
	n5nBh9EWMHbCPevbejrB99BF2SVG4QZO1nMKXIVPjdH5hf/hFnUfZL1s6Gavh8fx
	/ZWA65xLPNuMqZwPfGfvjeNEHcXgCspqLVk0RNwbOf+bXG4pgNMV5wT/mA5dBnzd
	EOFukQbmE5KdRC9V7LRysp5arPYgUV1u0+cM5HhqoT1Eu4vef3GuQSrGdFiw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797244887; x=1797331287; bh=PtMQgHui+pxFYAnbkVk5K8jt7xXAneXt5QS
	2Jc/uwms=; b=PBm+n6YTXSWTbUl/5l8FxXtrBnq7m8laAvinwF8qFCpido5JqIc
	rcaiveWplXL8JUY8Hsqy/ha5R2Fg3Hk/0H4Vlt8EYoHBZRlkLJ6cBybsuzV1m+Az
	lReHp74ZfQAfVbveqAvKwdV8qvFoxPol2Cb1XIRb5zynCZZs7T9PPg5dM05t2C/e
	H2kq05q5/KpYxt0fwvkBpBKieOkZG5adQmY5F337vrJyAJAF78W5y8dtWOX3m7CN
	1cAP0PT5e9eaTD76/k+dePv21rrNZuuQMOhGxnb2cwUMp6xjGjlHyoJGW+GAF3uU
	eQaMC5/FXzDnsmltdHibywqrg+u/tpc26UA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797244887; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Vn0R420FxqzV5NzKTEbylFm/lgqLsZC9XzJ938Ve93ePJPX
	oLi85BFW1tMgG181CYygdc7KezfrZ1uHv+S1Hgzv/tJftjPxk1xFWwaZgh4TH6Rs
	joDmRqYUM2t3bJoLmH7LQaniW01+7TX7zwGUC68aF//bk379v3YvCaMNu8Cbprz2
	9/8yDQYo7YSpT3sPxgXUIRzIgzYhWrNo71rW67EIdk5501tYd919v5Klf+pPvSRU
	XBWJPfDTtEnEUO4N1R+Gsn2ipTD+iEgqyaLtz1RyLqNiP2N1im9IDkkYPQddfMpz
	rRFgEqwaI5nButwdWJIzqoTa9IVJX7zN6l+MwPQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:B8tCVlk7jdvYhbHatfusSo3YDuyg/4XEVMMgVPIyf2A=:Co4OXn1fcw4YWpdH5g8cHUOllhcvFgI5b3eM64z5cHU=;
X-ME-Sender: <xms:18cfayuVlscodv8ZY-IogBL4pJLQj3X_Bke1f54AnfSoV3Mhy0Ckig>
    <xme:18cfa9fEWesS8o2o_8WAb0ISuipGoX2wxvXw3VevpSvEoT70hkFU8SW56D-t8o4nE
    IKCFegbQqj1PLfytjTvNR5pL1Tb_q9TD_ekliU6inKvXLQlmoInsKo>
X-ME-Received: <xmr:18cfa7bvjvg6MRpD5aqudSQ8aw3E8GDF_bIyx_zUG9TZZsrsy6lOLg>
X-ME-Proxy-Cause: dmFkZTEEtxlAEUvFiUYPvOuV48SVb+I2mBaCmgrM3fjuMZztYx+GSyRBaxZHvxFWFGbNYq
    9rwI3sn8YSHTn/vC1gxbWQac9yEY4147wENX22HlhYo72poVQhJoj+EYLv7U0/tqSh6gsl
    /Uk/FdUdRwOkdDeRMsP7w0No3e2egeLqOb+BLBC0dWrp3zF+EkMsfyVlm7eg0G36HCA8r/
    z2pqK3RSc1zjL8snc1tgzxq7RUQLFiu6KH5PKPSyx4tGyqDn+OIsSZHk1yFvbiI4WGGkAX
    alPwOtIiIu50coWvoRSneId2LsTAAxo9fqwD0j/IbZjO5zMNSbdn1qCFqMnNJAbQWg+vUT
    ocouL9PzEzlfzBoX36OFQ0cUU4hbnik0CTnY3ikuY0nK/Rh5yYk4h1z+yColJaFzohyJL+
    d9/F6VlKDU9NzTufNp6mbmSCYLk4t7qR+r5+4z3b4ANqXFyeJLsnVhrcEOjVk+TpdTU/yk
    Hyyt8rgz+ag6HDFpEXfltfLB/TZG+0ru/W6MDYLZ8aafkl//YqQPScGXg8L5L5C7U2sUg3
    dFaH/SRiK2zj0T3Lpx08O2JmHUTM1kCAd2BOM+wIsoZ5WI6467O/AFbf76kACrnNF5lMif
    OCng/g3FnLln7G/ze5vYNF+zyjAEnyCXv8TRqzMz+/ta4FuCEDhgcZheiHjQ
X-ME-Proxy: <xmx:18cfa4Xd2zd5L3Mi2rLCevYCcC9qInWmEY3YnIN4_f5ieUfT86HnWA>
    <xmx:18cfa1hNBciUGq_DpN6Eu8J0gvLh3-QZoMPxQIaGSmH17uwOgrjOUw>
    <xmx:18cfa-XpdijDSiqVo4VZhV6eHy84OZtnHWwmzZ9_ypwFZRFNhSRbrg>
    <xmx:18cfa0MHdiHPBcUEd5tdn_3nM7Ao50gdlz38iLtK0uo2P1r2VLzZ6Q>
    <xmx:18cfa-GUrANjVSPCdN3MTDvUGxK-LKI6UFrvFjkY8wRF01rvPmGsuZ-g>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:41:26 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 75dece75 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:41:25 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:41:21 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 3/8] odb: add ability to pack individual objects
Message-ID: <ax_Hx7YIsIFB5Thi@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-3-155ec19bdbae@pks.im>
 <87se03rg2g.fsf@dev.null.iotcl.com.invalid>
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
In-Reply-To: <87se03rg2g.fsf@dev.null.iotcl.com.invalid>

On Fri, Dec 11, 2026 at 04:29:43PM +0100, Toon Claes wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> > diff --git a/odb/source-files.c b/odb/source-files.c
> > index 8b1df3e559f..d0947a08e10 100644
> > --- a/odb/source-files.c
> > +++ b/odb/source-files.c
> > @@ -1205,10 +1218,11 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
> >  		fprintf(in, "--shallow %s\n", oid_to_hex(&opts->shallows.oid[i]));
> >  	for (size_t i = 0; i < opts->wants.nr; i++)
> >  		fprintf(in, "%s\n", oid_to_hex(&opts->wants.oid[i]));
> > -	fprintf(in, "--not\n");
> > -	for (size_t i = 0; i < opts->haves.nr; i++)
> > -		fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> > -	fprintf(in, "\n");
> > +	if (opts->haves.nr) {
> > +		fprintf(in, "--not\n");
> > +		for (size_t i = 0; i < opts->haves.nr; i++)
> > +			fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> > +	}
> 
> You talk in the commit message the extra empty line is dropped, but why
> is this suddenly wrapped in a `if (opts->haves.nr)`?

Yeah, I've been a bit lazy in the commit message. The problem is that
git-pack-objects(1) would raise an error:

        fatal: expected edge object ID, got garbage:
         --not

And that's because we don't actually end up using git-rev-list(1) but
instead in `read_object_list_from_stdin()`, and in that function we
don't know to handle "--not".

I'll adapt the commit message.

Patrick
