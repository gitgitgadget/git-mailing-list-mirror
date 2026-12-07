Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625753;
	b=RKpfRodm+PFDkewOFK297WvOlI+ET7welkpb1Bf6XywwBSiBabFfDgAVxQC94zRziihV
	 EX9usA84pgO7Hju1r/0iJ3rznsCY6ErQKMGpjh+ljdcNgCQSyK2tE2WNV1sa8BcG9MUBQ
	 yfjdngm1kmz8xmyegtEs0kv92ODjd9nb7me9a9JQyVpzL+mDQA5u0gXaTMVZVwcEHcZW2
	 8FlHP2VxWgA0SaJqTX/H8BSZdd7+DnD+Umsp5ALgLo6Onznmp/ATWaSvgfrLjcHKqSxR9
	 XoNk8peM1U+6H5Hkb2Y0sqyp6F5s3od+B/i5zpe2q4z+OFNHeeAr6UcNdGKEamsIbqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625753;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=UduMktbpohcdbd82xDaL5oyRSExXzQDXme26TH3CVL8=;
	b=Vl3VbdhaZjCDFp9BzNibdVzSmOc5Ghifj8ij5fMv8zcH344lEST2Q/BSAqZeRqfIXhyR
	 3RBJ3szUgoiCEtQrZkFKehVTnUQf8l0gpNjIEGMUt22h+rG4ZMpjZliz1Dg/yUrydc/Gf
	 IZAzOM/ootX2SoFke2rjwWFo9Q+M8mdruw0ppN8FUaR6GRlpR4ox3uij0mIGvOQpIQIXD
	 YEca6DY5M2cqbT8Smsms+71L+ykfHQHLiiZSJ5DdUgetXF7TvzC3rdP1YUnq+0y95GvYB
	 lSOTtKpxCE3l/eu293Q2tx1TC6oVszJ4ywvvrRkkX7nz5RqmKQWHsTO/Mldw9b/VB1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UdmZdWSb;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a4O2Sby3;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28CAC606A330
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:42:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28CAC606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=UdmZdWSb;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a4O2Sby3
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 833231D000F0
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:42:32 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Mon, 07 Dec 2026 01:42:32 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796625752; x=1796712152; bh=UduMktbpoh
	cdbd82xDaL5oyRSExXzQDXme26TH3CVL8=; b=UdmZdWSb+Hv19mQ1CZzovrCPi2
	cORQ7bk4rsOsfP1uQrpBFeSJxrpolnLmUmUEXy++13/KetHG7aURvPdjUZXrV9wh
	S4DJepY8C7Rz1ci1eEgJTXkpRONdWiD6jIqIem8gsM7l7BZj4SQjreLK4iojk8ib
	3JKKAkuKHstrIbHYWyYcvgB8LGEZGUnG8Iy+SYZHZlBOMXJ58YUTai64KQyZYWdt
	JMmO5m5sPBsuPZVZ6FJvXyopu3lXx6C97IYsnPXIa/BtqN+npV39Ag/YVwX2Z7Hj
	ctLyZDqLvof5gcVYz5lcHaetAG2041Va64sVsQhRSHCrKahgnqERD55Q4gEg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796625752; x=1796712152; bh=UduMktbpohcdbd82xDaL5oyRSExXzQDXme2
	6TH3CVL8=; b=a4O2Sby3kLxfm6QCSF8bz+ZtWPD9rkwS7eaxCij0m38yeoVKtGS
	+IhlUBMIKjimhLKAHfBR+P+eNiVUMuHdla5JqlJ5V/7s4a9XKWErlDMXho3sjfDp
	Ohfk+G8kBT0O8CJwB1SwIoQzrzapEVRvBttqa1TjA1+DOx0dTpwMAc94Mv8KKrtP
	8Z6anRT3rawNOVJRaNj8FUAa2pwB9a3d2xIOGnAeT49JlGoQaW1XnsDx3OLZUUlr
	88nP1Hx0LksFUdxKu5KuYEE/gjlnvTifsVH23PQ+fC+6Ahiaw57C4ETXRfoBI0dM
	U5IceviSmcxasKUcoZV0GObHMONvz08OkoA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625752; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:QEETeXAS/j698tCronCLsRqVXyk4BtY0MbjRfv9LwQfXOuZ
	ZTbWe3gF73qqAF3cEpdYGGa7wVNZ5gPgR+O3L4Z86bsV71ahe5EMd/jzo1ORJTr8
	uuUt8gdYmtTC4A74cy6MHwYN7hA9ST8b2m+nCgJMb9jYxmyKw+/HhAhdwhwYD4tv
	7SrwhEMP+QpBT0iz09IfJbq8S/myon1VULezEqg0aQpcBCWShnM/aIY2b5+VvYs6
	f6YnFWCbYDgBmtpdjUDhUMvVh6ynAVn7Z0KM8aPUjaD171wim/wvX/ioLccp4kHj
	ic2Ho5cl33dLDPt31ZnOOittapwtNdDCOxN9byA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:5PUAg1ktogDZTY6zOFSSODAu2iRtWXtsU+z6B441Ymk=:IIdXfNuKUEUXTN1f5P0iO+Eh4JQWbI/pPO8l4HeWKwc=;
X-ME-Sender: <xms:V1UWayXusxeSSBX4oH-iTveB1qXvbhIHC9oCDfA2IjFIqRTFC-JxsQ>
    <xme:V1UWa2CbfxFFYVXK-I42ElKJUGauqzjs37zdcY6336bJjzOxrzNbxmcas7fJie8ET
    adHUhu7wkMsN07amXmcUjXQNv6_pJRS9ZEvJOOHXbr_Udmil0CUqhA>
X-ME-Received: <xmr:V1UWazxw68lOY5e4VHGmEkdBBxEj-tklu5lFr51inJrJo8l1e1IATnzbmZEd1ys3tandfYI>
X-ME-Proxy-Cause: dmFkZTGhIczVWB77h9Wpnx4GC2aLdKygLpbr06SlFRqol6ZcTWHir+JtAeWSnFYod1lt0w
    k1HFfijazXkhUx1tbO7URyE06ZNY18Mlcrj6SBEUugfk9WHb0ps9wep3R1+s4zbPAOfKSu
    yxAXI/8djiLD82C1b0sSsSwGQ9uKXR6Zn7atcqEwvl6e1m3OReACQt2uEHLkv5hzBGNkAv
    MuBKYGjgHsjT4sGrGLN8EWg7PuZJnNLWGXcK+zXG7jOiRXLvO+/iay69e4whfIIEtgTDEY
    cRRQWrzm13Jk5pBQKLLMn2HbSYT2HswukjsUplH00qBLBxEgtNw2JH4KtNmcKgS+c6WZlD
    3nCvaTJ02UMaxV0zu5iinsvVPTkRoGs5U6PYZ7auIckeAWZdz2lW7XeMnYP1AobmWWiMz0
    yYFrr8nnJvLnwMWpeN3Z6PUwd90mQuocHQxIAWte9aVfFo2mvr3TMngTckS1ZaAoAnCqDx
    duKbK6Qej+lbzd/zIRZI3C+6sRRW6zVWGtBOtLtmlK5whua4huT0cekqp80lkL0QsMvqGs
    pZN9L1YEDATul2W7rfEUdkbNFS2P8NY57jHqoPnHB1S7CctWUr8bTzkR3E6+UKX4NqG7ho
    6n9ov+zcBdM/7NES60bvAynqBWSf+hZIDpG+wI6lGG6bq4B3HnNgiQz33UdQ
X-ME-Proxy: <xmx:V1UWazA1L-jDDqIRRaxdO0a8qVodlonYHnFXSDq2UGa1ulNYXztJHg>
    <xmx:V1UWawZBhFgATD84i5v-1zm8mpCHoB66lC4mnvvuFo0nK-f8Z5bxkg>
    <xmx:V1UWa7iU1LL_I0WaIKIolCH0Qb08eo7VJzRuomsQRffHUS9lk-WglA>
    <xmx:V1UWay6skzkh39rjh8cY-cuIHIpocDo6Zs4kd30t7E1YViAOmHWw0g>
    <xmx:WFUWazpTwp9LDgzELmsN3mVWG7Wb-69ivx2VxgW89FQNh-FqX4EdKht0>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:42:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 580e9226 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 06:42:29 +0000 (UTC)
Date: Mon, 7 Dec 2026 07:42:25 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 0/4] Improve performance of reflog expiration
Message-ID: <axZVUXQcBJvD3Ptn@pks.im>
References: <20261118-pks-reflog-expire-performance-v1-0-10b9263566a8@pks.im>
 <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
 <xmqqwlpmdn7f.fsf@gitster.g>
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
In-Reply-To: <xmqqwlpmdn7f.fsf@gitster.g>

On Mon, Dec 07, 2026 at 08:05:40AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > I recently noticed that a bunch of commands started hanging for almost a
> > second after they're essentially done already. As it turns out, this was
> > caused by auto-maintenance, which was blocking in the foreground for
> > ~800ms.
> >
> > The root cause of this is that the auto-condition of "reflog-expire"
> > doesn't properly evaluate reachability of reflog entries, so it instead
> > considered every single reflog entry to point to an unreachable commit.
> > Hence, all entries were evaluated against "gc.reflogExpireUnreachable"
> > instead of "gc.reflogExpire", and thus the auto-condition significantly
> > overcounts the number of entries that we'd prune. So every single run of
> > git-maintenance(1) ultimately ended up spawning `git reflog expire`.
> >
> > This is fixed by the third patch in this series. But I was a bit
> > surprised that a no-op `git reflog expire` took this long, so the first
> > two patches optimize the reftable backend to be more efficient, too.
> 
> Thanks for fixing the stale reference from v1.  The progression from the
> reftable no-op and dry-run optimizations in patches 1 and 2 to the
> auto-maintenance heuristic fix in patch 3 (with the related config doc
> typo cleanup in patch 4) hangs together well, and the benchmarks tell a
> clear story.
> 
> One thing I am somewhat curious (but would not be curious enough to
> demand you update the patches with) is your "I recently noticed".  Was
> there something we botched recently on the code, or has your set-up
> changed to expose an preexisting issue?  I imagine that it would be the
> latter.

It's because my local reflog grew entries that are stale, and that now
triggered the maintenance repeatedly. So it's not new code, but just
because of the state of my local repository.

Patrick
