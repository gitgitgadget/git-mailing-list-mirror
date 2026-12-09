Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796827242;
	b=UFrEDaeZx0mkiCsgHyb1NGOWYDA11yibvcMHFgEdeNjYNnKb/GhrfZ67qkznY6pagFiC
	 9rd1PLaSAECnEVpRQnULZ+PyYluOi3sMOI7zssut+2BmFR4+V9z2/lHI7hu4Y13wcosCE
	 yUJQAfe3Pul8waSY9ssNYJ3EZOhGLLGWyH9W6NadRydJph8DW+C0cVTSQu7Y8hiC2GSAH
	 8OvC1qT2FJCRETfxYPsnIEroZguJ0OjbbL2zdZll0LkUzNntDtwKlczlhrmOAnVR/VY7j
	 KF6XYcbS8vDze0PxhkP4K3nbqJTuZpfFF4zHo/ysJilTDuYw4OiDMg5xn8xiUz5j7GQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796827242;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=ftp/qOXDJbg+gCHSLZc3cOQ0V5xaHARD1atz0bVygBc=;
	b=h1C5SfA5BEqvzuRwj+cb+BwVTnCXx2e7gM6ag9ZbpbhIKwjGXhsFUTQgjYfvIzNA1h+2
	 bWeBbN4ohO9YMBJMeDNXgjQhvC3SuBuFMfp7nrARIuzHH82EEip8RGNvWHHTMdzNAk/Ha
	 3aPwD49dtTfgp5dmRxPGAXyrNnc3uqWwHVxiLOEFmFXojGq85n3IPQRueAK5ymlbQ+6ZP
	 WymOpXnarR2y01OsBSHPtKnUrU9e2sP/nURH0upsAL+sT3kkxLFz13SctthCFiasXD/hJ
	 n6/qXihBfZmBXjspV7gl1MF9DFfCRLeaoAmoQMVvxfjppQ12SNd8WKpX4wMxFaxo6pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IjIF3UqF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rMqXeqp4;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 166F0606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 14:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 166F0606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=IjIF3UqF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=rMqXeqp4
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 7F1161D002F5
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:40:41 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 09:40:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796827241;
	 x=1796913641; bh=ftp/qOXDJbg+gCHSLZc3cOQ0V5xaHARD1atz0bVygBc=; b=
	IjIF3UqF+2YGfJyurb5nNLi4jKnIpRNNgGaF3qGiof2VLx4VB1Z3Hl/ObCyI4H6n
	O757erWx6r6VTm/nKtRwGG2ZYS4/Euw1jjnpywdFG8MeLZsp3gS09CjMJo1ROH4A
	1+bfUlahuOkT2wWnbprf/wgHQbjmyChEaM6SNIF/fZPS8XNAt3TgTSBPW1tIiz/U
	Yxi4jmsAVCAJXnltiC+4ZIia2TUWTPqK2H/WQhYOEslAKT4qlhIejtseQbethdvU
	yjW09Zeu0cEKUgyBR8DD1EACI6gtXYneiylQ1ryqxBbhd8nDOQ2gC2BC6itOFsEy
	2D/Qac+3lSkFxg9US2GnNA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796827241; x=
	1796913641; bh=ftp/qOXDJbg+gCHSLZc3cOQ0V5xaHARD1atz0bVygBc=; b=r
	MqXeqp4V+vrPrjVY7iRLeuzeYlpWfZKGed2BSD3ogSINmBuTdzIPS4Fmo8jG8aQm
	bndsyD+2Sn6oHBKqDxZtTYmdXcE5zzwFmdmALQNFnxBtorIUvDwYJlmubdyslrS0
	jA2T23FMtn+PpBDEcQi9RV/QQTaWrUqtBxHxBqe0p7P7+StkHNgpDoNRT7/0+XHG
	sur2jFHWlNVbXqsxj2VdAtWoftRnw+xLM3YTIZWbFQGBDDVQqogKNWLb0b+iAZ5Z
	DD9YxnfJvFx/PzeDxGM/JxH4D4qWcBX96rA+4L1cIPk/7OJDjh7uPxTHrzw3mFB9
	Bu7gm5y82ieJPGkZfb1lQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796827241; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:EehFv1nOW6T7je0ULA6J9Tcuj4AQvW4l1iM/RGGhp+hA9al
	AvqVmuDCCDXLP9tmZwnx1jHwQtl08EG4nLoLnA9o/fVzAMAZRxpqxHw0oSz7o9an
	UfT0qPMgoqSFsdUf3L010i3CSADlfOMjosY9r8mTE5Ob/Sh72iY644kXwVr2xsur
	QBQ8ZnCb1RDcX3hcKzuJtWzgSKLqoHYNJP8eqsUih5XhqahfcblTrjsbMPIVZOVP
	8fJj8cFsfzLyOv/LPHJ8xR7lhpWPkzEzn7ayi2wsxbVDQ44/wnnbjPYcNIy6vaUD
	vU3iqBy0Vm0MdMg8qtfztbYBFnzz9c6RvvpWdQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:xR/Wwoqc1UDfNpBwSqGTCQy75DDXkNQ36CgqbW9AF4k=:mh+5QT12oQbQYtvtYX8zA4U4Phoz4/bJkN0czZ4E5t8=;
X-ME-Sender: <xms:aWgZa5uEza8_9meO7tf0ESIPmg98krb7ousG7EM2kHzVBP7_BqiLuQ>
    <xme:aWgZa4dXHAFTzKeoEqD6MTWv3FWSw2vquflHEj26em_TUs9x5aBIpxASSe2qrADMI
    s51JWFqXUQcYGxaRn0QsVoUEYSD0vqE9S-uzgGN67-VJDkrS_LtnH8>
X-ME-Received: <xmr:aWgZa6aEcea7P6Cuu8NFJGsl8MTKGkLu-ZBB3q7vNU8waoiyb8WzVdDKqBI5o9g7pWnsdA>
X-ME-Proxy-Cause: dmFkZTF9+wWw3sZU24xv2vFvad2fR2UhdCUZ2zoBe5C9NdCEnx0n+azHgWHVigJIuIW4Q2
    P6x9+eipZRG97x2eBsfxq5yL5m/mBa77jVR4O9kg6JA9XRU+K6xS67mLpW2krnd4bPmGVb
    qjv71GpGlMzO8CtrZnb/2lVt5ef3yevDdxRX7XJ/CLuQ9UUddaHmx9f9O/1uo//4UqXuFo
    +eguJtiFcU0We65FVp/Xc6+2i+DRdnEyRkyIJopET9VTePUG3urREN/IPqxy/rJJhbh53V
    GBaKO2OB81jBZ+wOCTaZVdbHALZiLfqG5qtEt6LoJluP2VOdNDthroDk+R0bB9JZL4+PVM
    gsAKkZ3XXYRxQ3uBY8xO8BzOxU9eghtU7eRGlVFwg9CXcBI1dHHeguEh5s7uOcrCqk9+9C
    zn67vt9DVIvRr6GD8dS/Yz5+PJvt13vERx/Dc2TDSgq5Xm+PUVHzM1WV+3pNTC11YctjI6
    VynaQ54I+w5LKJZsT8ip2owCf/0U9IqnwDMc/3spZKACOKIXxy6owHc+RZWDJv3XcbUqsm
    SfrOKZGTUtgpSjIz08uBeaRVi3oeOpTP1zRCptubOHzxK5KkonCp+ayFawDtbbBRFJ4XRd
    P83u8l/QY4x0zFYTI7BzeKtBEtMGzbpEOpcD9l6tvbYgmY4rhBHUwNPE+f5g
X-ME-Proxy: <xmx:aWgZa7XnZIBGmSihRbH_MjsOgzdPGjYgjKTs9RpIt8i570yxdD-PqQ>
    <xmx:aWgZa8jDxc26vMTYvY7dmdPR2A-4Xv0QAlBdz4yicEz8VYm7m-Yovw>
    <xmx:aWgZa5X3EdXMQELs_R2_bZQMC9ymwjCgq0c7rc5GYQL9EndUEco0-Q>
    <xmx:aWgZazP7BixwuPfOvEhFEaxhy3AIIgr29DJfUx44tIAL-k2gc-xg5g>
    <xmx:aWgZa1H8v1xp-hYLVWUDMWIYVKz73kK6bYttJq8HxSzHc1Fk7WB_RON2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 09:40:40 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 4ed79a53 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 14:40:38 +0000 (UTC)
Date: Wed, 9 Dec 2026 15:40:32 +0100
From: Patrick Steinhardt <ps@pks.im>
To: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
Message-ID: <axloYG2paI77ihqg@pks.im>
References: <20261207185818.55404-1-ocampeau@proton.me>
 <axe1yUWkGscM1wjA@pks.im>
 <sFJAtQb_qV1-HJfsSz2Z_5H45nruRJUUrWcGNDCiX4hCWjJokA_ZtV4e53Wkf_-lhDxuWNNMGdIrEIbtQWjOQygSH1TOswinsOc1yUEVKGg=@proton.me>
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
In-Reply-To: <sFJAtQb_qV1-HJfsSz2Z_5H45nruRJUUrWcGNDCiX4hCWjJokA_ZtV4e53Wkf_-lhDxuWNNMGdIrEIbtQWjOQygSH1TOswinsOc1yUEVKGg=@proton.me>

On Wed, Dec 09, 2026 at 02:27:05PM +0000, ocampeau wrote:
> On Tuesday, December 8th, 2026 at 2:46 AM, Patrick Steinhardt <ps@pks.im> wrote:
> > On Mon, Dec 07, 2026 at 06:58:23PM +0000, ocampeau wrote:
> > > diff --git a/t/t5412-receive-report-hook.sh b/t/t5412-receive-report-hook.sh
> > > index 2f6515b5f0..5c6f8bc9bf 100755
> > > --- a/t/t5412-receive-report-hook.sh
> > > +++ b/t/t5412-receive-report-hook.sh
> > > @@ -254,4 +254,66 @@ test_expect_success "hook stderr is relayed to client via sideband" '
> > >  	test_grep "remote: hook-stderr-message" out
> > >  '
> > >
> > > +# Send a push that updates main from A to B to receive-pack, with the
> > > +# object-format capability only, without requesting a status report.
> > > +push_without_report () {
> > > +	caps="object-format=$(test_oid algo)" &&
> > > +	{
> > > +		printf "%s %s refs/heads/main\0%s\n" $A $B "$caps" | packetize_raw &&
> > > +		printf 0000 &&
> > > +		printf "^%s\n%s\n" $A $B |
> > > +		git -C workbench pack-objects --stdout --revs --thin
> > > +	} | git receive-pack --stateless-rpc upstream
> > > +}
> > 
> > I quess you have to drive this push yourself because Git would _always_
> > request the "report-status{,-v2}" capability? An alternative would have
> > been to adjust the server-side to not report those capabilities, but we
> > don't provide an obvious way to do that, either.
> > 
> > What's a bit unfortunate is that it doesn't allow us to verify whether
> > the client-side would detect the cancelled push. So a test like this
> > here might help:
> > 
> > test_expect_success 'hook failure propagates to client without report-status capability' '
> > 	test_when_finished "rm -rf upstream" &&
> > 	git init --bare upstream &&
> > 	write_script upstream/receive-pack-without-report <<-EOF &&
> > 	printf "%s refs/heads/main\0side-band-64k object-format=%s\n" "$A" "$(test_oid algo)" |
> > 	test-tool pkt-line pack-raw-stdin &&
> > 	printf 0000 &&
> > 	git-receive-pack --stateless-rpc "\$@"
> > 	EOF
> > 
> > 	test_hook -C upstream --setup receive-report <<-\EOF &&
> > 	exit 1
> > 	EOF
> > 
> > 	test_when_finished "git -C workbench remote remove origin" &&
> > 	git -C workbench remote add origin ../upstream &&
> > 	git -C workbench push origin $B:refs/heads/foo \
> > 		--receive-pack="\"$(pwd)\"/upstream/receive-pack-without-report"
> > '
> > 
> > Curiously though, the push doesn't actually fail. And honestly, I have
> > no idea whether it even should when not receiving status reports...?
> 
> That's a good question. My understanding is that the `receive-report`
> hook does not control the outcome of a push, it only controls what the
> client sees (the report). So I guess it should not fail the push.
> 
> Is that correct?

Not quite -- by changing the report we also tell the client that the
push has failed in the first place, and consequently git-push(1) should
know to raise an error when it sees either an unpack error in the
report, or when any of the ref updates have been rejected.

> > We probably could detect failure via SSH by using the exit code, but we
> > don't have that ability when using smarthttp as a transport as there
> > simply is no exist code.
> > 
> > In any case, in that case it doesn't really make sense to add a test for
> > this specifically, as we have no way to signal failures to such clients.
> > 
> > Out of curiosity, do you know what kind of client does this?
> 
> It would have to be custom clients or third-party tools/client, but I
> have none in mind at the moment. But a Git server can’t control which
> clients push to it, so because third-party clients can disable
> receiving the report, the server should support clients that doesn’t
> request a status report.

Yup. Was just wondering whether there even are any such clients out
there or whether this is a hypothetical concern.

Patrick
