Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798184303;
	b=0POgWxg3weDMm7Fa3eC8IA3AdHvfgMYBfbp58A0VZe9wFlfbxE+LZQIDrvDEMEKZ2x/T
	 C1YildgJKA7rZcqzrCRlt8J6ICNTvaDacsILjgvTlArDLz/AsQfIgKqLWQ8GDQwXePS9A
	 Y+hBlZUQmB1Sp7/PyXzMfrdA7gr0xCPXsJyUjjnnahwrUjvLeyzN6en9lYM2LMYv4jgzM
	 KX9SrgZAFtngTvAb5bF5w/SaoTEsVP6anEcYE0xcdRvpxtEsTG5fvyzqRIUUPAVpUVnn0
	 NCcDdTouraLuNhJh6ZrZYRbRZWWwz9hCz3PCxs8Sz1H4hAUe925Iiit1rXm7AUurrbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798184303;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=51LD10cW1VChgRHhWujZ3pntDG3FvwDiyeHTX7kxsSs=;
	b=kHK8x0Z9qqdDzBSp1iaX3MehLeXkEMG27T36ULI7IDk6SMWvFekEu7Zzw69mvwRNNlWp
	 8Q8QL+7wGm1pFkQoQji75NxFpmPziQxB8SCIbGJnlIDBpIknKa/7OJZwYJa385FW+VyAl
	 vG1tcPmZDzApuksMrUUPs2v7HJ2omnO3ENgRhXh/Yh5qrxz9z7TRO/a6Ti4UvfB4DXCS/
	 ZGntYmoj9WMuBe3QtG26si0FQOYWnbrR+cHM4TwjvOiFVrXwi8R8tIfa5Pe/xqzYDACyL
	 /OhBjgDYXPy5LhNrhSH+uXvGkNuJAkIW7Nu/cEaX9gIqvYuQSjhGUDC8eChIgl9C+pA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Cef4HJ/a";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hLa+e+P7;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB635606A324
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 07:38:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CB635606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Cef4HJ/a;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hLa+e+P7
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfhigh.phl.internal (Postfix) with ESMTP id EE36C14000F9
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 02:38:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Fri, 25 Dec 2026 02:38:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798184301; x=1798270701; bh=51LD10cW1V
	ChgRHhWujZ3pntDG3FvwDiyeHTX7kxsSs=; b=Cef4HJ/arXDsb+j6WeJ+RWjuT6
	ebp7qbJ9wvJKaaXpLHtNch6pWsz5JE3M5DdeHTweJi9rwudMgK46GU73laHQyE7K
	96cTYenq0693po5rTAH+IzxtdqTLNNxP59hGNe0S4r1GzfhQjNANgIlS2hKTqa4o
	h++F7M8SnT/pmE5EOlFWX3o/rb4dbhCDfv911BsRO7dFplT9qXgNoPt0tFf2E+Xq
	GCcTq8+dRC1kXG/1uUJum7opn9yKytyFL5hFq+WLNURgUWXhE6FU799//4k3JM4c
	4uUCvL96gBIpVTSQcxGN1pd1c/pj8Hvf8idGVbIaai+pxKyR+uO8BwWAdy4Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798184301; x=1798270701; bh=51LD10cW1VChgRHhWujZ3pntDG3FvwDiyeH
	TX7kxsSs=; b=hLa+e+P7j4+T9pcXXwQQDlnf/3zEmULmTXppVGMKviZ1Wn3o0pG
	BE1qox8puYWRApHgq9sbFvV3qgHIPXuKxOo1PIkoXJFnAPG+27+EzMZBqDMjz/Z9
	piTmsby/lJ3tZBCZ5hghvlAwCI2vMIf2Yt+TsfhVWjxDh2iAwHs83XaznFu3pe/i
	SSRAVLO1VQx2awW6plYDfxmkW6Gb9rAORnNyzHbzGf4vbT0MpLmdaNx3QsZzexOn
	QRfW9eE7B+5ayaKZU2Agj4p+hjUIMYP773mMmb8v7pcpFqc77g00Tuu0vVxL5DeN
	WRWJLID6pDiVLFK+pOtQcohvpCUrEM56I4A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798184301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qINiVOLQ1UaKETWv0gHQkWTrOF4kEQQ+l6gUv8ssIy3ll/H
	8gOVZpF1Vn4wuZfFuqwwLgGLIp0aeqGM2NtcdDtM+hL6fW962VTdYyqcWgDuc0Md
	KlIbt6U9YV0emBdTjTPM96p1hqRKXVd5rO8JKjRr1a3LRG86HQn0mZbUdlbjAVrT
	PlKGGB6Vf/0A4Hp46VfWqLuHZvjGSxjucQyiRC6ZirM+c7iIas6188o4VcbIbMgf
	J57Hnqp3JtuJNSaKQ8fvLa1OctLsuI4Erhs9rzLfSJye7lEnI2Uuk6Cat99fb+7o
	whT9v5x9HtlAlY4x+i7HeVkDuC7XZlu7HlOh0Og==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IsXX6tf7Jx4zwtqB+DxOGrbGcrEziAQlPOespt5/aoA=:FjP1HZsRo5dqo12i2YlwbVaamTG1jczSewurlZKF+ls=;
X-ME-Sender: <xms:bR0ua8Evz_Tntcijf4zmMRczJDBjgZzlfwLLyCZOHaeST1YBv57LzQ>
    <xme:bR0ua5D8e7zJdz7BkWEc8AFLRy0Rn8fhGgtWx0G4qN9XYIT7hoyCA_hGfhOgRf37t
    23gA-Jr3vTMcXYeCndbK6GBDdkXkMFdcRSOA31PCUUac5jcqHt-sg>
X-ME-Received: <xmr:bR0ua_9DN6PbU1l-1Y9H1QaFYmRTV5vc6sqyiaBQo2zPhpDVIaG_67JugQCBM93Vb90XRDIklkCewmAjeLidHi32_94B1i6Z-Q>
X-ME-Proxy-Cause: dmFkZTEb51Y+hG5VIzysES0gbgoZhgb7b49wc+4mNOqsn16QOcFw9MFOHoSAhD6BgVdfp/
    IxvPRIxoPgGLmKMlYWT6cmZrLA4095/QKYpHeyxkQ7g5wzKLrMwp4ewnFLx7yBEPGAd6gL
    Mdes6pLZ+2J1HbUnh73FJTK+Fv7/BAJvVrxjc/C8mqAwYG9ied/YOuiaNItWKv3u5AUvmf
    9YEVPBntODhOpEtL5DvBrov3zPVW4h8hDixgWeHI+vgUfTvaF+N9iA6TJHBpGhV2ne6HSq
    z8P/HeGMFumkPXtMUZpQvG7SBuVagVKhQnmxUj+ORNNqpur1l2pZ8ugH/55gBwv6wbZ9RP
    IZxWfoXwyW/jKf4+0XATwPYrQjpnn3+v9YO6Ary4+l1lOrHTNvSfsr0lW/gKT6E948izbo
    X6INuy4YiR6Hu4KwncqFuPRcf1Aarih1WANpO0drSm+17El3ubGz4GxKVCvFmlbenbL2Y+
    hKKykTaAVLnKv5if04kcQeC1OPoKb8RtWhxqp0W1B1ImPJhZoVEgcIM6n4bwf+bLRfpgLB
    rfHs+hSN05pgCzG3xKW8Rbj8L0sv7zoS6EPtq/oGafTnr5Jf1dFYwSw7/P0K2XOXBK+ML9
    Vckfsnfj9iLRbBu9kWrBx82R6m9h7eUZwOKmb35QQXeeIU1DNyl/CEV98Xyw
X-ME-Proxy: <xmx:bR0ua1B9oNpxAiMiGZ1AIj5AC1C7mDGJH9Vx9Fps5OsdalkogJobrg>
    <xmx:bR0ua0QKIZNHUTpN6EtvIj68OsIFGbKCbw9CGatezA_Q5k-fWEMUfQ>
    <xmx:bR0ua8uVKlLBRWxUeHvWJ71bCb5BhjZ33MtpWXPwyqzmwKnX587Lag>
    <xmx:bR0uaw2g4m0J4SftVGThoCJIwziVn9mx8xRqDWqog53-D7Zvm7eAig>
    <xmx:bR0ua0PGuDclwqvC_eiXXI3QcaY16n8LZWzuiJ7jAWdZROa7c1Z71DoL>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 25 Dec 2026 02:38:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Paul Tarjan <github@paulisageek.com>,  Johannes
 Schindelin <johannes.schindelin@gmx.de>,  Ju Liu <ju.liu@shopify.com>
Subject: Re: [PATCH 2/2] fsmonitor: stop interning Linux watch paths with
 strintern()
In-Reply-To: <b5b43cbb62892e3fda2e26feb424a6e6812ffe0f.1797009244.git.gitgitgadget@gmail.com>
	(Ju Liu via GitGitGadget's message of "Fri, 11 Dec 2026 17:14:04
	+0000")
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
	<b5b43cbb62892e3fda2e26feb424a6e6812ffe0f.1797009244.git.gitgitgadget@gmail.com>
Date: Fri, 25 Dec 2026 16:38:19 +0900
Message-ID: <xmqqqzf5zu6s.fsf@gitster.g>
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

"Ju Liu via GitGitGadget" <gitgitgadget@gmail.com> writes:

> @@ -63,13 +63,13 @@ static int watch_entry_cmp(const void *cmp_data UNUSED,
>  static int revwatches_entry_cmp(const void *cmp_data UNUSED,
>  				const struct hashmap_entry *eptr,
>  				const struct hashmap_entry *entry_or_key,
> -				const void *keydata UNUSED)
> +				const void *keydata)
>  {
>  	const struct watch_entry *e1, *e2;
>  
>  	e1 = container_of(eptr, const struct watch_entry, ent);
>  	e2 = container_of(entry_or_key, const struct watch_entry, ent);
> -	return strcmp(e1->dir, e2->dir);
> +	return strcmp(e1->dir, keydata ? keydata : e2->dir);
>  }

Passing lookup strings through 'keydata' avoids assigning a const char
pointer to '.dir' or casting away const.  Because all current callers
pass the '.ent' member of an actual struct watch_entry, computing 'e2'
before testing 'keydata' is valid, though computing it only when
'keydata' is NULL would be even safer if a future caller ever passes a
bare struct hashmap_entry as the key.


> @@ -146,13 +148,14 @@ static void remove_watch(struct watch_entry *w, struct fsm_listen_data *data)
>  	if (w1->cookie)
>  		BUG("removing watch for '%s' which has a pending rename", w1->dir);
>  
> -	k2.dir = w->dir;
> -	hashmap_entry_init(&k2.ent, strhash(k2.dir));
> -	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, NULL);
> +	k2.dir = NULL;
> +	hashmap_entry_init(&k2.ent, strhash(w->dir));
> +	w2 = hashmap_remove_entry(&data->revwatches, &k2, ent, w->dir);
>  	if (!w2)
>  		BUG("double remove of reverse watch for '%s'", w->dir);
>  
> -	/* w1->dir and w2->dir are interned strings, we don't own them */
> +	/* w1->dir and w2->dir share one heap allocation owned by the pair */
> +	free(w1->dir);
>  	free(w1);
>  	free(w2);
>  }

Throughout the callers of remove_watch(), the '.dir' lifetime is safe
regardless of which map 'w' came from.  When fsm_listen__dtor() or
handle_events() passes an entry from '.watches', hashmap_remove_entry()
unlinks 'w1' without freeing it, so w->dir remains valid for strhash(),
the BUG() diagnostics, and the '.revwatches' removal before w1->dir, w1,
and w2 are freed.  When rename_dir() passes an entry from '.revwatches',
'w' is 'w2' and stays valid until free(w2) at the end, while the pending
rename entry holds its own xstrdup() copy of '.dir'.

> @@ -447,6 +451,7 @@ void fsm_listen__dtor(struct fsmonitor_daemon_state *state)
>  	struct fsm_listen_data *data;
>  	struct hashmap_iter iter;
>  	struct watch_entry *w;
> +	struct rename_entry *re;
>  	struct watch_entry **to_remove;
>  	size_t nr_to_remove = 0, alloc_to_remove = 0;
>  	size_t i;
> @@ -478,6 +483,8 @@ void fsm_listen__dtor(struct fsmonitor_daemon_state *state)
>  
>  	hashmap_clear(&data->revwatches); /* remove_watch freed the entries */
>  
> +	hashmap_for_each_entry(&data->renames, &iter, re, ent)
> +		free(re->dir);
>  	hashmap_clear_and_free(&data->renames, struct rename_entry, ent);
>  
>  	FREE_AND_NULL(state->listen_data);

Freeing each pending rename entry's '.dir' before
hashmap_clear_and_free() covers both stale renames on normal shutdown
and partial setup if fsm_listen__ctor() fails, since the caller invokes
fsm_listen__dtor() on cleanup.  Reusing 'iter' after the earlier watches
loop is also fine because hashmap_for_each_entry() reinitializes it.

Looking good.
