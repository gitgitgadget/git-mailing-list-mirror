Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798017502;
	b=UTck2yg7RpGVCQmHKSGHtCopSEvp9CZ/70z639ni7HgadVaoR0DBchO8eiCywGewpMLU
	 voi5KhfxfVZxiayqqxMVR3aWl3Qu97eIG3ZiaRSqnFleXH/KGRRqu1WhEgn3xiVkK1NNL
	 pDoQQaEWf0yxF56tc/O658fZbtP/Y8ws5EeOG+Vyl68Y7S0vyC5xPavdRG/soT3uyY4sq
	 4PYwFzpJ+xDbnRMPA38dn3XGrrY/KlSI+wGamF3IWe9PlUPrQHH3O8jno0clI/lQGo2qN
	 oiul0TQJFrDfr8elK4nkxI/M6rFBgwXdALv0vW/dg7Wy8fu9zrA/U9QcNfWp7vC6u0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798017502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uUWvAyeNqcxwBrE8Y9g1U+NwMc4tUFk2g1pldjEQfVE=;
	b=X1fewTSPjtMyCgKOwAYqc8PgitiAZ2nk3h8ySkkVEskAXbM6ShWuzq0Zf1o4T77rJj0v
	 UkTQEo3I+6a1Lq6atUVKuhQgBZcHAzTy1ugStIZZfWqS4DaZAkkQZMoa4KmMjQOwjr4ex
	 hBcW9V5DQRK+Uv6TctVTN8XYGU9rPp3UEaC8cYkYW2A6Ks2klLV6XxzbNXgF8gEYGT3aD
	 Aw47zy0UI0oa5TLTRXXBQZv1Y7YJl4HbAK0wOICqXSVMK9JD/PXszZ+skI1twlY4E8Ox+
	 hmrX37petbT9RmuzcZOJNJTL8nDxIrYB93fuVkgb0ITovMOeEzwcz/80SR+vA88tJUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DIm3pIXz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b0CyvKwi;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 117BF606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:18:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 117BF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=DIm3pIXz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=b0CyvKwi
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 2241A14001DA
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 04:18:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 23 Dec 2026 04:18:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798017501; x=1798103901; bh=uUWvAyeNqc
	xwBrE8Y9g1U+NwMc4tUFk2g1pldjEQfVE=; b=DIm3pIXztn2uCrnrBYnbGHk8KY
	pMeugAsdsJhpszeD4V/thP0t7G7OX7QfJLhG8LhdDLbFmXISfz5F295CqydhkxB8
	8aknut4F0gd8WE0Ht/WuIz4SYNboduTEO5tJm1XfB3thBdtNlSge4cCDKqakAE/2
	1f0vUja2sZWsVmqwH+ff/v8a0E07qUxd7VDjQPOPJQ+vIJ2IhV8L3UyE6cgWCgD+
	IQ1Xl4q3+yW/TO59qNFoEtoXPRD7m7kvWPIHJSdCexCqQu/bNhEqdRgd4vba3jG2
	kbr2zcK9dmZoTEwtPGBsrnkdZ7vElx5v/OfJtRgFL5j6ZuqKTe+JdPiFN7Ag==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798017501; x=1798103901; bh=uUWvAyeNqcxwBrE8Y9g1U+NwMc4tUFk2g1p
	ldjEQfVE=; b=b0CyvKwif0XyqpZhi5snsU0tv9IkF7k3kgsqLDQORj/cTjiIfWj
	fp+QeYxbjac7ElweD5f6MYI+1KJp73XRi9geixpQikcn9mae8rSp+f63wngTGONJ
	2/+aKCB84W0US4llqQ/IkAu7F5DWPguMG92smiAIoLL9buE/5U4oxmWgLyAl5xAQ
	Qsj4GoO+KbFQLJHgMJTv2gU0BBIiA7MTb47PAiUI8zsvhZ+jbARiE0uYgMJZADd2
	uKDuLQx4A6RWxNCV043KVTRQflKozAeJwGlfPwmsHBxTk6VgOuydGFXbHO8wO9rA
	iDv5abu1OOYlfk1N2Q9taYvhWDoolcAh9Pg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798017501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:MLrlI0o48mDOAD95h2+TaWllgEVGR9GgueU00Qkm58WyABc
	+yxXEYAguPPKBnJ/loxE1FwzqRX1tGI11xm1o76OfkEBmGvydH4gAcgVggx75ei1
	qgyWUqLyNUshW5DiHjuJn96kaqTMZS+knklONtVMHu7sC594Ukvo0OcJGzKqtNYA
	+qvdv6WIJ5c8bvWdxh8wRoOAakgNXFvqUz9bAMy+A6bR24arZ+3tNcgOZdDWFdEH
	garN/XMe7Mc20kUp+I04hJV0c4p1IZrLJkLtx1hquF8zajjgFReE/rIWtbZn2pGB
	pUghBC0s8Lo6CNU0EBp6pSrC/b8vWovMKM4iIgg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:J9dzOOCnw9FnXGlo8jvd/6QsLw/FtEaH7E/GNU7g6Mc=:uPHNsPwApix0+vmdHSRu6sPaANNGaG4JEVPQ51baZCE=;
X-ME-Sender: <xms:3ZEra1J4Y2xdXmj7Kjm57OIsG0cbLX3RTRyRQv8LhAOkBRKl4rL6vw>
    <xme:3ZEra4DNOKdKNXXbbOuJTPels6eFc9BLobzR3i4OmMlEdziLtQYXMCkN0dwjfFKrL
    aEr2cK5P6LT6YeihF9VLwzN8K8Q7O5-lzw-LEbDvpe9mf7GmvvwFA>
X-ME-Received: <xmr:3ZEra2AS41AkuUl-J9sZb0dKMd-fyh7W-kooETkDl1Put5kttfCjLWJtty2auditXjhpTbW7hZdm4wdNUSilnbIbHgnlPxHqUg>
X-ME-Proxy-Cause: dmFkZTGXSCxxxU7VON2GWJQ1dPrcbSjkLgRk4hs+or21R0xDo01wxm1o42p8EtP7gczP9e
    EQgTgRUViQGImfUy4phfJlsY1odClht6+IZ5oIgRjyuiskcO6SIRdETRwX6PlfGrjCRMfI
    XbA9x3uWQIbC27kGq8rDJmHgA+Up0zQ46tmnqg47LmujCuSlgU79z0Nc1jp5F+GLInmIJ1
    iJuDGW+T2cBPZP27Bk9E5A2zIifNumeCtmip6hfQ2MPUk7q0sIvA/2qwDwYrdeQSPHpI06
    mEt7vV19OSettLqi+j/entcC6vXZMLYN+QxpODpWCBUWVzmfU7JK6On71uiO5kKcw4hlp/
    ulhHYbmr5urWajtqCZRFtBrC4sXas8h4A4/uHDSYB4xsPmJhRlFHLYT7LmK4+VMeCyj1O+
    7P+/yfEjnlZzIQqRQNnyPQp84Ofcd/AOcnRgxsGI46Ta1lzft52nEx1eH4UmpFCTtJja3D
    Xzd0XXCs8qNm2CWBYbEq7fu77hP+Z6UalKYGZOPs9tpNW8amyZdvDeWVniY8FHE27HqlR6
    7v5ju0StdP5RvIkmPwbYAQaoEekBq8F0R+G51rQJ86vV9ChqTtevxKZa4nEUiks9YSzYck
    lKZ6JYAbpG5NmyMg4gFhU98v/h/sXt1Pwg4mzHKwIxGugu4B/644gD7QQ0Jg
X-ME-Proxy: <xmx:3ZErayA9Uil0jCxvDPSwAwDnbs2k1SxfuAcJdAkAmyjrdsx6LHAAiw>
    <xmx:3ZEra5qDhMnURrEZgYq2YV2O6qOUlZDoqtk1bu6gzIK6iK2FSZW8BQ>
    <xmx:3ZEra0m-nL2eCA2JSAKlROvaYZJFMiVWjMRSqJjPwLLwh-49iKIMZg>
    <xmx:3ZEraxzjN55-p52zqUz1BL0n2qNHIiGmFaB6qf7MkqPYtBqywB9avg>
    <xmx:3ZEra1RHlDn_MPjRifb5bEXbhxD-0eVgRU8a8DxvhZcHeqnqwy9p0wMh>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 04:18:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Aniket Gupta <aniketgupta3001@gmail.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>
Subject: Re: [PATCH v2 6/7] push: offer a force push after rewriting pushed
 commits
In-Reply-To: <1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Tue, 22 Dec 2026
	22:58:32 +0000")
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
	<1761d4d525562b71e6586003baf97a86d40b6da4.1797980313.git.gitgitgadget@gmail.com>
Date: Wed, 23 Dec 2026 18:18:19 +0900
Message-ID: <xmqqik0kfj8k.fsf@gitster.g>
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
> After amending or rebasing commits you already pushed, "git push" is
> rejected with a hint to run "git pull" first. Pulling merges the old
> copies of the same work back in.
>
> When the rejected remote tip is a commit your branch pointed to before,
> according to its reflog, the remote carries no work you have not seen.
> Name the branch and offer a force push next to the pull:
>
>   hint: Updates were rejected because 'origin/topic' has diverged
>   hint: from your current branch. Use 'git pull origin topic'
>   hint: to integrate the remote changes, or replace them with
>   hint: 'git push --force-with-lease origin topic'.
>   hint: See the 'Note about fast-forwards' in 'git push --help' for details.
>
> Offer the force push only when the remote-tracking branch is at that
> tip as well. With a missing or stale remote-tracking branch
> "git push --force-with-lease" is rejected with "stale info", so the
> hint to pull stays as it is.

With the remote-tracking tip check, "--force-with-lease" that would
immediately fail with "stale info" is prevented, which makes sense.


> +/*
> + * Was "refname" ever at "oid" according to its reflog? Then a remote
> + * sitting at "oid" carries no work we have not seen, only commits we
> + * have since rewritten, for example with 'commit --amend' or 'rebase'.
> + */
> +static int local_ref_used_to_be_at(const char *refname,
> +				    const struct object_id *oid)
> +{
> +	struct reflog_has_tip_cb_data cb = { .target = oid };
> +
> +	refs_for_each_reflog_ent_reverse(get_main_ref_store(the_repository),
> +					 refname, reflog_has_tip, &cb);
> +	return cb.found;
> +}

Because REJECT_NON_FF_HEAD now requires is_push_of_head(), refname here
(which equals ref->name) is always the branch being pushed.  When a
branch has no reflog, files_for_each_reflog_ent_reverse() returns -1
without invoking the callback, so cb.found remains 0.

Returning bool here would match tracking_ref_is_current() right below.

> +
> +/*
> + * Is the remote-tracking branch of "ref" at the tip the remote has?
> + * If not, 'git push --force-with-lease' is rejected as stale.
> + */
> +static bool tracking_ref_is_current(struct remote *remote,
> +				    const struct ref *ref)
> +{
> +	struct object_id oid;
> +	char *tracking;
> +	bool current;
> +
> +	if (!remote)
> +		return false;
> +	remote = repo_remote_for_push_tracking(the_repository, remote);
> +	tracking = apply_refspecs(&remote->fetch, ref->name);
> +	current = tracking &&
> +		  !refs_read_ref(get_main_ref_store(the_repository),
> +				 tracking, &oid) &&
> +		  oideq(&oid, &ref->old_oid);
> +	free(tracking);
> +	return current;
> +}

Checking '!remote' safely protects the cmd_send_pack() caller when
--remote is not given.  As noted on the previous patch, with
hn/fetch-refmap, apply_refspecs(&remote->refmap, ...) may also be worth
considering alongside &remote->fetch.  As the other topic seems to be
ready, or very close to it, wait until it is merged to 'next', and then
rebase this series on top of a merge of the other topic into v2.98.0,
perhaps?

Other than that, looking good.
