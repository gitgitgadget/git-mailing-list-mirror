Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000800;
	b=bpkPQEjYJ5yLyf6NDuthHEZdkzSXelKG+NOljfoYpMac0s1EgOE2M/XdvP44m2jA+tBa
	 W9U9mF77UJDybu9dw5eBT4xGMWQ9iThVhWpvi/lfbrgE3WlXnO/R1RCet9nvLqN/IjHDf
	 i+80kEYPmFF/jFszfJOWcPYi4baGbRYU3LgpdmlOSe5dAYie9pHPpXuJdpZMmBn5/N8Iz
	 2xzQ2pt4Kw64JRpKS9N0ImavmVxftbCoEqPo9oge9u9U1HvN1gLf/j7DCfK7lY0iD4HYH
	 eQ0/12xrvpH4mdwE+4eX7soexoDXq9bE8xp+4mJmxcio7ZT3S3D17UxYQrKy0iU7qQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000800;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2ROvrlBHGAt/Ss/iRQM5xtxysBe+Xa9+i1YtV4edN4M=;
	b=TRBVRTdcZRsUsXc5WwRFKA/ojgbbcnxNPjm/sPFqa5n5OOcgA2b0eivOeOYN5Qkt0y4d
	 e1q+cMhuSlLXhsgvlQgxkHbnPIuNJW12CdG4L5FJPYTBKs9BZ1LyoxfZ1G0cvmHPRFOQD
	 mRBW5GIeHCqhq8/5o2CmgresqLNmFqAurxLU8FXHpAFFLDp3x4IZ/jx9Jo8wS4JSQaiLS
	 gogi1WWErQ+r/Kfl+AzR/Yvfr68rTq7cHv56w4zefkdSqO1ht3SnaXLx7ujGxBsjV4SXk
	 GDgNiCV+DgOCe1kOdTknmiJvMkf0eQfnoaob5O2Z7uk5RoXrzOCiY6pPune/axS/WYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDOReCWs;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DA7F606A327
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DA7F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDOReCWs
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so11873095e9.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000797; x=1797605597; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2ROvrlBHGAt/Ss/iRQM5xtxysBe+Xa9+i1YtV4edN4M=;
        b=NDOReCWs2CTFoViWkHc0XBDwYCbU23eSNJ2FtReM/6ttEK3760Isu0zD9DbYnqE772
         ti5mAkiN0nawWaHp32YY5iXow00bT+2TVAe6ko4stOa2lV6ecIegkvmQh69XHGgwu3DC
         TXDtX1XTpzbxdDno4u02Sm0ga1zwTMZBbGs4QX25bXqmDTjaZAVBqB673UEm7Ic8UAcL
         1o2ZWj+4Urz0iegPDdzrO3byAUPX2Wg1sgZUpyiosE6NdPhmvG5jfSwP5aCKUiXnEAZk
         fCm3FidV74DuetlJOMfzgh+KnXqgLTm+mu0inVX66qdlTvyy29LOMns+atj5SIgZKv5s
         gUCw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000797; x=1797605597;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=2ROvrlBHGAt/Ss/iRQM5xtxysBe+Xa9+i1YtV4edN4M=;
        b=aJAiRDiDjBRIE2vuSfNEkFP7yYZGrqH0vLDSXV5BbHEoVUseFayuzmv66OiZ4kKSom
         HR01BnclG3F0En+k0V5p2Hm+ctF+PGahgMcz0GYroT0y/iQUlCEJmlMIn1DdzUpN65Sw
         0ypRKS1VdOWqafJHtnEtnIF9pWtzJ+RJbS6oXWi4NWVmP6VYh2NkJ3gGORcb32+RE1Di
         W8IIpHF8ebUYamd7NOJaO04ai45LudBPhKBRvgqMovqMcsX4+CoRHzwMRA3Hn8nbgVNu
         adKi2auV4D8e13YE+KL6H4aujtqfCKAEIXzX/FwHmkB9kQLZRb0BDqZoBvOpmAdv7Wul
         RwPw==
X-Gm-Message-State: APuU4Z/DZdDcHnSS1sXvoWXrs4cpGt14ba2RfRVgE82PkTE2WhXcvOsk
	/frLBz1sT2mqBWYAERtuLYFwn4msYTZxCRzns77kT3f+vED8ga7xM8r0IfQfqw==
X-Gm-Gg: AZFdTZezVFRF/bpmxy0XBkbjB5xk5acVZ3Hqka4EALobTTG92LFaQiT+D6d0INygCHL
	iU6IqyLg+dOv+ZQ1x62iSaCufcrtazvPDx0YYC/FzK+v06A60COnXeWGwVQTGazEP+4BYx59Z9T
	A6xUQBmHgog21xiVNkCqD5EH2wlIQs56Jf4X1JFr0qsNc46V94BfdgGo1iH9Qrr2BvpWSDQrOxW
	t6DUk/pd2LDIO9Eep8bQJUtSBnWlzsnIYCXD1qNdbglQfERr7DLPLTFZBG/5UlanMjsNqCIcmq9
	T9Mo1yg4tdxvIEcvamFqvYlPq4g+NIo/0kPB00qLDHaCZDzKYQBUc2ufKDYR21t8AHhpuYO1gXR
	IUxX9KkkqL31HwD6aOm3XrdrTonEssohmtNI8KPyorBKws7w1heXoZFEbo2ORnVIM5dUUyZRcjY
	wtEt61eDNyTlV0Ixw4Jipr9/sw3tHmheEENVNCaeocgpXa+qqoKjCNOF9tcQ50dLCFkRrHzx2Ih
	OwDb//c9CaAP5Jr5dthc4kS3yOKDzSXEoruuteH7XIW0uTK2bFeKcQOaWt0oled4wf6S2CG/FDE
	TXwITcc0K1+4coeKu2yt3r40ldAmLvDp4w20colWw0EIWfu0sPXE2PlGS6HLSlQLxbLiO+FxpoZ
	1JqcrGNqQjGp/YT05HvX9YSZ0IhO6lP4ODj9IBSWBXMIh7wZOnRRDC2l0OpIcEWO1L++6igg/tG
	9w35Fo9lmC/SlMeIWiSGd+BecGP9JZ5xiCruI592M=
X-Received: by 2002:a05:600c:3ba9:b0:4bc:2b82:cf2c with SMTP id 5b1f17b1804b1-4bc2b9212f1mr44082085e9.28.1797000797023;
        Fri, 11 Dec 2026 06:53:17 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:16 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Patrick Steinhardt <ps@pks.im>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 00/10] SHA-1/SHA-256 interoperability, part 3: mapping and refactoring
Date: Fri, 11 Dec 2026 15:53:02 +0100
Message-ID: <20261211145301.1583113-12-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261023072559.3204273-1-christian.couder@gmail.com>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

## Introduction

This series is the next part of brian m. carlson's SHA-1/SHA-256
interoperability work.

Its goal is to add mapping functions (odb_read_oid_map() and
odb_write_oid_map()) at the ODB layer and to implement them for the
"loose" source of the "files" backend (the "packed" source only gets
stubs for now), while refactoring "loose.{c,h}" and
"odb/source-loose.c".

In practice most of the patches are about refactoring "loose.{c,h}"
and "odb/source-loose.c", so that "loose.{c,h}" only contains
functions operating on `struct loose_object_map` and loose object
index files, while functions operating on `struct odb_source_loose`
are all in "odb/source-loose.c".

On the broad picture of the SHA-1/SHA-256 interoperability work, this
is a preparatory series before introducing pack index v3.

## Changes compared to v2

Thanks to Junio, Kaartic, brian, Ben and Patrick who reviewed or
commented on previous versions of this series.

There are two main changes compared to v2 (suggested by Patrick):

 - This series doesn't implement pack index v3 writing and reading
   anymore (patches 6-12/13 in v2). It also doesn't copy the pack
   index v3 format documentation into `gitformat-pack(5)` anymore
   (patch 13/13 in v2).

 - This series goes all the way to moving or removing all functions
   operating on `struct odb_source_loose` out of "loose.{c,h}", so
   that "object-file.h", "odb.h" and "odb/source-files.h" don't need
   to be #included anymore.

The pack index v3 patches (6-13/13 in v2) will be sent as a separate
series, and the reviews they got on v2 will be addressed there.

There are also a number of smaller changes:

 - Patch 1/10 is new.

 - In patch 2/10 loose_object_map_lookup() now takes a `struct
   loose_object_map`, and the extra `dir->loose` NULL check has been
   removed.

 - Patches 3-5/10 replace v2's 2-3/13 patches. There's no more
   `OBJ_MAP_WRITE` as loose_add_oid_map() takes an ODB-level `enum
   odb_write_oid_map_flags` argument instead.

 - In patch 6/10:

   - `map_oid()` has been renamed to `read_oid_map()`.

   - A mapping is first looked up in all directories, and only then
     are the loose maps reloaded.

   - "odb.h" no longer #includes "loose.h".

   - Plain `static` is used instead of `static inline` for callbacks.

   - The write_oid_map() function for the "packed" source returns an
     error, like the other unsupported write callbacks.

   - The "odb/source.h" wrappers now use flag enum types instead of
     `int`.

   - Some comments are improved.

 - In patch 7/10 the commit message names repo_oid_to_algop() more
   explicitly.

 - Patches 8-10/10 are new and finish moving or removing functions that
   don't belong to "loose.{c,h}" anymore.

## Base

This series is based on `master` at effcdde351 (Merge branch 'master'
of https://github.com/j6t/git-gui, 2026-12-09).

## Origin of the patches

The 10 patches in this series correspond roughly to the first 5
commits of brian's `sha256-interop-part-2` branch
(https://github.com/bk2204/git.git, b175380036), which brian suggested
for upstreaming [1].

Only patches 6/10 and 7/10 are still authored by brian, as the other
patches have changed a lot or are new.

[1]: https://lore.kernel.org/git/asV1oB_avuEbgRVe@fruit.crustytoothpaste.net/

## Previous work and naming of this series

Previously, brian sent the following to the mailing list:

 - A patch series called `bc/sha1-256-interop-01` merged at 98401c10fc
   (Merge branch 'bc/sha1-256-interop-01', 2025-10-22).

 - A patch series called `bc/sha1-256-interop-02` merged at 8194f1795b
   (Merge branch 'bc/sha1-256-interop-02', 2026-03-12).

So this series is called "part 3" even though it comes mostly from
brian's `sha256-interop-part-2` branch.

## Overview of the patches

 - Patch 1/10 adds members to `struct loose_object_map` so that this
   struct also stores the hash algos corresponding to the maps it
   contains. This allows functions operating on this struct to require
   fewer arguments. In particular some of them now drop their
   `struct repository *repo` argument.

 - Patches 2-5/10 start refactoring "loose.{c,h}" and
   "odb/source-loose.c" by adding a number of new functions operating
   on a `struct loose_object_map` and by moving functions still
   operating on a `struct odb_source_loose` to "odb/source-loose.c".

 - Patch 6/10 adds new `odb_read_oid_map()` and `odb_write_oid_map()`
   functions to "odb.h", backed by two new `struct odb_source`
   callbacks, `read_oid_map()` and `write_oid_map()`, which the
   "files", "loose" and "packed" backends implement.

 - Patch 7/10 reuses the odb_read_oid_map() function, introduced by
   the previous patch, to simplify repo_oid_to_algop() in
   "object-file-convert.c".

 - Patches 8-10/10 finish refactoring "loose.{c,h}" and
   "odb/source-loose.c" by moving, removing and exporting some
   functions, so that "loose.{c,h}" no longer uses `struct
   odb_source_loose` at all and doesn't depend anymore on
   "object-file.h", "odb.h" and "odb/source-files.h".

## CI tests

They all passed, except for two osx jobs that could not be acquired
by runners:

https://github.com/chriscool/git/actions/runs/48784856896

## Patches and diffstat

Christian Couder (8):
  loose: store the hash algos in struct loose_object_map
  loose: allow looking up in an object map directly
  loose: add loose_object_map_add()
  loose: append a mapping to a loose object index given its path
  loose: move adding mappings to "odb/source-loose.c"
  loose: remove now-unused repo-level map functions
  loose: export loose_object_map_read()
  loose: move loading the loose object map to "odb/source-loose.c"

brian m. carlson (2):
  odb: implement interoperability functions
  object-file-convert: implement mapping in terms of object DB

 loose.c               | 151 ++++++++++++------------------------------
 loose.h               |  60 ++++++++++++++---
 object-file-convert.c |  15 +----
 odb.c                 |  17 +++++
 odb.h                 |  23 +++++++
 odb/source-files.c    |  47 +++++++++++++
 odb/source-loose.c    | 109 +++++++++++++++++++++++++++++-
 odb/source-packed.c   |  19 ++++++
 odb/source.h          |  65 ++++++++++++++++++
 9 files changed, 370 insertions(+), 136 deletions(-)

## Range-diff vs v2

This only compares the 10 commits in this v3 with the first 5 commits
of v2 (since v2 patches 6-13/13 were split out), along with
`--creation-factor=80` to get the proper pairing.

 -:  ---------- >  1:  1a27521a34 loose: store the hash algos in struct loose_object_map
 1:  1f24f793f0 !  2:  d51fd52371 loose: allow looking up in object map with source
    @@
      ## Metadata ##
    -Author: brian m. carlson <sandals@crustytoothpaste.net>
    +Author: Christian Couder <christian.couder@gmail.com>
     
      ## Commit message ##
    -    loose: allow looking up in object map with source
    +    loose: allow looking up in an object map directly
     
         In preparation for wiring up object mapping into the ODB abstraction,
    -    add a function which can map object IDs based on a struct
    -    odb_source_loose and use it in the existing function.  This preserves
    -    the same behavior, but allows us to make use of it elsewhere in the
    -    future.
    +    add a loose_object_map_lookup() function which can map object IDs
    +    using only a `struct loose_object_map`, and use it in the existing
    +    repo_loose_object_map_oid() function. This preserves the same
    +    behavior, but allows us to make use of it elsewhere in the future.
     
    -    Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
    +    Based-on-patch-by: brian m. carlson <sandals@crustytoothpaste.net>
         Signed-off-by: Christian Couder <christian.couder@gmail.com>
     
      ## loose.c ##
    -@@ loose.c: int repo_add_loose_object_map(struct odb_source_loose *loose,
    - 	return 0;
    +@@ loose.c: int loose_object_map_load(struct odb_source_loose *loose)
    + 	return ret;
      }
      
    -+int source_loose_object_map_oid(struct odb_source_loose *loose,
    -+				const struct object_id *src,
    -+				const struct git_hash_algo *to,
    -+				struct object_id *dest)
    ++int loose_object_map_lookup(const struct loose_object_map *map,
    ++			    const struct object_id *src,
    ++			    const struct git_hash_algo *to,
    ++			    struct object_id *dest)
     +{
    -+	kh_oid_map_t *map;
    -+	khiter_t pos;
    -+	struct loose_object_map *loose_map = loose->map;
    -+	struct repository *repo = loose->base.odb->repo;
    ++	kh_oid_map_t *kh_map = (to == map->compat_algo) ?
    ++		map->to_compat : map->to_storage;
    ++	khiter_t pos = kh_get_oid_map(kh_map, *src);
     +
    -+	if (!loose_map)
    -+		return -1;
    -+	map = (to == repo->compat_hash_algo) ?
    -+		loose_map->to_compat :
    -+		loose_map->to_storage;
    -+	pos = kh_get_oid_map(map, *src);
    -+	if (pos < kh_end(map)) {
    -+		oidcpy(dest, kh_value(map, pos));
    ++	if (pos < kh_end(kh_map)) {
    ++		oidcpy(dest, kh_value(kh_map, pos));
     +		return 0;
     +	}
     +	return -1;
     +}
     +
    - int repo_loose_object_map_oid(struct repository *repo,
    - 			      const struct object_id *src,
    - 			      const struct git_hash_algo *to,
    + int repo_read_loose_object_map(struct repository *repo)
    + {
    + 	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
    +@@ loose.c: int repo_loose_object_map_oid(struct repository *repo,
      			      struct object_id *dest)
      {
      	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
    @@ loose.c: int repo_add_loose_object_map(struct odb_source_loose *loose,
      	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
     -		struct loose_object_map *loose_map = dir->loose->map;
     -		if (!loose_map)
    -+		int ret;
    -+
    -+		if (!dir->loose)
    ++		if (!dir->loose->map)
      			continue;
     -		map = (to == repo->compat_hash_algo) ?
     -			loose_map->to_compat :
    @@ loose.c: int repo_add_loose_object_map(struct odb_source_loose *loose,
     -		pos = kh_get_oid_map(map, *src);
     -		if (pos < kh_end(map)) {
     -			oidcpy(dest, kh_value(map, pos));
    --			return 0;
    ++		if (!loose_object_map_lookup(dir->loose->map, src, to, dest))
    + 			return 0;
     -		}
    -+		ret = source_loose_object_map_oid(dir->loose, src, to, dest);
    -+		if (ret != -1)
    -+			return ret;
      	}
      	return -1;
      }
     
      ## loose.h ##
    -@@ loose.h: int repo_add_loose_object_map(struct odb_source_loose *loose,
    - int repo_read_loose_object_map(struct repository *repo);
    - int repo_write_loose_object_map(struct repository *repo);
    - 
    -+int source_loose_object_map_oid(struct odb_source_loose *loose,
    -+				const struct object_id *src,
    -+				const struct git_hash_algo *to,
    -+				struct object_id *dest);
    +@@ loose.h: void loose_object_map_init(struct loose_object_map **map,
    + 			   const struct git_hash_algo *compat_algo);
    + void loose_object_map_clear(struct loose_object_map **map);
    + int loose_object_map_load(struct odb_source_loose *loose);
    ++
    ++/*
    ++ * Look up the mapping of `src` into the algorithm `to`, which must be
    ++ * either the storage or the compatibility algorithm of the map. If
    ++ * found, the result is stored in `dest`.
    ++ *
    ++ * Returns 0 if the mapping is found, -1 otherwise.
    ++ */
    ++int loose_object_map_lookup(const struct loose_object_map *map,
    ++			    const struct object_id *src,
    ++			    const struct git_hash_algo *to,
    ++			    struct object_id *dest);
     +
    - #endif
    + int repo_loose_object_map_oid(struct repository *repo,
    + 			      const struct object_id *src,
    + 			      const struct git_hash_algo *dest_algo,
 2:  042aed1783 <  -:  ---------- loose: rename repo_add_loose_object_map
 3:  9da3b460cb <  -:  ---------- loose: add a flag to control whether we write mapped OIDs
 -:  ---------- >  3:  03532fc80c loose: add loose_object_map_add()
 -:  ---------- >  4:  33b8b79c8d loose: append a mapping to a loose object index given its path
 -:  ---------- >  5:  f0fcc8a494 loose: move adding mappings to "odb/source-loose.c"
 4:  45fe8d6076 !  6:  f3b60c3658 odb: implement interoperability functions
    @@ Commit message
         of its object directories. It starts with the main one and continues
         with alternates, which is what the loose object map code already does.
     
    -    If a mapping is not found in a directory, the loose object map of that
    -    directory is reloaded and checked again, as another process may have
    -    written new mappings in the meantime. New mappings are only written
    -    into the main object directory, which is also where new objects are
    -    written.
    +    A mapping is first searched in all the directories. If it's not found,
    +    the loose object maps of all the directories are reloaded, and all the
    +    directories are checked again, as another process may have written new
    +    mappings in the meantime. New mappings are only written into the main
    +    object directory, which is also where new objects are written.
     
         Note that the "packed" sources don't write any information, since that
         will be written when we index the pack, and they don't currently read
         any information, since we don't yet have support for pack index v3,
         which we'll need to read this properly.  This functionality will come
    -    in a future commit.
    +    in a future commit.  Like for the other unsupported write callbacks,
    +    the packed sources return an error if asked to write.
    +
    +    As the new write_oid_map() callback may be asked to keep a mapping only
    +    in memory, let's make loose_add_oid_map() in "odb/source-loose.c" take
    +    an `enum odb_write_oid_map_flags flags` argument, so that it writes the
    +    mapping to disk only when ODB_WRITE_OID_MAP_WRITE is set.  The existing
    +    callers that add a mapping when writing a loose object pass this flag.
     
         Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
         Signed-off-by: Christian Couder <christian.couder@gmail.com>
    @@ odb.c: int odb_count_objects(struct object_database *odb,
      	return ret;
      }
      
    -+int odb_map_oid(struct object_database *odb,
    -+		const struct object_id *src,
    -+		const struct git_hash_algo *to,
    -+		struct object_id *dest,
    -+		enum odb_map_oid_flags flags)
    ++int odb_read_oid_map(struct object_database *odb,
    ++		     const struct object_id *src,
    ++		     const struct git_hash_algo *to,
    ++		     struct object_id *dest,
    ++		     enum odb_read_oid_map_flags flags)
     +{
    -+	return odb_source_map_oid(odb->source, src, to, dest, flags);
    ++	return odb_source_read_oid_map(odb->source, src, to, dest, flags);
     +}
     +
     +int odb_write_oid_map(struct object_database *odb,
    @@ odb.c: int odb_count_objects(struct object_database *odb,
       * ways to do this quickly with fls() or __builtin_clzl(), but speed is
     
      ## odb.h ##
    -@@
    - #define ODB_H
    - 
    - #include "hashmap.h"
    -+#include "loose.h"
    - #include "object.h"
    - #include "oid-array.h"
    - #include "oidset.h"
     @@ odb.h: static inline int odb_write_object(struct object_database *odb,
      
      struct odb_stream;
      
    -+enum odb_map_oid_flags {
    ++enum odb_read_oid_map_flags {
     +	/* Reload this source to obtain any new information. */
    -+	ODB_MAP_OID_RELOAD = (1 << 0),
    ++	ODB_READ_OID_MAP_RELOAD = (1 << 0),
     +};
     +
    -+int odb_map_oid(struct object_database *odb,
    -+		const struct object_id *src,
    -+		const struct git_hash_algo *to,
    -+		struct object_id *dest,
    -+		enum odb_map_oid_flags flags);
    ++int odb_read_oid_map(struct object_database *odb,
    ++		     const struct object_id *src,
    ++		     const struct git_hash_algo *to,
    ++		     struct object_id *dest,
    ++		     enum odb_read_oid_map_flags flags);
     +
     +enum odb_write_oid_map_flags {
     +	/*
     +	 * Serialize this data to disk instead of persisting it only in memory.
     +	 */
    -+	ODB_WRITE_OID_MAP_WRITE = OBJ_MAP_WRITE,
    ++	ODB_WRITE_OID_MAP_WRITE = (1 << 0),
     +};
     +
     +int odb_write_oid_map(struct object_database *odb,
    @@ odb.h: static inline int odb_write_object(struct object_database *odb,
      			    struct object_id *oid);
     
      ## odb/source-files.c ##
    -@@
    - #include "gettext.h"
    - #include "hex.h"
    - #include "lockfile.h"
    -+#include "loose.h"
    - #include "object-file.h"
    - #include "odb.h"
    - #include "odb/source.h"
     @@ odb/source-files.c: struct odb_files_dir *odb_source_files_find_dir(struct object_database *odb, con
      	return dir;
      }
      
    -+static int odb_source_files_map_oid(struct odb_source *source,
    -+				    const struct object_id *src,
    -+				    const struct git_hash_algo *to,
    -+				    struct object_id *dest,
    -+				    enum odb_map_oid_flags flags)
    ++static int odb_source_files_read_oid_map_1(struct odb_source_files *files,
    ++					   const struct object_id *src,
    ++					   const struct git_hash_algo *to,
    ++					   struct object_id *dest,
    ++					   enum odb_read_oid_map_flags flags)
     +{
    -+	struct odb_source_files *files = odb_source_files_downcast(source);
    -+
     +	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
     +		int ret;
     +
    -+		ret = odb_source_map_oid(&dir->loose->base, src, to, dest, flags);
    ++		ret = odb_source_read_oid_map(&dir->loose->base, src, to, dest, flags);
     +		if (ret != -1)
     +			return ret;
    -+		ret = odb_source_map_oid(&dir->packed->base, src, to, dest, flags);
    -+		if (ret != -1)
    -+			return ret;
    -+		ret = odb_source_map_oid(&dir->loose->base, src, to, dest,
    -+					 flags | ODB_MAP_OID_RELOAD);
    ++		ret = odb_source_read_oid_map(&dir->packed->base, src, to, dest, flags);
     +		if (ret != -1)
     +			return ret;
     +	}
    @@ odb/source-files.c: struct odb_files_dir *odb_source_files_find_dir(struct objec
     +	return -1;
     +}
     +
    -+static inline int odb_source_files_write_oid_map(struct odb_source *source,
    -+						 const struct object_id *oid,
    -+						 const struct object_id *compat_oid,
    -+						 enum odb_write_oid_map_flags flags)
    ++static int odb_source_files_read_oid_map(struct odb_source *source,
    ++					 const struct object_id *src,
    ++					 const struct git_hash_algo *to,
    ++					 struct object_id *dest,
    ++					 enum odb_read_oid_map_flags flags)
    ++{
    ++	struct odb_source_files *files = odb_source_files_downcast(source);
    ++	int ret = odb_source_files_read_oid_map_1(files, src, to, dest, flags);
    ++
    ++	if (ret != -1 || (flags & ODB_READ_OID_MAP_RELOAD))
    ++		return ret;
    ++
    ++	return odb_source_files_read_oid_map_1(files, src, to, dest,
    ++					       flags | ODB_READ_OID_MAP_RELOAD);
    ++}
    ++
    ++static int odb_source_files_write_oid_map(struct odb_source *source,
    ++					  const struct object_id *oid,
    ++					  const struct object_id *compat_oid,
    ++					  enum odb_write_oid_map_flags flags)
     +{
     +	struct odb_source_files *files = odb_source_files_downcast(source);
     +	return odb_source_write_oid_map(&files->dirs->loose->base, oid, compat_oid, flags);
     +}
     +
      struct odb_source_files *odb_source_files_new(struct object_database *odb,
    + 					      const char *payload,
      					      enum odb_new_flags flags)
    - {
     @@ odb/source-files.c: struct odb_source_files *odb_source_files_new(struct object_database *odb,
      	files->base.write_object = odb_source_files_write_object;
      	files->base.write_object_stream = odb_source_files_write_object_stream;
      	files->base.begin_transaction = odb_source_files_begin_transaction;
    -+	files->base.map_oid = odb_source_files_map_oid;
    ++	files->base.read_oid_map = odb_source_files_read_oid_map;
     +	files->base.write_oid_map = odb_source_files_write_oid_map;
      	files->base.optimize = odb_source_files_optimize;
      	files->base.optimize_required = odb_source_files_optimize_required;
      	files->base.generate_pack = odb_source_files_generate_pack;
     
      ## odb/source-loose.c ##
    +@@ odb/source-loose.c: static int write_one_object(struct odb_source_loose *loose,
    + 
    + static int loose_add_oid_map(struct odb_source_loose *loose,
    + 			     const struct object_id *oid,
    +-			     const struct object_id *compat_oid)
    ++			     const struct object_id *compat_oid,
    ++			     enum odb_write_oid_map_flags flags)
    + {
    + 	/* The map is only allocated when a compatibility algorithm is in use. */
    + 	if (!loose->map)
    +@@ odb/source-loose.c: static int loose_add_oid_map(struct odb_source_loose *loose,
    + 	if (loose->cache)
    + 		oidtree_insert(loose->cache, compat_oid, NULL);
    + 
    ++	if (!(flags & ODB_WRITE_OID_MAP_WRITE))
    ++		return 0;
    ++
    + 	return write_one_object(loose, oid, compat_oid);
    + }
    + 
    +@@ odb/source-loose.c: static int odb_source_loose_write_object(struct odb_source *source,
    + 		return -1;
    + 
    + 	if (compat_oid)
    +-		return loose_add_oid_map(loose, oid, compat_oid);
    ++		return loose_add_oid_map(loose, oid, compat_oid,
    ++					 ODB_WRITE_OID_MAP_WRITE);
    + 
    + 	return 0;
    + }
    +@@ odb/source-loose.c: static int odb_source_loose_write_object_stream(struct odb_source *source,
    + 	loose_cache_mark_seen(loose, oid);
    + 
    + 	if (compat)
    +-		err = loose_add_oid_map(loose, oid, &compat_oid);
    ++		err = loose_add_oid_map(loose, oid, &compat_oid,
    ++					ODB_WRITE_OID_MAP_WRITE);
    + 
    + cleanup:
    + 	strbuf_release(&tmp_file);
     @@ odb/source-loose.c: static void odb_source_loose_reparent(const char *old_cwd,
      	loose->base.path = path;
      }
      
    -+static int odb_source_loose_map_oid(struct odb_source *source, const struct object_id *src,
    -+				    const struct git_hash_algo *to, struct object_id *dest,
    -+				    enum odb_map_oid_flags flags)
    ++static int odb_source_loose_read_oid_map(struct odb_source *source,
    ++					 const struct object_id *src,
    ++					 const struct git_hash_algo *to,
    ++					 struct object_id *dest,
    ++					 enum odb_read_oid_map_flags flags)
     +{
     +	struct odb_source_loose *loose = odb_source_loose_downcast(source);
     +	/*
    @@ odb/source-loose.c: static void odb_source_loose_reparent(const char *old_cwd,
     +	 * written a new object into the map.  If the object is missing,
     +	 * let's reload the map to see if the object has appeared.
     +	 */
    -+	if (flags & ODB_MAP_OID_RELOAD)
    ++	if (flags & ODB_READ_OID_MAP_RELOAD)
     +		loose_object_map_load(loose);
    -+	return source_loose_object_map_oid(loose, src, to, dest);
    ++	if (!loose->map)
    ++		return -1;
    ++	return loose_object_map_lookup(loose->map, src, to, dest);
     +}
     +
    -+static inline int odb_source_loose_write_oid_map(struct odb_source *source,
    -+						 const struct object_id *oid,
    -+						 const struct object_id *compat_oid,
    -+						 enum odb_write_oid_map_flags flags)
    ++static int odb_source_loose_write_oid_map(struct odb_source *source,
    ++					  const struct object_id *oid,
    ++					  const struct object_id *compat_oid,
    ++					  enum odb_write_oid_map_flags flags)
     +{
     +	struct odb_source_loose *loose = odb_source_loose_downcast(source);
    -+	return source_add_loose_object_map(loose, oid, compat_oid, flags);
    ++
    ++	return loose_add_oid_map(loose, oid, compat_oid, flags);
     +}
     +
      static void odb_source_loose_free(struct odb_source *source)
    @@ odb/source-loose.c: struct odb_source_loose *odb_source_loose_new(struct object_
      	loose->base.write_object = odb_source_loose_write_object;
      	loose->base.write_object_stream = odb_source_loose_write_object_stream;
      	loose->base.begin_transaction = odb_source_loose_begin_transaction;
    -+	loose->base.map_oid = odb_source_loose_map_oid;
    ++	loose->base.read_oid_map = odb_source_loose_read_oid_map;
     +	loose->base.write_oid_map = odb_source_loose_write_oid_map;
      
      	if (!is_absolute_path(loose->base.path))
    @@ odb/source-packed.c: static void odb_source_packed_close(struct odb_source *sour
      	packed->midx = NULL;
      }
      
    -+static int odb_source_packed_map_oid(struct odb_source *source UNUSED,
    -+				     const struct object_id *src UNUSED,
    -+				     const struct git_hash_algo *to UNUSED,
    -+				     struct object_id *dest UNUSED,
    -+				     enum odb_map_oid_flags flags UNUSED)
    ++static int odb_source_packed_read_oid_map(struct odb_source *source UNUSED,
    ++					  const struct object_id *src UNUSED,
    ++					  const struct git_hash_algo *to UNUSED,
    ++					  struct object_id *dest UNUSED,
    ++					  enum odb_read_oid_map_flags flags UNUSED)
     +{
     +	return -1;
     +}
     +
    -+static inline int odb_source_packed_write_oid_map(struct odb_source *source UNUSED,
    -+						  const struct object_id *oid UNUSED,
    -+						  const struct object_id *compat_oid UNUSED,
    -+						  enum odb_write_oid_map_flags flags UNUSED)
    ++static int odb_source_packed_write_oid_map(struct odb_source *source UNUSED,
    ++					   const struct object_id *oid UNUSED,
    ++					   const struct object_id *compat_oid UNUSED,
    ++					   enum odb_write_oid_map_flags flags UNUSED)
     +{
    -+	return -1;
    ++	return error("packed backend cannot write object ID mappings");
     +}
     +
      static void odb_source_packed_free(struct odb_source *source)
    @@ odb/source-packed.c: struct odb_source_packed *odb_source_packed_new(struct obje
      	packed->base.write_object = odb_source_packed_write_object;
      	packed->base.write_object_stream = odb_source_packed_write_object_stream;
      	packed->base.begin_transaction = odb_source_packed_begin_transaction;
    -+	packed->base.map_oid = odb_source_packed_map_oid;
    ++	packed->base.read_oid_map = odb_source_packed_read_oid_map;
     +	packed->base.write_oid_map = odb_source_packed_write_oid_map;
      
      	if (!is_absolute_path(path))
    @@ odb/source.h: struct odb_source {
     +
     +	/*
     +	 * This callback is expected to provide the mapping of an object from
    -+	 * the algorithm specified in src to the algorithm specified in to,
    -+	 * leaving the result in dest.  flags is a combination of `enum
    -+	 * odb_map_oid_flags` values: with ODB_MAP_OID_RELOAD, the source should
    -+	 * reload its mapping data before the lookup, as another process may
    -+	 * have written new mappings in the meantime.
    ++	 * the algorithm specified in `src` to the algorithm specified in `to`,
    ++	 * leaving the result in `dest`.  `flags` is a combination of `enum
    ++	 * odb_read_oid_map_flags` values: with ODB_READ_OID_MAP_RELOAD, the
    ++	 * source should reload its mapping data before the lookup, as another
    ++	 * process may have written new mappings in the meantime.
     +	 *
    -+	 * The algo field in src must point to a valid algorithm (specifically,
    -+	 * it must not be zero).  to must likewise point to a valid algorithm;
    ++	 * The algo field in `src` must be set to a valid algorithm (specifically,
    ++	 * it must not be zero).  `to` must likewise point to a valid algorithm;
     +	 * it must be non-NULL.
     +	 *
     +	 * The callback is expected to return 0 on success, -1 if the object is
     +	 * not found, and a different negative error code on error.
     +	 */
    -+	int (*map_oid)(struct odb_source *source, const struct object_id *src,
    -+		       const struct git_hash_algo *to, struct object_id *dest,
    -+		       enum odb_map_oid_flags flags);
    ++	int (*read_oid_map)(struct odb_source *source, const struct object_id *src,
    ++			    const struct git_hash_algo *to, struct object_id *dest,
    ++			    enum odb_read_oid_map_flags flags);
     +
     +	/*
    -+	 * This callback is expected to write a mapping of an object between oid
    -+	 * and compat_oid.  flags is a combination of `enum
    ++	 * This callback is expected to write a mapping of an object between `oid`
    ++	 * and `compat_oid`.  `flags` is a combination of `enum
     +	 * odb_write_oid_map_flags` values: with ODB_WRITE_OID_MAP_WRITE, the
     +	 * mapping should be persisted to disk; otherwise it may only be kept in
     +	 * memory.
     +	 *
    -+	 * The algo fields in oid and compat_oid must point to valid algorithms
    -+	 * (specifically, they must not be zero).
    ++	 * The algo fields in `oid` and `compat_oid` must be set to valid
    ++	 * algorithms (specifically, they must not be zero).
     +	 *
     +	 * The callback is expected to return 0 on success, and a negative
     +	 * error code on error.
    @@ odb/source.h: static inline int odb_source_fsck(struct odb_source *source,
     + * Returns 0 on success, -1 if the object is not found, and a different negative
     + * error code otherwise.
     + */
    -+static inline int odb_source_map_oid(struct odb_source *source,
    -+				    const struct object_id *src,
    -+				    const struct git_hash_algo *to,
    -+				    struct object_id *dest,
    -+				    int flags)
    ++static inline int odb_source_read_oid_map(struct odb_source *source,
    ++					  const struct object_id *src,
    ++					  const struct git_hash_algo *to,
    ++					  struct object_id *dest,
    ++					  enum odb_read_oid_map_flags flags)
     +{
    -+	return source->map_oid(source, src, to, dest, flags);
    ++	return source->read_oid_map(source, src, to, dest, flags);
     +}
     +
     +/*
    @@ odb/source.h: static inline int odb_source_fsck(struct odb_source *source,
     +static inline int odb_source_write_oid_map(struct odb_source *source,
     +					   const struct object_id *oid,
     +					   const struct object_id *compat_oid,
    -+					   int flags)
    ++					   enum odb_write_oid_map_flags flags)
     +{
     +	return source->write_oid_map(source, oid, compat_oid, flags);
     +}
 5:  69dc3ffea6 !  7:  6de988ef8f object-file-convert: implement mapping in terms of object DB
    @@ Metadata
      ## Commit message ##
         object-file-convert: implement mapping in terms of object DB
     
    -    Now that we have odb_map_oid, let's implement repo_oid_to_algop in terms
    -    of it.  We still need the latter because it does some cleanup that needs
    -    to happen so that our object database backend need not deal with these
    -    issues.
    +    Now that we have odb_read_oid_map(), let's implement
    +    repo_oid_to_algop() in terms of it.  We still need repo_oid_to_algop()
    +    because it does some cleanup that needs to happen so that our object
    +    database backend need not deal with these issues.
     
         Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
         Signed-off-by: Christian Couder <christian.couder@gmail.com>
    @@ object-file-convert.c
      #include "repository.h"
      #include "hash.h"
      #include "object.h"
    +-#include "loose.h"
     +#include "odb.h"
    - #include "loose.h"
      #include "commit.h"
      #include "gpg-interface.h"
    + #include "object-file-convert.h"
     @@ object-file-convert.c: int repo_oid_to_algop(struct repository *repo, const struct object_id *srcoid,
      			oidcpy(dest, src);
      		return 0;
    @@ object-file-convert.c: int repo_oid_to_algop(struct repository *repo, const stru
     -			return -1;
     -	}
     -	return 0;
    -+	return odb_map_oid(repo->objects, src, to, dest, 0);
    ++	return odb_read_oid_map(repo->objects, src, to, dest, 0);
      }
      
      static int decode_tree_entry_raw(struct object_id *oid, const char **path,
 -:  ---------- >  8:  19d1ca682e loose: remove now-unused repo-level map functions
 -:  ---------- >  9:  aa333579cf loose: export loose_object_map_read()
 -:  ---------- > 10:  490a485ceb loose: move loading the loose object map to "odb/source-loose.c"


base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.56.0

