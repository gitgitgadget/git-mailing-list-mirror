Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797424411;
	b=uC4lZRe1/jsk4JkvjYS2RnzxLN4lnhserfwtIBefFGJBdfsXtATwLDFZP5/gikN5wdwY
	 5EYWEtT2670kfO8xJfn0N90q0qdi2K5oSQzGK9vUJ/pFCHbDCLzzRWZwOEbGMOumTNxQL
	 hkdAZe+0igHrLXURpaCOBTgtAXfsf8Hny+yBbH9FsueOfkM/UZVcwt5W/lezablalMTxL
	 uUFYqZoff7aOxVtKTDaIEfRLm0yi+zrmTNYRrZw74nJngTB9Zyjlehnf/HqQFExIBN391
	 HBeCKdTT8c8HhTTSVcfFQSmMCFc41ERT5J6VWSjzqmRQ1ZLaiIfeTCwfkkpgOIpqhfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797424411;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=VpSElcAdOLqKdYVvGrvwtIGUQjTE+1FKAGZyzKz8Bjs=;
	b=T0xy0sCq6hypv4AVuPWej50l57PbQTIX2FtqREdnDaF/w+rx3pQg09R3S1Md2LEaRZGX
	 ntZCJPuoIES7d0JKj7i3OGA4ZiYH71KtvGBYhONG9YMOZ3X3yafrMO71DabYmTXi2xxB+
	 /8DBTpdB/bF42D8RGq0fzxErkb47Cjg9Hzm/b2PrJ/No+QPZVgFmLsMTW5pDGvPzfQYIa
	 TQ0oIQ8Dk+a1L0XCkfCw7H3HnXZj5WbrBQgSHXJgrM5frPvOJnmX9CuYhcdAORVUkPWsO
	 BnJBkj+EAaJEwI5gNXTpSPp5bGEt2VUO5HyJ3PtarnPDz9vrtkC3kvHUOSimMNeZppA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nXVpVvHf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D45QvMti;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85F01606A33E
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 12:33:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85F01606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nXVpVvHf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=D45QvMti
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfhigh.phl.internal (Postfix) with ESMTP id CB3121400106
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:33:29 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Wed, 16 Dec 2026 07:33:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797424409; x=1797510809; bh=VpSElcAdOL
	qKdYVvGrvwtIGUQjTE+1FKAGZyzKz8Bjs=; b=nXVpVvHfPs8SG0c3IX8rrNvfQu
	MN6NwY6bzBq6FUySgACxbmJ64Bc4N9loHPWTcAJaU2IXjDVgaVpyfy+FqYtX3oZA
	7cBhnO8zy0umfrFiTerA8ZsDsEuYwvuDATQkWPibbe9DLhuYaQ3wx+pGOwbvV+C/
	3RDfi7rzCqC0QHJMrrZupHgh2fYOmV76Ta2iixHfmGc3+1vWZytEn+RvOaGEhYx8
	2Jj9BhVZ/i3jLuOvNYulILcEFDJ7PukeebK19kR/7DH7iQt72t7rSj2KuCBWVsiy
	jWHjAr/fcqC2qGMVi7RTIYfWlDS8ePTEyVocGuEjhYZEkbKqW/GBdjIQjEGQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797424409; x=1797510809; bh=VpSElcAdOLqKdYVvGrvwtIGUQjTE+1FKAGZ
	yzKz8Bjs=; b=D45QvMtiUrQ3hsALmzDrH8yfkeXVXmkTBRYHDNzup+FlBpNNiXF
	M+7F8nezCKSGpaaa4hOxVkX8aj9b0DxD2qLznemGemrPInIj69kbc9X5hvxWDz26
	k4RYr+HAZ+iUeHGi0RnW1GXfaSDeBqeNxIZLYittxw958SZlnzfSYKNmZ6tCgQHi
	ymO07svE1x/qDisHWbGvqdINBbEniRDjLHS9pPc41XeSnEKbqnwu+VpjPVozdoPI
	LwX8JdaNbajEzDLzqrmey5upzEPLpxfWBm9cE/nZSs8wL0X1EJZzK5R9MZvPlDbd
	TmACbLTukrDulLozVQwqAbIkgDbhPCkSVmA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797424409; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:p9OOLj+5a1AcNetQFHjE5BkBq7hbeT0liUdSAIZcts7QomO
	ecuGyIkNNPPwGTmwuM3TFUBCv6RwfZk2Nvq6X3A4HGUvDn29xUGCCkaOZvMZHGWU
	OGoDye/WnbeIQh1dJn9+q8X0pVWEmXq7Aoo1iOe+loDgZfgAYcoRkjot8bMWpqdo
	lFTU/nR50zP7LqLhDbBSOkjSnVXHGvP8Tc3shuWq7H0kG7Iro4MjKj2oI3BS/qHQ
	10mdMy3SkbfPOHYqd2PENC/X6sNtC8ELE6y+yW/o+xMAPZEX05btuxu+opbgUNIC
	mCLLbxJUmm+1ZjARuk8PYIUqvMGsCLFcIuCqOeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:rxeP4rkR6loFTt6E/QZGY9GM7jVkqPBLLh3t9Ms6lJY=:g0FVPQoef6fdptYS5OuCQb2pVKsNaL5HyDuXnAikAKY=;
X-ME-Sender: <xms:GYUia_a182TjmRbdX4LMHe53jD7XZwADxPT5T8f3tnllskvs_3q7fA>
    <xme:GYUia1Y-Nmfpf6LJp-4QMeodrWqCWdYzBBgoyI914VC6s4GrdJci8PnK7R9RGd98m
    Be1HKVuOCZ_rDCCj2p3aqhh19P_f8usajGWQ91OWW6sTV7wrmknIA>
X-ME-Received: <xmr:GYUia2_cSyczs6ADmpmDJyoGSJ2at290TutP58c8Adroyqtvq6o686tEKq8qdt5KmbzFHAB3zmmLkeIpcMF1HDTnrMU4J_ouRw>
X-ME-Proxy-Cause: dmFkZTEtqzM9fQU8aZv+EEtKUJsJkrxuMKHoMqBviWdFMOKdnhN4bAc0Fa8qOWJr7jiqz5
    1fAMqqXFwtRD8Ja+/YuPlair4yGw1cAuRUrwfKcjLIGvPqW2fqL5eQoGDP7EyrkBS/mXR9
    BP4nDLe6f36tScBIFARTg23fpvXHGeIdnidWr/bqiDuZQolVxzdYDzYAftySabBwVSgI79
    jpf7poshmJ2s4tt3eGGZJB9mCuiK9djE9G5/SnLzujbY677ZTGAhaCRHa8ub6T4Mh1EDl2
    iLCn/1mYrO5QEl+pDaQ9LcgrcGMAzRUsVKJAxZ/wZZAjhepJRb17qhcuJ7HiH3EHNGVCrH
    FiO8lCsZlZ3xCmK1Akjt+hSUMfml3T18CmHpH1uT/4fpbU38ByPK2UoIgmxcBZ1M/wQgwO
    UqxC9eeFl4RQmcymdJ/GTDJObM0Fu7u1C97y7AwaX8tRzIqPM5GdkFdFaG1xGUIVdn2QPK
    e8O00Apco5IFOrpVhlOSpYkdP6yAi843QFtnqAGRNZiSEgf0hoZieZhn+rUphfS9a7MH/y
    +xmL7SdoVEyKNQe3wBpIXFKW706TXmUeZHo4dMPzBVFavi3iq5F8U2GigfFXXkcY8XUqG7
    +EwUnoB68qAhl9bApL5chb55sFclTvN3mflQk93Y3Eb93m0FWyqq6PPolCkw
X-ME-Proxy: <xmx:GYUia0ijzDQrfobUA9gVjCKqlsRolK4r0VCv-MYGPveTLYqPFIrY9w>
    <xmx:GYUia2drdfkEdm5NMo6KEtZm3JC7mleYtiuxEqk_hfVydTSpWkA5gA>
    <xmx:GYUia7qSB1nffwGT8Xj8vzvBJuSV2LXlb574BbCpcv9eoubhqhfdnw>
    <xmx:GYUia7Cob83NfL-9dTkjeOklpKSnUV4pD_A0HShNvbU_aXO4-9E6lQ>
    <xmx:GYUiaw4X4HnbNcxUXflJi8NwrinV3IlN7JYDfToyhpx6VRhU8pbI_0gO>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 07:33:29 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Wolfgang Faust <contrib-git@wolfgangfaust.com>,  git@vger.kernel.org
Subject: Re: [PATCH v2] doc: document gc.auto fallback for maintenance.auto
In-Reply-To: <ayJO3_q6dfaVtBwp@pks.im> (Patrick Steinhardt's message of "Wed,
	16 Dec 2026 09:42:07 +0100")
References: <7f4a7cfc-efbe-4652-8421-8db6dc4f6023@slotsi03m44>
	<eedebc2f-cde0-4eb9-902e-e75f81ae0da8@slotsi03m44>
	<ayJO3_q6dfaVtBwp@pks.im>
Date: Wed, 16 Dec 2026 21:33:28 +0900
Message-ID: <xmqq8q1pz9pj.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Patrick Steinhardt <ps@pks.im> writes:

> On Tue, Dec 15, 2026 at 08:58:10PM -0800, Wolfgang Faust wrote:
>
> Please make sure to reply to review feedback directly so that it becomes
> easy to see whether you're going to address the feedback. And it ensures
> human interactions on the mailing list, which is something that we value
> quite a bit nowadays.

Wolfgang, just to avoid any misunderstanding, Patrick does not mean that
this second iteration patch message you sent should be a direct reply to
his review message.

What an author is supposed to do is

 (1) Send out the initial round.

 (2) Receive each review message, which would start a discussion.
     Engage in the discussion, with e-mail exchanges on this mailing
     list, to arrive at an agreement between the reviewer(s) and the
     author on what the second round should look like.

 (3) Send out the second round, which should match the agreement of (2),
     as a reply to (1).  Go back to (2) and lather, rinse and repeat.

See Documentation/MyFirstContribution.adoc ("Responding to Reviews").

> Also, it would have been great to add a range-diff so that I can see
> what has changed compared to the previous version. Like this I have to
> manually compare the two versions to figure out what's changed.

Amen.

> Okay, so the only change here is that you now explicitly say "automatic
> maintenance" instead of just "maintenance". With that change I'm happy
> with this version.
>
> Thanks!

Thanks, both, for writing and reviewing.
