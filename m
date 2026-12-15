Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797326286;
	b=McTjLj3IXq2UTTspBcsFhyCL4YtaZa1OQBVlEIWf06fwS4oo83TTSlJ1I7zV275D9Nyp
	 ZiHjUqNYnz2UkxUNmlfQZDLXbSbGs7wuM0QyewCU/ZGtSXAKkA2GISJhMTQv1zauZLpol
	 GnENrgBL/HeUzJpOeXk5kiclqYW5T+W8/wzDNZuzPxbnGBomuKFHReVX5ARW5M59oRUzt
	 octnkpat8A8d0agcKCB74QLYetUh7+wqXeyJKaFQ7U+E0lhSXemgRoeycaXbA7GqhhANM
	 rFVr6TzJ6o7410S5n5ARhGy7Xnd/a47GU1W5D7Z68yser5UMLocl2kmaWeBz0OgiyCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797326286;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=FLN+8UksXpCapM4MWNS+aOIOr349az/nINvf7Cc1ATU=;
	b=ja7xlSCQCkZtuUYHhQFMKFmG/yDlCuYvZj+Q3fKN+hcsYGQ3HcTFaovEsHjbSfe94CM+
	 eOguP/S9ys/OPsuTgB+BVjiE9DWuxOPJySCL5ULdtEPyiHGkzUF67M0idInuvkL56utBm
	 CRNdUvDhNZtqSYIydH+bCGwF8u9FcNKhJSyQzVm9i4JkDnEoR9I1eGAINIvteDCHxRgeA
	 O9Ok3aOo+sCHSsmqm50dsqaDkvwbEy8+SIgmlCXmboHd/en1PjcBEMfdbdGkZwrNon4P6
	 9OeaVh5nDuuj7qsV5/TBeAiCcAe1aBcRHfC1t8KpeEWF6IEQ3jiC9vsHxH4s8MQ/WdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="p43I1K/K";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="DyC1F/kv";
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED8BE606A33C
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED8BE606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=p43I1K/K;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=DyC1F/kv
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 2EFFFEC0076
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 04:18:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 04:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797326285;
	 x=1797412685; bh=FLN+8UksXpCapM4MWNS+aOIOr349az/nINvf7Cc1ATU=; b=
	p43I1K/KvrdB0O+ZpIZjNnV3/AC3avS9tJ/22E9Sw2PwQ7gq16qBxHSxp/FUJ8EV
	qXdC6jZv+zDVsBee+0wlawI88l1R6SajQkXAOukfPS+xjl1je1gx3QNHtziE3ADE
	6PxDMfWuwKXBCoLPgnAoUsVJPJaRo7gg05yriZ3hRflumtCxiVZgSrRspEaHsn8G
	guaM63wmFmMtMw7+GmHHbe80zaK+0MGF6+XZVKdCMTOcYhXDgpaqeSOFTCisrnC8
	gcAriMUSvZG5oGWdE5Xli7cxfACKbbPWPHgP5pvv9iazvrfv8/AacLI+oyrrdgO+
	TZchqWSarhX04ch/RWqqSA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797326285; x=
	1797412685; bh=FLN+8UksXpCapM4MWNS+aOIOr349az/nINvf7Cc1ATU=; b=D
	yC1F/kvRFN77YLaCowp2PdxzRG3RO/+UVv3C+WP9ZIIFtgGUwT9doxf4l4gVFYmv
	mPLTefYTQlseBzi5h1wzB/NnoRg3qxfGKl2X27L9u/JW2xEEZvrxdmkMuYjMwEAE
	k/kZUGk4RuRdGIl/6+8wRpjbLvdbYGAk/ShLJB/0E/fQNZmDz9k9U86X7gz//3fM
	14yM9/Rjbytu7tiQ8NOzhUB8tvvj0epVUflEJuVlSAqQtV+7RX8LJZpdq9IIod9E
	yVujwk2RwpDLf/ZmnWjNSawDH240QpSZ2julcM5tH5q8fs/qp7Rwr6oXSsuiAPpy
	HRP8gH4pgaeJxhTBXp8fA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797326285; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:NHGcNZbjOkLbqqKiqGmNZFB5QTgwZJ5rAC+AL9vVg3pI/7k
	gDWbYRLzH3xD0BKWe3I7opuAmF8QXNTy24cVZfrKP/kgqzBmYGKb8EaFfvG+kLXk
	pTfd3qrUHYyegSrO6OV7Kh/F3wq8xwg4ttdopU1yhSRjsTSPIQvWCWyGXW/+eQ/E
	yqtnDCcR20ehv00s2aEdrhMk/6LOVZjzbVmDZx+BsC3FvUkE9skqZOUzKlJnjPlj
	wc78We2U9BjwpS7SGyM0UFZJKIrQb1QRt+VtUNCdr49qZaihGv/V9W/JZOlRCfR7
	XJOj1XeNJP/RvyxTG4+XXYPmFleocnZNH4uk3Rg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ReZMF307PRRpdxWLPFogrjN0Qfc+AqSTjdsMCl+Fx38=:6q25eOdvyklte9PHUzOsQRjZtI3e/s6pufvV5XVtZo0=;
X-ME-Sender: <xms:zQUhaxsJfeLc-VcDXW1_2a2L-ugiaGdNjwPBcmAYCAl0Qvg9L4eu9g>
    <xme:zQUha-JjwIt9QQ6nQDtazRPDRqXXC0D-F6C2UUMGJm4ffjQQS3neKiKhexqHhZ1A0
    79R4TsBlLNtcLLpcGDufQGOklr0ByfCG-FSbBh8Cf3bxx0hx9YniUU>
X-ME-Received: <xmr:zQUha-ntwrPNsGDQ82_DO-ogVurLAoEbXSg4j-jQI5Als7yonWG9pM8uLL_Q7R3ufco3Lg>
X-ME-Proxy-Cause: dmFkZTESEiQ6AiuUD8+/ZZYxWZhHuS1RRQKvcFwFmtEsIRbluuQ/h1XTFrEt3ABjkPfYFn
    ueC+ymiHDBVK5wVa/Z7wSM0Wq63mQzlpUfPKnNT5Mkw+kKRuEv+1VE15q9/JGNRra6lnWO
    b63veuUk7gz1KyI+cs+iXyz80TdP0/sGPH1/xkhS7F90+uQLWfejp7gqmVdftYrDKofIFk
    c+gU6pFESy9yhkNW7wNeM3eKYeCIg5HjfQgEoTzKu7dmkLSjm0MmcaET57ipdFIHpB8kZD
    oWvUeCkzT8pKx+siEydJgGAE4XsdYi82lkdHZ8G8i9jenlt8tiX4Vzb2nbGmA2w4md6qkL
    Pf5S81vKknSN7NMkZ9+byWah1ympK2WSQWwJ/PXNXnFZhckO1b8KTHkmrgewhn9fzaazo1
    2m14lsdTuIAuisaHz9jayc1M+L8JAhoO2dzrWfVbTPO5Un7o3TDYyHeMyILvsQBwsK6fd1
    9avYKBrsNOpV0/T1S56/sBvnEZ4rzhOWg2RIAGuT0Cnq4tDxPwj9FuCP2oi2I0SUEJ4i+W
    ghwd/3sxpTQli5aE6lojLTpR194P42d5FkUeTxSCiM6LfEqidbHEak3TH7N8ozont+XSdP
    oD7TiSyhotI6dw0TAQNVFQNbhio4nDcuTyd+e3CkAJfjKXlycCVgItfoc8rQ
X-ME-Proxy: <xmx:zQUha_IRePDbl9w4fNeY9wu9dPja-z57Qg5PhgjSYMyseMDtqSFCew>
    <xmx:zQUhaz7fzBAJrUzpczjULs91mMrtJ3yCvCBWF7ta7cOpL2S_73xC0Q>
    <xmx:zQUhaz3gJFjtz1xWPzqdyp19LkBTTom53jERA6Gyetx-vD8hdgTwig>
    <xmx:zQUha5e-blUTytNjj5tmnQtdS_1zGGJ7Rb-dmig2Wd7WjEl3S5fJpg>
    <xmx:zQUha-D2FszlhQ2lPsgEBk0VHTUwdBk1PMhNuZ-COPc2iLk17MhgUk5X>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 04:18:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 6d948291 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 09:18:03 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:17:59 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Patrick =?utf-8?B?TMO8aG5l?= via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Derrick Stolee <stolee@gmail.com>,
	Elijah Newren <newren@gmail.com>, Taylor Blau <me@ttaylorr.com>,
	Patrick =?utf-8?B?TMO8aG5l?= <patrick@luehne.de>
Subject: Re: [PATCH 3/3] commit-graph: =?utf-8?Q?do?= =?utf-8?B?buKAmXQ=?=
 write stale parent positions when merging layers
Message-ID: <ayEFx6dMADYsmY0f@pks.im>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
 <e835db8482c7dd9527274a1fa9978ce3e98ae3e3.1797264867.git.gitgitgadget@gmail.com>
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
In-Reply-To: <e835db8482c7dd9527274a1fa9978ce3e98ae3e3.1797264867.git.gitgitgadget@gmail.com>

On Mon, Dec 14, 2026 at 04:14:27PM +0000, Patrick Lühne via GitGitGadget wrote:
> From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>
> 
> When git commit-graph write --split merges layers, merge_commit_graph()

Same remark regarding quoting.

> only keeps the commits it can look up. If a parent commit temporarily
> cannot be looked up, this can cause it to be dropped while its children
> are kept. If this happens, the dropped parent’s position is cached by
> insert_parent_or_die() when handling the children, but this position is
> relative to the existing chain.
> 
> Later on, write_graph_chunk_data() and write_graph_chunk_extra_edges()
> write the children but fail to find their parent among the commits being
> written. They then read the parent’s cached position using
> find_commit_pos_in_graph(). However, this relative position only still
> refers to the intended commit if the layers of the existing chain up to
> the parent are not being rewritten. Otherwise, this position now belongs
> to the new layer, pointing at a completely different commit than
> intended, and the children are written with that wrong parent.
> 
> Reject cached positions if they fall outside the layers being retained.
> If this happens, fail with an error without touching the existing chain.
> This makes all three variants of the test added in the previous commit
> succeed.

As far as I understand this is only an issue with commits that cannot be
looked up via the ODB, right? If so, dying seems like the best action
indeed.

> diff --git a/commit-graph.c b/commit-graph.c
> index 8089229ac0..b924b80b60 100644
> --- a/commit-graph.c
> +++ b/commit-graph.c
> @@ -1250,7 +1250,8 @@ static int write_graph_chunk_data(struct hashfile *f,
>  				uint32_t pos;
>  				if (find_commit_pos_in_graph(parent->item,
>  							     ctx->new_base_graph,
> -							     &pos))
> +							     &pos) &&
> +				    pos < ctx->new_num_commits_in_base)
>  					edge_value = pos;
>  			}
>  
> @@ -1281,7 +1282,8 @@ static int write_graph_chunk_data(struct hashfile *f,
>  				uint32_t pos;
>  				if (find_commit_pos_in_graph(parent->item,
>  							     ctx->new_base_graph,
> -							     &pos))
> +							     &pos) &&
> +				    pos < ctx->new_num_commits_in_base)
>  					edge_value = pos;
>  			}
>  
> @@ -1425,7 +1427,8 @@ static int write_graph_chunk_extra_edges(struct hashfile *f,
>  				uint32_t pos;
>  				if (find_commit_pos_in_graph(parent->item,
>  							     ctx->new_base_graph,
> -							     &pos))
> +							     &pos) &&
> +				    pos < ctx->new_num_commits_in_base)
>  					edge_value = pos;
>  			}

Right, `new_num_commits_in_base` tracks the number of commits in the
commit graph layers we're basing the new layer onto.

What I find curious though is that `find_commit_pos_in_graph()` itself
is not even able to verify whether the commit is actually contained in
the commit graph. If the function itself were to verify that condition
then we could avoid repeating it at every callsite, and it would make
the code more robust.

The root cause here is that the commit graph data slab itself is a
global variable, so it doesn't belong to any specific commit graph
layer. Ideally though, the slab itself would be part of `struct
commit_graph`, and if so we'd always look up the position for the
correct graph and never have issues with mismatching cache and commit
graph.

I'd very much prefer fixing this design issue at its root instead of
adding those conditions. But I know that de-globalizing this state is
not exactly trivial, so you may want to punt on it.

That being said, shouldn't it be possible to move the condition into
`find_commit_pos_in_graph()` itself?

static int find_commit_pos_in_graph(struct commit *item, struct commit_graph *g, uint32_t *pos)
{
	uint32_t graph_pos = commit_graph_position(item);
	if (graph_pos != COMMIT_NOT_FROM_GRAPH &&
	    graph_pos < g->num_commits + g->num_commits_in_base) {
		*pos = graph_pos;
		return 1;
	} else {
		return search_commit_pos_in_graph(&item->object.oid, g, pos);
	}
}

Thanks!

Patrick
