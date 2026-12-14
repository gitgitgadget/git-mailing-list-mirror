Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797242565;
	b=NhQUcZszWDJgo3/h5/ROtqlKIaXbGhASZpEUJyNS7lLRIMeClcWqftngMY2kiYZFro7F
	 /XFnMwq44UibqIhD3j/VLUGfbj//vgNpUkIs8C/soOosaIeX/lHU6imL55PQvaoCL/VIa
	 kTksICeFLFu4ynNG5tNjx9ILWmYrd0Ye5cbuTgLrrX/NjAlCMMAhBU55SDM2wj0SaoxUL
	 1FWhQakTPzoWkHCRwrJEjb5rloNunP+SR1kLWCNQzhdwvxawczUa49Fa9EwK0aDQxBzVO
	 v2G6wpgh2argF1InvUa/j4Y5CBhKoZwqeTmFgr5xEc8jP8VZ2Yx16y4iwTH7mHfIL8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797242565;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B9KkDKlFpx2L3JZO4zBj6kJoQX6gp6xmP30qsuvW0KM=;
	b=Z49iUipWax9JZH3LM0DqACYc++dNHtXgqk2oqrGpAQVXAIJEi7PQGVSK40p3snIKLQ55
	 bi/zRv11iO0OLrNkmtF6gipqJtMRbSa7PDoGRJwtrLzv8F2RMaPj/HMkEw22o3ne8J/GG
	 otGZ4Hu/HNmGh03Vy3xHRV/aD6UX0rTQRy/RtMgm2IVGeW6UxoxPGLxqOXkOcLM5d4l5b
	 zXEqQxP2/X8tp7cY8n+wYONWnsJIcF4bXbpLXkdycTPRUwSGMAZfGhtAJCWorxq7nfRBw
	 p1xJSRty5HNm436+qm3YaewNSqiqGT68XVxcWuedL5aUgjQ5gb2+PSVR2GANf84kZiw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MI4rNCTB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hiig8d2H;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB97606A339
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:02:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB97606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MI4rNCTB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hiig8d2H
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 1FDCFEC0227
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 05:02:44 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 14 Dec 2026 05:02:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797242564; x=1797328964; bh=B9KkDKlFpx
	2L3JZO4zBj6kJoQX6gp6xmP30qsuvW0KM=; b=MI4rNCTBiXuV8BXpY3sQ53to48
	S9M1K1b6tSRQPc2cZD39VENGiH3eXRwvJ1jdW58pYO4EXBHHGWVd/mVv/LmJuX8i
	agtOsF59nSWyFxDpu6sigESvfhyf+aKwTQIaykXSMkbX5LaIVOMfibdInnAT/FXs
	7OlduaOYXvlJFuHCuKpDLgfzIgVwbvqL2G3+i4U4DzZxK85h/Mo4kqoCdx1RWf1T
	MvZ/mlBDjzPzoYpqBfv2UqRnvXYeiyBcEBOVtPHkEvLh1lkjLhCWVca4ObgOVMVt
	u3jfyDwyi/q07AOP6jrNSjPGLNy05Ixv2v/M1noAx0RXaHAAK09oq3/O8n6Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797242564; x=1797328964; bh=B9KkDKlFpx2L3JZO4zBj6kJoQX6gp6xmP30
	qsuvW0KM=; b=Hiig8d2HQUfu9USBH9ba2Dx3p/iY4JY6zOBStzFCpwTLv4pZsy8
	HhjmyL6EKk4EDhS+WIjam+657U3f6aZw7CcKKdXK0TjnHb4DTYs3OB2FaW5lK+kp
	VT+X1fYGP/1+lxwOXjCyhW1canu8fu/E7n6mD1FE0u+E3ecGFVqa5lxc4w28m7rb
	vB5j1HZcDs4/p8kor+FyER9nvivAK+Hz/2I94HSoThEWj/tqcawydDkMLAz6iihG
	7HO9LteAWFbavad0Pp3XTJlcrkQpv0hbNqNydalD+ePy7jl7Cd9uYyteXqc5h/NB
	TSmWAM93x/RjDaUSZrvUub9FMG33eQLi7JA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797242564; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:GhfFheZ6bTTL1W5D4onFqCE2B4PtkbM501lbgddAXwTiniR
	Doom3zMv+LAsFkeOdew5gLQgW+3+TWDKJWGfHMiFbdlgDUrQ+OOGlisuAm3LWB48
	CnGnkSKp3DWKWVB9DmaRQH5X6NyjzwdYlqz8hpxIE3pE3Fa9GfjTxdAA+UyPYCcv
	0O9bSKJrceAvIoiyR2l7uPaxQ3m7hJBxzmpKYzE0i3n9nhgW/ha62mAiqoZrCoQS
	1emchARxQ5NUkf8mCbKRkXvItcBSUnt9nYmfoYE0e/uqkn1hgojbcjgnKbMdCVP7
	y0yKQbqJDrAHoOo21RhnRY4objDUv0BNtI4C0HA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:uHRHJQWd+zpCvBByYkUdHoeKM1YO07+FnS5FwZD4NZE=:i8PksifXROPP48gyGqGWmpnU5yPPpPbRFOMok1qDpzc=;
X-ME-Sender: <xms:w74fa0ygiU2kS1u947OQQyerlwrD9vGhf6cktYjMlUZswBF6eWuq5w>
    <xme:w74fa7_JHk929Ir_dRtYhI03Pg-XPzKLbxKd99T2I_XkxI1KzljPFPjH02pLBXBEf
    ZVJOJr_YvLKjN_zYMhv7rOVZqkU2x0e9BmRp-kd-9BJNLsDGb4QTOA>
X-ME-Received: <xmr:w74fawLbNEDWXETh9fHjwWvvK9C5iJMk4HuCQnsp_pdXrwmYbz6x1g>
X-ME-Proxy-Cause: dmFkZTGSv9YNmScy4F6X0s95EfeRiLtY/1fEoD6ZRLcL5jnpORTxxwmHztFbbTNSaS0BxS
    B0dc0cSxYQieN0qtGoT4dx7tEvQI5czQ5EMPth9zzJB5PoHMv3NNTj2+G03AelqpeAoHU+
    Wow9vPkbdNCvFHEWq2TLmePorlc0L5SGFlBlH7jwiyER/gBOIW3bnAS3ixn5lwr4akgRvF
    P8Z5w3FnTpc1N49iw/aGwnPstemGv1ALgbCwfrD6HTx5r7+00snF1tJfW7DzFzxY9SUnje
    NcPKO9G4zEMiHksN5YnaujphE4itIxaBzFJ+z3Eh7oowLFTDeQH1KvloTOKiML8Rlsh/Yp
    ms1b1Maq8xs/z7u0C3aQuysVOEUmCVuYqF3PJs0GYO6huCleou6O0SrQXsA7tD0HJStUor
    0lePicvDvM40qI4HlUPo+UuZaqpOxkFno1St9g8k1efn11nHHXjMVZ5jWQ1ruHM25zGk8w
    JYGMzEu9KTvVDzT/clbaJiXtn3UcCQjNooHmdMtV33+BVWQO2chqY5PLFJ2xrr5t3FffRI
    klryx3KuXAZSSmRNN0foBYYPxbmwydzJ0u9np/BtXb8BNtwOT145cAp8Vmtsreo2t34dlR
    +W27mZLjWUU/L6gC6+AkO8mfB94HkxuRNDJ9OhvWRxxCE2GB+t4CEm5Yl7bg
X-ME-Proxy: <xmx:w74fa5d7ClncA4tvqIJAMlrgv6OY-Mh99Xt-m9PdSoAwF4sZmiVdpw>
    <xmx:w74fa38YKpxUHk0PjnOTKoydJxBW_KiRnXZ8f5QC8h7H2o6OYkn58g>
    <xmx:w74fa-qmMpYsLQiG4CuT9RBG_ORx-TpHTNcYYU3P6SqU9JAshR-5Gg>
    <xmx:w74fa0DER08YfcCvs8O7dU-aQnbDUxP0FL2aCRT72NSxfnzssV_7Yg>
    <xmx:xL4fa6dcYM2_yB4IIOQx5Qs20DA0hEoFzBwsnWRlz6ISfh8UJ-LF-WUL>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 05:02:42 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e9b205cb (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 10:02:40 +0000 (UTC)
Date: Mon, 14 Dec 2026 11:02:33 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Daniel Zoghalchali <daniel@latchkey.dev>,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>,
	Junio C Hamano <gitster@pobox.com>, git@vger.kernel.org,
	Alessio Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v3] pack-objects: handle missing objects when excluding
 promisor objects
Message-ID: <ax--uWKFpUtFygzw@pks.im>
References: <20261027-b4-pks-pack-objects-repack-links-with-missing-objects-v1-1-f50f90651274@pks.im>
 <20261207-b4-pks-pack-objects-repack-links-with-missing-objects-v3-1-24e4fda3fa90@pks.im>
 <59ddd5ff-5830-493f-a996-637394ce1959@gmail.com>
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
In-Reply-To: <59ddd5ff-5830-493f-a996-637394ce1959@gmail.com>

On Sun, Dec 13, 2026 at 12:45:16PM +0530, Kaartic Sivaraam wrote:
> On 12/7/26 12:07, Patrick Steinhardt wrote:
> > diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
> > index ca3a891dfbc..33dfd7962e5 100644
> > --- a/builtin/pack-objects.c
> > +++ b/builtin/pack-objects.c
> > @@ -5084,8 +5084,17 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
> >   		.source_infop = &source_info,
> >   	};
> > -	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info, 0))
> > -		BUG("should_include_obj should only be called on existing objects");
> > +	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
> > +					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
> 
> The return value of odb_read_object_info_extended() is a value of 'enum
> odb_read_status'. Since the enum has two non-zero possibilities,
> ODB_READ_ERROR and ODB_READ_NOT_FOUND, I wonder if we want to 'return 0'
> only for the ODB_READ_NOT_FOUND case?
> 
> I could understand the previous code didn't distinguish amongst them either
> but it was failing with 'BUG:' message. So, I wanted to double check we're
> not accidentally skipping for corrupt cases also.
> 
> Correct me in case I misunderstood something.

Hmm, yeah, I guess we can. How about something like this?

diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
index 33dfd7962e5..44bdd3dcf4b 100644
--- a/builtin/pack-objects.c
+++ b/builtin/pack-objects.c
@@ -5084,8 +5084,12 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
 		.source_infop = &source_info,
 	};
 
-	if (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
-					  OBJECT_INFO_SKIP_FETCH_OBJECT)) {
+	switch (odb_read_object_info_extended(the_repository->objects, &obj->oid, &info,
+					      OBJECT_INFO_SKIP_FETCH_OBJECT)) {
+	case 0:
+		return source_info.source->type != ODB_SOURCE_PACKED ||
+			!source_info.u.packed.pack->pack_promisor;
+	case ODB_READ_NOT_FOUND:
 		/*
 		 * When an object cannot be found we treat it the same as a
 		 * promisor object and exclude it from the pack. It's likely to
@@ -5093,9 +5097,9 @@ static int is_not_in_promisor_pack_obj(struct object *obj, void *data UNUSED)
 		 * missing object anyway.
 		 */
 		return 0;
+	default:
+		die(_("could not read object %s"), oid_to_hex(&obj->oid));
 	}
-
-	return source_info.source->type != ODB_SOURCE_PACKED || !source_info.u.packed.pack->pack_promisor;
 }
 
 static int is_not_in_promisor_pack(struct commit *commit, void *data) {

> > diff --git a/t/t5616-partial-clone.sh b/t/t5616-partial-clone.sh
> > index 7cc6f58a31f..97a72e161ce 100755
> > --- a/t/t5616-partial-clone.sh
> > +++ b/t/t5616-partial-clone.sh
> > @@ -747,6 +747,61 @@ test_expect_success 'after fetching descendants of non-promisor commits, gc work
> >   	git -C partial gc --prune=now
> >
> > [ ... snip ...]
> > +
> > +test_expect_success 'repacking local links tolerates missing trees of promisor commits' '
> > +	test_when_finished "rm -rf source target" &&
> > +
> > +	git init source &&
> > +	test_commit_bulk -C source 4 &&
> > +	git -C source config set uploadpack.allowFilter true &&
> > +	git -C source config set uploadpack.allowAnySHA1InWant true &&
> > +	COMMIT=$(git -C source rev-parse main~1) &&
> > +
> > +	# Fetch a single commit as a non-promisor object, then unshallow it
> > +	# with a filter that omits trees. The commits below the former
> > +	# shallow boundary are now promisor objects whose trees are missing.
> > +	git init target &&
> > +	git -C target remote add origin "file://$(pwd)/source" &&
> 
> Nit: I wonder if it is worth extracting the above setup steps into a helper
> function since both tests use the same steps.

Sure, can do.

> > +	git -C target fetch --no-tags --depth=1 origin "+$COMMIT:refs/remotes/origin/main" &&
> > +	git -C target fetch --no-tags --filter=tree:0 --unshallow origin "+$COMMIT:refs/remotes/origin/main" &&
> > +	test_path_is_missing target/.git/shallow &&
> > +
> > +	# Fetching a descendant of the local non-promisor commit causes
> > +	# index-pack to repack that commit into a promisor pack. The revision
> > +	# walk must not die when it reaches the missing trees of the promisor
> > +	# commits below it.
> > +	git -C target fetch --no-tags --filter=tree:0 origin +refs/heads/main:refs/remotes/origin/main &&
> > +	git -C target rev-parse --verify refs/remotes/origin/main &&
> 
> Do we want to verify the lookup against the source repo just like the looped
> test above this did?

Likewise, will do.

Patrick
