Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797855987;
	b=sI7c+jnS7BEFGfzqsvf85QWmAZpBDqD7XK0zz4JQDON4AD0LixuAYCv8tgXr+Gon+SET
	 7VQo2rCtYuH8/ABCLQskLLGQl2xDdMcJslNNxYBQSoKX4fUWrKk1Bhan/7fLd328QmhI4
	 n0ANtMvz2XxU3RPZU6iPd4UcnzW8yy2Jj7BGuYP4rUh4igE7Sx2bY9xC3anXSGSy7a9c0
	 u7qqah2wOIugNGmALJEBLrU2//a5dLRHp5713w+Zzm8yWXkajWNqWLVunk2WjFjLyzSIo
	 lIBRMMTJNKd2gU9rxATL8kf4VEGv3xzcxTEARpX/edsOJUDlS3HPjICLIQWeSlOFCiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797855987;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aFD3csnjYoWWo/qoqbCIpImRD4LXY5QCXZYyZ2p8H3Y=;
	b=WeZa/+YD5G0QrHhaa5wcijoWRpg/5+pz8bV9ZfJtahaBUy0eVS7PV91v4MN9HP+tR1NA
	 vBmXdRIO5poZNojspUIV86H6/zBF2ZPH6iXR2axxeR0eSPqISHNPPEK/40Uagyd8zhLEH
	 gmmy1Z5f+FbwgtR9RYiGQrEz6CSUUPzy1ygccWTHHM+L2XJIVuxCsFAwFH/A/DJYe0wkL
	 ju0dreZ/PohzIPWBhb1YeHpsdZFRZqH8dXxusrqfqlebTOikbMjok1/hF1e5qT8NIvZ0W
	 jb/tIQVp2AvqnZWhVsWmQ9H9XuKrVWk6FwPkgaUt1hmd++U7ronkjwSjkbl1Rhqczmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=A5dp2esU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gMNfuTvu;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08837606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:26:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 08837606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=A5dp2esU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gMNfuTvu
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfout.stl.internal (Postfix) with ESMTP id 4B0351D00147
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:26:26 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Mon, 21 Dec 2026 07:26:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797855986; x=1797942386; bh=aFD3csnjYo
	WWo/qoqbCIpImRD4LXY5QCXZYyZ2p8H3Y=; b=A5dp2esUMY9QbGDNSLVNYLk4LF
	HHEStphIi2jpW13mpUoNZdtD9GegATXPzRt3jyfjOU8CEm2UmJGOyNc9CINRUhyG
	9boRa+BmJbLi0Biz5nGw5yEVVA90U54paqYXDJcihdwwMYtScKsiMpi8VsOwCP2T
	RJVRoRrKGwI3xn4sXblrwKFDTfW6II5Aq5x36Kl0S2/p/Xvapz2UJqdqXSgFRuQh
	Q/YmHMzG7zV4Gc/qSmH46X6l1K/2/IlLbKhaq/9Dv/OA9yTblfePbw8QQkYxvVEz
	IsUFoZFfmLP8K6OllAen1ljfqZSkfA7QH22nzq/M//LreDuyWRMiK60j0IMQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797855986; x=1797942386; bh=aFD3csnjYoWWo/qoqbCIpImRD4LXY5QCXZY
	yZ2p8H3Y=; b=gMNfuTvueWQou0KAaPB0MmKVBY43MTJsKIVaNHu7BE0rDWbtcNM
	zPZuoHrzJQLcUFMnnj+UsQk9Y6SCQzhTnnSZksJbplAo1YOV5egsD8G0JXuCWFDS
	bCVJx5uL8QkIXE+IR0S3g8oL+oFi4oOxU/ygovQIgCCX/4B4vOfuq51+YWXFC22/
	wi1roAfGes6TFrx73mCPv8tg50PIkbKjo3Snjakmxr3Gb8Fd6uP/pOsRRGTCbrDq
	ibqNvnIoKa5ahqJxb7zuaPWfdzlFM3UyXGtsmae2wIadkJZ3n9o6L1G7dmdGFmYu
	VyJgvbn0X9NzAYxE7qAjjv8CT4BenDeetvg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797855986; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BC4qnyUftEVmKN1l4b7+8n+gPuKB2zD5mH58K3b5oRcKCDJ
	h79VrC2oxgr1RJnsOBW15suBykXbssRUWXndCbKcFr8Yx/2NbB8GKthf51yaw5Aq
	SIy/jf4Rxl5TL2wJMHBU4IOlC8bKfXq2M2l1O+K3cH+O6X/WqF739UQ+PgEfVFCQ
	LRJppNydjfoa9iUfBbVkiZXrxQkXZK7/AyWIlI/DI64Z+CAxhmOkHdUE7yS1Q4cM
	d66sYJEuaBpsYZUZklSXNUS5yjr+d1mNL9kGBuMA5h/t7fOScYHGBwRxfX5vo6zx
	xzRICw6lqXBlxpArAPlsJUKqLYoEY5H0u/QzfVA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:hjWr8GGgT2AFtburb2xathUVSNVZ1aGDiNFQydMSFTk=:fJ1MqEOCUt9Hx/Ao7MY4gKkwdP+xXKA+xkEypFPRt4k=;
X-ME-Sender: <xms:8hopa7HXbmYVMIuJgACHd-jne_V7OC6t16KbDvEAqxkSjM4cEc2IlA>
    <xme:8hopa_WcVetQ5BdrAV9P7vjBHvqmZ2u6rE_T4WMZz6ShbMrfZ7c9SO6vqh70tuZQr
    sVv_hT8OIblfUCFpnfs1k9QMTeEQEUhp-Gu-n75WrtdkwkwNUvJR54>
X-ME-Received: <xmr:8hopayIAPrTJmbtsfXA46ptgvHnORGh_B17o1ybKRyiCIyDQRw3Fsg>
X-ME-Proxy-Cause: dmFkZTFggAzuQ+2rnQoqG+7obzR17qztRrqajUlwcn3kB8ZAQTE9ChPfZVZv8n0OxbSnv8
    K00gvzSRKscXqsEAaSSf7AvxSlhENs22XiSIKT4wn9E19nO6t7h1DmAT6dhRbIoapxK1g3
    wmp++JNOIQCeuwkaWCd5JUYEtIY7tgwqemQnawAQ5F7Zfa8LRIpJGvGUOMfDGltHIEmPWB
    RSpk1ZY3UXA3a8+U60ZvOZlc6kCQbzwa2ncK/4KHho60qDZBlgUbeLjXfndqlF7V5h3nTf
    AhxpCs+xlbV/pC5j2L43HeDAtBSnV1kyAXu+wCsCljoQIhttDfQmuX2UZdV6tHx/8FbuiK
    sIcdsFCSlC+StgORLEDL7yfoqbX0kblXqVq3OwVyKinhOffgMHrtdO/H5aphjPFGGBSprp
    feSnOHnUbjbcCcjbl8N2BnHkFeuuAsdY5d++wFA052fEiEgoe3zz/rYN9CMO7wP7T6/dFT
    K9/zlDgiwY4BwDAd3YlwzVEGQCn0dwbJvVm0gG0PiqBiA/YXp8jbhK2oZ+tLn5+Yi39DkF
    xcDFyVOWySReBcw0H9mAalE9VTak5wyPVGlj1v1AZciJhHrHVKA2/MO8HQFWlbWT27UJ2D
    GaSLXQxTdqR6Y0GPPD5AmI86Z9gs2/KIDVEF8whEsOKTaRVA9xe7Q1/R4f5w
X-ME-Proxy: <xmx:8hopa3-o_OZQ5U17DKyvNzINyAgvDmGC15g_ZNIqUtn9JMkxaiYbCA>
    <xmx:8hopa9INS336LXtwDTdmx6G_VGiFRa1RMl2kUGvHkQcmMkRrOxMrRQ>
    <xmx:8hopa0ncje9Cr2h3VlNivbMFEjMxtFIqXW9hSBzkdC7krnqoAApNiA>
    <xmx:8hopa5N0h1wP2WmDb_GsEjbsSmx4EUpRZJK3pdeWXwxY7GFBtjC4yw>
    <xmx:8hopa9rk824WJpK5eBnNLfjdwDQguKpAdtT08H83rX8vOjIHBJ3gMshw>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:26:25 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 89f58aac (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:26:24 +0000 (UTC)
Date: Mon, 21 Dec 2026 13:26:20 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Daniel Lockyer via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org, Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH v3] diff-delta: extend candidate matches 16 bytes at a
 time
Message-ID: <ayka7ErmZrsQ7T9l@pks.im>
References: <pull.2367.git.1797326987.gitgitgadget@gmail.com>
 <pull.2367.v3.git.1797609863263.gitgitgadget@gmail.com>
 <xmqq7bh6nml6.fsf@gitster.g>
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
In-Reply-To: <xmqq7bh6nml6.fsf@gitster.g>

On Sat, Dec 19, 2026 at 09:25:09AM +0900, Junio C Hamano wrote:
> "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com> writes:
> > diff --git a/diff-delta.c b/diff-delta.c
> > index 7cbedeb507..5eb3ac25ec 100644
> > --- a/diff-delta.c
> > +++ b/diff-delta.c
> > @@ -382,17 +397,18 @@ create_delta(const struct delta_index *index,
> >  				const unsigned char *ref = entry->ptr;
> >  				const unsigned char *src = data;
> >  				unsigned int ref_size = ref_top - ref;
> > +				size_t matched;
> > +
> >  				if (entry->val != val)
> >  					continue;
> >  				if (ref_size > top - src)
> >  					ref_size = top - src;
> >  				if (ref_size <= msize)
> >  					break;
> > -				while (ref_size-- && *src++ == *ref)
> > -					ref++;
> > -				if (msize < ref - entry->ptr) {
> > +				matched = match_length(src, ref, ref_size);
> > +				if (msize < matched) {
> >  					/* this is our best match so far */
> > -					msize = ref - entry->ptr;
> > +					msize = matched;
> >  					moff = entry->ptr - ref_data;
> >  					if (msize >= 4096) /* good enough */
> >  						break;
> 
> It looks like all nits from the previous iteration have been addressed.
> Let me queue this version and unless I hear otherwise let's mark the
> topic as ready for 'next'.

Yup, I'm happy with this version. Thanks!

Patrick
