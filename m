Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850087;
	b=PWzIji5iDKNPGi/FvLZJu/CjoqDAeYEw6arGYI/0awsY+kqf0dXe10oxZF7g/lAH7tdS
	 Dz25NXDfjkX1I2fne/VuJKwaM/fB53EOHsThKjv5Lb7oqTHO2WsysjAXKF4SabRVFNwpx
	 j8exIr/3auT62F6xBNgXEu3yMr1YfqruUgAq57V6hc5sW2xchGuVQfdGjzrV+wiq0AJm/
	 4Eg5lO1RECF6qYeg6D5ghfAVpjtNxFn49skpw8WB1OwtT3VulGAEcdyiadkvokQ0bVPJb
	 WOQg9/VECAiYNPhtCjZGcXeCM64vk1mTiBq6yiAM7o9A/ElvoyKuaZmMu4KAM+uXdxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850087;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=jMoQa5YqBWhtrEdH/2Woqy7fOwoe69QR4fm/mK0UUVw=;
	b=pMXyGfHpGBeh25bt7FPK8dZOwg79z13QPHGu10RDuhLsNdpaEfxEJQbTbD3NnX3vlVQO
	 tTIdKGFSap3XgRD2atj35dZARkrTtp5LM1G4n7n2QSEs7FHGQhD7SMJ9BoUsoFr/HmScz
	 8jmNKOz74CypmRlNiEoRJDZXjZvCOx2rcqt74/VcvRnC4zGZR4vYVq92glo3ilncFZGDE
	 OAGvIeew2fmHa7aoneNO5hgi+wZNzEIOVddR4/3GxFmFbUI13ftSZqou92FvSFDy0bYsw
	 Zaog5SPwNQpL4gfYN8h+lcMERfmanaN7UpEh1dBSf6mkKrrfiYuvT9XNgZQCdNIw4/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CKjBEu7+;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ks5QYsgH;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B68A606A336
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:48:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B68A606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CKjBEu7+;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ks5QYsgH
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 86732140049E
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 05:48:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-08.internal (MEProxy); Mon, 21 Dec 2026 05:48:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797850085; x=1797936485; bh=jMoQa5YqBW
	htrEdH/2Woqy7fOwoe69QR4fm/mK0UUVw=; b=CKjBEu7+z4otLFQFH+mGXftNpf
	od1qwHP1MIS4bbWmL6JMXCHUBeoAmd7P6MUcWyjapg3N7kLh9jjlPNbBi84xu2t0
	EmHr5mJp44151/kPBZL01pQIcxiLRXwePxEZpjft+Urb4a9d5QZCnD9tVd4rwaU1
	YTq3OBg+/PhMo/iwzfCa73FnXATOML+TQM4KUc2/qS5xnhyvkgwXYwaGmRk6kIbx
	N73f5MuvEphOZUrbtUWqO+XuUc90JOxKaXZLKWAbX3s1lDmPt+S+HcJIb9ZM0IXG
	3JfJkPPRDHarZmmrgy6mfYoDsZEnUXWyYeoxOaF9skcjCpChPnZneSYAbhnQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797850085; x=1797936485; bh=jMoQa5YqBWhtrEdH/2Woqy7fOwoe69QR4fm
	/mK0UUVw=; b=ks5QYsgHAuQHHE/DhDJ6UegjygS+/LjpzOvuVbno98vFMuCeoLT
	n8F+qUkNAQ19PaJupn5M0JZkpsOcFSXZOGB1S5sb0YAGqw6T/yipCD7+BJlWQ1aY
	AQQBAuw0zlY+viLpptrQNRDyP5Ix+rKCWlvCykhuMkqsyVzfrykAPXAxfabwLtaT
	FT/3fYl5FXUHkj16Y88ySvP/5+y/jR/6D5H7ABQCdx1SkeRuwa3MX+QkKLlyP4Xx
	LG3Of7Gwp/zbtyFFn9Ljd5T46n5knyUT+IVJBhBicJJFxwnrmcBc8xcpRVNVGN5v
	XFcl/RkmYIWx3zyhqUAjJdVif880/QXaDHA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797850085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TS+/WjMz3+6xEwe9dV1IpgbQmQVrzUy2lxrzEVDE8Wh6OVp
	Hoa6Lhn7iAcMOVYHdnv03Ese5az/AjRdxSjJyGcDDj7Muuosg5nS/SW/VEIl1V3v
	+MEmUoX8yDY3Q7vs+yQ4WbDEEgvoxheloc6VszCZ8inXvLnM7F6zYshzCY1I1LqB
	t29+UDEJTyxwtL3aKFDJEEZ/qt7hiwBz8K5xhgZMrcTyKhfzDDz9w6R4jcC9E7RB
	GsBknR31DAINoOJ3MyH03QKQ/j36/m6THsj3JEtX5kATI/E6Us8YXMRH+f8NaWOX
	LEAEAF/haGgxmW4Z2+LV9vYyGmfd1kZnhqANG9g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:w5/OJ0WA4IyLuhMkiWekFShvNpumpgiifbTAvkCHNok=:yhl6DkkbH1UCGMdDBhh4FRX/uK93vB+SeJoHuLczYSw=;
X-ME-Sender: <xms:5QMpa2XG6OXzJ8Oo8ef5TYnP9LMd_qI-o_UWKU9SNj7C23PZLj9FcQ>
    <xme:5QMpa5n3peRh-JfGWiCRY7lDO2vZYvtU5b0i4wOWMZxNOozRUcbC_hNbwi-TXCBzi
    MJyvIpQc7SP20pdsGEl5O-LtXcebeVMcfc7u2wlrKP6i_EOdIo3EXg>
X-ME-Received: <xmr:5QMpa_bvE9T7cj0ebTRdx5D792TP3eyOev5T_qCdBQEU5jnFfZTVJsxOvxMJ0i_2bij-deiUHK56h2ikGNaLi8HrPdGdyyx85w>
X-ME-Proxy-Cause: dmFkZTGFOz9zwRlT597njasZTz1fTXXJbKnPwJKq6gYbXDvF+eRBFI5/fNOd2wDFR8vKt2
    0OmQBTGUuzCXBDDAJ9N/0tMnfc9wX/lbdkF/wd+Ay5mgmq+Do1hAHc6DnrTP6ygBpjYdSM
    DSG51AoMhwJVAbf/XGIVtBfXJWK6X72AxxAGaLFjr4v0pfy7y/VVU/Tdrxbif0BVGu8JIc
    rbL84W2PEW6/wFs++7btk56qiFpSQXfCLmLiLpQAv1LML46dpFn0kxiIQMcWa0yuk9BSaZ
    F8NO3EMxov8geVtPj1IKp5mIvZq42gQCcxMwFrG8NB/TXAClPpHwq2GM/PC2bHwK5tGDj9
    FRhEI8IeU+nXCEcTm2jsSvuXYdNTe62XzoI6Ed/SqlAs2EvJRYDNxbqUtQXnAf3lMb3RzD
    HaxE3cB3VnZwrSWRBJrynpshJunKTUBYayWDFLPzd6tRUdZXpBdS8egZiupBD42H+2+9fY
    WhL3gHZ+DszDKlOh+Pe/PGB0SW42b9rgb4i1gc66/X3lsu/pjAVOUOuiQNb+bkye3Vtbsk
    SvH6p/EwGLAIUkH1hxDcL23dqgWA9mIK+otHQ6WKCCWn86RYRU5Gei4hKNxaH2MiO5j7M7
    hGLORz9INZso/gy9M8D4LcgyzoAVsCCgZIQplpdQgW67VvD/4S3WeqJHvs4g
X-ME-Proxy: <xmx:5QMpa8M9_Jm35hLNnkpZnQ7JBkUB9PSLOIr7H8JS6twCUzWVxFjw9A>
    <xmx:5QMpa8az6ObmfD5glXbfMv1m8OmfLXqUb4dBcw4eQUYB4C8DZ4D7DA>
    <xmx:5QMpay29th8tCdb545uWpK-ih3EfZv_n_oO_jFzRnrSYFBD1xCn-xA>
    <xmx:5QMpa6cNLKLLNvXmUzgYuzy916mpUGKvFzD7q8eeCXWc0eAGgNDINQ>
    <xmx:5QMpa65lUH-Kxh-EcdIJ7PwTXhNeXUcysk1gUhOQ3pAL1rkmKfI0S-5G>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 05:48:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Harald Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2] upload-pack: fix slow fetches from a shallow repository
In-Reply-To: <pull.2455.v2.git.git.1792503631364.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 20 Oct 2026
	13:40:31 +0000")
References: <pull.2455.git.git.1792275106640.gitgitgadget@gmail.com>
	<pull.2455.v2.git.git.1792503631364.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 19:48:03 +0900
Message-ID: <xmqqsdzqdi58.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> Fetching from a shallow repository with a long history can hang. In a
> homebrew-core clone with 900k commits, fetching one new commit into
> another clone took 7 minutes. The same fetch over protocol v0 takes
> about a second.
>
> Over protocol v2, the server goes through all of its history to work
> out which of its shallow commits to tell the client about, and a
> history with many merges makes it go over the same commits again and
> again. Protocol v0 lists all shallow commits and lets the client sort
> them out.
>
> Do the same in v2 when the client does not ask for a depth. This also
> makes `git clone --reject-shallow` refuse a shallow repository over v2
> in every case, as it already does over v0. For `git fetch --unshallow`,
> which still needs to go through the history, visit each commit only
> once.
>
> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---
>     upload-pack: fix slow fetches from a shallow repository
>     
>     Fix git fetch hanging for minutes when the remote is a shallow
>     repository with a long history.
>     
>     Changes in v2:
>     
>      * Fix fetches with sideband-all by writing the shallow lines through
>        the packet writer. Add a test that clones from a shallow repository
>        with uploadpack.allowSidebandAll set.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2455%2FHaraldNordgren%2Fupload-pack-shallow-walk-v2
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2455/HaraldNordgren/upload-pack-shallow-walk-v2
> Pull-Request: https://github.com/git/git/pull/2455
>
>  upload-pack.c            | 12 +++++++++++-
>  shallow.c                |  3 ++-
>  t/t5537-fetch-shallow.sh | 12 ++++++++++++
>  3 files changed, 25 insertions(+), 2 deletions(-)
>
> diff --git a/upload-pack.c b/upload-pack.c
> index 197bcfa279..e6dc19526c 100644
> --- a/upload-pack.c
> +++ b/upload-pack.c
> @@ -1709,6 +1709,16 @@ static void send_wanted_ref_info(struct upload_pack_data *data)
>  	packet_writer_delim(&data->writer);
>  }
>  
> +static int send_shallow_graft(const struct commit_graft *graft, void *cb_data)
> +{
> +	struct packet_writer *writer = cb_data;
> +
> +	if (graft->nr_parent == -1)
> +		packet_writer_write(writer, "shallow %s\n",
> +				    oid_to_hex(&graft->oid));
> +	return 0;
> +}
> +
>  static void send_shallow_info(struct upload_pack_data *data)
>  {
>  	/* No shallow info needs to be sent */
> @@ -1720,7 +1730,7 @@ static void send_shallow_info(struct upload_pack_data *data)
>  
>  	if (!send_shallow_list(data) &&
>  	    is_repository_shallow(the_repository))
> -		deepen(data, INFINITE_DEPTH);
> +		for_each_commit_graft(send_shallow_graft, &data->writer);
>  
>  	packet_delim(1);
>  }

Without a depth requested by the client, protocol v2 falls back to
deepen(..., INFINITE_DEPTH), triggering a full history traversal just to
find shallow boundaries, which is particularly pathological on long
histories with merges.

The above sidesteps the issue by simply sending the repository's known
shallow grafts via for_each_commit_graft(send_shallow_graft,
&data->writer), mirroring the O(1) fast path already present in protocol
v0. Using send_shallow_graft() routes the output through data->writer,
resolving the sideband issue raised in v1.

The new test case in t/t5537-fetch-shallow.sh correctly exercises the
sideband-all path to prevent regressions.

> diff --git a/shallow.c b/shallow.c
> index 8e244a5669..921db5e17a 100644
> --- a/shallow.c
> +++ b/shallow.c
> @@ -209,7 +209,8 @@ static struct commit_list *get_shallows_or_depth(struct object_array *heads,
>  				*depth_slot = xmalloc(sizeof(int));
>  				**depth_slot = cur_depth;
>  			} else {
> -				if (cur_depth >= **depth_slot)
> +				if (depth == INFINITE_DEPTH ||
> +				    cur_depth >= **depth_slot)
>  					continue;
>  				**depth_slot = cur_depth;
>  			}

OK.  If a commit has already been visited, any shorter path to it cannot
possibly reveal new ancestors because an INFINITE_DEPTH walk has no
depth limit. Thus, simply continuing to the next iteration rather than
redundantly re-visiting the commit is completely safe and averts
exponential explosion in heavily merged histories.

Looking good.

Thanks.
