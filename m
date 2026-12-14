Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797250621;
	b=MR1Vuec12qyWkn+eG4Ry5r7yuVFtp5bQirzURlyUMA3/PyU6Yl7HpNxzYHsCN+5o8hzZ
	 4k1P0D+5+k/BpFKRumCk5iL3suhC4fpeJ1sIOy/Xrh083dR64hM41wmokGANPXyyow98r
	 8Nb13jn0mZu6Ooc+zQq5H8vs8fyk/Tvg9U9H5hYaDV0lB43viRQ8fJPTqvT/gZPYcnIGs
	 k97rgqWatiSWRXmr5q9kJPfE3HCZfmWRf4XJc6uMveQVobofdUo4nd03TaaxX8Pb3LsM1
	 pZT5mnuhcHrQYEyVcibMdwEhOScpIo44fX4sLKKywMAzIeoE6t3aWSgaNGwlbGiFP6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797250621;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=cfUQgo1HjgUWFrSqK6L3EYCSCSQD5v78OeRynfX1FKY=;
	b=IjClJWO5+9W5cgZsOzjIGcYTCTbW2LhdBQphYU3y1NB6B/EeK/u3PISApIPi8/rPM2Pk
	 JqajNljyMfc1UdUoV6J4pD3ZSe1OzA0NDG7KvsdsSAhxPmEGi3yYMNHFSKL09BBE623oQ
	 PpZO891xgPDGZKtCJZCkmaVjGxFyycgpIedr19GVBCYdamTNp1KumEYCD469ikvwMEkKB
	 dgPQjO/kwlZE2H+iZ5BtaMdkW6GXnDyW1MKCgoIaH/da8SuR5KxtRqxHOq+UbgGYkKul2
	 1ppqfWaW9F3gE+b/OmEcW5inCiMSs3PxRpG9YZvZKAPj3JdYRhOKs4SXFHFHGdPyXVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=mROOez48;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QHXoqxqb;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8805F606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 12:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8805F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=mROOez48;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QHXoqxqb
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id B888EEC0254
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 07:16:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Mon, 14 Dec 2026 07:16:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797250619;
	 x=1797337019; bh=cfUQgo1HjgUWFrSqK6L3EYCSCSQD5v78OeRynfX1FKY=; b=
	mROOez48RTdSPT6wbhdO5vvLgto7SKm2QJgzwxLUNlR1Scic4hGL6omTarON5q0j
	kWE6P4FfNch3MUKLpMfqCg2z6cLsdadEeCQwzvtJYQqLnTjhq58CMfpRKE5AdpCD
	1WxwFIwZPBIgpE4vlbJON0vIRxzKGr0DtDEEDFEYpJG/q7rGoqbnyLKUpRGPUaWe
	dS+CWWQ/lD5d9sSO7JdXq8wBYBqjuj3ks3apMLaIJvC12eByGpHj635QYxkJ6Y1j
	NJJlVTUPP9kLtaPU8X47+wmlGQGt2bRQvNz7j4xT22P6Q7U2tLVng5YfF7NBl5G6
	DT5zX+AjoAIn6ou73KiMtg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797250619; x=
	1797337019; bh=cfUQgo1HjgUWFrSqK6L3EYCSCSQD5v78OeRynfX1FKY=; b=Q
	HXoqxqb9JlDg0t+prnpKtPQPu4qQgyAhHeKYvdwzRuNw0X+BXOhUv5/JDjeak0kL
	45SQnF1FUekQLlvFYx7vgf1iZcGcwHlfDg8mTQK4IZXHh/hnEkJ5yeaxwyhuBKmj
	tD+rKGtfZXRqW76DjkxqyhCdftZMuYPpny5kn29/RY7vya5ERLDoHHqVYRcpgKqH
	E87ipLefEHOn7+HZ4kq33a9PR5ww89yxRq4b/i4UE23D7ACD9yQougtrU0POdqxR
	rmVlS6AU7DLNRCLi6qWU7e5PjgZexmRFAr0w665qKMmY4abiNTADdyXR/1ff3SY+
	nzJDWQsVwaqUxA8LGh7nA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797250619; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:LeuyP0Z7XRihA88jHpOXAXT19RmeI6DH2AqJ5VO+9O3eE2W
	khkoskp5ejkOGXPCPkqd/As1PtjncvBstiKgk1jhSpbLU4jt/YmqUra7BeOMrf+3
	Ryof6LQeK6GRaO3hs6sPqZJz/PArgsplq+DNW0ggz3pYwBP6rb9VcH2LatbES/pp
	zMNYcOVKVVxf1+YWVquwnJmoCu5YGzK76s9gOrPZX0McUNypU1Nez7GIwWIagsBV
	uORW0jP7HVJx3dOsmkz1B/gpJOYYgN/olujLhdIf+D9figP7Wn/bA1zU8W1gS8nB
	MTciTruOQppLoqtTwNPNbxXb0pMX5AnewuAeUEg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:g0GzkHf4NhmUmjUGDG+b661S9/vY2Dx8iD1QNtqxcr0=:5CGL6PdqEz4hAJVNBdSBElluo1+sX2MRXeGktFzJShM=;
X-ME-Sender: <xms:O94fa74OOTjoSoxEpATCCyvxoWKZA3buiwqtSalz_xSEBXgr_oZsKw>
    <xme:O94fa3674PFan8ouPRGqspcLbRASSZoq4fennEOi1JMhxZbCKyv21G2_1nqHTCN0g
    4Q6zWWQ_Oov78zmJn4xpIeVSdK0pvw672nmHKtRGVbuQiJ9Q-P-hog>
X-ME-Received: <xmr:O94fa3cWNW_Jl2fzwxxt2BJ2iOY3N9--Gz5nvndv79vYaf2SP-p6lQ>
X-ME-Proxy-Cause: dmFkZTF0jMXoog/ych6TLcMTHsYtDIt8Ar3StYSQvJeahXQGjewZ2Hxkg4Exd8Sl06mu43
    PgFVcd5H0IvbCkY9A8YhrHoZuttQHuNTwqWiJsLNsbpw7DN0FMM8uVJGuLE1li94nvd6ws
    jptk9LKzlkmx/uv76IRnJY4A85sT5DhPBoHCyV/LkFqKJdG834NnOOJmF0D+XyVOex6DEl
    gkAXU06ghWvL0lPpsbWMhIRX8SHiB8l/Oq5klT8d+V/D5qU8W90HQ+l8pGfA1YpIxDjUaC
    p8Zt12QH7SKiabWwsnW4UBsLGxWgAHt6LMHqYmCRmq6o7HptQoMEC6vli8BFKRKivD7jnY
    HBSPmwYWm7SARs3iHFfBCq++FqUwzZWRgHzkBKR69l9BXGvWuAiIHj0XrOmYEnvBCZf4Oh
    beQxHtAtDEZ+JGAZe8w7rvX6oAVMBXRPgRWL+c0w+u3UMJz935UtB//UR+dDduUig3DOI9
    57+LeObDkFiyxuc8GnXVUuMfx88JYN4rNWVBz0SLHdSEOTOtUICVrND9DXmNUXdEyUqASW
    3c8ec8/0T8R5yMwkB8EsuVUElXIoMmk8P5crT4W1ct24qi1fDhfG0ytP+/2z6aXavNqCqH
    v/U4KdUnWxRt5cZE6Fd5Na3QgsW8eE92u6nJqcnXHCNyR915nfSuQ5oSqs4w
X-ME-Proxy: <xmx:O94fa7CIncyPMkcPp7zP8s5-KiO47-Zw62LyCJnactx_rzS8UVzuhw>
    <xmx:O94fa6-IYvdgHRrQ50YS-7tIACeGnkaYK2I6o48IzDEolh3CVFPwUw>
    <xmx:O94fa2K6q-0jilldUePsNXRUpmoW7Hg1_SdwQmRNw7j2FqrEgTQtKQ>
    <xmx:O94fazh71dF0MEZ3D3FGoGfzSIZ5o7cg5GEWxuecLp6e6B2FXcLXlA>
    <xmx:O94fa29X0UeD-U3UgyazYkIqmutuT9j1GhCOUs1DbX-yV0mwoDVp-Rpe>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 07:16:58 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 44ae495a (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 12:16:57 +0000 (UTC)
Date: Mon, 14 Dec 2026 13:16:52 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: Jeq via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org,
	Jeq <wenjieq2013@gmail.com>
Subject: Re: [PATCH 0/3] xfile: add large-file exchange between authorized
 devices
Message-ID: <ax_eNKTxHIFlJQWB@pks.im>
References: <pull.2521.git.git.1797165922.gitgitgadget@gmail.com>
 <xmqqwlpcfsxu.fsf@gitster.g>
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
In-Reply-To: <xmqqwlpcfsxu.fsf@gitster.g>

On Mon, Dec 14, 2026 at 12:21:33PM +0900, Junio C Hamano wrote:
> > This series supersedes #2520 and contains three signed-off patches:
> >
> >  1. Add XFile commands, working-tree protections, documentation, and native
> >     tests.
> >  2. Isolate first-use test state and explicitly initialize XFile pthread
> >     mutexes and condition variables.
> >  3. Temporarily backport Alessio Attilio’s long tree-entry path fixes from
> >     https://github.com/git/git/pull/2514 so this base passes t1600.13–15.
> >     This independent patch can be dropped once the upstream fix is available
> >     in the base.
> >
> > The series is based on effcdde351a5f37d13f21ce6d2af9c61f156cfe6. The latest
> > GitHub CI run passed on Linux, macOS, and Windows, including win test (5):
> >
> > https://github.com/git/git/actions/runs/49090744507
> 
> A 21,812-line monolithic patch in 1/3 is very hard to justify as a
> single unit.  Splitting 1/3 along clean boundaries (for example,
> protection hooks, vault storage, crypto/Noise wrapper, and
> transport/CLI) and folding the fixup in 2/3 into the commit that
> introduced those issues might make the result more readable.

Ah, sorry, didn't notice that you already picked on that part.

Patrick
