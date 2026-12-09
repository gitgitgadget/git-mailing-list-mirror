Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818832;
	b=qhJVq8TH0JDMVx9UdJjj1m/E4NZrPq9JtyeJllDvpXKHSB55bSLcFko/RIYbs3AD4FK6
	 dU9/eSPp5GD33y10ehG2UUuTJRPkmwAw1NsDjE2Jv2NKsXYRh1RuCV0CkFy8inw8pCZD3
	 FTKNjfIENe9vhr2XPyB9bRqj3TrOCW11kxVeyEyHeHqXkczMxObXIQYqCcrazthdRd6pm
	 iP2kluEhIqg1HeSaCA3GFt2V0SC2qqB8Bwggcx2FnexsfhI7FSv3930Xa4VnwfLDzTBPb
	 HQJ8BV43ovprZ4kDtAsSipOZ6ZH1q2+U5XdhmwVG1YF6mvkrN64ULzsIWHgskyLQaHw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818832;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ir7XoHK0uXfnabkvnSp7gwZOtPB8pDtIvZdz8qH1RLk=;
	b=DWTu6xiWnbeJacbvst+/iPdqDqfKZfYj0EKP5xfjB6f781WZZ/kNy3CwLiwqXoko/IDT
	 cpfctcmTUQKFyLAkRsBNgMbA5iTae1CNTNDUKUYPmH200VLyoHOzHLVNX56uKmhW3ww8Z
	 b7MD7LRhvXZXcJFkySN/efIuWUp+wtSXckVZwQysQ7rNSeZBb1NRc41nyhQ87Wi2tkjya
	 ZDeNZF6jSq5zDGqTaB+3T+0QyMzrZerh5n+nniSzDHLvxs1Q87EVDnUQUfgDZeXjk8fIv
	 WCQVN3SSZU1mxHjiG7e7htgt2kzW8wlU6EsgEhko64eKMcVAZg2ERHsaZRAY1s668dg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bh7w+00D;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4C92606A32D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4C92606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=bh7w+00D
ARC-Seal: i=1; a=rsa-sha256; t=1796818817; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BJKlAW1pIdYvPmPiQEdK/uCwB2Zh3yn+C5aLAFhB11IhO8YHJVwrER1LDjE+7tLyPkbSXqTL8QHedKWK3maNnU3BJpDyjYprF+QKygb0C6Znja8sVMx0hMsbrAFt5PiEpQxvAbfzwHivibf8yiQQ5GlVQTCK1THyY9KQE+HB45k=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818817; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Ir7XoHK0uXfnabkvnSp7gwZOtPB8pDtIvZdz8qH1RLk=; 
	b=AurxwilRiO5/KHwULstmd6MG8xFNb9YmereMsgBoJjCW+1fqVqmF34ZiqzLAxCX93/74rxcUAPGk4qK+q2KQYDUe+DjvWPBVbsyhu6P8juTBvEu5Z+JVppljYc7i6/o1mstMs52ykOoMqTIJXO8BLpwrtMxR0TTK2h7+MmudsUM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=bh7w+00DfBHa0DBINFkXHpEDhrrvlsO75YvI5tXnkJJ8ACP9lGHxMm9Uh2ZWQMzRibH6t6QmpnVnho6QrUAjN1zq6QjLSRY/JnLYnX4FsYAvDL0PKeafVAXSL0vcImzVHzkYhE7+/5enx5qWUiTgQ6WtScu/GSw7aAt42V2GuDQ=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=Ir7XoHK0uXfnabkvnSp7gwZOtPB8pDtIvZdz8qH1RLk=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818816386916.2715080807722;
	Wed, 9 Dec 2026 04:20:16 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 0/5] compatObjectFormat: fix a BUG(), wrong ID and unknown headers
Date: Wed,  9 Dec 2026 14:16:39 +0200
Message-ID: <20261209121644.277992-1-adrian.ratiu@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com>
References: <cover.1795455594.git.adrian.ratiu@collabora.com>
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

Hello all,

This is v4 of the compatObjectFormat fixes found while testing sha1-sha256
interop between Git, Gitoxide and Jujutsu.

The main change is in patch 5 (previously patch 4), following Eric's review,
so unknown commit headers are no longer copied unconditionally. @Eric, this
is what I proposed in [1], I'd appreciate it if you could take a look whether
it addresses your concern.

The check can't catch abbreviated or otherwise encoded object IDs. A known
prefix for headers that hold object IDs, as Patrick suggested in [2], would
let Git convert them, but I left that for a future series, since this fixes
series is ballooning again into something much bigger than intended.

Changes in v4:
 * New patch 3: reject continuation lines after "tree" and "parent", which
   were copied unconverted. This is just another preparatory bug fix.
 * Patch 5 (was 4): refuse unknown headers that look like they hold an
   object ID, in both conversion paths. (Eric)
 * Move the test from patch 5 to patch 4, which I forgot when I split that
   commit in v3. (Patrick)
 * Patch 4 (was 3): reword the commit message to explain why the patch is
   still needed with the new patch 5.
 * Patch 2: only claim to cover the "rev" and "^rev" arguments, and list
   --default, --all, --branches, etc. among the ones left for later. (Junio)

[1] https://lore.kernel.org/git/874icsg2m2.fsf@collabora.com/
[2] https://lore.kernel.org/git/avqypRLPLZZFNqRs@pks.im/

Many thanks,
Adrian

Adrian Ratiu (5):
  setup: reject compatObjectFormat == objectFormat
  rev-parse: die when --output-object-format cannot map an object
  object-file-convert: reject continuation lines after tree and parent
  object-file-convert: match tree, parent and mergetag headers by key
  object-file-convert: copy unknown commit headers that hold no object
    ID

 builtin/rev-parse.c           |   8 ++-
 commit.c                      |   7 +++
 object-file-convert.c         | 110 +++++++++++++++++++++++++++-------
 object-file-convert.h         |  17 ++++++
 setup.c                       |   7 +++
 t/t1016-compatObjectFormat.sh | 101 +++++++++++++++++++++++++++++++
 t/t1302-repo-version.sh       |  14 +++++
 t/t1500-rev-parse.sh          |  14 +++++
 8 files changed, 252 insertions(+), 26 deletions(-)

Range-diff against v3:
1:  f74a0fd67a = 1:  f74a0fd67a setup: reject compatObjectFormat == objectFormat
2:  5d5527aa40 ! 2:  bbaf1dfdd0 rev-parse: die when --output-object-format cannot map an object
    @@ Commit message
         Fix it to die with the same message as pack-objects. The other callers
         of repo_oid_to_algop() already check its result.
     
    -    Note that this covers every argument that names a single object,
    -    e.g. "git rev-parse --output-object-format=sha1 main next".
    -    Arguments that rev-parse expands into several objects, like the
    -    "A..B" and "A...B" ranges or the "rev^!", "rev^@" and "rev^-"
    -    shorthands, are printed by code that ignores the output format, so
    -    they still print storage IDs. Fixing that would be a bigger change,
    -    so it is left for a future series.
    +    Note that this only covers the "rev" and "^rev" arguments, e.g.
    +    "git rev-parse --output-object-format=sha1 main ^next". The other
    +    ways rev-parse prints object IDs ignore the output format, so they
    +    still print storage IDs:
    +
    +     - the "A..B" and "A...B" ranges,
    +     - the "rev^!", "rev^@" and "rev^-" shorthands,
    +     - the object named by --default,
    +     - the refs listed by --all, --branches, --tags, --remotes, --glob
    +       and --bisect, and the objects listed by --disambiguate.
    +
    +    Fixing these would be a bigger change, so it is left for a future
    +    series.
     
         Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
     
-:  ---------- > 3:  d5e7c77e04 object-file-convert: reject continuation lines after tree and parent
3:  ed6dcdd93d ! 4:  2c5a657fe7 object-file-convert: match tree, parent and mergetag headers by key
    @@ Commit message
         A line like "parent \n" falls through to the final "else", which
         rejects any line it does not know.
     
    -    The next commit makes that "else" copy unknown lines unchanged. Then
    -    "parent \n" would be copied into the compat object instead of being
    -    rejected. Worse, a "mergetag " line whose tag starts on the next line
    -    would be copied together with the unconverted object ID in that tag.
    +    The next commit makes that "else" copy unknown lines unchanged, unless
    +    they look like they hold an object ID. An empty "tree " or "parent "
    +    line holds none, so it would be copied into the compat object instead
    +    of being rejected.
    +
    +    Also, convert_commit_extra_headers() matches headers by their key, so
    +    it handles an empty "mergetag " line, whose tag starts on the next
    +    line, as a mergetag. convert_commit_object() should do the same,
    +    instead of handling it as an unknown header.
     
         Use "<=" instead of "<", so that these lines enter their own case and
         are rejected there.
    @@ Commit message
         This doesn't change behaviour: these lines are rejected as before,
         only now with an error saying why, e.g. "bad parent in commit".
     
    +    Add tests that check for these errors. git-hash-object(1) runs fsck on
    +    the commit, which rejects empty "tree " and "parent " lines, so those
    +    tests use --literally to skip fsck and reach the conversion.
    +
         Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
     
      ## object-file-convert.c ##
    @@ object-file-convert.c: static int convert_commit_object(struct repository *repo,
      		{
      			struct strbuf tag = STRBUF_INIT, new_tag = STRBUF_INIT;
      
    +
    + ## t/t1016-compatObjectFormat.sh ##
    +@@ t/t1016-compatObjectFormat.sh: do
    + 		done
    + 	'
    + 
    ++	test_expect_success "reject a $hash commit with an empty mergetag line" '
    ++		git cat-file tag committag >../${hash}_committag &&
    ++		{
    ++			sed -e "/^committer /q" ../${hash}_commit2 &&
    ++			echo "mergetag " &&
    ++			sed "s/^/ /" ../${hash}_committag &&
    ++			echo &&
    ++			echo message
    ++		} >../${hash}_emptymergetag &&
    ++		test_must_fail git hash-object -t commit -w ../${hash}_emptymergetag 2>err &&
    ++		test_grep "bogus tag object" err
    ++	'
    ++
    ++	# fsck rejects these lines, so skip it with --literally to reach
    ++	# the conversion.
    ++	test_expect_success "reject a $hash commit with an empty tree or parent line" '
    ++		sed -e "1s/^tree .*/tree /" ../${hash}_commit2 >../${hash}_emptytree &&
    ++		test_must_fail git hash-object --literally -t commit -w ../${hash}_emptytree 2>err &&
    ++		test_grep "bad tree in commit" err &&
    ++
    ++		sed -e "s/^parent .*/parent /" ../${hash}_commit2 >../${hash}_emptyparent &&
    ++		test_must_fail git hash-object --literally -t commit -w ../${hash}_emptyparent 2>err &&
    ++		test_grep "bad parent in commit" err
    ++	'
    ++
    + 	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '
    + 		for repo in alt borrow
    + 		do
4:  366b8c310d ! 5:  b6bbab9ba2 object-file-convert: copy unknown commit headers unchanged
    @@ Metadata
     Author: Adrian Ratiu <adrian.ratiu@collabora.com>
     
      ## Commit message ##
    -    object-file-convert: copy unknown commit headers unchanged
    +    object-file-convert: copy unknown commit headers that hold no object ID
     
         In a repo with extensions.compatObjectFormat, Git converts commits
         to the compat format in two places which disagree about headers they
    @@ Commit message
         a "change-id" header in every commit, so none of its commits can be
         converted.
     
    -    Make convert_commit_object() copy unknown headers and their
    -    continuation lines unchanged, just like convert_commit_extra_headers(),
    -    so both give the same compat object.
    +    Make both functions copy the headers they don't convert unchanged,
    +    but fail on those whose key or value holds a lowercase hex string
    +    exactly as long as an object ID, which would be left unconverted.
    +    Both paths then give the same compat object or both fail.
     
    -    The author, committer, encoding and gpgsig headers were already copied
    -    the same, so their separate cases are no longer needed.
    +    This still lets jj's "change-id" through. The check can't catch object
    +    IDs that are abbreviated or encoded in some other way, so any header
    +    holding object IDs that is added to Git still needs its own conversion,
    +    like parent and mergetag.
    +
    +    The author, committer, encoding and gpgsig headers hold no object IDs
    +    and are copied without the check, so their separate cases are no
    +    longer needed. Neither is the loop that copied continuation lines, as
    +    every case now handles its own.
     
         The "tree ", "parent " and "mergetag " cases match these headers by
         their key alone since the previous commit, so a line with an empty or
    @@ Commit message
     
         Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
     
    + ## commit.c ##
    +@@ commit.c: static int convert_commit_extra_headers(const struct commit_extra_header *orig,
    + 			new->key = xstrdup("mergetag");
    + 			new->value = strbuf_detach(&out, &new->len);
    + 		} else {
    ++			if (check_commit_header_copyable(orig->key, strlen(orig->key),
    ++							 orig->value, orig->len,
    ++							 algo)) {
    ++				free(new);
    ++				free_commit_extra_headers(extra);
    ++				return -1;
    ++			}
    + 			new->key = xstrdup(orig->key);
    + 			new->len = orig->len;
    + 			new->value = xmemdupz(orig->value, orig->len);
    +
      ## object-file-convert.c ##
    +@@ object-file-convert.c: static int convert_tag_object(struct repository *repo,
    + 	return 0;
    + }
    + 
    ++/*
    ++ * Does buf hold a lowercase hex string of exactly "want" digits, like
    ++ * an object ID? buf must end with a NUL or a byte that isn't a hex
    ++ * digit, so that strspn() stops there.
    ++ */
    ++static int has_hex_string(const char *buf, size_t len, size_t want)
    ++{
    ++	const char *end = buf + len;
    ++
    ++	for (const char *p = buf; p < end; p++) {
    ++		size_t n = strspn(p, "0123456789abcdef");
    ++
    ++		if (n == want && p + n <= end)
    ++			return 1;
    ++		p += n;
    ++	}
    ++	return 0;
    ++}
    ++
    ++int check_commit_header_copyable(const char *key, size_t key_len,
    ++				 const char *value, size_t len,
    ++				 const struct git_hash_algo *algo)
    ++{
    ++	/* Headers that Git knows and that hold no object IDs */
    ++	static const char *const known[] = {
    ++		"author", "committer", "encoding", "gpgsig", "gpgsig-sha256",
    ++	};
    ++
    ++	for (size_t i = 0; i < ARRAY_SIZE(known); i++)
    ++		if (strlen(known[i]) == key_len &&
    ++		    !memcmp(key, known[i], key_len))
    ++			return 0;
    ++
    ++	if (has_hex_string(key, key_len, algo->hexsz) ||
    ++	    has_hex_string(value, len, algo->hexsz))
    ++		return error(_("cannot convert commit header '%.*s': "
    ++			       "it looks like it holds an object ID"),
    ++			     (int)key_len, key);
    ++	return 0;
    ++}
    ++
    + static int convert_commit_object(struct repository *repo,
    + 				 struct strbuf *out,
    + 				 const struct git_hash_algo *from,
     @@ object-file-convert.c: static int convert_commit_object(struct repository *repo,
      			strbuf_release(&tag);
      			strbuf_release(&new_tag);
    @@ object-file-convert.c: static int convert_commit_object(struct repository *repo,
     -			/* Unknown line fail it might embed an oid */
     -			return -1;
     +			/*
    -+			 * Copy all other headers unchanged. author, committer,
    -+			 * encoding and gpgsig hold no object IDs. For unknown
    -+			 * headers we can't tell, so copy them too, like
    -+			 * convert_commit_extra_headers() does when the commit
    -+			 * is written. Both must give the same compat object.
    ++			 * Copy all other headers unchanged, unless they look
    ++			 * like they hold an object ID that would be left
    ++			 * unconverted. convert_commit_extra_headers() does the
    ++			 * same check when the commit is written, so both give
    ++			 * the same compat object or both fail.
     +			 *
    -+			 * This means that a header holding object IDs is
    -+			 * copied without converting them. Any such header added
    -+			 * to Git needs its own case above, like parent or
    -+			 * mergetag, and the same conversion in
    ++			 * The check can't catch an object ID that is encoded
    ++			 * in some other way. Any header holding object IDs
    ++			 * that is added to Git needs its own case above, like
    ++			 * parent or mergetag, and the same conversion in
     +			 * convert_commit_extra_headers().
     +			 *
     +			 * The cases above match a header by its key alone, as
    @@ object-file-convert.c: static int convert_commit_object(struct repository *repo,
     +			 * "mergetag " line with nothing after the space is
     +			 * still handled as a mergetag instead of being copied.
     +			 */
    -+			strbuf_add(out, bufptr, (eol - bufptr) + 1);
    ++			const char *key_end = memchr(bufptr, ' ', eol - bufptr);
    ++			const char *value, *end = eol + 1;
    ++
    ++			/* Include the continuation lines in the check */
    ++			while ((end < tail) && (*end == ' ')) {
    ++				const char *next = memchr(end, '\n', tail - end);
    ++				if (!next)
    ++					return error(_("bad %s in commit"), "continuation");
    ++				end = next + 1;
    ++			}
    ++
    ++			if (!key_end)
    ++				key_end = eol;
    ++			value = key_end < eol ? key_end + 1 : eol;
    ++			if (check_commit_header_copyable(bufptr, key_end - bufptr,
    ++							 value, end - value, from))
    ++				return -1;
    ++
    ++			strbuf_add(out, bufptr, end - bufptr);
    ++			eol = end - 1;
      		}
    - 		/* Consume any trailing continuation lines */
    +-		/* Consume any trailing continuation lines */
    ++		/* The cases above consumed or rejected any continuation lines */
      		bufptr = eol + 1;
    +-		while ((bufptr < tail) && (*bufptr == ' ')) {
    +-			eol = memchr(bufptr, '\n', tail - bufptr);
    +-			if (!eol)
    +-				return error(_("bad %s in commit"), "continuation");
    +-			strbuf_add(out, bufptr, (eol - bufptr) + 1);
    +-			bufptr = eol + 1;
    +-		}
    + 	}
    + 	if (bufptr < tail)
    + 		strbuf_add(out, bufptr, tail - bufptr);
    +
    + ## object-file-convert.h ##
    +@@ object-file-convert.h: struct strbuf;
    + int repo_oid_to_algop(struct repository *repo, const struct object_id *src,
    + 		      const struct git_hash_algo *to, struct object_id *dest);
    + 
    ++/*
    ++ * When a commit is converted to another hash algorithm, the headers
    ++ * that Git doesn't convert are copied unchanged. Check whether the
    ++ * header "key" with the given value can be copied like that.
    ++ *
    ++ * Return 0 if the header is known to hold no object ID, or if neither
    ++ * its key nor its value contains a lowercase hex string of exactly
    ++ * algo->hexsz digits. Otherwise the header looks like it holds an
    ++ * object ID that would be left unconverted, so return an error.
    ++ *
    ++ * The value may hold continuation lines, with or without their leading
    ++ * space.
    ++ */
    ++int check_commit_header_copyable(const char *key, size_t key_len,
    ++				 const char *value, size_t len,
    ++				 const struct git_hash_algo *algo);
    ++
    + /*
    +  * Convert an object file from one hash algorithm to another algorithm.
    +  * Return -1 on failure, 0 on success.
     
      ## t/t1016-compatObjectFormat.sh ##
     @@ t/t1016-compatObjectFormat.sh: do
    - 		eval signedtag4_${hash}_oid=$(git hash-object -t tag -w ../${hash}_signedtag4)
    + 		test_grep "bad parent in commit" err
      	'
      
     +	test_expect_success "create a $hash commit with an unknown header" '
    -+		git cat-file commit $(commit2_oid $hash) >../${hash}_commit2 &&
     +		awk "{ print } /^committer / { print \"x-unknown one\"; print \" two\" }" \
     +			<../${hash}_commit2 >../${hash}_unknownheader &&
     +		oid=$(git hash-object -t commit -w ../${hash}_unknownheader) &&
    @@ t/t1016-compatObjectFormat.sh: do
     +		eval unknownheader2_${hash}_oid=$oid
     +	'
     +
    -+	test_expect_success "reject a $hash commit with an empty mergetag line" '
    -+		git cat-file tag committag >../${hash}_committag &&
    -+		{
    -+			sed -e "/^committer /q" ../${hash}_commit2 &&
    -+			echo "mergetag " &&
    -+			sed "s/^/ /" ../${hash}_committag &&
    -+			echo &&
    -+			echo message
    -+		} >../${hash}_emptymergetag &&
    -+		test_must_fail git hash-object -t commit -w ../${hash}_emptymergetag 2>err &&
    -+		test_grep "Failed to convert object" err
    ++	test_expect_success "reject a $hash commit with an unknown header holding an object ID" '
    ++		oid=$(commit2_oid $hash) &&
    ++		awk "{ print } /^committer / { print \"x-related $oid\" }" \
    ++			<../${hash}_commit2 >../${hash}_oidheader &&
    ++		test_must_fail git hash-object -t commit -w ../${hash}_oidheader 2>err &&
    ++		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err &&
    ++
    ++		awk "{ print } /^committer / { print \"x-related one\"; print \" $oid two\" }" \
    ++			<../${hash}_commit2 >../${hash}_oidcontinuation &&
    ++		test_must_fail git hash-object -t commit -w ../${hash}_oidcontinuation 2>err &&
    ++		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err
    ++	'
    ++
    ++	test_expect_success "copy a $hash commit header holding hex that is not an object ID" '
    ++		oid=$(commit2_oid $hash) &&
    ++		short=$(echo $oid | cut -c2-) &&
    ++		upper=$(echo $oid | tr a-f A-F) &&
    ++		awk "{ print } /^committer / { print \"x-short $short\"; print \"x-long ${oid}0\"; print \"x-upper $upper\" }" \
    ++			<../${hash}_commit2 >../${hash}_hexheader &&
    ++		git hash-object -t commit -w ../${hash}_hexheader
    ++	'
    ++
    ++	test_expect_success "refuse to amend a $hash commit with an unknown header holding an object ID" '
    ++		test_when_finished "rm -rf ../${hash}_plain" &&
    ++		git clone --no-local . ../${hash}_plain &&
    ++		oid=$(git -C ../${hash}_plain hash-object -t commit -w ../${hash}_oidheader) &&
    ++		git -C ../${hash}_plain branch oidheader $oid &&
    ++
    ++		# index-pack does not convert the objects it receives
    ++		git -c fetch.unpackLimit=1 fetch ../${hash}_plain oidheader:oidheader &&
    ++		git checkout oidheader &&
    ++		test_must_fail git commit --amend -m "Amend a commit with an object ID header" 2>err &&
    ++		test_grep "cannot convert commit header .x-related.: it looks like it holds an object ID" err &&
    ++		test_cmp_rev oidheader HEAD
     +	'
     +
      	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '

base-commit: 1891de46f79dc444a47db1c87bd0c8c76b5463f2
-- 
2.56.1

