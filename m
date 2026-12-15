Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797329045;
	b=5npyrZgPPhO03W5GcSC3ekMf98wvj5aV72IBr9CX/p8MAQSGC3i0X4J5ryoF9RaXUBOp
	 f0TybfqezMxCEl9hdAZYMOE0HNYufqZF8921yM8Bv7nNzjyDatIatIQ0temEmvj9YFTiu
	 5vbaOn7omqQ4epfPz7yfBV+n45YhcL5cXm/WY8VRy2G/kF28E74Ehs26kP+HFLlN8qjc3
	 2AzFybroMA69xEuv5p9ik3h55m3jGNM1xVCfGzfvUJwmM6e5MN0aAeYXQgPg5+f3qssJT
	 LcsReDnu+kQu1JL80GrEVyRaHRUc6I+QmaIqhia0ZQX7OSI4LnqkNiKE6Rp7pSTN86g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797329045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/sLqCK6Mcb/nzTM56OxxI6fcgIuW5aUUycYH0QwbONQ=;
	b=pK5YDN1f1f8x3sJPsAIInNzZFXXvN/RQNgRzjWX9OdiVUUEEGyXs9DT1sx6qNZJ4f461
	 qCela5OyIB/9VqXnYcjHU26nAtmgHuZjAzR4bI3QKZEIcbD4IMzy+OYvQzlJWjytKlM1i
	 abjH2q44fKcjk2lSDKBKE3lwCnZbwe9wDVI0RtkZofrXO3La7JwHg+t9q6OItuX59LIjJ
	 kQkAiA7Joo+Q+yId31YFA6xiL56POQ0J4M7yiJJLkJUdHnh2it0a9hi5+VPPIxAiOLJcC
	 PU+74VZLDLKo+HBaQdRPfV2ks6aruMvvh38dt4R9QCa+FjH573UpzexAgKE4ZJChW8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNhUN0lF;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39D74606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:04:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39D74606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NNhUN0lF
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c5588e01920so165330366b.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:04:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797329044; x=1797933844; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/sLqCK6Mcb/nzTM56OxxI6fcgIuW5aUUycYH0QwbONQ=;
        b=NNhUN0lFN3UYxrdjIbsoCzz7Eq88fYvaouwO1Z9T6g50RClsC/Sz48SqViTlc4utfV
         eEdNpumWjMdyOiU8aK/KnsC8uf2i+/gGgT4GUrr1E0wBXpvzWSpz9KBHSNtXxtR77ZRJ
         l+2GdHNIj0Sv9X1CKQ+UI2VeB+TsJvqOCKdkVNHVg5qbjUIbjK3f2jlepr32eUC92D9V
         moCXjg5+QxZPIC9gtp40gchYzI1sTvCfA/YMmigG6SR4Fl3R3FMFs5r2klqUnYfZ++0i
         K64KgLKQg49IVc4eqXi5s9A2IxCRoRa0YTDOLG6nRqdrYv0sagr//25TJMv7hSsWFaKV
         7yCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797329044; x=1797933844;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/sLqCK6Mcb/nzTM56OxxI6fcgIuW5aUUycYH0QwbONQ=;
        b=z07fBhOb6jQSRDJCDlhcu7YUlmQyyt2sA/KqpSPGroxH/Rwzlsfs4SzJp1nHoS/JAf
         ndVizz/FjIKO+CCBbAhQC+MmxXxdJGFa+Mg+AVn1zG0+XFT6bnb6FkaiCPGVcNEd29sJ
         EXe4nlvBdQqH6WKRpUx/VXG3sfIK2gM7WlewJr2kozgFKMCFYviy9r1WWkQLFUC7EQ0E
         DoIOmz4GAlrtYFkz6eookHJJGdppMVVe52N0so7Gd/zBMpCNeGVrFCc4xqMfRqnee5z2
         h8GntS3RtmANci6iQS/B1H/9lLhZ9Kfg7/RWJsnKuohLZS4W247/Ikz+2CBUrqVhOb/q
         pPfA==
X-Forwarded-Encrypted: i=1; AL+hErEzp6GRX/fCJjmh6/ExNpFkLqEswhdkIyrOKILiKlZuofuZBZnLEoyH2UfGmhK6cDSmm60=@vger.kernel.org
X-Gm-Message-State: AB4q+uFtKRQ5AOFCDRHRJaOhAK53+JjGvYMTyDTc0Tww9rABXh1vjFIn
	XYtsMFzP0xfypG/Fed5jOadUzGPjislHF7CC4WR2UoPsHXb4WxCjRT9/iF8JpgJe
X-Gm-Gg: AZFdTZcKxCAHBoUqZ+aS5hRhfSWUabcJ7XLrDc3PKnRpdL58vWVg+PS0Ig1+yXHpMcd
	hh/qiuoFyri73kilBwOF1M/X1yA4rPrN5/K7+ypADt1gTvfUmms3p0R6Dqp56mfknSXIDD2AM9C
	R0VmVyLhU+XHRQ0XR90rbhrwYgYp3Owtinm9Ofj6fr7XPEKE1IRvVlXUTsuM53zwx1wCBnmF6JS
	09ZAUB9m+FSAYGO+yVhBBZ6c8bT/bL9XcCzdoJA1KQEwm7vLzwfSIUrXbwfRwvmw21Dyzt/UDlx
	UWxKjpuPPMOe30yKZDuOpTy4L3fWRBInt/YkuedgNldg/uqG4VLHxJzQGHNPpKxVa5VouR67hN0
	nK7TwQUxNMVSuNIrR5jCUxaUzUGYVTifqRF7mUJR+7Ne++7u/eXTV6i2IEwyrI7NT3NjlF2R8YD
	eRoO/rHJ3sjsVRPgH8ngBo867K6ogOQOOJfh3t1hqYHe+yVKmbPXv8JVPh26MDhYuw8LRNoScZV
	mS+VhS7YjZkiRaB8v1fir3xZyOh9K8GTKVJO+g6pirlgGJSFfGuAE/u+J614RXZ7Yt0JJwjdw40
	pe3d70Sa/gliYG04Qe/b4/iIVOMXfxtoEMtNCMSWx962uW0vuCsjSOqSFlvyVIouS+uphaY97z9
	4eSZpF1ctqDfx0AgtpAuF7tk=
X-Received: by 2002:a17:907:c603:10b0:c52:6c3a:58f2 with SMTP id a640c23a62f3a-c564b2da1d9mr92296566b.7.1797329043512;
        Tue, 15 Dec 2026 02:04:03 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d30a7sm39553766b.68.2026.12.15.02.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:04:03 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: "D. Ben Knoble" <ben.knoble@gmail.com>,
	Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
	Phillip Wood <phillip.wood123@gmail.com>,
	Jasper Mayone <me@jaspermayone.com>,
	Tuomas Ahola <taahol@utu.fi>
Subject: Re: [PATCH v9 2/4] branch: let delete_branches() name where a branch landed
Date: Tue, 15 Dec 2026 11:04:01 +0100
Message-ID: <20261215100401.3405-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.373.g010a217769
In-Reply-To: <xmqqse05n2oe.fsf@gitster.g>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com> <pull.2425.v9.git.git.1795184664.gitgitgadget@gmail.com> <c4513f9ec1315c34b7a75b95bf50bba59043c274.1795184664.git.gitgitgadget@gmail.com> <xmqqeccfpacc.fsf@gitster.g> <CALnO6CB1pj5D=kUi59w_O=kFQmGtAgLxekka_q39Y5ShcNMF3Q@mail.gmail.com> <xmqqse05n2oe.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I see this approach in subsequent versions, but: doesn't this mean we
> > print "deleted…" before actually carrying out the delete?
> [...]
> That certainly is a thought.  As long as we do not die() for reasons
> that we can anticipate ourselves and end up not removing, I am actually
> OK if we said "removed" before we remove.

In v12 the branches are deleted first, and "Deleted branch" is only
printed for a branch that is gone by then. What comes after the message
is the removal of the branch's configuration, which is the order the
code on master already has. So nothing is reported before it has
happened.


Harald
