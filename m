Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797403929;
	b=Wswx0A6mwAVt1uUXIV8h9QmHpDedQZ3Al1yFGFV4fXCItXme09jSM1SBk1hHOG+VIRKq
	 mY1Y6cZYIWrifStwsg5AA/+lCwQSZnLnOhJeAF0GjRrjIKBlAGu/KKf6t7N21mRYlDMxY
	 k4oMbRdhb0RWpETXHdlqwMQ3FgEbTInq35Ib+GK5Ac6oP7ypkkDLMLKciUq64D6FoCect
	 suWBHPfzvm9pRKq3YtU3fKFBbSdsyj7KMAkIqbacUMT6B5L/yNWag0GKpHtXQDNXrBZx9
	 hcio2eKBxxlbveAmjOy3LJ2/hziNMiGcHA969c25nsNzk+9j9HS3fdReZr4ISMd+fyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797403929;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5gB9XOB/H9SPpcgc8QGyhPD8A0mpcWDrQVpuv+hRf+8=;
	b=eHKK5HlhgaNBQiAg7FD+sx82uuQIeXVj5Lw5mL5DsRbk39Fsj6dUawcj13G6MkJuYryt
	 G9U1V4KFwfMyYne2Umbx9CQOcYq8ZMsWyxyifwYYhZPiRdxvCJxZfJANMpcxqYKUXm7Af
	 VblTlCfVLsuMP7nIifcQ0KYwsr7PzrIGwZevVV50WeoS1SkcIg94B151R29ln6G5lyB8n
	 REW8EIBMT95gFz23ow3ub0LWFGdOTG6M2PwTDydBYzjAVJ9i77M0hwSjoUhwiSMJEveL6
	 9IRJpyqfzb6qGKqtyBRkyCw4+Y2IqOwKpKW+M63P+rkaIZnYL0BVVvze+rccyciBwAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rA42XMEX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OUr5RwSp;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64183606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64183606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rA42XMEX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OUr5RwSp
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 6EDB97A012B
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 01:52:07 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Wed, 16 Dec 2026 01:52:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797403927; x=1797490327; bh=5gB9XOB/H9
	SPpcgc8QGyhPD8A0mpcWDrQVpuv+hRf+8=; b=rA42XMEX9Uv7irbEve7Ux40ivI
	2g1BGz7sWwhdBfpVm5SaCs8o9Y5Yfh2/tP+qAXPrtJ0bDuiAxGh5MxBcfnuM9TMP
	V0eKeli4pkTKE7LN1DMvG3Ik8q53dZzrSkx1qpqoq7jmqdstWjCP+wTvfl6gfTzs
	t6uTcRYu2LCWb9IGA6Pw4DvpztWuXNkaHcjmM/60tQM3RKJ/fIHehK5Nw2lxU/N1
	SzTlAGuLND41tMi0SVZPbZeraSyJeftkyTGp8sKIn4JM6duA9rH1fR3Z/CJz3XYr
	b6lsQL5T+w0h6B+crr9Pxfx6aovS6eTFHOjTBhqfZBR+j0Gj2G77vd9gPBDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797403927; x=1797490327; bh=5gB9XOB/H9SPpcgc8QGyhPD8A0mpcWDrQVp
	uv+hRf+8=; b=OUr5RwSpV0CALLQkaali6cDz69Xw9RmS6VS2+E/VJAsDTn6QZ5P
	8MHz474abj5aC+Ixq2ookh1ubcZ8nGlVZXK+uK3DFbvL1qo2bwNmWMBBihAk414f
	Q5zglfbtRhvqaGhTSktTrgp/g3J26zUXqONb2WdLrmNLZY4ZDw9mkr2fIqlor/nM
	ZM0UlMf8Mx2OQh1wqSDsQ/FnVPpmRaJEfSWtzyCcxt2NglL6cwt6OKcOVvht54VB
	lJkaX/v4u5x7DZzwAHdsTlKwn+zoLBUE/D+AqorgSzYDHUL6D21furY9EE84g2ex
	jBYKzWSvq++0TnEecb8Bn8p7Vti45fKh1Vw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797403927; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IWdKeIHkPVu6fu6q7VADMopTaXCJqh6yNaC4/geLZOVgQf3
	S3My29fljWdeL+7hIBEwp/LY+IHB8oZUQUuaRnWEsrakrV0i9ZxiiCTfjOEk2KSe
	KUf3F6o7zC8p4xtHRaI6GvE0oiiEtbyarFupKAAywBUO8WKCrpWi2/gEJj1E7Rj1
	jUOChGd9BAFc9v0XIo3JbOHDkrfHvaSFRVQBIDtS7vrO00Y5782hKlAPZvReud+f
	JWfjAmpR2IKzP6+blcozvxkRRejXexSr3/kZPbgTQ3FnLNYZAP4tV4vjzyA9dP2q
	CebYxADTgsNTgVZ08ZTWcVRX4DF8FnSgZtcnsxg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Y4BXZd9uKp0TkyjyaVe985Fb5LajQcmh38XyiLIVIH8=:q3OVr3X+GAqHt1w6xvEeOlxaOyzhVnTfmFJ1q6XCNHc=;
X-ME-Sender: <xms:FjUia2vCgAekZV7IvN3OA8DKV20YdswrR1_LM2GLfVPIP3pTZ6sQow>
    <xme:FjUiayXQTwCJlY5PEJLQALEWOa-E49mDcg78z5PhBQMHRpf0Nr8sXdaTXAOYgWUs3
    bve9fMTr6HmdKoMQmQPku0Pkl_yWX7R_jdwcSt_cykF60yOXowkNHQ>
X-ME-Received: <xmr:FjUia6FwK3LQjZEGfFvE7K2Fs1kBemUK5Bw1YR6mn94w33GyLYBUEaXUzPXobtPEe0KWEyb33KJrgmi3sk3VFYkP5BBNFhGlaw>
X-ME-Proxy-Cause: dmFkZTGywHYMRu2ARrw/Bhy6SlFLniw9kNrd1SeJ1kYsuMzh3g7JkuWE4LzPdc4I7u9X39
    cH6l3JV9pRHqWS5ksGDOo+GNsZaQj+ZKJjORQAvBeFWIRRPRIpdnW7PlkcPHB+hwgOaz7s
    jE2mW5tRz5bqHH6gR2bpZ3DaR+mOxdLnsAkXTWgK0xA2v3mJH38ljI7vE750QkiTjxoonR
    CSbz8uOKDSRgUr4p2ifYHsD2I1Sf2fGplRuPmD1UrVf0ngoyrHzv/1FKlEpEIwEgxA4/54
    O9ERjq/Zw62HAIxpHUS/v9x/eje0d9VWsBJoJTO4rW0jkBqD4p6iZMxSkSBB8JbTK5ylog
    /UO4xeqmnDThB1JzJxyCtrOhoFK2u+3ENRpU1mufeya6qAJfOW2dtjso11+dCAnd6hLh1F
    grIoqMB/EoKFhPDCZstpzMqVj2UpYab2wHRG8N83otHvlt0A4DX5ILqsU93a2XUszWBzXy
    6vu9o9WutIr3tEqO+HdQFBzyAclIFQL4F2A+9fWLoFkMQaPy/Ce7YlXJyv9/uRHEMAc//R
    ZgsoaQEl2as+VqGuwbaCxzDolxJfcPRdguhic57aTiozWizAcsIf0SmGEzzIEQtP2Nk0Rd
    r6oXc34u0E0yKp3nB2pl3ucahfDzAN6Gbz4/WxUU+oy1cBJ/goI8f6GHY/+g
X-ME-Proxy: <xmx:FjUia83EvJtYIiYzquZGtNshNe0z_IwtD2Etyg3gR9fBLd_JRivn4w>
    <xmx:FjUia0O2QVBI-NikHfTd1xHG-3YpUXpECHA0ZKUyaT44vyPs5Rb4Nw>
    <xmx:FjUiaz4me1n7EyW4SK6v2aK8FPqNWT4bGO0Yg1vcziHUiT6ZEWhC8A>
    <xmx:FjUia21ELBkIcYLFVjw2zofytrTpe4otCXNa6IYvvbqAB1nOjif4BA>
    <xmx:FzUiaww6VBBmabwtvsOjyv_NAvYCpSdxTP-KMuOY5j1nYVxsFraUrqX9>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 01:52:06 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toon Claes <toon@iotcl.com>
Cc: git@vger.kernel.org,  "brian m. carlson" <sandals@crustytoothpaste.net>,
  Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v4 1/2] setup: follow last value of "feature.experimental"
In-Reply-To: <xmqq1p7i2qre.fsf@gitster.g> (Junio C. Hamano's message of "Wed,
	16 Dec 2026 06:11:33 +0900")
References: <20261215-toon-init-experimental-sha256-v4-0-78836556858f@iotcl.com>
	<20261215-toon-init-experimental-sha256-v4-1-78836556858f@iotcl.com>
	<xmqq1p7i2qre.fsf@gitster.g>
Date: Wed, 16 Dec 2026 15:52:04 +0900
Message-ID: <xmqqy09pzpij.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

>> +	/*
>> +	 * Apply the defaults of "feature.experimental" only after all config
>> +	 * has been read, so that the last value of "feature.experimental"
>> +	 * wins. When enabled, it changes these defaults:
>> +	 *
>> +	 *   - The reftable format is used for new repositories, unless
>> +	 *     "init.defaultRefStorageFormat" is set.
>> +	 */
>> +	if (cfg.experimental) {
>> +		if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
>> +			cfg.ref_storage_format = REF_STORAGE_FORMAT_REFTABLE;
>> +	}
>
> OK.  cfg.ref_storage_format immediately records the selection made when
> init.defaultRefStorageFormat is seen, but is not touched at all at the
> time when feature.experimental is seen.  After we read everything, we
> let the setting go through the final tweaking.
>
> If cfg.ref_storage_format is still REF_STORAGE_FORMAT_UNKNOWN here, and
> if we did not see cfg.experimental set, what should happen?  Shouldn't
> we be flipping cfg.ref_storage_format from UNKNOWN to FILES here?  Or
> does "ahh, after all these settings dance, still nobody has set the
> value yet?  then let's use the hardcoded default" happen sometime after
> this point?

Answering myself, the answer is the latter.

Because the command line option, environment variables, and
repo_fmt->version have already been taken care of as the potential
sources to set the ref_storage_format variable before we even consider
the value in cfg.ref_storage_format, we could switch the above to

	if (cfg.ref_storage_format == REF_STORAGE_FORMAT_UNKNOWN)
		cfg.ref_storage_format = (cfg.experimental
				? REF_STORAGE_FORMAT_REFTABLE
				: REF_STORAGE_FORMAT_DEFAULT);

without breaking anything (WITH_BREAKING_CHANGES chooses between files
and reftable appropriately whenever we say FORMAT_DEFAULT).

But it probably is a more sensible thing to keep the logic as posted,
because repository_format_configure() has the final "else" clause to
deal with "oh, nobody still has said anything to decide the format yet?
then we use the hardcoded default"

	} else if (cfg.ref_storage_format != REF_STORAGE_FORMAT_UNKNOWN) {
		ref_storage_format = cfg.ref_storage_format;
		ref_storage_payload = cfg.ref_storage_payload;
		cfg.ref_storage_payload = NULL;
	} else {
		ref_storage_format = REF_STORAGE_FORMAT_DEFAULT;
	}

So leaving cfg.ref_storage_format UNKNOWN would allow us to add yet
another "else if" clause before that in the future.  The suggested
update above that my earlier question implied would close the door to
doing so.
