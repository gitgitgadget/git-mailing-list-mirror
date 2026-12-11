Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014254;
	b=NoD5quFBzojXPbmr0eefbOgiqJfQ1fy+wNc4bvne9UnSulpfO+Jms9A8b4Wl8H4rJ5cO
	 X9GkYJtiZeZPf5CN1XD2sOSr8mgiOMT3MQTqEqcBjwS8qbQjV4iJIY/blnGu2klQAs9iz
	 68a7duwOst4WaSrtMiY31dHUrQj2Gimkq4QXsSE46xNrthA6vpShyH+PPPsBhs+e4Fsvy
	 +qC0vtn5FEc0jIVK+V0SX3cm+930f/67p8Zb2JRZ2XFW3CqK/P5A2OM9ZDC3GnUaVtlxD
	 pTWaQZg+xAx1iuP5HBVvToi+WM7PkT+8fdX65I7hTr7FZq1tGzfy97QLgEmr27RPaNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014254;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Uuj77T11WjteWJRLypS1sZ0Ttht3T+Vrygs6PsIkF3U=;
	b=XAY41wUyq+JtHTPEz0VBnIqhMI4ucF0L8qFSZ+vKeo0y8iiGPaw36UBjR4v36PXy7TOG
	 jrTV3IqziLQcfR/K65pa0MPn3anEWpx4igsZFwFM/Y64wSDJCtiStT72Alvk55UqYTxZ3
	 MP6c9w83CCMBI0GZZAlwpVeUvmvyN2Zfp9h3VsgPwMgxdnGJULWZe1wL1SEN8IpPmV1WH
	 CIIVG2wz8pHCfMHVdOv4SiJorgQ6eCfFVbGKjerL1lSXnxPBqNc6OKhyPdls31SgUNpug
	 4d4MiIVMJZJS3Xj4upzrE3Y6f8FKZUoJMfBS0o8xL38GVJxZW4co6LAvUJwtV3XTj4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="gaEKY9I/";
	arc=none smtp.remote-ip=209.85.216.52
Received: from mail-pj1-f52.google.com (mail-pj1-f52.google.com [209.85.216.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA987606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA987606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gaEKY9I/
Received: by mail-pj1-f52.google.com with SMTP id 98e67ed59e1d1-3b421e8d111so760717a91.3
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014253; x=1797619053; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Uuj77T11WjteWJRLypS1sZ0Ttht3T+Vrygs6PsIkF3U=;
        b=gaEKY9I/yCjhoJ2QF4uaMhkiEeMVXnDtqmdJ6n9bDN3X2n39ec7hKlYUyECIRGOumG
         3XdLY+Jrxli5ROvs3/PnZYNMrgTyCSuMdRpxh+Sarh3PsqpBz+1UCvxlmrio43jyfs/M
         RCvGu7fMZIOfVfqwHuY8R5I3vXPyPThFg6LaBUb2dLUDELkR6jM9+1PMvtDy7JpLqyR4
         2Vwl7ho5W5w/aRHkFewFtKFVmVyXOttrBSr2EzgoDrbyTtFxKAPk9frJa/1/fVP3l81J
         m86vUEH0UeKK5y0evSPLX+C4c1tXK1EFREc11QfN2XEy5nlZiRNixpVKmejrN8VqbO7K
         AcdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014253; x=1797619053;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Uuj77T11WjteWJRLypS1sZ0Ttht3T+Vrygs6PsIkF3U=;
        b=C4DQ+0ZRuJOEx3G6+kjfAG16QIDNdpvTkFfjkPZtb2cjIW57BJFVbKRjh+EYIdgu1L
         4hL3JfUZiXH5adCphuYMrrU1Vg82UTDCAqtGqmiCeATgr1LUL31fdr1xUjQobM3w10Uf
         cJgCk1FA235BxC6iQsPoxY/s7mmKJhncxHeWPO3bFnuRsx3+tto4xdjlvkdIm/BFvBj2
         A6UVpcKTu/ChZ/vNMM60zX/3vf0SVJEu14zLxO67M7s2ber8BgpnyhusH7O0bpyR+wJ2
         jQyNuCNfKB5VqqOE8A49+mNhR61oykJ1TIdMo5AoONgjpVikpTC2B5RZCTRBRnjqpN0Y
         RiWg==
X-Gm-Message-State: AB4q+uEPVnkj5lE44fgRDAyzZzW5Ick9nNqgY16bXH8FyzG9h2bM8cbP
	tEX85DWaMpMxOIOtYav/DTRwWqsqeOK54FnNc4FIQnuejWT/yzVYBuI5bMnoYbpo
X-Gm-Gg: AZFdTZfaINeQpvH9UKa/3OPllIZ5B7AylMXfh2ObCd7UJtwBCzAfljzN5OioRm8n8WP
	9il8O5K0MtCrVq9LDTvTYdZOHr7JjdlM4YVLheAxKUmjGnDnuzbJErnu0uLG/d6AcY4sy6Cs8dS
	iqxP2ClmgeQBLTnDh3WGlAgLEONSjE5rhkj23prKiG6qE8xwFGPizf/FpgE/XXs6RLbOOAsnb2l
	HHhtDb/OUs2u5sY0CVR/8u40N09LnBCpka7jALzEHT1SVR21Bhr7Bw6xxrfEci7Yi1l38qf3GMS
	9MnMlIfuLU6lzSFD8pCJjxgOyyFfeSh+s5LhVUPrKyT6tyhrZEZaocKMqxIZTi0/TbJCo8NTLUe
	KwfMzrwf50/NUufIw8jsr1R+sYq+UTF3ZOQ8xDufJ9HCi59kRpPf0cLZlaOXirLzu2Ui+wgKboe
	/hruLghbNyp6GhsFqkrbWPQGJ7qd5djXNR5zFzHGDq6hJARbNYLcbv7HJq72MQzBcGGdeVmbsSQ
	V4Ly+eAf/DbxRL54NrP6LEH58KLRUUBFVHCgbmz2g7bhOnT598XTkTy0PZxOLymoJG+2u9n1y56
	QbNznB8/6Vtdo1rcswUhoNFrxlvWxsoABIwyzCb0Mphi8gFoIkbBBeshuE8r6DIVNAsicQlLjLn
	z8eHC9qw=
X-Received: by 2002:a17:90b:50cf:b0:3b3:b373:6a6a with SMTP id 98e67ed59e1d1-3b8ba7fecdamr2860562a91.28.1797014252966;
        Fri, 11 Dec 2026 10:37:32 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bc3cabc9sm2710323a91.2.2026.12.11.10.37.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:32 -0800 (PST)
Message-Id: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:24 +0000
Subject: [PATCH v2 0/7] repack: harden --drop-filtered and support --filter=blob:none
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>

This series fixes several safety and usability issues in "git repack
--drop-filtered" and adds support for --filter=blob:none so partial clones
can evict previously fetched promisor blobs.

Patches 1-3 make --drop-filtered safe against data loss and conflicting
options, Patches 4-5 make it usable in non-bare repositories while
preserving HEAD and checked-out files, and Patches 6-7 speed up pack
scanning and enable --filter=blob:none on top of that foundation:

 * Patch 1/7 stops filtering the non-promisor pack so locally created blobs
   matching the filter are not permanently deleted.
 * Patch 2/7 rejects repack options that conflict with --drop-filtered.
 * Patch 3/7 honors kept packs, --local, and preciousObjects consistently,
   and aborts if promisor pack iteration fails.
 * Patch 4/7 adds a read-only index loader flag so callers can inspect
   sparse indices without expanding them or modifying disk state.
 * Patch 5/7 checks all worktrees for in-progress operations, disables lazy
   fetches during pack and worktree inspection, and preserves HEAD and
   worktree index blobs instead of aborting.
 * Patch 6/7 iterates promisor packs in pack order, reading object types
   directly from pack entries and failing fast on iteration errors.
 * Patch 7/7 adds --filter=blob:none support and collects matching promisor
   blobs in a single pass.

Combining --drop-filtered with --geometric repacks or automatic
git-maintenance runs is left for follow-up work.

Changes since v1:

 * Patch 1: explain --exclude-promisor-objects and --indexed-objects in the
   commit message, and move the --filter-to without --filter check upfront
   next to the other option checks.
 * Patch 4: teach post_read_index_from() to handle READ_INDEX_READ_ONLY
   directly instead of branching at both call sites in
   read_index_from_ext().
 * Patches 2, 3, and 5-7 are unchanged.

Ravi Mistry (7):
  repack: do not filter non-promisor pack with --drop-filtered
  repack: reject incompatible options with --drop-filtered
  repack: respect kept packs, --local, and preciousObjects
  read-cache: add read_index_from_ext() with READ_INDEX_READ_ONLY
  repack: preserve HEAD and worktree blobs with --drop-filtered
  repack-filtered: iterate promisor packs in pack order
  repack: support --filter=blob:none with --drop-filtered

 Documentation/git-repack.adoc   |  40 +-
 builtin/repack.c                | 198 +++++----
 read-cache-ll.h                 |  21 +
 read-cache.c                    |  54 ++-
 repack-filtered.c               | 314 ++++++++++++--
 repack-promisor.c               |  15 +-
 repack.c                        |  20 +-
 repack.h                        |  28 +-
 t/t7706-repack-drop-filtered.sh | 738 +++++++++++++++++++++++++++++++-
 9 files changed, 1245 insertions(+), 183 deletions(-)


base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2352%2Frmistry%2Frepack-drop-filtered-fixes-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2352/rmistry/repack-drop-filtered-fixes-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2352

Range-diff vs v1:

 1:  817654ef59 ! 1:  82ba33901d repack: do not filter non-promisor pack with --drop-filtered
     @@ Commit message
          separate filtered pack. However, it still passes --filter=<spec> to the
          main pack-objects invocation that repacks locally created objects.
      
     -    Because no separate filtered pack is written and old packs are deleted,
     -    any locally created packed blob that matches the filter and is not in
     -    the index is omitted from the new pack and permanently lost.
     +    That pack-objects invocation also uses --exclude-promisor-objects to
     +    skip promisor objects, and --indexed-objects protects local blobs in the
     +    index from filtering. Any locally created packed blob that matches the
     +    filter and is not in the index is omitted from the new pack. Because no
     +    separate filtered pack is written and old packs are deleted, that blob
     +    is permanently lost.
      
          Stop passing --filter=<spec> to the main pack-objects invocation when
          --drop-filtered is active so only promisor blobs are filtered out, and
          add a regression test for a historical packed local blob.
      
     +    Also move the check rejecting --filter-to without --filter upfront next
     +    to the other option checks so it is decoupled from forwarding
     +    --filter=<spec> and fails before repacking promisor objects.
     +
          Signed-off-by: Ravi Mistry <rmistry@google.com>
      
       ## Documentation/git-repack.adoc ##
     @@ Documentation/git-repack.adoc: depth is 4095.
       is currently the only accepted filter. Because dropped objects must be
      
       ## builtin/repack.c ##
     +@@ builtin/repack.c: int cmd_repack(int argc,
     + 	if (dry_run && !drop_filtered)
     + 		die(_("--dry-run only takes effect with --drop-filtered"));
     + 
     ++	if (filter_to && !po_args.filter_options.choice)
     ++		die(_("option '%s' can only be used along with '%s'"),
     ++		    "--filter-to", "--filter");
     ++
     + 	if (drop_filtered) {
     + 		if (!po_args.filter_options.choice)
     + 			die(_("--drop-filtered requires --filter"));
      @@ builtin/repack.c: int cmd_repack(int argc,
       		strvec_push(&cmd.args, "--incremental");
       	}
     @@ builtin/repack.c: int cmd_repack(int argc,
      +	if (po_args.filter_options.choice && !drop_filtered)
       		strvec_pushf(&cmd.args, "--filter=%s",
       			     expand_list_objects_filter_spec(&po_args.filter_options));
     - 	else if (filter_to)
     +-	else if (filter_to)
     +-		die(_("option '%s' can only be used along with '%s'"), "--filter-to", "--filter");
     + 
     + 	if (geometry.split_factor)
     + 		cmd.in = -1;
      
       ## t/t7706-repack-drop-filtered.sh ##
      @@
 2:  5d556a9ef1 = 2:  a768187725 repack: reject incompatible options with --drop-filtered
 3:  2e7bffefb1 = 3:  6a381f4261 repack: respect kept packs, --local, and preciousObjects
 4:  381dfab0dd ! 4:  33ab354ad0 read-cache: add read_index_from_ext() with READ_INDEX_READ_ONLY
     @@ read-cache.c
       #include "gettext.h"
       #include "mem-pool.h"
       #include "name-hash.h"
     +@@ read-cache.c: static void tweak_split_index(struct index_state *istate)
     + 	}
     + }
     + 
     +-static void post_read_index_from(struct index_state *istate)
     ++static void post_read_index_from(struct index_state *istate,
     ++				 enum read_index_flags flags)
     + {
     + 	check_ce_order(istate);
     ++	if (flags & READ_INDEX_READ_ONLY)
     ++		return;
     + 	tweak_untracked_cache(istate);
     + 	tweak_split_index(istate);
     + 	tweak_fsmonitor(istate);
      @@ read-cache.c: static void set_new_index_sparsity(struct index_state *istate)
       }
       
     @@ read-cache.c: int read_index_from(struct index_state *istate, const char *path,
       	split_index = istate->split_index;
       	if (!split_index || is_null_oid(&split_index->base_oid)) {
      -		post_read_index_from(istate);
     -+		if (flags & READ_INDEX_READ_ONLY)
     -+			check_ce_order(istate);
     -+		else
     -+			post_read_index_from(istate);
     ++		post_read_index_from(istate, flags);
       		return ret;
       	}
       
     @@ read-cache.c: int read_index_from(struct index_state *istate, const char *path,
      +		freshen_shared_index(base_path, 0);
       	merge_base_index(istate);
      -	post_read_index_from(istate);
     -+	if (flags & READ_INDEX_READ_ONLY)
     -+		check_ce_order(istate);
     -+	else
     -+		post_read_index_from(istate);
     ++	post_read_index_from(istate, flags);
       	trace_performance_leave("read cache %s", base_path);
       	free(base_path);
       	return ret;
 5:  de47332439 = 5:  a260b34bfe repack: preserve HEAD and worktree blobs with --drop-filtered
 6:  6879a11cf9 = 6:  a3e66fc2d3 repack-filtered: iterate promisor packs in pack order
 7:  2e603c9441 = 7:  6feec1786f repack: support --filter=blob:none with --drop-filtered

-- 
gitgitgadget
