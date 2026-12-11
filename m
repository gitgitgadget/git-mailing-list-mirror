Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797002988;
	b=JMs1hlD1xc9uVAlvKFuhVwua4ZMFQniUiKePhlXANvb6MnVfBMRa8c7Z8B/yRLxPqmA5
	 tiNyGcoi7AXydbKXyuTVJmHCWP4ULNiXBlKMjXo3n4g+4uPPelmcma9qYIMCGSIhWGvHg
	 +DzQbgfyxEYxxyQTGcxmqpJXOQhQmW5rYOwTH4vkrIzhYuBuWnyHbx+nApa7919YgeqHC
	 P7xZRzhJs6FbQdUmtCNRTG6wpvnkiPIoOMmQqSlh++m10bksfscwiFKLcOt2WCTwswMI3
	 nX/V7V6uAm2kzo1hLeWV8x20mBXgqJiNamDhcCjmXmLpjSh+VOTczRoZF3GGUARdzAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002988;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=6V1k97Mu4RuXuLVEc8W1mTAO9XT/sQoJ9KyaqdDR/Fk=;
	b=WJY3BcJrxpTYKKcfNwtDhfsDHiE8HxgMRp+pQXi1u8o1bgY0TnA8tn3w/olBn3LZDAkm
	 1EZPD+M3nWvknfHtHHLmH+0zXbZwbHQz+RHrfHFNo9VEMXB4o4Zhsxpr4ApxXXkxll0US
	 7fRT1XtOcvEvYjgkdnvWlhYYMBGMiBLkBov4jrYTRu8n0VW+UkdGBpNrSm1dccZQRHAhF
	 sDUnKw+xkXvCqneBhTwq+I+JBP+TNtW6do7bNfBtfVkbcf9tC/SppRH3Q1vvVpM6OANuV
	 /lJ5+kKs8ITdMDhcGv9J/nUzKhGb5ZmM36jADgldfZenjYjmR24aS+2sCL/wT7gPsGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=SwTtVPGV;
	arc=none smtp.remote-ip=91.218.175.39
Received: from mta0.migadu.com (out-39.mta0.migadu.com [91.218.175.39])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A1E1606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:29:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A1E1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=SwTtVPGV
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=wUj2k4pLQ8s8uSudrWuxwO2xGnA941K5SoKrD/m9irI=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797002986; v=1; x=1797607786;
 b=SwTtVPGV2DDBRfA2B8jxLad77ZFlYlRR5SZZyluR2Ma3V8omg1hZfs/5avKpVAbrfooRiwGz
 pDzUE5eJ/e98zvwiJ704R+zoqTPyroMG61Bb3vMvOL4s0A6wChYxIY5V3NB+NrU/1aRAgpSndKe
 G2SfKQpVqx1BMRZVo8QRmfdo=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id e768bf212ed4f6f7;
	Fri, 11 Dec 2026 15:29:46 +0000
X-Mizu-Trace-ID: e768bf212ed4f6f7
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH 3/8] odb: add ability to pack individual objects
In-Reply-To: <20261204-pks-objects-builtin-v1-3-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-3-155ec19bdbae@pks.im>
Date: Fri, 11 Dec 2026 16:29:43 +0100
Message-ID: <87se03rg2g.fsf@dev.null.iotcl.com.invalid>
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

Patrick Steinhardt <ps@pks.im> writes:

> The function `odb_generate_pack()` is the backend-agnostic way to
> generate a packfile. As all of its current users want to perform a graph
> walk given with haves and wants as the boundaries it does not yet have a
> way to pack only those objects that have been explicitly named.
>
> Introduce a new `NO_WALK` flag to plug this gap and implement it for the
> "files" backend. This flag will be used in a subsequent commit.
>
> While at it, drop the unneeded empty line that we used to pass to
> git-pack-objects(1) after "--not".
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  odb.h              |  6 ++++++
>  odb/source-files.c | 24 +++++++++++++++++++-----
>  2 files changed, 25 insertions(+), 5 deletions(-)
>
> diff --git a/odb.h b/odb.h
> index 72d322b3b2f..06ff7b8d3d0 100644
> --- a/odb.h
> +++ b/odb.h
> @@ -672,6 +672,12 @@ enum odb_generate_pack_flags {
>  
>  	/* Do not use bitmap indices when computing reachability. */
>  	ODB_GENERATE_PACK_DISABLE_BITMAPS = (1 << 5),
> +
> +	/*
> +	 * Do not perform an object walk and instead treat the wants as the
> +	 * exact set of objects that shall be packed.
> +	 */
> +	ODB_GENERATE_PACK_NO_WALK = (1 << 6),
>  };
>  
>  /*
> diff --git a/odb/source-files.c b/odb/source-files.c
> index 8b1df3e559f..d0947a08e10 100644
> --- a/odb/source-files.c
> +++ b/odb/source-files.c
> @@ -1124,6 +1124,18 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  	struct child_process *cp;
>  	FILE *in;
>  
> +	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
> +		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
> +			return error(_("cannot generate thin or shallow packs "
> +				       "without an object walk"));
> +		if (opts->haves.nr || opts->shallows.nr)
> +			return error(_("cannot limit the packed objects "
> +				       "without an object walk"));
> +		if (opts->filter_spec)
> +			return error(_("cannot filter objects "
> +				       "without an object walk"));
> +	}
> +
>  	CALLOC_ARRAY(generator, 1);
>  	child_process_init(&generator->cp);
>  	cp = &generator->cp;
> @@ -1151,7 +1163,8 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  		strvec_push(&cp->args, "");
>  	}
>  	strvec_push(&cp->args, "pack-objects");
> -	strvec_push(&cp->args, "--revs");
> +	if (!(opts->flags & ODB_GENERATE_PACK_NO_WALK))
> +		strvec_push(&cp->args, "--revs");
>  	strvec_push(&cp->args, "--stdout");
>  	if (opts->flags & ODB_GENERATE_PACK_THIN)
>  		strvec_push(&cp->args, "--thin");
> @@ -1205,10 +1218,11 @@ static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
>  		fprintf(in, "--shallow %s\n", oid_to_hex(&opts->shallows.oid[i]));
>  	for (size_t i = 0; i < opts->wants.nr; i++)
>  		fprintf(in, "%s\n", oid_to_hex(&opts->wants.oid[i]));
> -	fprintf(in, "--not\n");
> -	for (size_t i = 0; i < opts->haves.nr; i++)
> -		fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> -	fprintf(in, "\n");
> +	if (opts->haves.nr) {
> +		fprintf(in, "--not\n");
> +		for (size_t i = 0; i < opts->haves.nr; i++)
> +			fprintf(in, "%s\n", oid_to_hex(&opts->haves.oid[i]));
> +	}

You talk in the commit message the extra empty line is dropped, but why
is this suddenly wrapped in a `if (opts->haves.nr)`?


>  	fflush(in);
>  	if (ferror(in)) {
>  		error(_("error writing to pack-objects"));
>
> -- 
> 2.98.0.rc0.245.g55e557da3a.dirty
>

-- 
Laters,
Toon
