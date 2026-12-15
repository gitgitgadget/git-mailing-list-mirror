Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.218
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797347873;
	b=eCfqS7q0TyNxPP81EtIDOie2ncoAP2wqvv51UUYnqGm4gjpUZvLPH9YB3obxSCy1MUEw
	 ZdF7VE3odUSoxGtQ+tMbqGOkjxIm76eLfrDs5sxlKGHorZXJMOqM+A8CdLh+/xl0BDHJI
	 U1sz1vKILv2Oi4tUahnH7H3wTIud/GaQ3MrBpDPOz2+KbarrNQiZ5IEyVS6jeecu5SwBp
	 WGBMguN148Y9Fpq0c+A3YAs6Su3ZOJaRc+FURv7ujOYBF0ztVyCtQ1/okRiWkaccX6Ol8
	 vPg2BxG/fbL1Gv5pDdZoASbksWrHTYISMcp/hHF5slKU7YoC0ff2iVk9HbF/7D9SXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797347873;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:In-Reply-To:
	 References:Date:Message-ID:MIME-Version:Content-Type;
	bh=m69TnWNcPslB3omIx5cJFyBaW+OZA4X++rYnQlnBin4=;
	b=oV5tJl/4sXST29kyFe/sGCUDIvbSdiJ4+E9+0XqV1gfs7e2tqbmjw4HwLTrjuQJaxtB9
	 SHwM1m6pEPeu6zLN+NAVup6KVBM/8Km1jaJTVsgvX0ZBA/cCTk/HwY+KshjmAtzwVPddN
	 /8S+0IGhxgAGPv4NEHv8gqW7NctoJFHzcRgyTt/7Fia5AvmIErxusmD11zSTvnXinE2lx
	 CUeAf4cRTXh/d9TEr5CFg09HTKJcVlrx8nd6ytXYa3TMbuzKJPCMcDk6iEQkFGFmfq52F
	 afsNnSDXD5IEeEZUEQrBSyln4roVMCClOFZbJTHup4wUGNIKJb79Z6fVkDPupaXPGdw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=iotcl.com;
	spf=fail smtp.mailfrom=iotcl.com;
	dkim=pass header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=xEtQw2AR;
	arc=none smtp.remote-ip=95.215.58.218
Received: from mta1.migadu.com (out-218.mta1.migadu.com [95.215.58.218])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFBBB606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 15:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AFBBB606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=iotcl.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=iotcl.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=iotcl.com header.i=@iotcl.com header.a=rsa-sha256 header.s=key1 header.b=xEtQw2AR
X-Envelope-To: git@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=ThoGTnxyjboz4xwIt5AHGPpGHXgEByVYn+8JF1n5mZM=;
 c=simple/simple; d=iotcl.com;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797347869; v=1; x=1797952669;
 b=xEtQw2ARRoQ6lBPcrerl32NaIRkvldWmDoDwhUSnEiuq/Dv9cP/zahKIUFoAHNFJjKpelCrq
 Reqg8JT4vUsrsi9qFbu/hESG+FxeQhchWG3OxUHvujbval5LxdRXItncijg3FuRNfD0aWAfobqu
 EifhYqzQ/gbgN8j/3oKaDeQk=
X-Envelope-To: git@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id 74bcd6210d2dfea4;
	Tue, 15 Dec 2026 15:17:49 +0000
X-Mizu-Trace-ID: 74bcd6210d2dfea4
X-Migadu-Flow: FLOW_OUT
From: Toon Claes <toon@iotcl.com>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, "brian m. carlson"
 <sandals@crustytoothpaste.net>
Subject: Re: [PATCH v2 2/7] packfile: rename lifecycle functions
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-2-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
 <20261202-pks-packfile-global-statistics-v2-2-bb8be4aa552d@pks.im>
Date: Tue, 15 Dec 2026 16:17:34 +0100
Message-ID: <87cxr2r2sx.fsf@dev.null.iotcl.com.invalid>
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

> The packfile subsystem is kind of the wild west when it comes to
> function naming. None of the functions have proper subsystem prefixes
> and the naming of `struct packed_git` feels like a relic from the past.
>
> Ideally we'd modernize all of that, but that would lead to a huge amount
> of churn. Instead, let's improve the subsystem one step at a time and
> rename lifecycle-related functions to match modern best practices.
>
> Signed-off-by: Patrick Steinhardt <ps@pks.im>
> ---
>  builtin/count-objects.c  |  2 +-
>  builtin/fast-import.c    |  4 ++--
>  builtin/index-pack.c     |  8 ++++----
>  builtin/pack-objects.c   |  2 +-
>  builtin/pack-redundant.c |  2 +-
>  commit-graph.c           | 10 +++++-----
>  connected.c              |  6 +++---
>  http-push.c              |  2 +-
>  http-walker.c            |  4 ++--
>  http.c                   |  2 +-
>  midx-write.c             | 18 +++++++++---------
>  midx.c                   |  6 +++---
>  odb/source-packed.c      | 12 ++++++------
>  pack-check.c             |  2 +-
>  pack-mtimes.c            |  2 +-
>  pack-revindex.c          |  4 ++--
>  packfile.c               | 46 +++++++++++++++++++++++-----------------------
>  packfile.h               | 27 +++++++++++++--------------
>  repack-geometry.c        |  2 +-
>  repack-midx.c            |  2 +-
>  t/helper/test-bitmap.c   |  2 +-
>  21 files changed, 82 insertions(+), 83 deletions(-)
>
> diff --git a/builtin/count-objects.c b/builtin/count-objects.c
> index 3f7b20fde53..09922ae4a70 100644
> --- a/builtin/count-objects.c
> +++ b/builtin/count-objects.c
> @@ -132,7 +132,7 @@ int cmd_count_objects(int argc,
>  		repo_for_each_pack(the_repository, p) {
>  			if (!p->pack_local)
>  				continue;
> -			if (open_pack_index(p))
> +			if (packfile_open_index(p))
>  				continue;
>  			packed += p->num_objects;
>  			size_pack += p->pack_size + p->index_size;
> diff --git a/builtin/fast-import.c b/builtin/fast-import.c
> index 686e40b5143..dd43f0f3982 100644
> --- a/builtin/fast-import.c
> +++ b/builtin/fast-import.c
> @@ -906,7 +906,7 @@ static void end_packfile(void)
>  		struct branch *b;
>  		struct tag *t;
>  
> -		close_pack_windows(pack_data);
> +		packfile_close_windows(pack_data);
>  		finalize_hashfile(pack_file, cur_pack_oid.hash, FSYNC_COMPONENT_PACK, 0);
>  		fixup_pack_header_footer(the_hash_algo, pack_data->pack_fd,
>  					 pack_data->hash, pack_data->pack_name,
> @@ -1273,7 +1273,7 @@ static void *gfi_unpack_entry(
>  		 * and updating the packfile length ensures we can read
>  		 * the newly written data.
>  		 */
> -		close_pack_windows(p);
> +		packfile_close_windows(p);
>  		hashflush(pack_file);
>  
>  		/* We have to offer rawsz bytes additional on the end of
> diff --git a/builtin/index-pack.c b/builtin/index-pack.c
> index 0264c18c5f8..71048a5a8af 100644
> --- a/builtin/index-pack.c
> +++ b/builtin/index-pack.c
> @@ -1741,12 +1741,12 @@ static void read_v2_anomalous_offsets(struct packed_git *p,
>  
>  static void read_idx_option(struct pack_idx_option *opts, const char *pack_name)
>  {
> -	struct packed_git *p = add_packed_git(the_repository, pack_name,
> -					      strlen(pack_name), 1);
> +	struct packed_git *p = packfile_from_idx(the_repository, pack_name,
> +						 strlen(pack_name), 1);
>  
>  	if (!p)
>  		die(_("Cannot open existing pack file '%s'"), pack_name);
> -	if (open_pack_index(p))
> +	if (packfile_open_index(p))
>  		die(_("Cannot open existing pack idx file for '%s'"), pack_name);
>  
>  	/* Read the attributes from the existing idx file */
> @@ -1762,7 +1762,7 @@ static void read_idx_option(struct pack_idx_option *opts, const char *pack_name)
>  	 * know we haven't installed this pack (hence we never have
>  	 * read anything from it).
>  	 */
> -	close_pack_index(p);
> +	packfile_close_index(p);
>  	free(p);
>  }
>  
> diff --git a/builtin/pack-objects.c b/builtin/pack-objects.c
> index 87c3102e622..9c375811937 100644
> --- a/builtin/pack-objects.c
> +++ b/builtin/pack-objects.c
> @@ -4724,7 +4724,7 @@ static void loosen_unused_packed_objects(void)
>  		if (!p->pack_local || p->pack_keep || p->pack_keep_in_core)
>  			continue;
>  
> -		if (open_pack_index(p))
> +		if (packfile_open_index(p))
>  			die(_("cannot open pack index"));
>  
>  		for (i = 0; i < p->num_objects; i++) {
> diff --git a/builtin/pack-redundant.c b/builtin/pack-redundant.c
> index 86749bb7e77..1b437bb6565 100644
> --- a/builtin/pack-redundant.c
> +++ b/builtin/pack-redundant.c
> @@ -546,7 +546,7 @@ static struct pack_list * add_pack(struct packed_git *p)
>  	l.pack = p;
>  	llist_init(&l.remaining_objects);
>  
> -	if (open_pack_index(p)) {
> +	if (packfile_open_index(p)) {
>  		llist_free(l.remaining_objects);
>  		return NULL;
>  	}
> diff --git a/commit-graph.c b/commit-graph.c
> index da65cd3deb9..c3b04e8c1f4 100644
> --- a/commit-graph.c
> +++ b/commit-graph.c
> @@ -1950,21 +1950,21 @@ static int fill_oids_from_packs(struct write_commit_graph_context *ctx,
>  	for (i = 0; i < pack_indexes->nr; i++) {
>  		struct packed_git *p;
>  
> -		p = add_packed_git(ctx->r, pack_indexes->items[i].string,
> -				   strlen(pack_indexes->items[i].string), 1);
> +		p = packfile_from_idx(ctx->r, pack_indexes->items[i].string,
> +				      strlen(pack_indexes->items[i].string), 1);
>  		if (!p) {
>  			ret = error(_("error adding pack %s"), pack_indexes->items[i].string);
>  			goto cleanup;
>  		}
> -		if (open_pack_index(p)) {
> +		if (packfile_open_index(p)) {
>  			ret = error(_("error opening index for %s"), pack_indexes->items[i].string);
> -			close_pack(p);
> +			packfile_close(p);
>  			free(p);
>  			goto cleanup;
>  		}
>  		for_each_object_in_pack(p, add_packed_commits, ctx,
>  					ODB_FOR_EACH_OBJECT_PACK_ORDER);
> -		close_pack(p);
> +		packfile_close(p);
>  		free(p);
>  	}
>  
> diff --git a/connected.c b/connected.c
> index bfb771e4695..fbacff734b6 100644
> --- a/connected.c
> +++ b/connected.c
> @@ -207,8 +207,8 @@ int check_connected(struct repository *repo,
>  		strbuf_add(&idx_file, transport->pack_lockfiles.items[0].string,
>  			   base_len);
>  		strbuf_addstr(&idx_file, ".idx");
> -		new_pack = add_packed_git(repo, idx_file.buf,
> -					  idx_file.len, 1);
> +		new_pack = packfile_from_idx(repo, idx_file.buf,
> +					     idx_file.len, 1);
>  		strbuf_release(&idx_file);
>  	}
>  
> @@ -239,7 +239,7 @@ int check_connected(struct repository *repo,
>  
>  	sigchain_pop(SIGPIPE);
>  	if (new_pack) {
> -		close_pack(new_pack);
> +		packfile_close(new_pack);
>  		free(new_pack);
>  	}
>  	return finish_command(&rev_list) || err;
> diff --git a/http-push.c b/http-push.c
> index b8f3faaed95..d5335c023c8 100644
> --- a/http-push.c
> +++ b/http-push.c
> @@ -318,7 +318,7 @@ static void start_fetch_packed(struct transfer_request *request)
>  		release_request(request);
>  		return;
>  	}
> -	close_pack_index(target);
> +	packfile_close_index(target);
>  	request->target = target;
>  
>  	fprintf(stderr,	"Fetching pack %s\n",
> diff --git a/http-walker.c b/http-walker.c
> index 4f50dd9b8d0..de43d9cf673 100644
> --- a/http-walker.c
> +++ b/http-walker.c
> @@ -435,7 +435,7 @@ static int http_fetch_pack(struct walker *walker, struct alt_base *repo,
>  	target = packfile_list_find_oid(repo->packs.head, oid);
>  	if (!target)
>  		return -1;
> -	close_pack_index(target);
> +	packfile_close_index(target);
>  
>  	if (walker->get_verbosely) {
>  		fprintf(stderr, "Getting pack %s\n",
> @@ -588,7 +588,7 @@ static void cleanup(struct walker *walker)
>  			alt_next = alt->next;
>  
>  			for (e = alt->packs.head; e; e = e->next) {
> -				close_pack(e->pack);
> +				packfile_close(e->pack);
>  				free(e->pack);
>  			}
>  			packfile_list_clear(&alt->packs);
> diff --git a/http.c b/http.c
> index d79678d01f0..e86bebdffb2 100644
> --- a/http.c
> +++ b/http.c
> @@ -2658,7 +2658,7 @@ static int fetch_and_setup_pack_index(struct packfile_list *packs,
>  
>  	ret = verify_pack_index(new_pack);
>  
> -	close_pack_index(new_pack);
> +	packfile_close_index(new_pack);
>  	free(tmp_idx);
>  	if (ret) {
>  		free(new_pack);
> diff --git a/midx-write.c b/midx-write.c
> index 3038bbfad26..d5be4e40843 100644
> --- a/midx-write.c
> +++ b/midx-write.c
> @@ -172,17 +172,17 @@ static void add_pack_to_midx(const char *full_path, size_t full_path_len,
>  			return;
>  
>  		ALLOC_GROW(ctx->info, ctx->nr + 1, ctx->alloc);
> -		p = add_packed_git(ctx->repo, full_path, full_path_len, 0);
> +		p = packfile_from_idx(ctx->repo, full_path, full_path_len, 0);
>  		if (!p) {
>  			warning(_("failed to add packfile '%s'"),
>  				full_path);
>  			return;
>  		}
>  
> -		if (open_pack_index(p)) {
> +		if (packfile_open_index(p)) {
>  			warning(_("failed to open pack-index '%s'"),
>  				full_path);
> -			close_pack(p);
> +			packfile_close(p);
>  			free(p);
>  			return;
>  		}
> @@ -1464,7 +1464,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
>  		 * Ignore failures as they can be expected and are not
>  		 * fatal during this selection time.
>  		 */
> -		open_pack_index(oldest);
> +		packfile_open_index(oldest);
>  
>  		if (opts->packs_to_drop && opts->packs_to_drop->nr)
>  			BUG("cannot write a MIDX bitmap during expiration");
> @@ -1480,7 +1480,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
>  
>  			if (!oldest->num_objects || p->mtime < oldest->mtime) {
>  				oldest = p;
> -				open_pack_index(oldest);
> +				packfile_open_index(oldest);
>  				ctx.preferred_pack_idx = i;
>  			}
>  		}
> @@ -1505,7 +1505,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
>  	if (ctx.preferred_pack_idx != NO_PREFERRED_PACK) {
>  		struct packed_git *preferred = ctx.info[ctx.preferred_pack_idx].p;
>  
> -		if (open_pack_index(preferred))
> +		if (packfile_open_index(preferred))
>  			die(_("failed to open preferred pack %s"),
>  			    ctx.info[ctx.preferred_pack_idx].pack_name);
>  
> @@ -1828,7 +1828,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
>  cleanup:
>  	for (size_t i = 0; i < ctx.nr; i++) {
>  		if (ctx.info[i].p) {
> -			close_pack(ctx.info[i].p);
> +			packfile_close(ctx.info[i].p);
>  			free(ctx.info[i].p);
>  		}
>  		free(ctx.info[i].pack_name);
> @@ -1944,7 +1944,7 @@ int expire_midx_packs(struct odb_source_packed *source, unsigned flags)
>  			continue;
>  
>  		pack_name = xstrdup(m->packs[i]->pack_name);
> -		close_pack(m->packs[i]);
> +		packfile_close(m->packs[i]);
>  
>  		string_list_insert(&packs_to_drop, m->pack_names[i]);
>  		unlink_pack_path(pack_name, 0);
> @@ -2000,7 +2000,7 @@ static int want_included_pack(struct multi_pack_index *m,
>  		return 0;
>  	if (p->is_cruft)
>  		return 0;
> -	if (open_pack_index(p) || !p->num_objects)
> +	if (packfile_open_index(p) || !p->num_objects)
>  		return 0;
>  	return 1;
>  }
> diff --git a/midx.c b/midx.c
> index 2d4feeeadeb..d2b8a3a4a5e 100644
> --- a/midx.c
> +++ b/midx.c
> @@ -1023,8 +1023,8 @@ int verify_midx_file(struct odb_source_packed *source, unsigned flags)
>  			uint32_t pack_int_id = pairs[i-1].pack_int_id;
>  			struct packed_git *p = nth_midxed_pack(m, pack_int_id);
>  
> -			close_pack_fd(p);
> -			close_pack_index(p);
> +			packfile_close_fd(p);
> +			packfile_close_index(p);
>  		}
>  
>  		nth_midxed_object_oid(&oid, m, pairs[i].pos);
> @@ -1035,7 +1035,7 @@ int verify_midx_file(struct odb_source_packed *source, unsigned flags)
>  			continue;
>  		}
>  
> -		if (open_pack_index(e.p)) {
> +		if (packfile_open_index(e.p)) {
>  			midx_report(_("failed to load pack-index for packfile %s"),
>  				    e.p->pack_name);
>  			break;
> diff --git a/odb/source-packed.c b/odb/source-packed.c
> index 7fcbbb4fe9e..87e2dcdf52e 100644
> --- a/odb/source-packed.c
> +++ b/odb/source-packed.c
> @@ -351,7 +351,7 @@ static int odb_source_packed_for_each_prefixed_object(
>  		if (should_exclude_pack(e->pack, opts->flags))
>  			continue;
>  
> -		if (open_pack_index(e->pack)) {
> +		if (packfile_open_index(e->pack)) {
>  			pack_errors = true;
>  			continue;
>  		}
> @@ -459,7 +459,7 @@ static int odb_source_packed_for_each_object(struct odb_source *source,
>  		if (bitmap && bitmap_index_contains_pack(bitmap, p))
>  			continue;
>  
> -		if (open_pack_index(p)) {
> +		if (packfile_open_index(p)) {
>  			pack_errors = 1;
>  			continue;
>  		}
> @@ -498,7 +498,7 @@ static int odb_source_packed_count_objects(struct odb_source *source,
>  	for (e = packfile_store_get_packs(packed); e; e = e->next) {
>  		if (e->pack->multi_pack_index)
>  			continue;
> -		if (open_pack_index(e->pack)) {
> +		if (packfile_open_index(e->pack)) {
>  			ret = -1;
>  			goto out;
>  		}
> @@ -615,7 +615,7 @@ static int odb_source_packed_find_abbrev_len(struct odb_source *source,
>  	for (e = packfile_store_get_packs(packed); e; e = e->next) {
>  		if (e->pack->multi_pack_index)
>  			continue;
> -		if (open_pack_index(e->pack) || !e->pack->num_objects)
> +		if (packfile_open_index(e->pack) || !e->pack->num_objects)
>  			continue;
>  
>  		find_abbrev_len_for_pack(e->pack, oid, min_len, &min_len);
> @@ -847,7 +847,7 @@ static void odb_source_packed_close(struct odb_source *source)
>  	for (struct packfile_list_entry *e = packed->packs.head; e; e = e->next) {
>  		if (e->pack->do_not_close)
>  			BUG("want to close pack marked 'do-not-close'");
> -		close_pack(e->pack);
> +		packfile_close(e->pack);
>  	}
>  	if (packed->midx)
>  		close_midx(packed->midx);
> @@ -880,7 +880,7 @@ static int verify_packs(struct odb_source_packed *source,
>  
>  	if (opts->flags & ODB_FSCK_PROGRESS) {
>  		for (e = packfile_store_get_packs(source); e; e = e->next) {
> -			if (open_pack_index(e->pack))
> +			if (packfile_open_index(e->pack))
>  				continue;
>  			total += e->pack->num_objects;
>  		}
> diff --git a/pack-check.c b/pack-check.c
> index 605811b7b09..e6663bb8e16 100644
> --- a/pack-check.c
> +++ b/pack-check.c
> @@ -184,7 +184,7 @@ int verify_pack_index(struct packed_git *p)
>  {
>  	int err = 0;
>  
> -	if (open_pack_index(p))
> +	if (packfile_open_index(p))
>  		return error("packfile %s index not opened", p->pack_name);
>  
>  	/* Verify SHA1 sum of the index file */
> diff --git a/pack-mtimes.c b/pack-mtimes.c
> index 8e1f2dec0ef..8ce9c808e7f 100644
> --- a/pack-mtimes.c
> +++ b/pack-mtimes.c
> @@ -106,7 +106,7 @@ int load_pack_mtimes(struct packed_git *p)
>  	if (p->mtimes_map)
>  		return ret; /* already loaded */
>  
> -	ret = open_pack_index(p);
> +	ret = packfile_open_index(p);
>  	if (ret < 0)
>  		goto cleanup;
>  
> diff --git a/pack-revindex.c b/pack-revindex.c
> index 62387ae6320..5de5e4064ba 100644
> --- a/pack-revindex.c
> +++ b/pack-revindex.c
> @@ -176,7 +176,7 @@ static int create_pack_revindex_in_memory(struct packed_git *p)
>  	if (git_env_bool(GIT_TEST_REV_INDEX_DIE_IN_MEMORY, 0))
>  		die("dying as requested by '%s'",
>  		    GIT_TEST_REV_INDEX_DIE_IN_MEMORY);
> -	if (open_pack_index(p))
> +	if (packfile_open_index(p))
>  		return -1;
>  	create_pack_revindex(p);
>  	return 0;
> @@ -281,7 +281,7 @@ int load_pack_revindex_from_disk(struct packed_git *p)
>  	if (p->revindex_data)
>  		return 0;
>  
> -	if (open_pack_index(p))
> +	if (packfile_open_index(p))
>  		return -1;
>  
>  	revindex_name = pack_revindex_filename(p);
> diff --git a/packfile.c b/packfile.c
> index 5aa9b009174..95a97c302c7 100644
> --- a/packfile.c
> +++ b/packfile.c
> @@ -155,7 +155,7 @@ int load_idx(const char *path, const unsigned int hashsz, void *idx_map,
>  	return 0;
>  }
>  
> -int open_pack_index(struct packed_git *p)
> +int packfile_open_index(struct packed_git *p)
>  {
>  	char *idx_name;
>  	size_t len;
> @@ -177,7 +177,7 @@ uint32_t get_pack_fanout(struct packed_git *p, uint32_t value)
>  	const uint32_t *level1_ofs = p->index_data;
>  
>  	if (!level1_ofs) {
> -		if (open_pack_index(p))
> +		if (packfile_open_index(p))
>  			return 0;
>  		level1_ofs = p->index_data;
>  	}
> @@ -189,7 +189,7 @@ uint32_t get_pack_fanout(struct packed_git *p, uint32_t value)
>  	return ntohl(level1_ofs[value]);
>  }
>  
> -static struct packed_git *alloc_packed_git(struct repository *r, int extra)
> +static struct packed_git *packfile_new(struct repository *r, int extra)
>  {
>  	struct packed_git *p = xmalloc(st_add(sizeof(*p), extra));
>  	memset(p, 0, sizeof(*p));
> @@ -211,7 +211,7 @@ struct packed_git *parse_pack_index(struct repository *r, unsigned char *sha1,
>  {
>  	char *path = pack_path_from_idx(idx_path);
>  	size_t alloc = st_add(strlen(path), 1);
> -	struct packed_git *p = alloc_packed_git(r, alloc);
> +	struct packed_git *p = packfile_new(r, alloc);
>  
>  	memcpy(p->pack_name, path, alloc); /* includes NUL */
>  	free(path);
> @@ -268,7 +268,7 @@ static int unuse_one_window(struct object_database *odb)
>  	return 0;
>  }
>  
> -void close_pack_windows(struct packed_git *p)
> +void packfile_close_windows(struct packed_git *p)
>  {
>  	while (p->windows) {
>  		struct pack_window *w = p->windows;
> @@ -283,7 +283,7 @@ void close_pack_windows(struct packed_git *p)
>  	}
>  }
>  
> -int close_pack_fd(struct packed_git *p)
> +int packfile_close_fd(struct packed_git *p)
>  {
>  	if (p->pack_fd < 0)
>  		return 0;
> @@ -295,7 +295,7 @@ int close_pack_fd(struct packed_git *p)
>  	return 1;
>  }
>  
> -void close_pack_index(struct packed_git *p)
> +void packfile_close_index(struct packed_git *p)
>  {
>  	if (p->index_data) {
>  		munmap((void *)p->index_data, p->index_size);
> @@ -424,7 +424,7 @@ static int close_one_pack(struct repository *r)
>  	}
>  
>  	if (lru_p)
> -		return close_pack_fd(lru_p);
> +		return packfile_close_fd(lru_p);
>  
>  	return 0;
>  }
> @@ -493,7 +493,7 @@ static int open_packed_git_1(struct packed_git *p)
>  	ssize_t read_result;
>  	const unsigned hashsz = p->repo->hash_algo->rawsz;
>  
> -	if (open_pack_index(p))
> +	if (packfile_open_index(p))
>  		return error("packfile %s index unavailable", p->pack_name);
>  
>  	if (!pack_max_fds) {
> @@ -557,7 +557,7 @@ static int open_packed_git(struct packed_git *p)
>  {
>  	if (!open_packed_git_1(p))
>  		return 0;
> -	close_pack_fd(p);
> +	packfile_close_fd(p);
>  	return -1;
>  }
>  
> @@ -634,7 +634,7 @@ unsigned char *use_pack(struct packed_git *p,
>  					  p->pack_name, mmap_os_err());
>  			if (!win->offset && win->len == p->pack_size
>  				&& !p->do_not_close)
> -				close_pack_fd(p);
> +				packfile_close_fd(p);
>  			win->next = p->windows;
>  			p->windows = win;
>  		}
> @@ -659,8 +659,8 @@ void unuse_pack(struct pack_window **w_cursor)
>  	}
>  }
>  
> -struct packed_git *add_packed_git(struct repository *r, const char *path,
> -				  size_t path_len, int local)
> +struct packed_git *packfile_from_idx(struct repository *r, const char *path,
> +				     size_t path_len, int local)
>  {
>  	struct stat st;
>  	size_t alloc;
> @@ -679,7 +679,7 @@ struct packed_git *add_packed_git(struct repository *r, const char *path,
>  	 * the use xsnprintf double-checks that)
>  	 */
>  	alloc = st_add3(path_len, strlen(".promisor"), 1);
> -	p = alloc_packed_git(r, alloc);
> +	p = packfile_new(r, alloc);
>  	memcpy(p->pack_name, path, path_len);
>  
>  	/*
> @@ -753,8 +753,8 @@ struct packed_git *packfile_store_load_pack(struct odb_source_packed *store,
>  
>  	p = strmap_get(&store->packs_by_path, key.buf);
>  	if (!p) {
> -		p = add_packed_git(store->base.odb->repo, idx_path,
> -				   strlen(idx_path), local);
> +		p = packfile_from_idx(store->base.odb->repo, idx_path,
> +				      strlen(idx_path), local);
>  		if (p)
>  			packfile_store_add_pack(store, p);
>  	}
> @@ -875,7 +875,7 @@ size_t get_size_from_delta(struct packed_git *p,
>  		 * counter is incremented before window reading and checked
>  		 * before window disposal.
>  		 *
> -		 * Other worrying sections could be the call to close_pack_fd(),
> +		 * Other worrying sections could be the call to packfile_close_fd(),
>  		 * which can close packs even with in-use windows, and to
>  		 * odb_reprepare(). Regarding the former, mmap doc says:
>  		 * "closing the file descriptor does not unmap the region". And
> @@ -1227,11 +1227,11 @@ static void delta_base_cache_evict_entry(struct packed_git *p)
>  	}
>  }
>  
> -void close_pack(struct packed_git *p)
> +void packfile_close(struct packed_git *p)
>  {
> -	close_pack_windows(p);
> -	close_pack_fd(p);
> -	close_pack_index(p);
> +	packfile_close_windows(p);
> +	packfile_close_fd(p);
> +	packfile_close_index(p);
>  	close_pack_revindex(p);
>  	close_pack_mtimes(p);
>  	oidset_clear(&p->bad_objects);
> @@ -1725,7 +1725,7 @@ int nth_packed_object_id(struct object_id *oid,
>  	const unsigned char *index = p->index_data;
>  	const unsigned int hashsz = p->repo->hash_algo->rawsz;
>  	if (!index) {
> -		if (open_pack_index(p))
> +		if (packfile_open_index(p))
>  			return -1;
>  		index = p->index_data;
>  	}
> @@ -1783,7 +1783,7 @@ off_t find_pack_entry_one(const struct object_id *oid,
>  	uint32_t result;
>  
>  	if (!index) {
> -		if (open_pack_index(p))
> +		if (packfile_open_index(p))
>  			return 0;
>  	}
>  
> diff --git a/packfile.h b/packfile.h
> index bab9931d00e..95e91e48864 100644
> --- a/packfile.h
> +++ b/packfile.h
> @@ -180,7 +180,7 @@ const char *pack_basename(struct packed_git *p);
>   * You probably don't want to use this function! It skips most of the normal
>   * sanity checks (including whether we even have the matching .pack file),
>   * and does not add the resulting packed_git struct to the internal list of
> - * packs. You probably want add_packed_git() instead.
> + * packs. You probably want packfile_from_idx() instead.

Well, upon reading it again I was wondering if this can be read a bit
dubiously? I mean if you say "does not add ... to the list" and
"probably want X() instead", would that imply X() *does* add it to the
list?

This is probably too much of a nitpick to warrant a reroll on it's own.

-- 
Laters,
Toon
