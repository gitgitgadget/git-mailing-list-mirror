Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003004;
	b=JWTT5GW5RUHAXxZf4ktQ2nNYH2i6Hjk9I+Dx+QEZMKnXH5lAmAfsP9x0ay8aml8Pw0gQ
	 4porD3aca0B0/njO0+gKrUCFf5P9if+fXSArj9c/H8h3MQg3K6Y1OZpI+ydi5Ybz/Qwzu
	 7CRA3ILhL2RO0GNwIOInalYFxUtLajqeEeP4Y/0n4XFIcCDkwBsRcqUfnNqpE5C2t+0P1
	 qvRqxonXfB4rexNSEcX33BJt/YN3BAV8tulOE+fnMBz57bZPYP3Z5Pj21y2IsbJKkAa5g
	 +3sbqZQ8tdJwrSPKrSsB+K4nVQisCE5cKI+D67x26poDm0/YjPQ6vgjLJ9iwUgZE6fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003004;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=YDuor53SjPI0gJ282o79A9XT1nFa4XJZgrKp80cYj0E=;
	b=xe2P9Em8NZCjwBtGxNmMd91Am7ooB3pGWtzKmiWMILdsSq2rVJz+wVSaRLybZjB9Mgen
	 o9s3Tl6PZYwWyAJMjhIFalFbA7C4w4fw5GGUjnBPtkw5IBUmwAeE+Xny41mtcRbWrQw0J
	 P6lK7r91orhjUyiBKdS9IvkPot5duMjDXvLk4bzi3pIwRnj2oz7MJT1N9owoN1KkbWB9j
	 Lb7Q6PMNafGgXNfwj3ykisp8L2ldlD3Z7ACOzcwanS6JsDYQW7mavrw1iPmtosjXkCkj2
	 lhy1+W8x0P8dPb0d6qJxW044LIx1Den0Uzly640N+fZludwDB9/xq4UPzoiALknGxsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=YAy269rx;
	arc=none smtp.remote-ip=91.218.175.41
Received: from mta0.migadu.com (out-41.mta0.migadu.com [91.218.175.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 162B2606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:30:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 162B2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=YAy269rx
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=lmsScoeAWSJw2LFYRmcPN/VX/qSn0KTKv7i0VznGryc=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797003002; v=1; x=1797607802;
 b=YAy269rxw6ix1ghDbU4KhknEl3H5E+Q6aSEj97yg4gUhRmpJfjPUx+XzCocs+iFuEhvXCMiR
 XjB0jWmHGFzjesNxQMWhEgfY+kK034VxHvXUfXnhwNztEAaBmFpqUb4Ce2cBPrPHX2vtxPVPRAH
 llwiCZJcQhdXKU0mx7etKRAM=
X-Envelope-To: git@vger.kernel.org
Received: by mta12.migadu.com with ESMTPS id f8ae154c5a0aa343;
	Fri, 11 Dec 2026 15:30:02 +0000
X-Mizu-Trace-ID: f8ae154c5a0aa343
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Subject: Re: [PATCH 6/8] odb: rename "incremental" optimization strategy
In-Reply-To: <20261204-pks-objects-builtin-v1-6-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
 <20261204-pks-objects-builtin-v1-6-155ec19bdbae@pks.im>
Date: Fri, 11 Dec 2026 16:29:59 +0100
Message-ID: <87pkv7rg20.fsf@dev.null.iotcl.com.invalid>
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

> The "incremental" strategy that can be passed to `odb_optimize()` is
> essentially the algorithm used by the old and venerable git-gc(1): we
> pack loose objects into packfiles, and eventually do an all-into-one
> repack when we have accumulated too many packfiles. The name for this
> strategy is misleading in multiple ways though:
>
>   - There isn't really anything incremental about this strategy, as we
>     perform full repacks very often.
>
>   - The strategy is used by the "gc" task of git-maintenance(1), but
>     there isn't really anything indicating that.
>
>   - Even more confusingly, the "incremental-repack" task of
>     git-maintenance(1) does _not_ use this strategy at all but instead
>     uses an entirely different strategy.
>
> So overall, the status quo is very confusing.
>
> Rename the strategy to "gc" to create the connection to git-gc(1) and to
> disambiguate it from the "incremental-repack" task. This is purely a
> code refactoring, the change does not have any user-facing consequences.

I was a little bit confused because you're saying 'rename "incremental"
strategy' and 'no any user-facing consequences' because you're not
mentioning in the commit message you're talking about the enum. Or it
would have helped if you would have spelled INCREMENTAL and GC in full
caps.

>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  builtin/gc.c       | 6 +++---
>  odb.h              | 8 +++++++-
>  odb/source-files.c | 4 ++--
>  3 files changed, 12 insertions(+), 6 deletions(-)
>
> diff --git a/builtin/gc.c b/builtin/gc.c
> index 68cb04a672d..c6d98427205 100644
> --- a/builtin/gc.c
> +++ b/builtin/gc.c
> @@ -550,7 +550,7 @@ static int maintenance_task_odb(struct maintenance_run_opts *opts,
>  				int aggressive)
>  {
>  	struct odb_optimize_options odb_opts = {
> -		.strategy = ODB_OPTIMIZE_INCREMENTAL,
> +		.strategy = ODB_OPTIMIZE_GC,
>  		.keep_largest_pack = keep_largest_pack,
>  		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, aggressive),
>  	};
> @@ -639,7 +639,7 @@ int cmd_gc(int argc,
>  
>  	if (opts.auto_flag) {
>  		struct odb_optimize_options optimize_opts = {
> -			.strategy = ODB_OPTIMIZE_INCREMENTAL,
> +			.strategy = ODB_OPTIMIZE_GC,
>  			OPTIMIZE_FIELDS_FROM_GC_CONFIG(&cfg, 0),
>  		};
>  
> @@ -956,7 +956,7 @@ static int maintenance_task_gc_background(struct maintenance_run_opts *opts,
>  static int gc_condition(struct gc_config *cfg)
>  {
>  	struct odb_optimize_options opts = {
> -		.strategy = ODB_OPTIMIZE_INCREMENTAL,
> +		.strategy = ODB_OPTIMIZE_GC,
>  		OPTIMIZE_FIELDS_FROM_GC_CONFIG(cfg, 0),
>  	};
>  	return odb_optimize_required(the_repository->objects, &opts);
> diff --git a/odb.h b/odb.h
> index 06ff7b8d3d0..3cb2c7dc483 100644
> --- a/odb.h
> +++ b/odb.h
> @@ -119,7 +119,13 @@ struct object_database *odb_new(struct repository *repo,
>  void odb_free(struct object_database *o);
>  
>  enum odb_optimize_strategy {
> -	ODB_OPTIMIZE_INCREMENTAL,
> +	/* Perform optimizations as git-gc(1) does. */
> +	ODB_OPTIMIZE_GC,
> +
> +	/*
> +	 * Perform optimizations trying to maintain a geometric sequence for
> +	 * data structures.
> +	 */
>  	ODB_OPTIMIZE_GEOMETRIC,
>  };
>  
> diff --git a/odb/source-files.c b/odb/source-files.c
> index d0947a08e10..39a6259a33b 100644
> --- a/odb/source-files.c
> +++ b/odb/source-files.c
> @@ -848,7 +848,7 @@ bool odb_source_files_optimize_required(struct odb_source *source,
>  	struct repository *repo = source->odb->repo;
>  
>  	switch (opts->strategy) {
> -	case ODB_OPTIMIZE_INCREMENTAL: {
> +	case ODB_OPTIMIZE_GC: {
>  		int gc_auto_threshold = 6700;
>  		int gc_auto_pack_limit = 50;
>  
> @@ -967,7 +967,7 @@ int odb_source_files_optimize(struct odb_source *source,
>  	 *   - Otherwise we perform an incremental repack.
>  	 */
>  	switch (opts->strategy) {
> -	case ODB_OPTIMIZE_INCREMENTAL:
> +	case ODB_OPTIMIZE_GC:
>  		if (!(opts->flags & ODB_OPTIMIZE_AUTO)) {
>  			struct string_list keep_pack = STRING_LIST_INIT_NODUP;
>  
>
> -- 
> 2.98.0.rc0.245.g55e557da3a.dirty
>

-- 
Laters,
Toon
