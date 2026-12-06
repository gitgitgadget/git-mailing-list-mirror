Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598351;
	b=kxWn1TGKY4mvhXz1TDeLYYV0xuyA5eHjUmr4zgLvFxdZinzqsOlDZ2mdbTnclI6JOE7K
	 6k0SPGtqgIN3wNFFuiQVo8jpv+PagJtIKONOL2VQb0sdXBI5/+zWsS1tnSlqRTxLgogJR
	 M0o9FhDLJXQpehTPjNXG/sWDy5ycU+n0ITvc9rcmJFehChEsqxUeD4RvdXXnpEY/mlKZi
	 aUL6B5AXKhZFd0aTm23PKsxLBtLzv7cvOmbt0FeLY3/AeGljtBpA2zRiranQ61fI1Pk58
	 EN+Y1ihEg7AScdMyilXLv62saN5AN50oZ0aWKyvIRdg1tiTKrpJN6uoOepcpJU7AOew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598351;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=pdzB3a0rLyzPQ0XfDnRKZeZi2JJR82W1how2lCbeYGg=;
	b=eWc4bpl9iEGBnBwmsedqfJ44PHSJeNDtZSbj2bgYXzaFq4nsuC1VKZzEKoxThDC1WRrc
	 PAYenR6ueWUwfVNNF/Fp57AC7r34E4rCnuQPG0A9XKKbwvZhwVZgKFAW5FpUGPXNoziaU
	 N4ixgTSWlDSUkPEGDhJ1Lrr4S6k38dBM8m9OadT7MBdeWwojpTeBuJyLvd8SmHGj33zsj
	 aau/ZJ8kCAQyMQUwJ3o2Sk0JSj9UR00247A1zLgxB5xs4jg51vBxjUS5KgbZ/Gi+8t0pX
	 IsXnFhJd/cnvSp34dM1dzzykkTTlFjgHqnkHTR9wdfO8Zo+FH54kjVs7PVsq9/uABFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rg23ojy8;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ypcmw9cO;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90A5D60A3833
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90A5D60A3833
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rg23ojy8;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ypcmw9cO
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id B99B2EC036C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:49 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-11.internal (MEProxy); Sun, 06 Dec 2026 18:05:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598349; x=1796684749; bh=pdzB3a0rLy
	zPQ0XfDnRKZeZi2JJR82W1how2lCbeYGg=; b=rg23ojy8DZdBKiK/pOGk3xPo0q
	uySeHKzTJaS2eQXn/qBgsIVWa71T3EwuXbnoLp+Nkh8jzfnoom0vRY2cVZ8fesLx
	8Aj1qFtmnWtKj/kWl4Si+3PSzvSiTVoxE09tXhzt5qbreKQrivxIYvm1g7l+YLsg
	HPjdhtWYQL/AZR76MEYYfQKirUihb+00nkwC9nRgjk7PfLYadMKTB689eXTsYDLd
	/3V6/q1J0bVTizuOEmOYsgQHrvj48/b857RqG2krEh9fOl7hf+WxQCivXLRHj6gM
	tyXFnJaJ0rAHCStlBYTqRzEFn9nDhj0pXG7D3ttQYrWBex6b57FTRVOczqwg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598349; x=1796684749; bh=pdzB3a0rLyzPQ0XfDnRKZeZi2JJR82W1how
	2lCbeYGg=; b=Ypcmw9cO6ku/dbdDn6naJsbuOlBnT6effg2nC+OsDrH9EI75xah
	8Pf8m6gxHsqqsRYV9/xYAEK84NlwchqsnnlPAe0UhxDVQQkl51tm32dyiGJJXhm3
	73cdw0jEFRcy5mhW7Ff36WK/jzPc5pKrlAYIjqqO4OV7afh3tXWzKHbfaZih/Vx9
	aTTDx8juhIdWM1REAUI1C73sT08Ud+k/+IcEJefm+4IgepikNsou31Mq8kRw/PB9
	9dHu9yoN+vPgA5jCuI17mQYHaPuJqj/UCXSgsBtfU1xQV2Pas90BVZc9f3rTszjL
	VVd91vloAFPLWsJyYmpPcaSPbRz2Hxyr9nA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598349; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Pryox6+2hYVolhB3usmlJOUUGrFCZD9OO9AYMZR3qdjNptV
	wBd8GbYAXWFZ2H/MUJhTIq/S6xwlsFOHXRodS3KrifF0dWtiWjPgrB7LhXwgB5OD
	vR7BJ0Ayrj9LzAR+F2gUJ5tl9Vhhmx9/8SR1kawfxq2MCHqiJ2iE+e3yEPjFyANM
	RqXFiTlXbwaHERMtY/3O8TFijWLHqAIKK1qdM5STZd1vmUy9ZdSbfw/H9kD8H2Lp
	qmy0ATdU0LKUG2tK5bvl0lMvedyGa/5FOcfGOnh9LYMutrI4GoLxe2kxHCyAPfJI
	KzfuwElumb2fEk9RJeIMsbJVGwag8LQFOyNdrpw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2AUvbHFfwqARLB7E53AT5e8hOKHruXh0rhNOT1lv+zU=:KSUNESIk4164tXRrHyMnFf5kPtI18Jo0H6anKHQwgko=;
X-ME-Sender: <xms:TeoVa8NnKmiPqxv_4BiTofS_3Aj33R3fHlBARykG2Q3Qnikndx_3bQ>
    <xme:TeoVa51GOFAKujOqhPnHIqwMtXMPCPXap8Rz4x1SM2a2yejAlf9_ybQUCOVqr7zJv
    jeFYPebfcdoS1UWj-ju7N1s4JDVO3lJYp8dFzLL9DljWsmGOKsgcmlX>
X-ME-Received: <xmr:TeoVa7mxNZlbnGSATEEWYifl2_RGPHxKPNIQPXpSAQmb-nHsK58GtNFo-hlahUbeOxG38tLiX2gBpzvJTH81ZQmMYB9XsCwp08n->
X-ME-Proxy-Cause: dmFkZTGj/LqbjboOh6ln9USdp4bf5TsK4GFCZKSPqQQR0DgmzmnK/yCzwYC4axQxOc80ni
    ggsmKH5wRE4Fmw8Lu4p5GgMMWM+Qg+NROhbOEtAsaGWnvlIq/vTtE5By8wCVrIOeStjZVT
    X1LdzjLhuvqw1J0F8g2r4dSxZsu64jKUOcEH3cLOHpZp1483zsPZpXPGDkVpqvRt1U5OIL
    3Hj3D0Huh48zIwwjWrGN0YoaOynnI9xjCgEROQwnZRhOonAXmPim7UWipwb/Jw7TwOeeY8
    5OqsNOqMe4nfltloByn5jeEll9yrCwE7HqIUwriXEayqkie2uTn5/MigCFWdmJRKVfYoYh
    cGy07rJKFPyjZxx2ExHkBExqSwzrsNrUyFWyEVYeEy92/lGtfwyAbXlATiT4TXh2ud+ARn
    dfIAklbUm4c9BtZRJvkZeTkGV/zh1aP9e+uEqWlB0yO/aSDaGTP2HYAfAmHgkcov5h56gh
    3s8a1ZSl8m7ORWA+m5k6tXKQ7gTqsjhf6IpomspC6dswFcpgDgF/jACa5O9OzmTjQRwJkJ
    eKwkMrcVjh8ju7CAWXaRh40gNEgvEfqDcu9MKS7eIPRThNF7cwz4EzBaAy304y2KtvSge0
    kn4p+bDZCfJR7LunMxfq9fmPvGRqWlAy6gD7cECLEpO0wdi8kWNU+e+LrH7g
X-ME-Proxy: <xmx:TeoVawUMtkMzkaRvbGbJ04j9W5AfMvzLO9AKcicKvDwj2I6LLuf0-g>
    <xmx:TeoVaxtZAQMLBXObbbzrW20KawhN0wYxPQvasj_hAl7PqyUwpzwTlQ>
    <xmx:TeoVazaMgRCU-6KR1PLIKBelrHKLAGXrFQrQcriGhOy6nfZ-kiR8BA>
    <xmx:TeoVawV_ItdreaoqQP4qIrhuVqLqYuV8jSHi8mrVkZGFP2-yWoWf7g>
    <xmx:TeoVa16631O60CY64v5-kYC35CnQkTzXjYYNsX8B-na-PtbOAWMRTkim>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:49 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v2] tree-walk: preserve large entry path lengths
In-Reply-To: <pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Wed, 02 Dec 2026
	14:25:14 +0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 08:05:48 +0900
Message-ID: <xmqqbj6ydn77.fsf@gitster.g>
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

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> Tree entry path lengths were stored in unsigned int and int even
> though tree buffers are sized with size_t. This truncated paths larger
> than those types can represent.
>
> This became visible after 53d5cfc3b8 (tree-walk: use size_t for the
> size of tree buffers, 2026-10-30) stopped truncating the tree size:
> walkers could reach the full entry, but its path length had already
> wrapped. In particular, index path length checks then saw the wrong
> length, causing t1600 tests 13-15 to fail with --long.

As Kristofer noted, the path bytes in the tree buffer were not
truncated; only the decoded length wrapped into 'int'.

In t1600, the tests also failed before verify_ce_namelen() saw the
entry.  In test 15 ("git ls-files --with-tree"), tree_entry() calls
update_tree_entry() before returning the entry to read_tree_at(), so
update_tree_entry_internal() adds the wrapped '.pathlen' (-2) to '.path'
and dies in decode_tree_entry() with "malformed mode in tree entry".  In
tests 13 and 14 ("git checkout" and "git restore"), traverse_trees()
reaches create_ce_entry() first, where traverse_path_len() sign-extends
(int)-2 to 'size_t' and dies in st_add() with a size_t overflow.


> Keep the decoded length as size_t throughout tree-walk, including its
> callers, so the walkers can correctly handle or reject large paths.
> Document that names longer than 4096 bytes are not portable, while
> leaving rejection of such trees to the configurable fsck check.

This first sentence gives a good intent, but overstates what the patch
covers.  Several functions inside tree-walk.c and callers outside it
still narrow tree_entry_len() to 'int', which leads to out-of-bounds
reads and wrapped lengths rather than clean rejections.

> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>

>  Documentation/gitdatamodel.adoc | 3 ++-
>  builtin/grep.c                  | 2 +-
>  fsck.c                          | 4 ++--
>  tree-walk.c                     | 2 +-
>  tree-walk.h                     | 4 ++--
>  5 files changed, 8 insertions(+), 7 deletions(-)
>
> diff --git a/Documentation/gitdatamodel.adoc b/Documentation/gitdatamodel.adoc
> index 056b866f25..f10617d729 100644
> --- a/Documentation/gitdatamodel.adoc
> +++ b/Documentation/gitdatamodel.adoc
> @@ -85,7 +85,8 @@ tree::
>      It can contain files or other trees (which are subdirectories).
>      It lists, for each item in the tree:
>  +
> -1. The *filename*, for example `hello.py`
> +1. The *filename*, for example `hello.py`. Names longer than 4096 bytes
> +   are not portable across all systems.

This is misleading, isn't it?  4096 bytes is far from portable.  4096
bytes is the default threshold of fsck.largePathname, while filesystem
limits on a single filename component are often much smaller (POSIX
NAME_MAX is 255 bytes on Linux, and Windows defaults to 260 characters
for a full path).  Saying that Git's tree format imposes no fixed
filename length limit, while fsck's largePathname check defaults to 4096
bytes and OS limits can be lower, would avoid suggesting that names up
to 4096 bytes are portable.

> diff --git a/builtin/grep.c b/builtin/grep.c
> index 22f0a1b0d0..c056312f06 100644
> --- a/builtin/grep.c
> +++ b/builtin/grep.c
> @@ -627,7 +627,7 @@ static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
>  	}
>  
>  	while (tree_entry(tree, &entry)) {
> -		int te_len = tree_entry_len(&entry);
> +		size_t te_len = tree_entry_len(&entry);
>  
>  		if (match != all_entries_interesting) {
>  			strbuf_addstr(&name, base->buf + tn_len);

Widening te_len matches strbuf_add(base, entry.path, te_len) below it.
However, grep_tree() still stores the base path length in 'int':

    static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
                         struct tree_desc *tree, struct strbuf *base, int tn_len,
                         int check_attr)
    {
            ...
            int old_baselen = base->len;

When entry is a directory whose path length is 2^31 bytes or more,
grep_tree() appends it to 'base' and recurses into the subtree, where
old_baselen (and tn_len passed to grep_oid()) truncates base->len.

Widening old_baselen (and tn_len if desired) to 'size_t' avoids that
narrowing.

> diff --git a/fsck.c b/fsck.c
> index 94c8651c7d..8f68112b6d 100644
> --- a/fsck.c
> +++ b/fsck.c
> @@ -23,7 +23,7 @@
>  #include "config.h"
>  #include "help.h"
>  
> -static ssize_t max_tree_entry_len = 4096;
> +static size_t max_tree_entry_len = 4096;
>  
>  #define STR(x) #x
>  #define MSG_ID(id, msg_type) { STR(id), NULL, NULL, FSCK_##msg_type },
> @@ -167,7 +167,7 @@ void fsck_set_msg_type(struct fsck_options *options,
>  			msg_type_str = to_free =
>  				xmemdupz(msg_type_str, colon - msg_type_str);
>  			colon++;
> -			if (!git_parse_ssize_t(colon, &max_tree_entry_len))
> +			if (!git_parse_size_t(colon, &max_tree_entry_len))
>  				die("unable to parse max tree entry len: %s", colon);
>  		}
>  	}

This is a nice cleanup.  In fsck_tree(), the check is

    has_large_name |= tree_entry_len(&desc.entry) > max_tree_entry_len;

Previously, tree_entry_len() returned 'int', so entry lengths in the
[2^31, 2^32 - 1] range became negative and silently bypassed the check.
With both sides now 'size_t', the comparison works across the full
range, git_parse_size_t() preserves the SSIZE_MAX upper limit, and
negative values like "warn:-1" are rejected.

> diff --git a/tree-walk.c b/tree-walk.c
> index aaac1fd48d..e2b654232e 100644
> --- a/tree-walk.c
> +++ b/tree-walk.c
> @@ -17,7 +17,7 @@
>  static int decode_tree_entry(struct tree_desc *desc, const char *buf, size_t size, struct strbuf *err)
>  {
>  	const char *path;
> -	unsigned int len;
> +	size_t len;
>  	uint16_t mode;
>  	const unsigned hashsz = desc->algo->rawsz;
>  
> diff --git a/tree-walk.h b/tree-walk.h
> index 5ccd4a9361..7c154e7ace 100644
> --- a/tree-walk.h
> +++ b/tree-walk.h
> @@ -16,7 +16,7 @@ struct repository;
>  struct name_entry {
>  	struct object_id oid;
>  	const char *path;
> -	int pathlen;
> +	size_t pathlen;
>  	unsigned int mode;
>  };
>  
> @@ -61,7 +61,7 @@ static inline const struct object_id *tree_entry_extract(struct tree_desc *desc,
>   * memory structure of a tree entry to avoid the overhead of using a
>   * generic strlen().
>   */
> -static inline int tree_entry_len(const struct name_entry *ne)
> +static inline size_t tree_entry_len(const struct name_entry *ne)
>  {
>  	return ne->pathlen;
>  }

In decode_tree_entry(), the leading check on "size < hashsz + 3" and
"buf[size - (hashsz + 1)]" guarantees that there is a NUL within "size -
hashsz" bytes, so "strlen(path) + 1" fits in 'size_t', and
update_tree_entry_internal() now advances "desc->entry.path +
desc->entry.pathlen + 1 + desc->algo->rawsz" accurately.

Even inside tree-walk.c, though, several other functions still narrow
tree_entry_len() to 'int'.  That causes out-of-bounds reads on 2^32 - 2
byte names and silent truncation or false matches when a name that is
(2^32 + 2) bytes long wraps to +2.

 * In tree-walk.c:find_tree_entry() (called by get_tree_entry() and
   get_tree_entry_follow_symlinks()):

        int entrylen, cmp;
        ...
        entrylen = tree_entry_len(&t->entry);
        update_tree_entry(t);
        if (entrylen > namelen)
                continue;
        cmp = memcmp(name, entry, entrylen);
        ...
        if (entrylen == namelen) {

   Here it is obvious that entrylen and namelen should be widened from
   int to size_t.

 * In tree-walk.c:do_match() and its helper match_entry():

        int pathlen, baselen = base->len;
        ...
        pathlen = tree_entry_len(entry);
        ...
        if (match_entry(item, entry, pathlen, ...))
        ...
        strbuf_add(base, entry->path, pathlen);

   Inside match_entry(), "int pathlen" is checked against "int matchlen":

        if (pathlen > matchlen)
                return 0;
        if (matchlen > pathlen) {
                if (match[pathlen] != '/')

   These also need to be widened.

 * In tree-walk.c:traverse_trees(), extended_entry_extract(), and
   check_entry_match(), name_compare() is called with variables named
   something_len that are of type int; many of them need to be widened.
