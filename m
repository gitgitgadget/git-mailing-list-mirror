Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796227203;
	b=Xr59fyQ0W2Nt06A7owj7eNN/+nXbOwOCI619VWgHaacCF4hkLSKl0qbXA/a2WWwBa/Im
	 5D1H8wv8FZ7W8xHMA50UUciLsL7JVfWS8Y6PiRSe962UOcls36XNgNOkn34jUQnQh3k7O
	 NrBJd3gwXdo7YhKU+n9wir+BqmLQIvhuWmrXejLIwqduXWAN4ZcRWWUhlgrv+hooU47Vc
	 nKTjurFXBeWf/OKAmoLpA4JZVh5vamE2gkrtR174VvlaXZawXjIMilAwsZcY6z4xuiv9N
	 UokkLGA04waFgYtNChz6xI4XPIoJ2+sr7X08qLnaaUJa4lAMp9+KHi8OIVeCg3vtPfw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=MFMqLkdXye1IvzIM3bST+8SRE4AgbCtdShD+HYcGdaY=;
	b=o/wBHkIK0WJ5qwHJBToKgpCl43k6Q6Cwv/9iK6C+cg84PE9jzMCuvT1mgl2QplWmcCpc
	 9S1F75QElCtRH/z8AC3juIk/ON/lh/RQIFde6lKOdjU2yEMgE758J9+NuV8Lv+jbwHGcq
	 1ZDqcz3nO9DsLsf3gaJuSqzjw+erl/xgpvAlWl/7h6lREHAZicxdV31zMuLwP/SxHBU9Q
	 3uTmVv0QX/bdENhqzLHGjfZIV/h4z5PCTbHUdW8WPpvqolujdtDi3nQq/VsVXXLE0qICV
	 bZ++r2R9nVdlZjxMeTEueeIJ2flhF8V58vqR7dpVwOcPOGsYcNeoU3mFX09HIEwoQiA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=spotify.com;
	spf=pass smtp.mailfrom=spotify.com;
	dkim=pass header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=gOeDfFY1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.169
Received: from mail-yw1-f169.google.com (mail-yw1-f169.google.com [209.85.128.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5985606A31A
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 16:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5985606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=spotify.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=spotify.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=spotify.com header.i=@spotify.com header.a=rsa-sha256 header.s=google header.b=gOeDfFY1
Received: by mail-yw1-f169.google.com with SMTP id 00721157ae682-8b4e2fcc300so119705697b3.2
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 08:00:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796227202; cv=none;
        d=google.com; s=arc-20260327;
        b=TzMGtbd/TufQMinAAajK+yaPfW87bi3RQYxMMhrx1JG2IAy9j53/hHbIFCgbJ5B8LK
         mxAqye0oFYbCxLgDrHp6OAK5v8FZLfgce0FVT4tm2NH0fc5BZvycyWYrk0wwgjjq/xGW
         qigBcgc4jsIMMcBGX3USZtVZNnmeuyzyDcIZFSdNc75CeMXL3UYWVHkn9oxIfNakCyFi
         WMUhns84MXOTHdhUWer87qA4fb1Znpjsm8CNAHIdE0J+di7wkdZVRafvFJyM+3zvM9Zc
         9+gUscytVq9DDD05b6pb1JcGytt78NEBS7PoGbB7R2WPQbmlzuVpvwqUAgr3gxthqB7B
         RTWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=MFMqLkdXye1IvzIM3bST+8SRE4AgbCtdShD+HYcGdaY=;
        fh=rh8IRLF0GUC2yna7rKRn9SxD1rA730BvK+i6SWoJyC8=;
        b=qEFb44ubYGPdVENwyNFR6iHOL03rycnRVX3T9mVnXNnN4nTgTkbbCK9CcBxYP30FEL
         7/wc/UoKMPcc+9FEFVrDp9WcE2f5ZJXdrpp9ycn2GgWxuSB8iRUJ77jiiQioKiuV3Blf
         ivEOzR8JJfbSIh9AR5HyU2X4TfCvwE/DBiR2HENvpjhsowBdGZ+8ptfMPcUy52U2Qx8M
         Jt/SifsM8drgJ1XpwOGwh676Mr7AQA2M9cTCBvZva6N/1L3WfsbnuC87obXD2MpU/Ks0
         X26cCcVeObezNTYBs/KE6Dz13OociyfIxDaM96tB3ais/ekG7yfCUWcoo0Z+Uai84s9e
         eXQg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=spotify.com; s=google; t=1796227202; x=1796832002; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MFMqLkdXye1IvzIM3bST+8SRE4AgbCtdShD+HYcGdaY=;
        b=gOeDfFY1hvaA8khpGN6r7ix8PcTqzFWcsnr9b60RAIeCx7HAxjdxpELX6XZZ5+krjr
         yYBP5LOkbxVySuj92WuQYS5HVCC6crvCZ/npVR6cFbLFeVdl52uixYu/hn3ZhVNP5uAU
         I8ZQraSFvqMF5rFT/GTZZB2eNscJmhT4UP9pI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796227202; x=1796832002;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MFMqLkdXye1IvzIM3bST+8SRE4AgbCtdShD+HYcGdaY=;
        b=0unzF4YFYmKlVAXpSt16nF2JRWopEG13UYZ83JpM7b08w+ZWu+WVJ4lrmRrvjRwKtx
         JpsX4jOSZNUQC8jHhG2yVJ7vrRL7Kwh5lPYq39RiDSjt80fJJVlFHnqw9j9pDTGyd1vi
         w6PgR80epyzWvXylUawJxub5WexvkbGTdzPLEa4QDiXN+mZ+Vs0GfoXxDK/WvtU6ZcOv
         C97E1fkIE3MhTDPznFRYy8QX4RnETrBuME6cL1KPgekRL5p0unfccaCmOuIHxJA5Ch4P
         em4r32gtwe37tvdRzur5rqOSRLB12DBI6++9FX3B1qdGOefBe5i8HQ3gFysVdOULvAmx
         vFNA==
X-Gm-Message-State: APuU4Z9hZzLxHyl2UoY9TXcdJlccmH44DQpIft5x3TN1bXSZ6DYfKJyR
	nKyA6hSaIg8soSA6KT22XTt/htD0GvxJ9tlv4Rq8CkxPeyIP6N+SiptnMhpDtSiPCWvAI/aX08A
	ZO9opo5510F4hYztYetMpPGPg9wBnxkAnb8OvsmAmyg==
X-Gm-Gg: AZFdTZdWx4w4yQqTA/sPUJLor0C+HoTZT/yXdM+TAvLAoOdlq49OHMO3HCHtjFBU9px
	abgXyMLkn50ZQf1L2mkQKvWTyt3M1Auw4axGgS1/0RtkNwxUoXFdkuguLuaZFOMIegHQhKCVnHI
	UdNNbG7xcMPMhGS5r/Kypri8EiRCmg08v4o4DgzOasajavc+sO94q4vQb3PjFe7nhANFIPury82
	8JxMENFyltkrOzoSdBC7yA/DyJnOjyXR1cqUe0tcxS2lSXAHDnOMq9f5wqsfTFjRKrYM4Wy8kRw
	tHc0vfmXQnQPPQ95iYMWfzAiR+5ZhKXYSZ4olu40exI9abzjlecQvCpfthjS9wVKl9DK6y5WcEI
	mE4AvHjelTv/FdgyNDf7/QYoB5RkvC8CYApCrpQ==
X-Received: by 2002:a05:690c:5c0b:b0:8b3:59dd:11bb with SMTP id
 00721157ae682-8b52043e17cmr138295567b3.32.1796227201710; Wed, 02 Dec 2026
 08:00:01 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com> <pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v2.git.git.1796221514213.gitgitgadget@gmail.com>
From: Kristofer Karlsson <krka@spotify.com>
Date: Wed, 2 Dec 2026 16:59:49 +0100
X-Gm-Features: Aa3M54onnacwbAjkR49gwc8Cl9cJpfd3GSLd7XwVgJS3YVjOAg6uZI-qHwSdptU
Message-ID: <CAL71e4M7jPzQhJQFr=PbHQGznW=Ba6YRDohJogPmCQbTBfxw5g@mail.gmail.com>
Subject: Re: [PATCH v2] tree-walk: preserve large entry path lengths
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alessio Attilio <attilio.alessio@protonmail.com>, 
	Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

On Wed, 2 Dec 2026 at 15:25, Alessio Attilio via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> Tree entry path lengths were stored in unsigned int and int even
> though tree buffers are sized with size_t. This truncated paths larger
> than those types can represent.

Nit: the path itself was not truncated, but its length wrapped (to
-2 in the test).

> This became visible after 53d5cfc3b8 (tree-walk: use size_t for the
> size of tree buffers, 2026-10-30) stopped truncating the tree size:
> walkers could reach the full entry, but its path length had already
> wrapped. In particular, index path length checks then saw the wrong
> length, causing t1600 tests 13-15 to fail with --long.

The tests fail before reaching the index: update_tree_entry() uses
the wrapped length to find the next entry, ends up in the middle of
the name, and dies with "malformed mode in tree entry".  The index
check is what makes the tests pass again with your fix.

> Keep the decoded length as size_t throughout tree-walk, including its
> callers, so the walkers can correctly handle or reject large paths.

There are two callers left that narrow it to an int: read_tree_at()
in tree.c and emit_path() in tree-diff.c.  I tried ls-tree and
diff-tree on a tree with a 2^32 - 2 byte name with this patch:

  huge file name: ls-tree -r    ok
  huge file name: diff-tree -r  fatal: size_t overflow: 4 + 18446744073709551614
  huge dir name:  ls-tree -r    fatal: size_t overflow: 4 + 18446744073709551614
  huge dir name:  diff-tree -r  fatal: size_t overflow: 4 + 18446744073709551614

So it dies cleanly rather than misbehaving, but it would be nice to
fix these too.  Both lengths are only passed to strbuf_add(), so it
does not spread any further.  With the following on top, all four
commands succeed, and t1600 (with --long), t1450, t3100, t3103,
t4013, t4017, t5000 and t7810 pass:

diff --git a/tree-diff.c b/tree-diff.c
--- a/tree-diff.c
+++ b/tree-diff.c
@@ -208,7 +208,7 @@ static void emit_path(struct combine_diff_path ***tail,
         unsigned short mode;
         const char *path;
         const struct object_id *oid;
-        int pathlen;
+        size_t pathlen;
         int old_baselen = base->len;
         int i, isdir, recurse = 0, emitthis = 1;

diff --git a/tree.c b/tree.c
--- a/tree.c
+++ b/tree.c
@@ -20,7 +20,7 @@ int read_tree_at(struct repository *r,
         struct tree_desc desc;
         struct name_entry entry;
         struct object_id oid;
-        int len, oldlen = base->len;
+        size_t len, oldlen = base->len;
         enum interesting retval = entry_not_interesting;

         if (depth > r->settings.max_allowed_tree_depth)

There are more ints further down, like old_baselen above, but those
hold the length of the leading directories rather than of the entry
itself, so I think they are better left to a separate series.

Please also wait a bit before sending a new version, so that
others have time to weigh in.
SubmittingPatches puts it as "allow some time for reviewers to
provide feedback before sending a new version, rather than sending
an updated series immediately after receiving a review".

Thanks,
Kristofer
