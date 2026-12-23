Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798034303;
	b=H5O6WoNRydVS2IAQP5v830fEU7v5reKcqvnUO4di6I1HIbAzo3fq+CL1RPSMJ8xEUzNf
	 wV10RmyMz3XhR+Iy6sl0apC0ui+k5k6f/Gpfy5GopWDg3U2hov/G7DY8l1dtD6yNZFVDy
	 GFAZk6Zqdy6nh0nuKCwJ+YgY4QbvfL6hZsW6BgJ/709cY43EY7hzdxG2X0WJXRD8QbQCb
	 Z/9MaRPI0ncnc0HceJIRf5JrV8RRR5aQn1I6daSC4LTejYDW7w94pivg54XC51fHAfl+Z
	 5Dxx6WAhvJh9fXKirfYOwDbXQvXbMol1AoiIxV9XApiC4xSZITRUnM8k+kd4DOLfSTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798034303;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=nuyh774fPH9pOP08CLvlV35giSb5W26+mJZBFmccfoE=;
	b=wS1IkIE+9/kDblGVozbzW7oh2ILFs1+GVQWhDqz0y+VXLoLUoCL+M0j3EgZfEzW4mAiV
	 oR2Ej22O0eDC9/DAg0YTj7HItEqhJvxw7ZsZbf43rlaHzdmVEW/mxE2/pxYw6hgowQ0Lc
	 SabL+jg/46Hx+FgSA9GQb1vYQGLkITeaFlOsgW3YzIYQnoxvscBR72rVCaJSUMp4qPoCZ
	 /EFl0kLcm9WA6OfmAN7znt73v/w63EYzgZdeunw4mD/FdzX/EBof+v9YXipTqLsTf4fjz
	 1yiODfOsRG0CIysVXeSTGW4oHbwuCSXvIrviFMBlJrUcHHT8BBoeainqYqNWtZr5v+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=m6lMK1SB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z+2fpjMA;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66B28606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 13:58:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66B28606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=m6lMK1SB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=z+2fpjMA
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 99BA5140028A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 08:58:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Wed, 23 Dec 2026 08:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798034301; x=1798120701; bh=nuyh774fPH
	9pOP08CLvlV35giSb5W26+mJZBFmccfoE=; b=m6lMK1SB1+4W+7rwGK6sZU09+N
	0MxreseegRPl4L75cBjSnEy/+1QrJgMA3OaRFEAjKsyyFKOEcKbPB47fG958TWXk
	ERcq78hbWVcAl/7H/hDeOGJaeYbmUiNq7RWt/BeAwHTmIH/3kEuMaEg7Bnaw6ks8
	RspBVxvDkm7F4Ae7KYN+O5/9H7Zq+qqNaZ4M2daM7XxjeOKsh5mOqDppYGx27Hoo
	yxpSnCTWzbZR/AVfJPyb4Yj+ECBoIYRvSpI57U9PNNT7WVfT1K50G2AemtjaP2jl
	9kgvp3WEJtGoeTzGyDDs9GfnBzNVeMGR6rxzrf7QWIX0kNl8GTqNEGB4iUeg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798034301; x=1798120701; bh=nuyh774fPH9pOP08CLvlV35giSb5W26+mJZ
	BFmccfoE=; b=z+2fpjMAcI9msTfECS9WzZi19C5GexqpMpExBQ98IhTfMpCuYVy
	ln3Izeukpls2Z/zu03ewJ/eYIrETo3noJM+K7DWKamDe7LG2NCVxckm4l51nVi77
	g9SUq/eKrTmxMjXor4w2BS06VwNm72++0HqQqrYbyUuw36YQ4ThzXPmbiITa6lTf
	HW7IkrYX3VcrVhqqBreMx/F128Trpe/+gsFFZIlxBrPpJQhrJxVqrrnEpyMb6Xg5
	P2c+U+6R4t+sTvcZAAYTccB9d+dFp1ZWh9eSSwQQSPi8Bjan0wKhrYjSOuV2wTST
	3wZsKdF+NCSty2MSpQFT85Z6+0+1DukdyhQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798034301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nYCTRynNtZTgj2W6yG2PFvQ+Y/xYtTf0HiheUC2TP8H2uhb
	7dHHFyRkopVDmIZsYf8dl7BYNRCh5SSojSEOhF8Dia6DBV+lLWf7qhL4iyL1m+FL
	ieid0/bdXH0uOKu9uIUxpqenCa5bgoYzMBgQP8uB1n0vYiVJdvWQRWE27TE0ZGgJ
	VvmHjcb8M9ZcDG2HAi+bXoCSHZgW6gtE63fXnOrmhDGu3/i6o1S5cN8efQKpeBIh
	aQbMs04NFXItTOVbUHhHHtP89LqAeqThdJ9tJfAmm9gXpSXooRS8asGQjmBsxdVP
	pbdgNsJNnb2DmsKTgZ7ZR+EeYlOz5up7YYG1ULA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:kF6bKnHwYPhukSsyR5lPmik511faXKbZzM/tuK+af6M=:fUQPrGVaj0+8TgS52WefMQ9HwIUqZhB1qdZ1h7/GO/k=;
X-ME-Sender: <xms:fdMra8lLvr4ZhqeASPZ5-BxX6nAmhlOcpwGw76ZDIhIu-b4PC7ctNw>
    <xme:fdMray2bl70pKr--dO-cOUzDxPjrAnqgnMVKygdHjeNoMoxh2BqHtJeKggv5EYi6t
    tpD5AoYhPXJ4uj4_F7nu4GDYcOe-8axQp8izWHZtjgqqimkfTl4Yfw>
X-ME-Received: <xmr:fdMra_qNXXCbRVVUsgvrFtXEX1t9lQoL0NyFyBhzeAHZUaYlAAym2FKtuMdS62v3WAE7u6wpYe9LLZYY3vJk_ZIG-uFf81q0ng>
X-ME-Proxy-Cause: dmFkZTEd2zj2JXNML0e1kf1FA5yCCyrS+4PV36Q06HKQjSTOuHJK1jUedpgifsLY7wNb7N
    sU3moIscSIQ26+by4u1x7B04wY+ZaDxY+xqPq9EtpVoTGw1RpaK5rgwpL77UKG/HwNbFyc
    pN6MP7DdoI1mvnD1oA1p5dNJFAvGS7sy33Hz+FQc2i7pzaa8gNT52GNFH+JmlLKlPDVNb2
    MBH5txUJQKtYjHRum95E1Y/rwht+ItvCnhIbik6JP7ah0U+itSqLgTGlQ62U4uC4ag0C9b
    62F7+fO5elmaZWJSHHVOAJf9Ysk9Q449Uf90HBHGAqvfth8ymqbR/A/5hxrLjdJpwhIrtd
    7RrLQ+CKfUwBIpHzUiBO/qo59c7mr2KU3OAKL2UCip8RowZPyWpCwcu+4Ja+GCLKdsvk4M
    jKJpavGcW6zRxD6ALcQrDu/LanrRsmOjB8f/XFZWgvYN98WcLZR/wFZPNk2AMPyk4QNjMr
    xGHYJm+kxZ2fA/lcHNhM2eSr/UF9MrbhblTeah1jO5glfZ217Lo7W8JxpyP5CaBr1vG2Uq
    yZW0mqFI9shwgBPJStDHXUbGRTmS8kLDJ3y4ce5Zxo/nks2IpVLPo/ic/6lVMvNqyOMajg
    A/RDny1Fk7ZyK7LoES/mdUSJOcOFQkO7DCk2zrkUpapOeUi4R7hoAAXDUhRg
X-ME-Proxy: <xmx:fdMra3cd_Gy7Wf86ve0HeBaXWLLcL2JqDMViBXO7xdMI37IbLcjLzw>
    <xmx:fdMra2qrxvLvoPNUTiJdwgHyH1FvjyvwWmPh4pbJAbggp-i31QKaeA>
    <xmx:fdMrawGG5hxLFo5NviAurKddMjNQXVjXjnTmTXRRN6JzeZeYc2HJyQ>
    <xmx:fdMra-sHY1nO-_9kgLfBsHVG6KMTndHa9Od94mW95BRNYW9rYjyYLQ>
    <xmx:fdMrawEms1J6_ooeX1yYeygVjX9dCwTuWNXZVw6aAqt6D-aLFoh-gBB->
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 08:58:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aaron Fareed <aaron.fareed@gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix check-docs errors
In-Reply-To: <pull.2384.git.1797865631248.gitgitgadget@gmail.com> (Aaron
	Fareed via GitGitGadget's message of "Mon, 21 Dec 2026 15:07:11
	+0000")
References: <pull.2384.git.1797865631248.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 22:58:19 +0900
Message-ID: <xmqq4ic4cd50.fsf@gitster.g>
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

"Aaron Fareed via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Aaron Fareed <aaron.fareed@gmail.com>
>
> Following the "Adding Documentation" section verbatim causes
> `make check-docs` to fail in two ways:
>
> 1. The boilerplate manpage template uses an `OUTPUT` section header,
>    which is rejected by `Documentation/lint-man-section-order.perl`.
>    Replace `OUTPUT` with the standard `EXAMPLES` section.

Are you sure about this?

Documentation/lint-man-section-order.perl does not reject OUTPUT (it
ignores both OUTPUT and EXAMPLES, and 17 existing manpages use OUTPUT
and pass make check-docs).  Replacing OUTPUT with EXAMPLES fixes no make
check-docs error.

During your journey to follow the tutorial, you may have gotten a build
failure or check-docs error, but I am not sure if OUTPUT/EXAMPLES is the
cause of the issue.

> 2. `Documentation/lint-manpages.sh` requires every built-in command
>    to appear in `command-list.txt`, causing `make check-docs` to fail
>    with `no link: git-psuh` until the reader updates `command-list.txt`
>    in the following section. Add a note explaining this so readers are
>    not confused by the expected failure.

Have you built with meson (or "make -C Documentation lint-docs-meson")?
In addition to command-list.txt, Documentation/meson.build also needs to
be told about the new command, so the new NOTE: entry is incomplete,
isn't it?
