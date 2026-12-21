Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841687;
	b=IT8iFS2TRIeVFRwitxhgYFp3eV9OHLb/WHJk6gw60tFCWl34ZWWDYRWe9QAYhro/yNoz
	 +S9LKLtShMQpayKAI/5sltYlwbCsvnlysAO6olZ4lkv8wke4j8afkKPPadbbNXdTfAds3
	 5ApNIVGhvsCm3l+CKo0AmeuCjG3JA0E2rSa/skMTSG8uCP8ui+gv699X5mljgG1pffnuS
	 825Mrxp7xrvz4KlTnw3AOdBJ4wKQmeRnT8v3s3CCovqKz1BwvQbWzwr0cLVfk6YtYV075
	 2v87kz6Wvbc3C5x1yp+Cj0C+39HEqytsUc/gbl2LMyQvBMV9bH8u8tq4RjBf+zbZ8VA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=6xug5uhhW2ju7MmtH5aShnfI+bUG9UaB1muBxg/8aOs=;
	b=Y+OBI0fJJ16+G8ao+epiIB9lOHXa+61ne3ZjYjDflRToQ2I3HY1WUyql3yfKYqVvHZvT
	 s4jA5OhXilitV9PIrP0hbztrrmK4Y8pJ/WqH7JiCYnwSbfeyGv76yU/C4V3ofBK/mTUQO
	 nE7j0UWgyPQdWNgQNGjq7jB+uj2am6Bzwa0VM4t6uLm7SCS1uMkQjiFBX4hKmMeEw1SEh
	 +OjNp7JQQEOAo8qkjbWA7m2VVGhFV0VWbbrsPtSKy3zrfpA89nbudURkIGPZSt05rdMob
	 Dmn1XEUqZtZ0XUv9AeR+6w+U2gRS3TNtyKzdrq9AwF8Q5UdAJuyWGTZik+yGW5NMyfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nWi2CzPA;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QQ6YPvwx;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97165606A334
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97165606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nWi2CzPA;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=QQ6YPvwx
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 85609EC04CD
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:28:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Mon, 21 Dec 2026 03:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797841685; x=1797928085; bh=6xug5uhhW2
	ju7MmtH5aShnfI+bUG9UaB1muBxg/8aOs=; b=nWi2CzPAyawn03HvEXcUCG9PbG
	o++Wtertm5XAx43I8f/OgfKqv82mc2TzeHS9HH7GbvoeaPTX5rdpyaEXKTvUVnC9
	sd+EMJYctR2Th2hkBZjPJzj+TgfrFxXUm0nDa3GVPWBSmGdTAQfZQdIsAAPQxYyN
	lySoFK3tofi/HrzWXlgsvU5yDGQwn6wHEcCkVM6mW+W9CBcsr0yjBdMDrXiffR+R
	gvCNfPn3M7aYNQwTZbro9QTFrN3X2QTA3J7+8eIaqJRfO3eIN+aZhd1oBivGgen2
	oo4MLg7O75J/3fdyzdhENfG1bYdWXAZdfQBcedAmOdmyIpNRkCNWKULY0P1A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797841685; x=1797928085; bh=6xug5uhhW2ju7MmtH5aShnfI+bUG9UaB1mu
	Bxg/8aOs=; b=QQ6YPvwxqhqtH7tOS/DessfMcqTkUQXq1S8w+MaOU5+/+Mp2+mV
	jqamAR4kD9mZ626eIKv++NYc/61mlrnmv2Ref81ulxppakH+r9uJCMa13NI5Wxrr
	RttfETlAF5Ccar1K5wI9Wbw/7ZHGpKuy1KmKsuA0hBr3Q5FRiwdoVlXQZje+A9Vl
	rHAGNIjp7yUaN/vqNnr7H68ZS9b+MzPev5BhTBb+T9g1g3VPemJxWwXu1CaCCu97
	Y4eSvXoCjO5oAutpr51HUCfHBEScNMWtLUNVorgK/t6Nun7ESnJ94lVkVI77L2zt
	z0ZBQWvRq3W3gBOdQZ4BxNOAj8BM91/EJjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797841685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:s+bwWt2lvdR56V0pCflMLP8LtVrJODpZ0ESzTYw0fD5iVo0
	pPQWkXW7Uq7+QFQDEo5AG3xChHbuWaXKGwBgIVcJbn1StBhqYKgcFqALHi8vvyGY
	/1KlQRHGFkUz2Q5cYvaRAbftDwPSVNS+RJyJCpAA3Lnca+3+bY4wes1vDTGRBmSs
	2mkpOJt2hqllbZSToxq1fHjmQ1E+gLgDN9kR3PxdSGbR6a8kWieyESM1Km/Mki/2
	MLOx1UdgeBcrhCdy1rYUWg0cgvKsXOhlVz0LOOf7cfHmDkxIUjYqjOVI/K5pSq+7
	FR3mKt8xXiLmtghl0LVdw8cIWTKeeuy7lBN/oHQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:WgegeUMczC1qsUkQHBNissEcjtBhHRyfAX9vjrZlWoQ=:Q6CXnwAOPRSPibuc1kiPO+LJT4rgBggoH82nrnlXQNk=;
X-ME-Sender: <xms:FeMoawApQIoQDNTs7v1gpA6Mtr9mFCRhnRCw9pRKHoH0P0vU2GfiUQ>
    <xme:FeMoa5ZbVGn81gjooTgM8vTDROEyWB4joxU44IgaupbQf5sYMv5dBKNCYZbWzWPfV
    tLnn4zTAAG4a4OHhlX6N_SMH-o2iTMTtSC-2klccLe6055UnvY8SQ>
X-ME-Received: <xmr:FeMoa75Vjsg07TbEX9LbEnAx_R2AHQUR8MNqW7wZ9ZlwrePc3p29SfDHhKisKICY5W0d8NOpvRdnIbR5DuPWWjNfPZ3yPDXGow>
X-ME-Proxy-Cause: dmFkZTEHgjp+3wd3MFtZWW4VXPfpOktTczwV1tK+jr6v9Myd+Qgst6ua6u9TgHRCYxWCxC
    CdpqIak4WCM1IEX9+bfQoVPiD8aPUX+yKcwlafFz4FEEGUKJQOcUJWSPJefstS0El2IuxM
    Txxgp/MNFjpdx8oadhRhAvLTFvlTtXiB8MIYzmaCsXTAB1x6fjLprL4dxrDKopwHHB8v5l
    n1NgS4eNfoIdEAsXNRndVAH0zfg/jdEJcGa0azK7ZV7+zFLkD4ly251x+b1t/p/DCbcsVy
    /SPzVC0/DCsYiskAQRqkH1I6KDwZLMz6IVcg4cBQan2Zb3c5IBOJkVk8JrIfEI73a41QbQ
    oEVn7Myr/RBewUYG3/2GdpPCQup/kfzl7zZKQBN3KMJ+GpW5fgKkdW0w6And+mMziXgwxo
    Ed4uRYnSY+WAOci5Ib7KiB6SGK3hPGQjOn8lAuy1+K8ny1hjbk2St3IhbOUYNTMcQGCRZ3
    wE8YV2blIrS/GbEnHHaT3SZcuqwlBF9AWtIo9+pM5+EwGgjTLix4U23zYQInuUlHREur51
    VSmBRIkR4VDbKWn/B2MOySGbBRj/uehCiKNRuSFSKoSGKBaNOD6SVn9IXzKoo0X/HjStd4
    clwx3GbN1dv/dOMgdRs90y+UjKl4agtbVwl9pgKVA9MY7XGzT0yPwHo5w8bw
X-ME-Proxy: <xmx:FeMoayZgbJoxB9tbuewNuacGeIFqU49EDtyFaUAM8VmEjdR-BtwV_g>
    <xmx:FeMoayjRpOoGakIKw9pDN6BixpM7Pc6hd9KN9bVKXPLZfTgoTezv1A>
    <xmx:FeMoa79X84CYHpNFXalJxDBXBZ04SjAIaANIMx4nPLGYGFu9HqCE1g>
    <xmx:FeMoa1o-v2SYXTH6rBqBKqZWI3BksMnPR70GehHEbMRoKcARZA--OQ>
    <xmx:FeMoa7228uYbLc11CBHqH_PeX7wGn4AWRYzNBn7dunsYMMPg5Wt7zq8K>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:28:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v2 3/4] submodule: add
 remove_path_from_gitmodules_in_index()
In-Reply-To: <04f960ca2984d0a8dd0f365b6355a117a6a5cba0.1797355022.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Tue, 15 Dec 2026
	17:17:01 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
	<04f960ca2984d0a8dd0f365b6355a117a6a5cba0.1797355022.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:28:03 +0900
Message-ID: <xmqqqzfbdomk.fsf@gitster.g>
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

> Parsing the staged blob directly, instead of going through
> submodule_from_path(), matters for correctness: the latter populates
> the submodule cache via config_from_gitmodules(), which reads the
> working tree .gitmodules file when one exists and reads nothing at all
> without a working tree (e.g. in a bare repository).  An operation on
> the index must work solely on the index in both cases.

Switching to git_config_from_mem() on the blob from the index fixes both
the bare-repository case and the worktree-leakage problem in v1.

> +	/* Only the first "submodule.<name>.path = <path>" entry wins. */
> +	if (!value || lookup->name ||
> +	    parse_config_key(var, "submodule", &subsection, &subsection_len,
> +			     &key) < 0 ||
> +	    !subsection || strcmp(key, "path") || strcmp(value, lookup->path))
> +		goto done;

There is a subtle difference from submodule-config.c:gitmodules_cb(),
which passes overwrite = 1 to parse_config(), isn't there?

If a single section contains two "path =" entries ("path = a" followed
by "path = b"), submodule_from_path() treats "b" as the submodule's path
while this callback stops at the first match ("a").

> +/*
> + * Find the "submodule.<name>" section that contains the "path = <path>"
> + * entry in the .gitmodules config held in the `buf`/`size` memory buffer.
> + * Return the name of the matching submodule in `name` on success, -1
> + * otherwise.
> + */
> +static int gitmodules_name_for_path(const char *buf, size_t size,
> +				    const char *path, char **name)
> +{
> +	struct gitmodules_name_lookup lookup = { path, NULL };
> +
> +	if (git_config_from_mem(gitmodules_name_lookup_cb, CONFIG_ORIGIN_BLOB,
> +				GITMODULES_FILE, buf, size, &lookup, 0, NULL) < 0)
> +		return -1;
> +	*name = lookup.name;
> +	return lookup.name ? 0 : -1;
> +}

If git_config_from_mem() matches a "submodule.<name>.path" entry early
in the blob (allocating lookup.name) and then hits a syntax error on a
later line (say, an unclosed "[broken" header), git_config_from_mem()
returns -1 and gitmodules_name_for_path() returns -1 without freeing
lookup.name.  Something is leaking here.

> +
> +/*
> + * Remove the "submodule.<name>" section from the .gitmodules blob staged
> + * in istate, without touching the working tree or the submodule cache.
> + * Return 0 if the staged blob was updated, -1 otherwise.
> + */
> +int remove_path_from_gitmodules_in_index(struct index_state *istate,
> +					 const char *path)
> +{
> ...
> +	if (is_gitmodules_unmerged(istate))
> +		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
> +
> +	pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
> +	if (pos < 0)
> +		return -1; /* Nothing to do without a staged .gitmodules */
> +
> +	ce = istate->cache[pos];
> +	blob = odb_read_object(the_repository->objects, &ce->oid, &type, &size);
> +	if (!blob)
> +		die(_("unable to read staged '%s'"), GITMODULES_FILE);
> +	if (type != OBJ_BLOB)
> +		die(_("staged '%s' is not a blob"), GITMODULES_FILE);

Checking type != OBJ_BLOB catches gitlinks (mode 160000), which is good,
though symlinks (mode 120000) are also stored as OBJ_BLOB in the object
database.  There should be a check with S_ISREG(ce->ce_mode) somewhere
to ensure that you are reading from a regular file and not a symlink,
no?

Also, this function takes 'istate' (which carries '.repo') yet reads and
writes objects through the_repository->objects.  Using istate->repo
(falling back to the_repository if NULL) would avoid tying the helper to
the_repository.
