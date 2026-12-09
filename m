Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790484;
	b=PWRqJ/0qe/1HDfV+ceddI3/CU7bRc2h+1Q5cuksWuK+e+SbKRfL7zsTqITe6S7CmnfWV
	 VjXJVgTmtPW3GAhVjMqDnUXu032wDIOvDF3S1OZPLoyHFYx7FJPB5e5rqVegxCdj4othg
	 Qy7vg0MqX2ZPGtUlVLejimZqVfAf+HWLH/I+tijHvpMj3xrSA3n1XRNc8rOhvT2aH2EpG
	 thsUiPpBBb7CQSfyks+Vvoziqv6MnWcrFtFIsCOdT7FTwqtHblfcnOPfO32nLFfjG51eM
	 orCHTh0CP1lHC292c+jLjab40Xy8HTgSDuKX0JG3tWyS38eFPU4GW66uwA4K5OOQGBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790484;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KiPXnKUbkvfACa3jOFFX+aMBu2xB8KA3i8PWoDxfPuM=;
	b=jsqTDpjqH2gtmEhJTw4CwDevUhOlYN0QrLhl7NpSha/QhLS3JG3p20Ahu6SrbGEZmJ3J
	 jMAeEmx4a3hM0G6FsE5nSL2d3MHRvWxDoptzSHMSkqRemkeYg5yxa2UWVAh/oTC/iKNbD
	 b3RwBz7BvMM3+rpav1JjDk2VRyCtksGWK6K+/NB/p+JlpJuOT2C97XelU9UVZKe17VGQX
	 ccjWJwx/wvoo3JT11DogyLj7prCcjao71nCe2xzrFINos8BStVfaff/lzG0tHeKdVYgpQ
	 78zHMBAVFxwZUy9klcTCYtJydy9G0laYW8uNovZeSU0+sS5gMvdEbyGIRkie1FwGXxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O4mOx1O1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KLPFyBdp;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44480606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44480606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O4mOx1O1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KLPFyBdp
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 77540EC01A3
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:28:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Tue, 08 Dec 2026 23:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796790483; x=1796876883; bh=KiPXnKUbkv
	fACa3jOFFX+aMBu2xB8KA3i8PWoDxfPuM=; b=O4mOx1O1sJvd72hg/HqkbZEkiE
	PVfXYWBiHdKP1tj6fBKrPRXtkwjaNpSCwZ+Xmqiz0/eZfpO4z/Mm/u83i4BvbGud
	HHV1xG7vuN0M0BTI4qt4CnONnRLZU/F02Z9IsGjaO+9YlxfnIkf6ziO4Q6HEcQQl
	/bNoipC5wfXa69ewc8IFcLz3yBdTNwnEgaCEyyF47AypwYH4vGlbPX4x33tZTzTO
	NfmyMxw/95L7WwQa9mJlSbGAtlMhpDp6HacMUbSGGyE2v1LyLVcu9RmFm+S60oAZ
	qSzRceXKg4lMFKJIQ/05gScTC/GOJxLAikNY9QPAn/prx7ubPXyt/hDn4xaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796790483; x=1796876883; bh=KiPXnKUbkvfACa3jOFFX+aMBu2xB8KA3i8P
	WoDxfPuM=; b=KLPFyBdpLfhaAJVo+5/EcjotD0pSHZ0MzuRzJ1cny6MTHi9ovXZ
	EC1sr4YJL5uMyKszB7SJVmf0nWwznWuiiB027HdXqLgsXYHQqRubn3tfdlYK2PQQ
	7VMa1HHqdy8CCm8UrTPrpKeh5b/uwSbEeItKYibJp8T8Dz3HpZNE7UiMuKzkTblD
	oUwfp8uKNNzhG+x+EK6moVIIg+olLebGTXwinrxKiyiRcDzQI1C9n2Wo6UXD4ohF
	CE77xJkYDcdv8HvFHLeUTWN4KrbGtocdNhIU9lq5KKC34nm8unPhMf3X5SogJ/+V
	/GBTA0besP5Gp07Q3wgXdXE/26haJtS090Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796790483; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fKmYVXp2oJ1cLSZ6FLsIsNiQdOdZWFOsUKuiOvYB8q7wDrq
	RBFjGtkXzy561uQciChryHxZXl77Yxp80NuZ0R9EW3P6zcaQSk+toEI2hjsPjEGx
	ZO12HcBjE+v+LErdag72Lz5NblkcZ3R7VhEgDjuqcxr1kn95hT3LYV831OXWZ/QB
	tXWwo85Eah3EWWBnyh2v92+QLzsAV2mrqbOzMvAHcSHGsBDOoBgzSwV8xdvap4+H
	MVpAiN/Af2ARNWRu80+/dQajGp6mONarPPnXXd+Gvpf4DCzqBgX6BX6hdH6oOf5d
	u+XoqivXz2059W0/g5n0uwBRB2zXh6ColwjM2lQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:pYq8kpgkZltpUt3nG+rcFOTOrsfuOyeM6IJ6VfvYVwQ=:GwoLG0vNKO9EEcvsOTs0oEvqmdQrjk3A7QebC0krCaw=;
X-ME-Sender: <xms:09gYa9JjDMTmV3RLDM7lI7lSbjS6BxCTcPHKbkw_mvLPeZ5qwgLqfA>
    <xme:09gYa81t_rMZ_SKeDrktCYceptTZmdNti3bVDZ4jUB7AgFioC3ip2pUbjriHXUQqd
    G8cAHhoHlS-ZeHnxz1J9g5orIe9bD7guAsIf6UVCL41AGmoM7laBSs>
X-ME-Received: <xmr:09gYa_hIuoGwdJcqQyFW2K90ifEYOW5pQfl1IBpaHQHbcZhuP19UYMK_ENFOVuupvNOmsc0Bs4xeQnhuzilgV2_dehYo0S14eg69>
X-ME-Proxy-Cause: dmFkZTFsm++8S6cTpkrXGZlsxnM/2s+lw/9qha4r2Uv0CmtNsK07lAajhR4tvnNKMKBVzc
    KjxsxNrdUBAhbdKWbWBBD+/eExSP5f7zJjhE2+2HFCmIp+MjewhUfZ1OGdx6UKS2rDaQT3
    FGRnxQ8dbbX8YPusMwPlm2KeQtQKwUBeYgQkvI/HHWiMmfYteQr95LV7V1YEHon2d6xG3z
    /S/aYl7LOOKfBHTDJD91SA2kR0/l9UcL5iYmEpqizIW4mujC8VC0ON6up7B5BsRE1B3ghO
    JwHI8b3qlppt0FkwtqJI7LWcE5w8EQ1+JkGV+zOjErfUvMk4HhtT9DDHjniCTJfBsHUZGz
    xEkfidKd71wVXcc1jKcBDrDDARTDZuvRg1+DZnO+hDhzi2D+tq8TJWi+m1FQFdjvfqcM2J
    CCWn0Apds9WEZ1yVwbgAHztqcfAPSG0BaYXLiSEO5zUd2ylgllnKBNpTSE7K9XiIwcNSrL
    HrZid7vEjdTba/d3qx9LGF0woF3tVBq3xM5dJY8SDuI4tQQjD7hvvWfIUK9Awj3/16gTGp
    bL4W3Szc5bmcreQOASl99nAsqAGipF7SMtK+gzB8yYv46tbJZYywt0UoiPnAJ2tng/fy5c
    lLIKJ7FWhC093CIo4UwQX/jF6A8+WkKl5vsKJxaCa16T1+PNkTpb9d1NsOeQ
X-ME-Proxy: <xmx:09gYa1VRbdJ80qmed56Rd_MhL9a981Av2RX6eZtj1h107jfyDO69Hw>
    <xmx:09gYa2XOb-b04UQcV6njS2b6Q-NUGFEFSfnFV1DYDBcl98i3OYd1gQ>
    <xmx:09gYa9i9VftYCXvbo5-m3sJJSRRaomXKVpnT3VVxZNGlh44QE3asag>
    <xmx:09gYa5ZbOm3jcLSis3m-BOzARIk5Lfv_GKoo957DrCZdWjgjaOutIQ>
    <xmx:09gYawlI2WsXCAcSQROjpROxp7mCB1AzWqNEDdHVR2e9LqcaTBISMSU8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 23:28:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Ruilin Mao <zibuyu423@gmail.com>
Cc: git@vger.kernel.org,  ben.knoble@gmail.com,  newren@gmail.com,
  adrian.ratiu@collabora.com
Subject: Re: [PATCH v2] unpack-trees: reject missing submodules early
In-Reply-To: <20261206073310.579266-1-zibuyu423@gmail.com> (Ruilin Mao's
	message of "Sun, 6 Dec 2026 15:33:10 +0800")
References: <20261203093210.3341204-1-zibuyu423@gmail.com>
	<20261206073310.579266-1-zibuyu423@gmail.com>
Date: Wed, 09 Dec 2026 13:28:01 +0900
Message-ID: <xmqqse07ulgu.fsf@gitster.g>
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

Ruilin Mao <zibuyu423@gmail.com> writes:

> A project removes a submodule. A user who then clones the project with
> --recurse-submodules does not get that submodule's repository.
>
> Checking out an older commit with --recurse-submodules writes its
> .gitmodules file before discovering that the repository is missing.
> Checkout fails with HEAD unchanged and a modified working tree.
>
> Check that each active submodule scheduled for checkout is available
> before updating the working tree. Use the incoming .gitmodules mapping
> when checkout replaces it, and tell the user how to retry.
>
> Signed-off-by: Ruilin Mao <zibuyu423@gmail.com>
> ---
> v2: Clarify the commit message and update the author name. Diff unchanged.

The rewritten commit message and Signed-off-by line address the feedback
from v1 cleanly.

> +int verify_submodules_available(struct index_state *istate)
> +{
> +	struct repository *repo = istate->repo;
> +	struct submodule_cache cache = { 0 };
> +	const struct object_id *gitmodules_oid = NULL;
> +	const struct object_id *worktree = null_oid(repo->hash_algo);
> +	int pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
> +	int ret = 0;
> +
> +	if (pos >= 0 && (istate->cache[pos]->ce_flags & CE_UPDATE))
> +		gitmodules_oid = &istate->cache[pos]->oid;

When checkout updates or introduces .gitmodules, CE_UPDATE is set on its
cache entry in the unpacked result index.  Reading that blob directly
handles the common case where .gitmodules is not yet in the working tree
or is about to be replaced.

> +	for (unsigned int i = 0; i < istate->cache_nr; i++) {
> +		const struct cache_entry *ce = istate->cache[i];
> +		const struct submodule *sub;
> +
> +		if (!(ce->ce_flags & CE_UPDATE) || !S_ISGITLINK(ce->ce_mode))
> +			continue;
> +		/*
> +		 * Read the incoming mapping without replacing the mapping
> +		 * that check_updates() still needs to remove old submodules.
> +		 */
> +		if (gitmodules_oid && !cache.initialized) {
> +			struct parse_config_parameter data = {
> +				.cache = &cache,
> +				.gitmodules_oid = worktree,
> +				.overwrite = 1,
> +			};
> +			submodule_cache_init(&cache);
> +			ret = git_config_from_blob_oid(parse_config, GITMODULES_FILE,
> +						       repo, gitmodules_oid, &data,
> +						       CONFIG_SCOPE_SUBMODULE);
> +			if (ret < 0)
> +				break;
> +		}

Before checking out new files, check_updates() still runs unlink_entry()
for removed submodules using repo->submodule_cache, so leaving the
repository cache untouched preserves the old mapping until
load_gitmodules_file() reloads it.  The local cache is cleared before
verify_submodules_available() returns.  Tricky, but seems correct.

Should .gitmodules_oid member be pointing at gitmodules_oid instead of
worktree?  In parse_config(), is_null_oid() turns on die_on_error for
parse_fetch_recurse(), whereas config_from() passes the blob OID so
invalid fetchrecursesubmodules values in tree blobs do not die() during
lookup.  Passing gitmodules_oid would also match the object being
parsed.

> +		if (gitmodules_oid)
> +			sub = cache_lookup_path(&cache, worktree, ce->name);
> +		else
> +			sub = submodule_from_path(repo, worktree, ce->name);
> +		if (sub && check_submodule_available(repo, sub)) {
> +			ret = -1;
> +			break;
> +		}
> +	}
> +	submodule_cache_clear(&cache);
> +	return ret;
> +}

Breaking on the first missing submodule keeps the loop simple, but
should we instead collect all missing active submodules before returning
-1, so that we can save a user with several missing submodules from
finding them one by one.

> +int check_submodule_available(struct repository *repo, const struct submodule *sub)
> +{
> +	struct strbuf gitdir = STRBUF_INIT;
> +	int err, ret = 0;
> +
> +	if (!is_submodule_active_config(repo, sub) ||
> +	    is_submodule_populated_gently(sub->path, &err))
> +		return 0;
> +
> +	if (submodule_name_to_gitdir_gently(&gitdir, repo, sub->name) ||
> +	    !is_git_directory(gitdir.buf)) {
> +		ret = error(_("submodule '%s' is not available locally"), sub->path);
> +		advise_if_enabled(ADVICE_SUBMODULES_NOT_UPDATED,
> +				  _("Retry without recursing into submodules, then run\n"
> +				    "'git submodule update --init --recursive'."));
> +	}
> +	strbuf_release(&gitdir);
> +	return ret;
>  }

This handles both repository layouts cleanly.  Inactive submodules and
submodules already populated in the working tree return 0 right away.

Otherwise, when extensions.submodulePathConfig is disabled,
submodule_name_to_gitdir_gently() constructs the modules/<name> path
under the gitdir and is_git_directory() checks whether it exists.  When
the extension is enabled and submodule.<name>.gitdir is absent,
submodule_name_to_gitdir_gently() now returns -1 instead of calling
die(), letting check_submodule_available() emit the error and
submodulesNotUpdated hint.

I wonder if you want to help "git checkout -m" here a bit.  When the
command runs, switch_branches() calls merge_working_tree() once with
quiet set to 1, and on a -1 return it creates an autostash ref and calls
merge_working_tree() a second time with quiet set to 0.  Because
check_submodule_available() calls error() and advise_if_enabled()
unconditionally without consulting o->quiet, "git checkout -m
--recurse-submodules" would print the error and hint twice (and "git
checkout -q --recurse-submodules" still prints them).
