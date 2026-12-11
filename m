Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009292;
	b=2yEZQs8eyPmVV4uOD37zgqeeQgJlrFboM6aSKaZ9KMwlSlniENwiL7flTo5JoZWGWHW3
	 2pKWNRwJARKKXNIVQSJ/NMAtNRt3nlE3lYZMJYHs0PNeH/KkgjUlZzSvR/qOzDk7lOi2l
	 XhuX1zdiOefkjSBExzZsW3OadOnqLX0+YojMi6LoXG7zU759FD9Bd9zj9BaZvHp+uvo8J
	 969WDoPnRUwP2JU/rzORF/ZJjO175VZo4vHib2G2FVi14xyRr37McEPx74HKuGkWwpCbJ
	 sHWHmr/pH6TCvUqbiiPka2BZI8D0XDHY1s0Mu2hyeXqf0bb/gXvaErIPEqGS6ZbTFQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009292;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yjkQ0ewQSvzzDcT+XGM96FbRROjrgjUOwP+XIrcOSfM=;
	b=nl6ADvMozTcrkfl+laqndk0MJfXWASJ+SNogcpsclN8s22Ee377qV/yy0mWjqP+m8duh
	 h2bgHvqnrISu8HU76zamMSxPV/t0/zDAK/o5qBPu4DlgRdDK4261HgLnSesXUeJe6R430
	 i3bTG67pQAJtBN7z9EDMeuVMI/OfzMxqb21Q8revVVuoBSHrRH1XQhHGsnK6ppWMwlBcX
	 xEqiagqKgLvmI0xDaLPDywrBzGcCPRJtIU6mrSprUkxj0XsVnK+9J+BtFK0sHf5BZdraH
	 mQeJ8qcyCs0aSK1qgfWCeA7NDmV3fiK4lN8RFRDwa6aqlsPOsbabvCEuhHEBIsrcz+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=StTlk4He;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nC5PA3ST;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13162606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:14:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 13162606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=StTlk4He;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=nC5PA3ST
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 42DBE1400265
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 12:14:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 12:14:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797009291; x=1797095691; bh=yjkQ0ewQSv
	zzDcT+XGM96FbRROjrgjUOwP+XIrcOSfM=; b=StTlk4HeTD6NUU9LYIxCTPr1RU
	PZKpVXfP6uDmlMDw4RwzZMusExhKGSH75pM0D1DLfARr+BI5a/G9ixLRbYlTXZYL
	S5uXRo70nxrlqcx8OjfG2NobWcOgDNc2w7VDYhuO4+wfHI3whmiDCZui+P8bZaRs
	Zu7sPmR1L173qaPGMHxbvkPYuFLpGk80rAvkUhENtFeNqooCJTsuN1Blgn00Cjph
	l3kQobo7Tohufq6gq/P3ldihTUFc4/t6JyR/GKfaao9DRotPqafNM60JP4vfEPB5
	PV8lFkPkNpf3gK6m6mMb0jrz7AHo4Z2JEBuoH9/0JSJEmSH5jQi5O4fOBpCQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797009291; x=1797095691; bh=yjkQ0ewQSvzzDcT+XGM96FbRROjrgjUOwP+
	XIrcOSfM=; b=nC5PA3STBjOKDm1HqvKwiwpuOHmnQj/qt87GUTngtNaqe+2saua
	59CraEsmPDst4lNcN3o3MdnZhByQdyvz7VI9CpMBDQO1mUW/AG2UAbP47WCgY816
	Ec+KeTVXJpXT38Y4N1/IuaWuMxohBf+nYQKzcc6ogk/GjNsn2GV3yzCIQ7mdVG7z
	ZNGcAqB0EDxPIfmzW9Hoq34LBzXeAXa9bXM6LUs0X/DswKsMIsKmG4AsWv8t9pKa
	BAFtCSUCGc5US4Cpi31DZzjZGWwpdD2twPbTmoj6OXZhk9V1E5SfOXGkJOn4N35G
	VZdvTwGHWR+l+4DF2rBd2t5l79/sWLSTJsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797009291; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:g+6WDoUsdYQJllcBlMGdfYCUrTuj3YfWAAgaYbLYiwoqVxc
	oD8tCz320h2EHPM+XWPhza7LUYTtZKF237JSId61A5Zq0FFHx0qdSW2159Avpvci
	hIbMDUmyShM0bU36l4wHHy9BQlKO/nXOQVP9cH+AzuPZc1WyQyvUg+EXpGfYZevR
	gZY5pLp+YBPFvtGT22+MymX0oSPIxFikjbRBlEdh2Gm8+P4YljBVqLftav0VBq8/
	Gh9MtHpFKJYjEMZctkDxJMfN4X/KPbXrTKC8YWYIQm9VzPLwzs0bmyGaGYRgZpPi
	X0HgHgoLYZVynA7C2OPbbGUQWhu2pb3t5YGEYQw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Hq+p/fTGHZw6gPoDFf0zFImA0ODWWxyDeJG57DItxgE=:3iGH7GoByRB9B1qyQhxB6GMFIM0wqOr8UUgSpZjqyXQ=;
X-ME-Sender: <xms:iy8ca2Aumg0ib0zdMtjJyBrZduN3z4xvPCIynBLkFginrXVFY_SFWQ>
    <xme:iy8caywDnk-ugv4KNRE454lSQTQCmbWpfO4eyFb5apzwT2v3pTcEoRbDbedSybpuK
    bTO60r8ouixaA6jdEhLy7PEEuZIcshHaGIBGN4R5LFisck8qv8JDPA>
X-ME-Received: <xmr:iy8ca7299NwaeJn71qr7MoNrTnhSpMqoWvi6jQ5m_YcEY2DqGGoNKz-EfqvPeUB1Ls-DAhSBUnOTQaXJTwMozDlwrTw641cTIplP>
X-ME-Proxy-Cause: dmFkZTFyg6H/6qyRpjf3kozcrorxat4qgJ71ODVCNcr34c26YltsI0Uowhqu+sYuAeotSR
    PWfl5/9utH4ijz3700rR6iaD/8qEpaiBXbXea1XLjtZSUo9W0Q3dhfUzNlYfTtqRkjuC9x
    izAkdzxC0KhzdClGQ4y66i86hw2bz0//dJ/SLIGcXKBiK7jI8HMMgufkSaEa8ClugyVfqb
    GbgzdfX8UrJ1uxbP+gwqPaJn/C9YVjogzfGa+VDdif4WqseOoiYRAkp96PYXQ4hAWAQH0j
    YKwAl74nawX4LWG9g/6hogiJrEQvg0c+bfmf5HHOr9ROF4IVhLxlxVoVlq5kwx13exebO9
    T7mT8h8oYV+CKROH9HTcu0G98b4lY/y30EEg/uhIWeB/28Nlh340YZ2L4NJ3IqZ4d5svBI
    pRsi8FlfjuW5lyx7knPO6O7JRSN6LXXd+jrS8pgbUgit3awTQjHwvgvzV2QYSBcLlI8AcS
    lNRa4S/XcxXLBuh8Uf/Ap/0x3NNIdFcj/C+7z4ceednMRQICUHh2MMd0GEbmEVoLKSG9pK
    /LgksdwBrp6ZhIODbA1i/E4EI4IcLWKeyOKnul1vp3ubFZufR5eu7IyLcAmlpc8Ocd0kfD
    tK6wx8zOOGWxtT7DFyaW/fRMCyb4txzwQ53FBxIJVuKbU4OA9dBdXDW15oJQ
X-ME-Proxy: <xmx:iy8ca6wFmFWBqvymCOMS9YzFi-OH4mfWF0gQrwfMENN77XDmztI4mw>
    <xmx:iy8ca6HGF7E-3Y0TXdWNGauzDcvNUoPUS1EIilcAIYpnMcJh1Cvq5w>
    <xmx:iy8ca1aYTdCkuhLn0CF3yEycK8_0wVDIW2Y8K7yT7ZMUW7zE_O2UrA>
    <xmx:iy8ca0B8Cd-VNtxUDbF6l3PtyDLs8DKADVRW-c_Ek5qacjjRJ1dc-Q>
    <xmx:iy8ca1Yx_hDj9tZMqwGZbd8Zy9uCZmprPY-dbFJ-PgtnBa8jpKSG-JtF>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 12:14:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v4 0/3] tree-walk: preserve large entry path lengths
In-Reply-To: <pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com> (Alessio
	Attilio via GitGitGadget's message of "Thu, 10 Dec 2026 16:05:30
	+0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 02:14:49 +0900
Message-ID: <xmqq7bhfagdy.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Tree entry path lengths are decoded into narrower integer types before the
> tree buffer has finished parsing them. Keep the decoded length as size_t so
> oversized paths are not truncated before tree walkers can reject them.

Overall, this v4 looks good and directly addresses the t1600.13-15
failure under --long.

As the cover letter will not be part of permanent record, it is of no
importance, but it is the tree parser that has not finished parsing the
entry,rather than the tree buffer itself.  "while parsing the tree
buffer" would read more naturally.

> Changes since v1:
>
>  * Explain that 53d5cfc3b8 (tree-walk: use size_t for the size of tree
>    buffers, 2026-10-30) stopped truncating the tree size, exposing the
>    wrapped path length and causing t1600.13-15 to fail with --long.
>  * Parse the fsck.largePathname limit as size_t with git_parse_size_t().
>  * Preserve the entry length as size_t in builtin/grep.c.
>  * Document that names longer than 4096 bytes are not portable.
>
> Alessio Attilio (3):
>   tree-walk: preserve large entry path lengths
>   tree-diff: keep saved base length as size_t in emit_path()
>   grep: keep tree name length as size_t

Patch 2/3 touches only old_baselen right next to pathlen in
tree-diff.c:emit_path(), while patch 1/3 already mentions widening base
path lengths in emit_path() and grep_tree(), so patches 1/3 and 2/3
could just as easily be combined, though keeping them separate does no
harm.

Thanks.
