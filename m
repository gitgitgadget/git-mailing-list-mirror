Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798037302;
	b=SvOu76BTuRDZEaWmoja70WaXXzpXp3NsoPb047IDYKB/52tLECZlTMb6Aih8IRgti6l2
	 PD+MUc2BzPCphxdnqaHrh6oLwGJYnP/mNOA64fyS1QgKdcILISaX6amU9LABfFKGx9Lfw
	 kyxEMbW5JNO6aYQEC9LrC1+PA1u+4Fwf91uCceX6r8gspsj9JMuxnG0nU8/HRqGeMTena
	 sfdviUlji4PKHaMGdXOwpX5n3GtljKdm30/Y5oXWlWtDuId93xviGy6yG7BDRmtuboeth
	 5Sb0wY90hJI9Ovh/8rZyjPjr/lhrfaIEvRURee5+aus5KbOE8lHgYSk74jufuGw1Fvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798037302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jrpOqohBw4YadK8Vx48x5MRU9SRnw7kJ7OoWnJ8tnI0=;
	b=XIZLrQQYbpvv3HkDytJUpijLYhBBfK1OdSsXP+fEP6yh0Yxacsel0HC3iAtN+xLHNVeF
	 lI2jflYwTeXVT49zedRo55mWFKONwQmIm35N23g4ArrDw0zSDlIJjrLAQZOb/Jf2kd9pA
	 yfK1G2w33QfkFUhLBSTRBbB5cTK0PjwttzVFTUiddSn1Il4IgRNiaidOi1d2vSUqE8Bln
	 z2GsifRX9GKYHFYRDECx0oV+lIGjwn+SAy/hRwU79w865bIn28QeQ3yh273UcuGay+ymj
	 D4TVy4D5m+BsDmWDqeTKaSx4OOnJtB0SzIdLM4bphyOqgYwpBw7Wimul96t39Xp82fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OnbBwuAt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xC9K9hWF;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7F35606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 14:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7F35606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OnbBwuAt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xC9K9hWF
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 07DA3140025B
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:48:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Wed, 23 Dec 2026 09:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798037301; x=1798123701; bh=jrpOqohBw4
	YadK8Vx48x5MRU9SRnw7kJ7OoWnJ8tnI0=; b=OnbBwuAtMYAqJMzO00vHN7hsnz
	j+GHNH03BcYE5R31otZkcAxItv7QyD82iL2Nve0Tia/3tT2Dbqm8sSM+oshmS20d
	2xhlGF7TXYmxJB8mEe54NAYZbPI438LSbwWskN6U7pJkP/ygm+PYiyfuhRFFX0Kb
	BYwqGqxglgx/UEk/dFi5Evh1T5vbKsYgIvWkXuL251pdsAnrKO9j2SHhuIK+KtLU
	lcg5yytS5gjNoT8V2w1BEbLTY9elTiazMMArk57JD0/MY4xPDImOWTMqLVm97mnl
	n2FueoKsOF9nE1mngxn0sZR6QOTENZF4qn8/on4P/vSQCvN2CdLAMZhsG+2A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798037301; x=1798123701; bh=jrpOqohBw4YadK8Vx48x5MRU9SRnw7kJ7Oo
	WnJ8tnI0=; b=xC9K9hWF2u2/lNpbJAUXF1STxrVy6fn8J6jdPwQkNk01csfVnvm
	21CSgzl/p+57+TP4hUS88BLXsq6q1o/0yhoZqZm+K4g89BmVi0CwvAwPB5/9gGB2
	3QbzE2q6q41Wiy0m3xZ9gO7yuWulKrMhvHiNkjX/VznzwHYEU0ChWiOENhtvk66F
	2FJ6w37TEeTRriFnQhSo9jzbxZ/xc7kYXkoeo7aGmznWsZjN/i+pj3022FKhxjSi
	jD52hWI//BwwnD11VKLM7TgbyjhFIhF9SmqSTg6lhrxYdWVyvYAJdkZW/2DbWVAK
	HEDwGLR6DvvuNh4XOiUlaPPNqUbHuvFNIWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798037301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:hesfXUM+VyIJztC+SEfRvAyq18dJTrlzzMffHtrOi7TU6nz
	7Zls9/hL0dD7o6FZHG650lrqHhpJSHqiBnTbtNMUwfCHZ7ZQtF70Azbcq0O0QIB6
	J+MCADbQuesV+GzqvsohG/DKQS7sn3QYFtrdd0qAe+xUL/kT7TYOSfygjJQ+9hqb
	iCE4mKA+3IuiOZqMXxSfyGh4eh/NFgJgjWnuKQ4KK20KTr5MY0mSGz2dpanawZQg
	HfZsezChSvslWRgn0+qRJ+bAVPM9v3KRtjTKMgu5MMRrt2qkoyN+X6jKpTFy3CPp
	FX26yFUksM2SeGMHvN0o4qJNNDlYt2pzQ9Qll/g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:oMo3zQLZQ0yahWKGYxUET82GjTY+pnmc+0uD2SJBk5E=:+V3zKuH7ZuqiX3DXzUKSRxSNwncFofue1OFV6huLHOk=;
X-ME-Sender: <xms:NN8raxF0gK_fUz7mgBS6IvcOpsahYIe8DyBor-Z0CP7zq_IdLuqosQ>
    <xme:NN8ra9Vx00JeyTf57W5gfW1YJOHJzi5L0onWbMTxtSRH0SLdTKubpWZU94sw42cd-
    Hw9owD0g1eZXKrA1xPTGlGgWI4B0gkHU5F0f7mYe0_ABtaDnKyxct0>
X-ME-Received: <xmr:NN8ra4LjkoB7KwhN0raXPPrYzPJ92FdAf9Yrc8e0c5-106wkECPwHojygh-ZS1gVUIUOIMFwac2mRVqcur2_ygy67KXjzCcaLw>
X-ME-Proxy-Cause: dmFkZTFI6ivKspBxm1Dzk5H9uTTEMsrE9m4qtyiZHi7CwbjQ5QD0TZRBs15SJTAGXSqUhg
    tMEqTQ53ulh2OHLREPoPzKWtLkNFoBeMaOX+0zeu3uwKweJmkYQ45M1QPOZ8wbOBH9em4i
    RIvFZ9RKHGZPvo9EoVCOym02K/AOZUViVrJ2JItYtslOAE+HHGxruAfY5qYEynD9kq7ilr
    JgWW3xXEsBpFID467n5gZLvn0wbal90xjp2SBmdmb8MM9UYjcUI09p2gQ8H1v+zvF0ovPj
    xvVkgou6BUrRfmPjKYThUKke3NF1w6BhBO2It0J9+YrESioG4i14/XtCYD/JS8IAdVhndN
    7iglNnd7L7ZfgcVtozCpYW9030DnIu+ZtUpW23laea/50GJ3/9fDB4okbRXXMr81FUp5Ei
    3MFWs+4jqlBBcNImPwkUFKUD8PAFuo5aypqmg3v74KsmvNzApqRZB81OAPuyX3TfVsiq18
    aYBgAjCnaSmSJ3PFg6OCfJ0+MME0g7/ofsny6FV+NtAgK2Zr2PYZW+xqmrNgEWVZKUNumC
    ToNy9jnE4aC/gOBoPZPPWhh/NWJ/U7ahD/PUkB7q6LdttH9AlPs6zd4jawuY4KbA4ndjPX
    tC91On6WmHf2AWuQC20Jj8SnZUCLc/fhLUxGlLFqcvn43UiJeSBfD+zfkWGw
X-ME-Proxy: <xmx:NN8ra1-46QfBZXxMWGRT75-Rkv3aJNPpEO-Z7-YbwEmeE0om0Zb4vA>
    <xmx:NN8razIQ_mCaVq7YGrQUUWXdhgaNu2ZtzMgrYPgZv1963kVD9k4sTw>
    <xmx:NN8raykfaCd6BwMp7Ob2YYE_E4g4Uq3rxmR8gOy3dtxE89ufD7UcMw>
    <xmx:NN8ra_MtCyNUE-Tw0iwwY1711abcOeKXtFPNJLsy8rVf0yGyasEePg>
    <xmx:Nd8razrAomEXfFa6aC3njqqhsuM9FvNEXI1wSTH5mh8jz7wXHUMtIp-z>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 09:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Orgad Shaneh <orgads@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>,  git@vger.kernel.org
Subject: Re: [PATCH v4 0/2] fetch: document that --prune-tags needs --force
 to update tags
In-Reply-To: <20261218032718.2620880-1-orgads@gmail.com> (Orgad Shaneh's
	message of "Fri, 18 Dec 2026 03:27:18 +0000")
References: <cover.1797497491.git.orgads@gmail.com> <ayP4_h5Xfm-2gKv7@pks.im>
	<xmqqwlp7qyft.fsf@gitster.g>
	<20261218032718.2620880-1-orgads@gmail.com>
Date: Wed, 23 Dec 2026 23:48:19 +0900
Message-ID: <xmqqqzf8aw98.fsf@gitster.g>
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

Orgad Shaneh <orgads@gmail.com> writes:

> Junio C Hamano <gitster@pobox.com> writes:
>
>> Not just "respond", but these older iterations must be concluded by a
>> discussion between the author and the reviewers to achieve a shared
>> understanding on what the final iteration should look like, before a new
>> iteration is sent.
>
> You're right, sorry. I sent v4 and v5 before anyone had a chance to
> reply. Please treat them as proposals. I won't send a v6 until you and
> Patrick are happy with the shape of it.
>
> To your v3 comments: I renamed the helper in 1/2, and added a note to
> fetch.pruneTags that changed tags still need --force. v5 also has
> Patrick's changes: the reworded commit message, the note moved to the
> end, and a test for pruning with --force.

I think v5 looks good alongside Patrick's OK and is already queued on
os/fetch-prune-tags-doc, merged to 'next'.  Looking good.

Thanks.

