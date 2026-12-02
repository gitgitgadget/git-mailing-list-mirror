Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796238866;
	b=lttw7Xst09IG6zmOiHk7Kp9erjwUYjZ+KtZhRVVkopoD+Fa1o7ACo8qbxE99eb3gthGE
	 5TsYvRasRPF7ThdmqgAt9g9EZOH3PxaZ6uQIMKhORG0okJ6ymqdmg1klU7GoI+6MUrLez
	 Ugt3DyYfoSsn7X5OMDWtbzK0nfXcWBAu5FQjI/Z9GIkBPVVsSm24El3Lq4TtcSCt/N3DW
	 rMB4do82LWEQ5m5zfBziEV+kAnSqeg86IYjmGbEcYn3WMI0ZPeUZkAG+5iqSlWQarnUbB
	 0amjyrxi9rskO0m/79nGjoM5YfQuIsIOrGZoBfx4gGn+AF9PJE29WHSQyuDXCQdRBxQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796238866;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y1rpMg2Z/seZ+2n1GGv8W3Vsh3Y48OS8yxTTl9jLfP0=;
	b=NfpgCNmfoMugMKtbeYDhkpBvrkL/jwthXCcz4yttmLjE4Zk54pk/n8mpUMA3PIJF8SpY
	 sRyarAEi+1vkulS+TGTAcELEtT2ClzUutPf2N1qy2wxUn+B9OEs4MNIrc7TSaSdOnryJN
	 JxeThaAlqKwuCBi+9GoTJLbrzbZxfvCJQ274xhQ719WSkpfNYcMqkJbE8WX2B5FZZ4+Kd
	 h5otjkGRhItR3Mzx9qPgkYjfkLybi8GT31ZWvDas1T5bHWr2ODnN35ceQwkwUvblFhuWk
	 qa0PNrk2w0FUOn81zqPkuU6dY6FONpYYA4SFF7YYWDa2YN+k7d3JPDvXJqq7zr2LO4Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVS5XT5D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B845606A32C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 19:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B845606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QVS5XT5D
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862a19300b7so4446217a34.2
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 11:14:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796238864; cv=none;
        d=google.com; s=arc-20260327;
        b=RcPTqlJYgFbvRvxcmKrQmwBaiAH8uOtg6LtIwM37R+Xo5McNU2S5k6g4w9bQlSOxLr
         kUnBJlLP9+gTn/k3byR+gfreiOwvegx5vYMYj1MfaBV7A6aBf4LtmqzRZmpto62PxMnk
         2Uut0z5zbZHFZ6EzKvs6KpGNYGDdJH6Hf+iCiGSdFmHRgPnj3ZH9IzZOhsYsAK6NeW/L
         dhxtkhO9ztFRhx3pn+6+SxSAi/Yx4gWLdDgIK0hSSverxKmlXYXRWwWytf2EQ5hO+3l3
         Y/YicN191U86ezEuICkpRt9p9T6cYihK9kP/Ev906rGU1cDZkIWGS5R/E0A0NFKwPrCp
         iagA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Y1rpMg2Z/seZ+2n1GGv8W3Vsh3Y48OS8yxTTl9jLfP0=;
        fh=84mS82xQVtsIwHKwNSf30Gp+JqlBI5qF1YmZkC7WxVM=;
        b=W3LmtKbm8j0VT2zC18pujEEp5KuOPLg8rl0Y4q3J3XvU5ZWSN1EBHq3UTF674bn+Pt
         HQ9qNxGFyIAjPqz/Th6x8NTVvtRTfMV2Hxd/NcbMEha2mu/kC30jaGdfcuQVIry89X21
         8EYDY4Dy1cMP23nfZhGMHOAOOMGga0IKZIorXB8lbE7GjopfvGJvZQLKeetJ0G3PipIa
         VySHWB6HczQF1t5fljyzw3/LCnkrUVfV/cMYZsPYQfejS064xApWjLUKyVeAO2lCy/i2
         s7oK1ZGYp8/D/208IQIyUBr+eSphY/AmrnXBNAw0tZ2B3h0mveVle7WBgVp+tcniR2ca
         R6hg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796238864; x=1796843664; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Y1rpMg2Z/seZ+2n1GGv8W3Vsh3Y48OS8yxTTl9jLfP0=;
        b=QVS5XT5DI41pwrFzPGi+ZNGif63Jq2WG86fVjLr82M9r4gYdFY84tMfqk6BSN7Gg2E
         duxmcPigtq3p5OGhMlfkChutp2GPnxzpuNOZZoG/+KGFBJVWoCBCI0kySud3qSMXJhPx
         18Wd2xL2ZjfaNr1ykbVNTYYhbAZAPSSwrI6gbBn29PoBYQAfiFcM4aaMicpB1uAlBYRT
         VfAjjx5l0QiD4kcFVcZmdacG/WcsJxr59xhlC85lWqoTOtmlT/GMEn7a4zkAhOvoO3q8
         o7GP3lmycs2zN0jsdsbLPKG5GVTVnBGiu5DkrdNXlcp77nhp/GDcp3iRkMo0YKKpMGrM
         PX6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796238864; x=1796843664;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y1rpMg2Z/seZ+2n1GGv8W3Vsh3Y48OS8yxTTl9jLfP0=;
        b=gju1Ol/gUrofM49AU4RKk9ljOc7ZCPG4K/OKxuOdqA38wrnLhy1E1MrmaqZPwjW8zZ
         3MXVnrRnigfZU+BJZNhnLOpbzxz+9o1Pl1QLwIc77clyVDumY0KHISQX4paEW+rY1P7b
         z+vqIWx18B8eNyksga3ZM8fwu/lyHD3ZUREOG1zNirNCHXbbk0q/wUPD6WydxysaMHbj
         yBrrIWM7tDwJ6MKitgHhEK5FGJxUIlDLY4TR3dsZClUt2q82HG2TZgfEAzRgGgKJm8pB
         zedDwTAnef2fEb1V7ek6TbpU4NqW14r17etYPLw/pPtUmPw0/xf3+rtb7XkmkvnhAkbe
         OarA==
X-Gm-Message-State: APuU4Z8WMw2Y0WtVywP5lFNDE7mpVAy0ZNaqDy5zGZUTEmGhZ5MAkpcX
	j/aapGNCkSArG05uBJ3jEoC2Nl2gtRQ++rcQKoG0gOCp5nvZVbCwupbkEkSrnQB4ECjQIx8Updl
	lzR/PSuhtNanLpeHkMWnhgXw0QtTAq6Q=
X-Gm-Gg: AZFdTZcThQWWQe61e9vjlP7pCs1Ut1m1zGDNrCzTrKRulAslyj1KQag7tXj9YRPwHP7
	EGEvVKlCig++9BWUu/PQvJc0sK6ZA1AbId6Fk8sdtTCgwneTki7cDq27pgzGUbsxnoIcuzdyade
	T6vnQ2leWCZvtOyV3zo4EQFAhKHa/hHKGjNthl/61HX4jqmwiqdiB+grPBnS4stQA57ne+jeWf2
	ko9vWn93lNc11TnPsThNB07t0CXuKsV9bcSWPKqX0PtfIXBWKH0zuZlz+HV5mDjOV5HEHuZxUi6
	tzpFLTHrt1Fk5z26e2RAFCpHWUkESROKJ43KsVr2PJxr97VKW7seG4FUc1jYoQV0//UhSEVIUIK
	e/k/HB+V/L9MZCnQ3mxeKnAjyfQT91L0XytyRiyia6AuNvPx89LnMtOSoIHIQSoR7uN5DyW5fuH
	tv6w7e4lWKZaP6hDmP+m3XihW+i0ZQztWc3CXOBQRDX2KIVf9J/F0=
X-Received: by 2002:a05:6808:c3d2:b0:579:293a:52ac with SMTP id
 5614622812f47-57a06a0f737mr42885157b6e.9.1796238864359; Wed, 02 Dec 2026
 11:14:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2343.git.1796066735611.gitgitgadget@gmail.com>
In-Reply-To: <pull.2343.git.1796066735611.gitgitgadget@gmail.com>
From: Elijah Newren <newren@gmail.com>
Date: Wed, 2 Dec 2026 11:14:12 -0800
X-Gm-Features: Aa3M54qG55SvQ9b7aQTZ4McXA-i0KC21i2QxSvMCvl4O33FxNXbcgKSuyy7pSLQ
Message-ID: <CABPp-BEzyAq6a=uq9-sOsAXFYjHdrga99+QauGxbkkTnOjLaGw@mail.gmail.com>
Subject: Re: [PATCH] delta-islands: revisit trees with new delta marks
To: Derrick Stolee via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com, peff@peff.net, ttaylorr@openai.com, 
	Derrick Stolee <stolee@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 11:25=E2=80=AFAM Derrick Stolee via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Derrick Stolee <stolee@gmail.com>
>
> When exploring the object graph to group objects into delta-islands,
> some trees and blobs can be visited from one path and then revisited
> later from another. If those two visits come from objects with different
> delta marks, then the final mark of the visited object should be the
> union of those marks. Instead, some cases only have the first marks as
> we don't reprocess objects marked with SEEN. This gets worse for objects
> recursively reachable from that object.
>
> This change includes some test cases that demonstrate this problem, and
> several of the modes fail without the accompanying code change. These
> examples were discovered while working with the --path-walk option as
> integrated with delta islands in 7e6de2ac628 (pack-objects: support
> `--delta-islands` with `--path-walk`, 2026-06-21), but that option only
> exposed an existing failure within the marking algorithm. At least
> one of the new tests exposes a failure without --path-walk.
>
> The issue is not just about different path names, but about appearing at
> paths of different depth. For example, a tree appearing at a/b/ can be
> visited with one set of marks as supplied from the trees at a/ while
> later being seen at x/y/z/ with different marks supplied by objects at
> x/y/.
>
> To fix this issue, we need to potentially reprocess a tree and
> everything it can reach when we discover an update to the delta island
> marks. This can lead to massive recomputation with certain data shapes
> that revisit objects from different paths. This seems unlikely to happen
> often in realistic scenarios, but is unavoidable without topologically
> sorting the entire object graph before distributing marks.
>
> Concretely, update set_island_marks() to report whether the object
> gained any bits in the process. Use a depth-priority queue to revisit
> trees that have new marks. We need to be careful to avoid adding
> duplicates to the queue without replicating the SEEN bit. This depth
> heuristic is only to prioritize a breadth-first-search, handling root
> trees before the next set of trees, and so on. This is intended to
> maximize the possibility of seeing all links to an object before
> visiting that object.
>
> The first-seen-depth problem was identified during the original
> delta-island review [1]: SEEN prevents revisiting shared trees, so their
> recorded depths need not give a topological ordering. That discussion
> illustrated missed delta opportunities. Incomplete marks can also allow
> unwanted cross-island deltas, as acknowledged for a related root-depth
> bug in 3949053617 (pack-objects: fix off-by-one in delta-island
> tree-depth computation, 2018-11-20) [2]. Later discussion emphasized
> real fork-network results and the difficulty of constructing focused
> corner-case tests [3].
>
> [1] https://lore.kernel.org/git/20180727130229.GB18599@sigill.intra.peff.=
net/
> [2] https://lore.kernel.org/git/20181120095053.GC22742@sigill.intra.peff.=
net/
> [3] https://lore.kernel.org/git/20181120113423.GA29319@sigill.intra.peff.=
net/
>
> Using p5305's historical-fork island selection, with --no-path-walk,
> bitmap reads disabled, --window=3D0, --compression=3D0, and stored deltas
> reusable, gives these old-to-fixed command times and tree visits:
>
>                            Time (s)           Tree visits
>     git/git              8.08 ->   8.24      162,791 ->   162,795
>     nodejs/node          9.85 ->  10.14      238,723 ->   239,837
>     microsoft/fluentui   4.13 ->   4.24      287,056 ->   287,136
>     torvalds/linux     176.28 -> 170.73    6,888,020 -> 6,888,085
>
> It's possible that a true integration of delta islands with path-walk
> would help here, having the path-walk API compute the delta island marks
> as we traverse objects in path-based groups. Such an implementation
> would need to allow for objects to be readded to groups when their delta
> marks are updated while avoiding multiple emissions of the object from
> the API. Such a large rework of the delta island computation is avoided
> for now, as we can reproduce the error with the existing implementation.

I had difficulty discerning the impact and motivation of the bug you
are trying to fix, possibly because I only know a little about delta
islands.  There is one paragraph that states it ("unwanted
cross-island deltas"), but it reads as history rather than motivation,
so I missed it at first.  Would it make sense to include the
motivation near the top of the commit message?  I asked AI, and it
told me...

```
Delta islands ensure that an object is only stored as a delta against
a base that is reachable from every island containing the object, so
that serving any one fork can reuse the on-disk delta instead of
breaking it and searching for a new one on the fly.

However, island marks can be incomplete. resolve_tree_islands()
propagates each tree's marks to its children once, in order of the
depth at which the tree was first seen. A tree shared at different
depths (e.g. seen at a/b/ and at x/y/z/) can therefore have its marks
propagated before a parent from another island adds to them, and the
late-arriving marks never reach the trees and blobs below it. An
object missing marks looks like it belongs to fewer islands, so it can
be deltified against a base that some of its islands cannot reach,
reintroducing the expensive delta-breaking that islands exist to
prevent. When the base is the one missing marks, valid deltas are
instead rejected, making packs larger.
```

>
> Assisted-by: GPT-6.1 Sol
> Signed-off-by: Derrick Stolee <dstolee@microsoft.com>

I think Signed-off-by is supposed to match the committer; you've used
two different email addresses.

> ---
>     delta-islands: revisit trees with new delta marks
>
>     Discovered while working on a real application of delta islands and t=
he
>     --path-walk feature.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2343%2F=
derrickstolee%2Fdelta-islands-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2343/derri=
ckstolee/delta-islands-v1
> Pull-Request: https://github.com/gitgitgadget/git/pull/2343
>
>  delta-islands.c          | 63 +++++++++++++++++++---------
>  t/t5320-delta-islands.sh | 91 ++++++++++++++++++++++++++++++++++++++++
>  2 files changed, 134 insertions(+), 20 deletions(-)
>
> diff --git a/delta-islands.c b/delta-islands.c
> index c1c0f992f5..840484a4bc 100644
> --- a/delta-islands.c
> +++ b/delta-islands.c
> @@ -10,6 +10,7 @@
>  #include "pack.h"
>  #include "tree-walk.h"
>  #include "diff.h"
> +#include "prio-queue.h"
>  #include "progress.h"
>  #include "refs.h"
>  #include "khash.h"
> @@ -158,7 +159,7 @@ static struct island_bitmap *create_or_get_island_mar=
ks(struct object *obj)
>         return kh_value(island_marks, pos);
>  }
>
> -static void set_island_marks(struct object *obj, struct island_bitmap *m=
arks)
> +static int set_island_marks(struct object *obj, struct island_bitmap *ma=
rks)
>  {
>         struct island_bitmap *b;
>         khiter_t pos;
> @@ -172,19 +173,23 @@ static void set_island_marks(struct object *obj, st=
ruct island_bitmap *marks)
>                  */
>                 marks->refcount++;
>                 kh_value(island_marks, pos) =3D marks;
> -               return;
> +               return 1;
>         }
>
> +       b =3D kh_value(island_marks, pos);
> +       if (island_bitmap_is_subset(marks, b))
> +               return 0;
> +
>         /*
>          * We do have it. Make sure we split any copy-on-write before
>          * updating.
>          */
> -       b =3D kh_value(island_marks, pos);
>         if (b->refcount > 1) {
>                 b->refcount--;
>                 b =3D kh_value(island_marks, pos) =3D island_bitmap_new(b=
);
>         }
>         island_bitmap_or(b, marks);
> +       return 1;
>  }

You're now returning whether obj's marks changed.  Is it worth adding
a comment above the function mentioning the meaning of the return
value?

>  static void mark_remote_island_1(struct repository *r,
> @@ -226,9 +231,10 @@ static void mark_remote_island_1(struct repository *=
r,
>  struct tree_islands_todo {
>         struct object_entry *entry;
>         unsigned int depth;
> +       unsigned queued:1;
>  };
>
> -static int tree_depth_compare(const void *a, const void *b)
> +static int tree_depth_compare(const void *a, const void *b, void *data U=
NUSED)
>  {
>         const struct tree_islands_todo *todo_a =3D a;
>         const struct tree_islands_todo *todo_b =3D b;
> @@ -242,40 +248,44 @@ void resolve_tree_islands(struct repository *r,
>  {
>         struct progress *progress_state =3D NULL;
>         struct tree_islands_todo *todo;
> -       int nr =3D 0;
> -       int i;
> +       struct tree_islands_todo *current;
> +       struct prio_queue queue =3D { .compare =3D tree_depth_compare };
> +       uint64_t processed =3D 0;
> +       uint32_t i;

This typechange on i fixes a signed/unsigned mismatch that previously
existed for comparing `i` to `to_pack->nr_objects`; nice.

>
>         if (!island_marks)
>                 return;
>
>         /*
>          * We process only trees, as commits and tags have already been h=
andled
> -        * (and passed their marks on to root trees, as well. We must mak=
e sure
> -        * to process them in descending tree-depth order so that marks
> -        * propagate down the tree properly, even if a sub-tree is found =
in
> -        * multiple parent trees.
> +        * (and passed their marks on to root trees, as well). Prefer sha=
llower
> +        * trees, but the first-seen depth can place a shared tree before
> +        * another parent. Requeue trees whose marks change after process=
ing.
>          */
>         ALLOC_ARRAY(todo, to_pack->nr_objects);
>         for (i =3D 0; i < to_pack->nr_objects; i++) {
>                 if (oe_type(&to_pack->objects[i]) =3D=3D OBJ_TREE) {
> -                       todo[nr].entry =3D &to_pack->objects[i];
> -                       todo[nr].depth =3D oe_tree_depth(to_pack, &to_pac=
k->objects[i]);
> -                       nr++;
> +                       todo[i].entry =3D &to_pack->objects[i];
> +                       todo[i].depth =3D oe_tree_depth(to_pack, &to_pack=
->objects[i]);
> +                       todo[i].queued =3D 1;
> +                       prio_queue_put(&queue, &todo[i]);
>                 }
>         }
> -       QSORT(todo, nr, tree_depth_compare);
>
>         if (progress)
> -               progress_state =3D start_progress(r, _("Propagating islan=
d marks"), nr);
> +               progress_state =3D start_progress(r, _("Propagating islan=
d marks"), 0);

We've changed from showing a percentage of completion to just a count
of trees processed.  Since trees can be reprocessed, there's no
reasonable total we can give, so this seems like a reasonable change.
I'm curious if it's worth calling this out in the commit message.

> -       for (i =3D 0; i < nr; i++) {
> -               struct object_entry *ent =3D todo[i].entry;
> +       while ((current =3D prio_queue_get(&queue))) {
> +               struct object_entry *ent =3D current->entry;
>                 struct island_bitmap *root_marks;
>                 struct tree *tree;
>                 struct tree_desc desc;
>                 struct name_entry entry;
>                 khiter_t pos;
>
> +               current->queued =3D 0;
> +               display_progress(progress_state, ++processed);
> +
>                 pos =3D kh_get_oid_map(island_marks, ent->idx.oid);
>                 if (pos >=3D kh_end(island_marks))
>                         continue;
> @@ -289,6 +299,8 @@ void resolve_tree_islands(struct repository *r,
>                 init_tree_desc(&desc, &tree->object.oid, tree->buffer, tr=
ee->size);
>                 while (tree_entry(&desc, &entry)) {
>                         struct object *obj;
> +                       struct object_entry *child;
> +                       struct tree_islands_todo *child_todo;
>
>                         if (S_ISGITLINK(entry.mode))
>                                 continue;
> @@ -297,15 +309,26 @@ void resolve_tree_islands(struct repository *r,
>                         if (!obj)
>                                 continue;
>
> -                       set_island_marks(obj, root_marks);
> +                       if (!set_island_marks(obj, root_marks) ||
> +                           !S_ISDIR(entry.mode))
> +                               continue;
> +
> +                       child =3D packlist_find(to_pack, &entry.oid);
> +                       if (!child || oe_type(child) !=3D OBJ_TREE)
> +                               continue;
> +
> +                       child_todo =3D &todo[child - to_pack->objects];
> +                       if (!child_todo->queued) {
> +                               child_todo->queued =3D 1;
> +                               prio_queue_put(&queue, child_todo);
> +                       }
>                 }
>
>                 free_tree_buffer(tree);
> -
> -               display_progress(progress_state, i+1);
>         }
>
>         stop_progress(&progress_state);
> +       clear_prio_queue(&queue);
>         free(todo);
>  }
>
> diff --git a/t/t5320-delta-islands.sh b/t/t5320-delta-islands.sh
> index 9b28344a0a..e8544cdfe3 100755
> --- a/t/t5320-delta-islands.sh
> +++ b/t/t5320-delta-islands.sh
> @@ -170,4 +170,95 @@ test_expect_success 'unmatched island core is not fa=
tal' '
>         git -c "pack.islandcore=3Done" repack -adfi
>  '
>
> +for order in deep-newer shallow-newer
> +do
> +       test_expect_success "setup shared subtree ($order)" '
> +               git init "shared-subtree-$order" &&
> +               (
> +                       cd "shared-subtree-$order" &&
> +                       shared=3D$({ test-tool genrandom seed 10240 && ec=
ho 1; } |
> +                               git hash-object -w --stdin) &&
> +                       private=3D$({ test-tool genrandom seed 10240 && e=
cho 12; } |
> +                               git hash-object -w --stdin) &&
> +                       nested=3D$({ test-tool genrandom nested 10240 && =
echo 1; } |
> +                               git hash-object -w --stdin) &&
> +                       private_nested=3D$({ test-tool genrandom nested 1=
0240 && echo 12; } |
> +                               git hash-object -w --stdin) &&
> +                       leaf=3D$(printf "100644 blob %s\tfile\n" "$nested=
" |
> +                               git mktree) &&
> +                       subtree=3D$(printf "040000 tree %s\tchild\n100644=
 blob %s\tfile\n" \
> +                               "$leaf" "$shared" | git mktree) &&
> +                       root_one=3D$({
> +                               printf "040000 tree %s\ta\n" "$subtree" &=
&
> +                               printf "100644 blob %s\tprivate\n" "$priv=
ate" &&
> +                               printf "100644 blob %s\tprivate-nested\n"=
 "$private_nested"
> +                       } | git mktree) &&
> +                       inner=3D$(printf "040000 tree %s\tc\n" "$subtree"=
 |
> +                               git mktree) &&
> +                       middle=3D$(printf "040000 tree %s\tb\n" "$inner" =
|
> +                               git mktree) &&
> +                       root_two=3D$(printf "040000 tree %s\tz\n" "$middl=
e" |
> +                               git mktree) &&
> +                       test_tick &&
> +                       one=3D$(echo one | git commit-tree "$root_one") &=
&
> +                       test_tick &&
> +                       two=3D$(echo two | git commit-tree "$root_two") &=
&
> +                       if test "$order" =3D shallow-newer
> +                       then
> +                               test_tick &&
> +                               one=3D$(echo one | git commit-tree "$root=
_one")
> +                       fi &&
> +                       git update-ref refs/heads/one "$one" &&
> +                       git update-ref refs/heads/two "$two"
> +               )
> +       '
> +
> +       for traversal in --no-path-walk --path-walk
> +       do
> +               for bitmap in --no-write-bitmap-index --write-bitmap-inde=
x
> +               do
> +                       test_expect_success "islands respect shared subtr=
ee ($order, $traversal, $bitmap)" '
> +                               (
> +                                       cd "shared-subtree-$order" &&
> +                                       shared=3D$(git rev-parse one:a/fi=
le) &&
> +                                       nested=3D$(git rev-parse one:a/ch=
ild/file) &&
> +                                       : >trace &&
> +                                       GIT_TRACE2_EVENT=3D"$(pwd)/trace"=
 \
> +                                       git -c "pack.island=3Drefs/heads/=
(.*)" \
> +                                               repack -adfi "$bitmap" "$=
traversal" 2>err &&
> +                                       test_grep ! "failed to pack objec=
ts via path-walk" err &&
> +                                       if test "$traversal" =3D --path-w=
alk
> +                                       then
> +                                               test_region pack-objects =
path-walk trace
> +                                       fi &&
> +                                       is_delta_base "$shared" "$ZERO_OI=
D" &&
> +                                       is_delta_base "$nested" "$ZERO_OI=
D"
> +                               )
> +                       '
> +               done
> +
> +               test_expect_success "island core orders shared subtree ($=
order, $traversal)" '
> +                       (
> +                               cd "shared-subtree-$order" &&
> +                               shared=3D$(git rev-parse one:a/file) &&
> +                               private=3D$(git rev-parse one:private) &&
> +                               : >trace &&
> +                               GIT_TRACE2_EVENT=3D"$(pwd)/trace" \
> +                               git -c "pack.island=3Drefs/heads/(.*)" \
> +                                       -c pack.islandCore=3Dtwo repack -=
adfi "$traversal" 2>err &&
> +                               test_grep ! "failed to pack objects via p=
ath-walk" err &&
> +                               if test "$traversal" =3D --path-walk
> +                               then
> +                                       test_region pack-objects path-wal=
k trace
> +                               fi &&
> +                               printf "%s\n" "$shared" "$private" >expec=
t &&
> +                               git verify-pack -v .git/objects/pack/*.pa=
ck >pack &&
> +                               cut -d" " -f1 pack |
> +                               grep -E "^($shared|$private)$" >actual &&
> +                               test_cmp expect actual
> +                       )
> +               '
> +       done
> +done
> +
>  test_done
>
> base-commit: 7fb6055e678f800320d8ab8cd8f201d9493d1ba0
> --
> gitgitgadget

Looks good.
