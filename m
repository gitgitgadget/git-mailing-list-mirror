Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005093;
	b=KAf1fpXTjh4HP4odXj/6cLIw1Aky/h9vGkT6ooT9cx39nyhNSB4TsPn2eNgIN1PWETCX
	 oqNpRcyOYAr75aJ/SSLyoIHIz/qTBiQO3ycddlap1cVZyNzQHRHB7CicrML3GwpiuYDYo
	 f/OYgst+O9N9lTpyByBU7QRtva4PqYZzvBw4jPsRmYMR4gv/BPltJezn5fbe8SYg9XtCe
	 RG1/hIrgqWj90zdn4Tz+jzB0GkjafJ0P/6nU1nu4ZDBarOpxaakl+UX4/EA3xJrkxzNI3
	 XEFhe9pswQqyGdlbGrztSCXc6APwU8KKsa2eWhkAkjlUzdj9poxwxJ0VgIWO47EbxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005093;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Y2ixwx3s3I5d8qjC3HCGEal9X4JbhGhAU18oNnJA1Pk=;
	b=IIMUwkufjXhrv31yV8WyZWf9aE5FkiORkYeeaEC3Nn49IlX+ao06f0TYjYyFBcRC0MYJ
	 jyG+C/x3ZqbGB8Ho6c40ku2IAAUaHQ2hzPDD8w84ZQPSA6zMSS/gPfsGEe2lzkLnSFGW6
	 BnmczuTuuNtlwRHbVhcseETgoy0ppGXcWBI9o7PiFU7tv2mOaoedE+4NCY1wjCyIN82+j
	 tfpzoEVKLVshRLZjWUxHLNQahu4D1ZJr3HAzWrjoFbK1ns+wge6KP+QvX4HhCZ8b7XBOs
	 tNgq4/mdDsytAdyQdD262euHtn3K36Hu48kx5symMlvEfzwjrNxY8FDHPGOlnxoUs+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Cn/VQzhP";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x3vOMaFk;
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71F70606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:04:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 71F70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Cn/VQzhP;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=x3vOMaFk
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id BB15C140021A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 11:04:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Fri, 11 Dec 2026 11:04:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797005091; x=1797091491; bh=Y2ixwx3s3I
	5d8qjC3HCGEal9X4JbhGhAU18oNnJA1Pk=; b=Cn/VQzhPcwheqFmlASC6AAaA5H
	pgUKjITvE5QJz1FeGCAIVQ9XBHagr/hL4ZMipp2JnSwUbZBaG78xbPm9iB1MYY/n
	a87q0e/151dn3FeJb9grL7CgPao9KtY+vPIsJKK9d2fAAsXKR/n05d6UwVnulQq8
	tLwlooqnzqCFgly8UbPVkAdmtznaq/Vu1q2y2jBKLf8JybexG0m5U+NUOD3YA2wI
	m6Aaoyh+bjTq2TwKS0MdbvjdqsyuvD41N9SkV0fssv0mGpFs41gvV4w1uVUiSsHV
	z58gSxAI7mQsS4aDcwQOuh8WAXIbK8xoAU6kyQu3YIR3JYQLgU1xxrQmUTOQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797005091; x=1797091491; bh=Y2ixwx3s3I5d8qjC3HCGEal9X4JbhGhAU18
	oNnJA1Pk=; b=x3vOMaFkEei0INm1Mo26KIu460bakv9/ucDmcp5g4k4Hi8CS380
	CDbqnNBeqVIc2gDc2ajlXlpVWrYcBEikxehQVhgJfyPZQ8hq4w6IaowKMSHtThqZ
	GDW2hQCVDFyUc/ObSkt/7PB9CPIVDv8CBb0bNZPQhP8lhAtu0AgTYgH5DeTApHlX
	V2eegRn/hFLDZZQmfLV6z1OBmQV2Id8yoKbcMyQBdkQxtZnFUIOW3QIsJZcwmTWw
	yTNoYktFvu6POwSOdn6H5hd38QVW9JdgsxbSkEJ1LMMJXFIPLkE/VnE6HZMFud+t
	mF2Rwzb4iwTzyzaOlNyTFQTfoxrHhgjw3QQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797005091; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:samFbBdq1yrRdYfYjGdB7OFrIRt0fQpxrfQ4Umh47WrvDjm
	UoMtbQlRbTfzS23QK0j5+BtrdqKRZOGdCzAYVZ+YRwO6yZ+geazFjslV0Rb2czK8
	/f/JI/EkcMw7oFYsLpF0cV4/p7DKlqOx3VoFmdb3K4Ikrh5gYExN0qcoRU3QCGj8
	ZW7TQWQndwLhfAIWJUMZpfLECGaMjQq9o9yz8JyWEyLSGOTBW2pZl5BvmtVI3jKD
	rvaZFUOuEFcOvS9FjKIlUb8qkvEblIV2xSfZW9dgIjncaOCpdu/DIzxaUS5AfI/m
	DcndjgB88Ugkdku3BWoLFMtirYfmFhoye8sWQjA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:2PvuSdtYzeTDCvlvGklEHCKSNjTgkb++wotaNhRy3xI=:obC47VVitY5DSdyAHA9IvbCkjDaNTiZJpqjH4LNjBjo=;
X-ME-Sender: <xms:Ix8ca5PtJ4hOJ1B2xdExJA03zICNS4KDwrRvHfXT1muSXZL0scZvoA>
    <xme:Ix8ca-M9xFTJMIX6D8rSZuuIyTbNp6HiiKQllZShts3YVD2RjtL7tHfL7YlIi2BRk
    M05cMSm0yZq5_XSBWcNYv92JJB339mW-YnqP5TGOmsnD8RMbe_ZFQ>
X-ME-Received: <xmr:Ix8ca6gnsDkCj5uRfcAk8_MB0BtcxnYep1Dum5Q83AhcRNYJr7gFc3gyLKXwNUhRSUDKKRcdAi072SxMwz7L4Ic7AcAPwN4U7Vah>
X-ME-Proxy-Cause: dmFkZTFSmvEJO/XnHAh/6ttc/sfpxJbpvgX7Os34RuKeXGJh9gNCqvbbG/wustjeuQUTnJ
    ZR1wIBd9OFgY3J8YvaJeJT9w0jPlxx0vBgo8xiK8khyjveIEO+pmNYO5C8VnQ0IGwX11I0
    Qpk6vvMTVxo0iz1LAkPjaa/JRdSAg8khdZu0tdaAMIE6ts9c3q/1QI+GWTLsGHVjEBGgz2
    ts4957xuWn+NhfNCVnRQUk201++cLdTnRijlvSHtaDRW2JUQiUam79mINj9hYbHMmpV7x+
    GofT/oqItpBNOkT6xChx6LwIjcX13d/8I2RFU8OkhkWloWfXT+F+aep/gsRseB/ttxWvoQ
    bb03oUJ2HmLrKEG78NT2aXWg8jYVCpUTu4z7tB7zZ2ylert9z5Vnr7RYiWAiHnhI5q5uDZ
    MsBPKTbTWN3EV8dOKqthHgx9qMlqBYPcsdCAjuxlo4l2ad58xKpCb3MQinnhLqbi7v+h1n
    J8XZEUXv/pZthXXO/zRG1v7FilqA5gz/ai/mbI6HiCL+8je1jbjyiLm1ftxGQEr1lpBqKk
    ze5jBAIMpzR9GpgKNmFNnYuaKmuyOH+t79GxvxHFJSs6oEIKgywd0tQTyWp89qo9SLdpD9
    JZDipOGoMoDyFjyQoBqkIhess3S8IeSsiYSHpI+tE+LjD5QEWUx7HFheBg7A
X-ME-Proxy: <xmx:Ix8ca7tAMaFRksCux68Fs2K0mI5Obeu55s6119V8HATsVuyIvX5v1Q>
    <xmx:Ix8cawRmOQAkjAIJKLXBkrLFiw1JZvAGcOyLL_3q_ROQbIyILTCx2Q>
    <xmx:Ix8ca31nFYAR4FVD23qPDq-pGtxdXTc2fFzGdh7LEAUFI_sP-ZN-jw>
    <xmx:Ix8ca9u5LQWsnHTl5m3WXY3cJ3fLoihIgCLMlx1PADZBtkj4ouBIQQ>
    <xmx:Ix8caz2WKLHG8IB3r5yPm5kX3t3bamQCWbdDckNcIzJ9jjdISrJKXKOw>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 11:04:51 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v4 1/3] tree-walk: preserve large entry path lengths
In-Reply-To: <2b8420a9b0ae2a69c7211f34adc73508402a999e.1796918733.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Thu, 10 Dec 2026
	16:05:31 +0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
	<2b8420a9b0ae2a69c7211f34adc73508402a999e.1796918733.git.gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 01:04:49 +0900
Message-ID: <xmqqjylfajmm.fsf@gitster.g>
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

> Keep the decoded length as size_t throughout tree-walk and widen the
> remaining int variables that hold entry path lengths or base path
> lengths (in find_tree_entry(), do_match() and match_entry(), in
> traverse_trees() and its helpers, in read_tree_at(), emit_path() and
> grep_tree()), so walkers handle or reject large paths cleanly instead
> of reading out of bounds or matching on wrapped lengths.

Minor nit.  This paragraph mentions widening base path lengths in
emit_path() and grep_tree(), though old_baselen in emit_path() is
widened in patch 2/3 and tn_len in grep_tree() in patch 3/3, while
old_baselen in collect_blob_oids_for_tree() is widened here.

> diff --git a/Documentation/gitdatamodel.adoc b/Documentation/gitdatamodel.adoc
> index 056b866f25..713a284d98 100644
> --- a/Documentation/gitdatamodel.adoc
> +++ b/Documentation/gitdatamodel.adoc
> @@ -85,7 +85,12 @@ tree::
>      It can contain files or other trees (which are subdirectories).
>      It lists, for each item in the tree:
>  +
> -1. The *filename*, for example `hello.py`
> +1. The *filename*, for example `hello.py`. The tree format itself imposes
> +   no fixed limit on the filename length, but such names are not portable
> +   across all systems: the `largePathname` check of linkgit:git-fsck[1]
> +   warns about names longer than 4096 bytes by default, and operating
> +   systems impose lower limits (POSIX `NAME_MAX` is 255 bytes on Linux,
> +   and Windows limits full paths to 260 characters by default).

The updated wording clearly explains that the tree format itself has no
fixed filename length limit and that fsck.largePathname defaults to 4096
bytes.  A tiny phrasing nit is that POSIX defines NAME_MAX (with a
smaller minimum in _POSIX_NAME_MAX), while 255 bytes is Linux's limit.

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

In fsck_tree(), tree_entry_len(&desc.entry) is compared against
max_tree_entry_len.  

In the original code, a length in the [2^31, 2^32 - 1] range wraps
negative in 'int' and skips the warning, and git_parse_ssize_t() accepts
negative limits like "warn:-1".  Because both sides are now 'size_t' and
git_parse_size_t() rejects '-' via git_parse_unsigned(), the comparison
handles large lengths and rejects negative configuration cleanly.  (An
optional test in t1450 for "warn:-1" would exercise that rejection
cheaply without needing EXPENSIVE.)

> diff --git a/tree-diff.c b/tree-diff.c
> index 2f5c956d02..38ac465666 100644
> --- a/tree-diff.c
> +++ b/tree-diff.c
> @@ -208,7 +208,7 @@ static void emit_path(struct combine_diff_path ***tail,
>  	unsigned short mode;
>  	const char *path;
>  	const struct object_id *oid;
> -	int pathlen;
> +	size_t pathlen;
>  	int old_baselen = base->len;
>  	int i, isdir, recurse = 0, emitthis = 1;
>  
> diff --git a/tree-walk.c b/tree-walk.c
> index aaac1fd48d..39856a8270 100644
> --- a/tree-walk.c
> +++ b/tree-walk.c
> @@ -17,7 +17,7 @@
>  static int decode_tree_entry(struct tree_desc *desc, const char *buf, size_t size, struct strbuf *err)
>  {
>  	const char *path;
> -	unsigned int len;
> +	size_t len;

The first "if (size < hashsz + 3 || buf[size - (hashsz + 1)])" returns
with error and guarantees that there is a NUL byte before the hash at
the end of the buffer.  And then len is assigned strlen(path) + 1, so
len still fits in size_t after incremented by one.

update_tree_entry_internal() then adds desc->entry.pathlen (now size_t)
to desc->entry.path, avoiding the negative wrap in pointer arithmetic.

Looking good so far.

> @@ -569,11 +569,12 @@ static int find_tree_entry(struct repository *r, struct tree_desc *t,
>  			   const char *name, struct object_id *result,
>  			   unsigned short *mode)
>  {
> -	int namelen = strlen(name);
> +	size_t namelen = strlen(name);
>  	while (t->size) {
>  		const char *entry;
>  		struct object_id oid;
> -		int entrylen, cmp;
> +		size_t entrylen;
> +		int cmp;

The original code used 'int' and an entry whose length is in the
[2^31, 2^32-1] range had an entrylen wrapped negative, which made
a safety "if (entrylen > namelen) continue" ineffective and passed
(size_t)entrylen to memcmp(), even though in reality the entry is
longer than namelen and should have been skipped.  Now the type is
sufficiently large to carry out these comparisons correctly.

>  		oidcpy(&oid, tree_entry_extract(t, &entry, mode));
>  		entrylen = tree_entry_len(&t->entry);
> @@ -838,8 +839,8 @@ done:
>  }
>  
>  static int match_entry(const struct pathspec_item *item,
> -		       const struct name_entry *entry, int pathlen,
> -		       const char *match, int matchlen,
> +		       const struct name_entry *entry, size_t pathlen,
> +		       const char *match, size_t matchlen,
>  		       enum interesting *never_interesting)
>  {
>  	int m = -1; /* signals that we haven't called strncmp() */
> @@ -930,10 +931,12 @@ static int match_entry(const struct pathspec_item *item,
>  
>  /* :(icase)-aware string compare */
>  static int basecmp(const struct pathspec_item *item,
> -		   const char *base, const char *match, int len)
> +		   const char *base, const char *match, size_t len)
>  {
>  	if (item->magic & PATHSPEC_ICASE) {
> -		int ret, n = len > item->prefix ? item->prefix : len;
> +		int ret;
> +		size_t prefix = item->prefix;
> +		size_t n = len > prefix ? prefix : len;
>  		ret = strncmp(base, match, n);
>  		if (ret)
>  			return ret;

In pathspec.c, '.prefix' is validated to be non-negative and at most
'.len', so assigning it to size_t 'prefix' is safe, and since n <= len
the later "len -= n" cannot underflow.

Checking the remaining callers of tree_entry_len() and struct
name_entry's '.pathlen' across the codebase confirms they either
already accept size_t or are widened by this patch.  Looks solid.

Thanks.
