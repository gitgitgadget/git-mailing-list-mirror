Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=172.105.102.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798575205;
	b=tV+hcz8AjgFRF2W6iCg1GRp4Dwxaax1fJZ1+rbRV7HueVYq9Jxm7YfkyczjNbS7I3dph
	 DwdvbiJCQOgS6EUu1ypKT6KuRFXJvWDYLU8S0qIcMV0GeDOllojYyXn/1Ba0zkSDwItVe
	 duL9XTdBA2l5qeP1DSq9BgCwoOQ/PtXFahC5mmcyjz1FYdXQxUfsEmGSxYEuYqsdYmyST
	 BUg70MSPTiTRWX1OXsJfpue8rGZl47nyIiCwiYKIv4zJaeUz8YjxN3IC9NIkl9AfaOqmt
	 wXHVyFRLGtyzz0LwZcI/P847krM7xnYEAcsj+uXPfnlFoJaGgxz76d/00Fet//hC//A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798575205;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bymV5Q4566rdX+r2rqVbGPSuosSC9cbIa5TpXg2FJ2E=;
	b=s0oUtp+kD7pjikyFJXb+6IpB0PQpXzNFAZi0gH1rhWX/I2ApaUMhVBPhXN1OK7y53dCN
	 F/eKCHOHt4rZ5uolyQaARiIXdDz90fUgv+Qca29/L2BRUlxSgCbjzvqlPLo9QpUUhQm2v
	 HC5GJpC6+zzJRbMVj0TxWsmRDdz0/ec7/naibyf/mxCNs6HaPefzg5WFw44yp7K9Ap6bM
	 E2Ppin5CCNpBdGxPeNsSrU8Gvt+V/DrBHoT1j+TaUXFjxTr8pZc/ZvIRLSNBhw1XH8x3/
	 SQ/AJv7/mV9lNR1GLD1dfW34XUEOnvzhUOv+yrOw1niRvy4wVrVmBLsUyBqoDLMx/Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=crustytoothpaste.net;
	spf=pass smtp.mailfrom=crustytoothpaste.net;
	dkim=pass header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b="acD4hw/Q";
	arc=none smtp.remote-ip=172.105.102.174
Received: from injection.crustytoothpaste.net (injection.crustytoothpaste.net [172.105.102.174])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EDF7E606A683
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 20:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EDF7E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=crustytoothpaste.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (3072-bit key) header.d=crustytoothpaste.net header.i=@crustytoothpaste.net header.a=rsa-sha256 header.s=default header.b=acD4hw/Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=crustytoothpaste.net;
	s=default; t=1798575203;
	bh=+SnJtMm7+Sl6pxZntLZbpkR5LgHpMcZmA/rsddu/n2U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From:Reply-To:
	 Subject:Date:To:CC:Resent-Date:Resent-From:Resent-To:Resent-Cc:
	 In-Reply-To:References:Content-Type:Content-Disposition;
	b=acD4hw/QlUS3w2NNFA8lGAzJK6EWVEsBc59BwOPJfhzN6irEmpT8FKbnwAnjNil1c
	 Lm6qLrrwyYfveFRmZeC3VUvHZVdLM0MYm31HEzvkem6kRrgmRLODIWNhhT+OXTEFy2
	 Zk8F2x018PljKEMNf4n+c35uqLHA6wOxoBJg93vrCyXLQUlQKrsM30b3TamZgXUTmI
	 mwpBfV+4JACbVitnNkniHWEBJzmq4dNhoaFV7LaPBapgurmG8unyV/v5EUmEdOOzcl
	 7yyFE2JHDkcwduEEjSpaxsKyGcTOmjFRGTSuwd1ZkE5HaXi9Awkg24F2g8Nl4mAMEH
	 bkUs6x2dqse2++/fcQJK6Cj8iVltT+MkIipbCJDvOcFQAqOUFPXF0k5yEu79H2J9Yf
	 o4aqUTjDMqbBJLQ1xYjZ6O19HBdLaJGxvIU2JvtSR97eThZMI8Hr8ulQkkKEIb06PV
	 LZP2LTDb3foX9nYIjNYBdYx8cWxMnIriG6wEl8olzukJtKddTh9
Received: from fruit.crustytoothpaste.net (unknown [IPv6:2607:f2c0:f00f:f901:eded:2c2d:4241:55c2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384)
	(No client certificate requested)
	by injection.crustytoothpaste.net (Postfix) with ESMTPSA id 86EB842AE6;
	Tue, 29 Dec 2026 20:13:23 +0000 (UTC)
From: "brian m. carlson" <sandals@crustytoothpaste.net>
To: <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Phillip Wood <phillip.wood123@gmail.com>
Subject: [PATCH v3 0/8] Git 3.0: restrict hex object IDs to lowercase only
Date: Tue, 29 Dec 2026 20:12:55 +0000
Message-ID: <20261229201303.1310038-1-sandals@crustytoothpaste.net>
X-Mailer: git-send-email 2.53.0.697.g625c4fb2daa
In-Reply-To: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
References: <20260907195941.1024289-1-sandals@crustytoothpaste.net>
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

As far as I can tell, Git has always emitted hex object IDs in
lowercase, but our object ID parser accepts both uppercase and
lowercase.  This leads to much software relying on hex object IDs being
broken because it doesn't handle uppercase object IDs and this can even
lead to security problems when people assume that an object ID has a
unique hex form.

This series removes the ability to use uppercase hex in
object IDs in Git 3.0.

A range-diff is below.

Changes from v2:

* Switch some call sites to HEX_KIND_OID.
* Update commit messages.
* Add more tests, including for notes.
* Avoid implicit casts between signed and unsigned.
* Replace uses of isxdigit with hex2chr.

Changes from v1:

* Fix incorrect hex range in comment.
* Update commit messages.
* Move t5324 fixes to a separate commit and expand commit message.
* Restore lowercasing in parse_oid_prefix.
* Possibly other miscellaneous changes which I have forgotten.

brian m. carlson (8):
  hex: add functionality for lowercase-only hex
  hex: allow specifying hex type with hex2chr
  hex: make hex_to_bytes accept kind of hex to use
  hex: label usages of hex parsing for object IDs
  object-name: use hexval
  tmp-objdir: switch to use hex2chr
  t5324: adjust tests for corrupt commit-graph
  hex: allow only lowercase object IDs in breaking changes mode

 Documentation/BreakingChanges.adoc |  5 ++++
 builtin/index-pack.c               |  2 +-
 color.c                            |  2 +-
 diagnose.c                         |  2 +-
 hex-ll.c                           | 39 ++++++++++++++++++++++++++++--
 hex-ll.h                           | 24 +++++++++++++-----
 hex.c                              |  2 +-
 http-push.c                        |  5 ++--
 mailinfo.c                         |  2 +-
 notes.c                            |  5 ++--
 object-file.c                      |  2 +-
 object-name.c                      | 15 +++---------
 pkt-line.c                         |  8 +++---
 ref-filter.c                       |  2 +-
 strbuf.c                           |  2 +-
 t/t1503-rev-parse-verify.sh        |  8 ++++++
 t/t3303-notes-subtrees.sh          |  3 +++
 t/t5324-split-commit-graph.sh      |  4 +--
 tmp-objdir.c                       |  3 ++-
 url.c                              |  2 +-
 urlmatch.c                         |  2 +-
 21 files changed, 99 insertions(+), 40 deletions(-)

Range-diff against v2:
1:  bd1bd60a4c = 1:  1afccfbb23 hex: add functionality for lowercase-only hex
2:  da59a3b39b ! 2:  f5310ad109 hex: allow specifying hex type with hex2chr
    @@ hex-ll.h: static inline unsigned int hexval(unsigned char c, enum hexkind kind)
      /*
     
      ## hex.c ##
    -@@ hex.c: static int get_hash_hex_algop(const char *hex, unsigned char *hash,
    - 			      const struct git_hash_algo *algop)
    +@@ hex.c: int get_hash_hex_algop(const char *hex, unsigned char *hash,
    + 		       const struct git_hash_algo *algop)
      {
      	for (size_t i = 0; i < algop->rawsz; i++) {
     -		int val = hex2chr(hex);
3:  c7b195232a = 3:  826723721e hex: make hex_to_bytes accept kind of hex to use
4:  7566ef7c9a ! 4:  de1d64cb35 hex: label usages of hex parsing for object IDs
    @@ Commit message
     
         Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
     
    + ## builtin/index-pack.c ##
    +@@ builtin/index-pack.c: static void repack_local_links(void)
    + 	while (strbuf_getline_lf(&line, out) != EOF) {
    + 		unsigned char binary[GIT_MAX_RAWSZ];
    + 		if (line.len != the_hash_algo->hexsz ||
    +-		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_MIXED))
    ++		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_OID))
    + 			die(_("index-pack: Expecting full hex object ID lines only from pack-objects."));
    + 
    + 		/*
    +
      ## diagnose.c ##
     @@ diagnose.c: static void loose_objs_stats(struct strbuf *buf, const char *path)
      	while ((e = readdir_skip_dot_and_dotdot(dir)) != NULL)
    @@ hex-ll.h: enum hexkind {
      static inline unsigned int hexval(unsigned char c, enum hexkind kind)
     
      ## hex.c ##
    -@@ hex.c: static int get_hash_hex_algop(const char *hex, unsigned char *hash,
    - 			      const struct git_hash_algo *algop)
    +@@ hex.c: int get_hash_hex_algop(const char *hex, unsigned char *hash,
    + 		       const struct git_hash_algo *algop)
      {
      	for (size_t i = 0; i < algop->rawsz; i++) {
     -		int val = hex2chr(hex, HEX_KIND_MIXED);
    @@ notes.c
     @@ notes.c: static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
      				goto handle_non_note;
      
    + 			if (hex_to_bytes(object_oid.hash + prefix_len, entry.path,
    +-					 hashsz - prefix_len, HEX_KIND_MIXED))
    ++					 hashsz - prefix_len, HEX_KIND_OID))
    + 				goto handle_non_note; /* entry.path is not a SHA1 */
    + 
    + 			memset(object_oid.hash + hashsz, 0, GIT_MAX_RAWSZ - hashsz);
    +@@ notes.c: static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,
    + 				goto handle_non_note;
    + 
      			if (hex_to_bytes(object_oid.hash + len++, entry.path, 1,
     -					 HEX_KIND_MIXED))
     +					 HEX_KIND_OID))
5:  ee4d2d3422 ! 5:  969d92b2ed object-name: use hexval
    @@ object-name.c: static int parse_oid_prefix(const char *name, int len,
     -			val = c - 'A' + 10;
     -			c -= 'A' - 'a';
     -		} else {
    -+		int val = hexval(c, HEX_KIND_OID);
    ++		unsigned val = hexval(c, HEX_KIND_OID);
     +
     +		if (val & ~0xff)
      			return -1;
-:  ---------- > 6:  626981b828 tmp-objdir: switch to use hex2chr
6:  f3932cbb4b = 7:  acaf9425da t5324: adjust tests for corrupt commit-graph
7:  d6b4aff8ff ! 8:  2bf7633a9f hex: allow only lowercase object IDs in breaking changes mode
    @@ Commit message
         hex object IDs, so they are more affected.
     
         In preparation for Git 3.0, only allow lowercase hex object IDs in
    -    breaking changes mode and document this as well.  Add a new test to
    +    breaking changes mode and document this as well.  Add new tests to
         verify we reject new uppercase object IDs.
     
         Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
    @@ Documentation/BreakingChanges.adoc: JGit, libgit2 and Gitoxide need to support i
        big Git forges.
      
     +* Git will accept hex object IDs only in lowercase. The fact that Git has
    -+	historically allowed uppercase characters in hex object IDs has been the
    -+	source of a variety of bugs and security problems in software using Git. We
    -+	don't expect most users to notice any change.
    ++  historically allowed uppercase characters in hex object IDs has been the
    ++  source of a variety of bugs and security problems in software using Git. We
    ++  don't expect most users to notice any change.
     +
      * Git will require Rust as a mandatory part of the build process. While Git
        already started to adopt Rust in Git 2.49, all parts written in Rust are
    @@ t/t1503-rev-parse-verify.sh: test_expect_success 'works with one good rev' '
      
     +test_expect_success WITH_BREAKING_CHANGES 'rejects uppercase revs' '
     +	UC_HASH=$(echo "$HASH1" | tr a-f A-F) &&
    ++	test_must_fail git rev-parse --verify "$UC_HASH" &&
    ++	ABBREV=$(git rev-parse --short "$HASH1") &&
    ++	UC_HASH=$(echo "$ABBREV" | tr a-f A-F) &&
     +	test_must_fail git rev-parse --verify "$UC_HASH"
     +'
     +
      test_expect_success 'fails with any bad rev or many good revs' '
      	test_must_fail git rev-parse --verify 2>error &&
      	test_grep "single revision" error &&
    +
    + ## t/t3303-notes-subtrees.sh ##
    +@@ t/t3303-notes-subtrees.sh: test_expect_success 'verify same notes in no fanout and 2/2/36-fanout' 'verify_n
    + test_expect_success 'test same notes in 2/38-fanout and 2/2/36-fanout' 'test_same_notes "s|^\(..\)\(..\)|\1/\2/|" "s|^..|&/|"'
    + test_expect_success 'verify same notes in 2/38-fanout and 2/2/36-fanout' 'verify_notes'
    + 
    ++test_expect_success WITH_BREAKING_CHANGES 'create uppercase note OIDs 2/2/2/34-fanout and 2/2/36-fanout' 'test_same_notes "y/abcdef/ABCDEF/;s|^\(..\)\(..\)|\1/\2/|" "y/abcdef/ABCDEF/;s|^\(..\)\(..\)\(..\)|\1/\2/\3/|"'
    ++test_expect_success WITH_BREAKING_CHANGES 'verify rejecting same notes in 2/2/2/34-fanout and 2/2/36-fanout' '! verify_notes'
    ++
    + test_expect_success 'test same notes in 2/2/2/34-fanout and 2/2/36-fanout' 'test_same_notes "s|^\(..\)\(..\)|\1/\2/|" "s|^\(..\)\(..\)\(..\)|\1/\2/\3/|"'
    + test_expect_success 'verify same notes in 2/2/2/34-fanout and 2/2/36-fanout' 'verify_notes'
    + 
