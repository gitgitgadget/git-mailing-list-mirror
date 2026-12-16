Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430672;
	b=VnL6sZsvVcryvEBpNpRAs5ItFzV8lZ6A4o56poWUnDju/ZRvVZLsl+KTuoUXsWGq/XWH
	 RjvAVLADbDuvXku7MJZaw+8CZlcUNorVFBCRm/IZReVwC1V6hjXnBq78I/I8bYRxLurPQ
	 3Gx2sMhF0Dd1Alw2bCf2akHKPm0x/Atw+THGPuJhmu3rZ8JhvEVPCAc4mqKvje6nZe62X
	 vcbtu/hd+3gywVogzzyqheUu1ONehO4zlAUFMPmtpi+qnqUmzQS1W4ttZgn+TwMZ6TsAd
	 wNVXjf4vSQDw7PjVJi3f/0Vu6ybpZRzPRtuUbH3YfAOMFSfcyZ6NN6XUS4mYcJzyq3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4zWUbiVTrdnrHJvgaDqse89VRIK3lMWhuyykop/LA/s=;
	b=VD/4tdpx+3Xe/ZyD3Y09rcbpotX9wtf90S06ZYe1KRrxRUTYWjuQXztKjNPQk6kQypfC
	 Avg93sOddFLaytiZtq0EO5/o9gQdLdtLMlUe7OZCoEFkdl0Ikx6CpMqQL9gHxoKj257jG
	 KyGSJtnFhyy6SLJm0I8+JIDam6CnJc4WcLKHh3UnIt+d4zPPSXnGNmbxQvzXTNi4/+EEn
	 XpV5APaX19cIwg2KWhLCO3iT2QP6xdJly4DZERJvH4/6JFUD9arqbMPfADJbruBZRq9HE
	 mxSQ7z2XIjUhypewUCrikhdPTW0nYvTfEAMl8dk1eJYGmBB8xkSwsp1IWH3VizXhu6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="EQw/IXt/";
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDF1B606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 14:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDF1B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EQw/IXt/
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-49412eb1474so1257881f8f.3
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430670; x=1798035470; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4zWUbiVTrdnrHJvgaDqse89VRIK3lMWhuyykop/LA/s=;
        b=EQw/IXt/iMsNkrKSv8620x5XdaCegCr20OR9uA/nmNu6cMYs6OqzxUCHjK2A7U2ORS
         wU0drZvPJhTWDLBbBS5x1N4XNWbqZmFjmpws2TANpEkWsLbgOd4ZvOTReKHz0mXTa7zs
         UmKBf754SIGIdliAQPlyhCLSiz70oix/+SqjhbFbfrFCDcUB0QfNiwrFqAL1ifU9O0/X
         GIxdjEFLr3scssAdsa8weyibQJcclHKQfw9rxg3CkwizQ0EFSvmGf7IhasDCkHYwhQWA
         MyYkAkfT9B9vBoDatjtknoj7lyXAabiN9bidOlrN6vMB4qgwKQRC2mlEPj48cqHCiBfg
         t3eA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430670; x=1798035470;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4zWUbiVTrdnrHJvgaDqse89VRIK3lMWhuyykop/LA/s=;
        b=KtX0fm5X5oe4LveTpC1D+0vcrHWhhWnKxQwz5fMtUwp6c0iyTEZrLo3U/MyYlZw4IP
         2b5ladq5nO4ElJjM06Jd3eBpyDaeur/VdLLWP6zKg+H5VigNaKtwMbs5mJAOWTLJdPxr
         55849R/ZlbAzFlHq02rq+itZVRTYihef3Ruz8tfApHCeWvWSWoQgdW/zsj3kFn0UK7KA
         BkQB/DqtkF+gWxX+xA3XCFSOkiAxhRnxazhRr/9F3YxP5+4TrYRJW7D2JuQ5nNDsGYcS
         USoc9ujgjhiHdFNHsnbzKcoUIDAjBH7XD69HfGeNJ3BtAdMf7x2PGM7QLqMpyYLDJLmW
         PxWA==
X-Gm-Message-State: AB4q+uHB5YnOEzrZdnkR77Iy0Fw2Xqlxas+2v7hX3RTyOKv63RO3b6yo
	LF3SeDQ03knJNBd0Mb0agO1ShoAD3/SsiAFVtTo+lDbm2A4GqZ8S/PGmXIfRsB8jD/M=
X-Gm-Gg: AZFdTZdJGH8qvRT3cKn3wt5KzNx7Vf13rqPsx3B5IPRFaoErdmFoCryy0PyNaiGYj42
	Bw7QS6weH83ODDCCuIGOEAUinZ2Cd4rgX/c7BkTm/+473UxpOKPKHCpPFtvatC2g1cFbSnPHDQK
	OCmL25wgRhchK5Br61BdVBdXQPm0VuHGqhpePe/m00wxtdccX6v3j0phGYuGqjc81OAtvgJ6L0m
	5DywTUDwZT0lWK62nV3JyZKvw+QjE/3IB49kNPEcMB6Mhsn6lw8Jfj12ScJP5YCpLlItcHJC4in
	eAn+sdkhGGa3XecuWepo7wGeAZ1IdyFpUueqI7z7CDM3rLlp40A1Ao7qZKQ2dMKnhYhcFFiP3oe
	m687xpDGwMFqw6e4ZWVt78IiEwG4n89Wm8hzcahyLZXWlU2PkokS9oLiXOYRHo+TjM6fOWi2RL7
	3DnoRX0ZWd6AT38zLLDvxXXkjXVHJ9q9hpwEUfgBf0QeH36yWHOKj21bGLwTWZemY+BrSKaPQ77
	cPFgmirQut/cLiotmB/0YJGm4RxKxAKIN+m0Ku+zN6t3eJT5PPpRUN2IGQ32XlEWnAlhVq0B99Z
	yDawVsata0A0cgphbpO5uzvkSL70N4SSo2VwFRW9JVkTMNBP59MIwp/cmr/BxyjpS50+VlERytQ
	=
X-Received: by 2002:a5d:5d82:0:b0:49d:1ce3:1849 with SMTP id ffacd0b85a97d-4ea5c13bd96mr5523941f8f.21.1797430669934;
        Wed, 16 Dec 2026 06:17:49 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm5578700f8f.42.2026.12.16.06.17.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:49 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v3 0/2] fetch: document that --prune-tags needs --force to update tags
Date: Wed, 16 Dec 2026 14:17:46 +0000
Message-ID: <cover.1797430656.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261121214633.1523706-1-orgads@gmail.com>
References: <20261121214633.1523706-1-orgads@gmail.com>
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

The docs say --prune-tags updates tags that changed on the remote, but
since 0bc8d71b99 (fetch: stop clobbering existing tags without
--force, 2018-08-31) it needs --force for that.

v2 changed the code to match the docs. Patrick pointed out that
0bc8d71b99 looks deliberate, and Junio said earlier that in that case
the docs should be fixed instead. 0bc8d71b99 is by the same author as
--prune-tags, and its message refers to the --prune-tags commit, so I
agree. v3 fixes the docs and the option help, and adds a test for the
current behavior.

Users who want changed tags updated can configure a forced tag
refspec, e.g. "+refs/tags/*:refs/tags/*".

Orgad Shaneh (2):
  fetch: test that --force clobbers a changed tag
  fetch: document that --prune-tags needs --force to update tags

 Documentation/git-fetch.adoc |  8 ++++----
 builtin/fetch.c              |  2 +-
 t/t5516-fetch-push.sh        | 33 ++++++++++++++++++++++++++++++++-
 3 files changed, 37 insertions(+), 6 deletions(-)

Range-diff against v2:
1:  6ee374acd4 = 1:  6ee374acd4 fetch: test that --force clobbers a changed tag
2:  3ed44788d7 ! 2:  ddd16353aa fetch: make --prune-tags clobber changed tags
    @@ Metadata
     Author: Orgad Shaneh <orgads@gmail.com>
     
      ## Commit message ##
    -    fetch: make --prune-tags clobber changed tags
    +    fetch: document that --prune-tags needs --force to update tags
     
    -    The docs say --prune-tags will "force-update those tags that differ",
    -    and the option help says "clobber changed tags", but it doesn't do
    -    that. When a tag changes on the remote, fetch fails with:
    +    The PRUNING section says --prune-tags will "force-update those tags
    +    that differ", and the -P option help says "clobber changed tags", but
    +    a changed tag is rejected unless --force is also given:
     
            ! [rejected]        t1         -> t1  (would clobber existing tag)
     
    -    When --prune-tags was added in 97716d217c (fetch: add a --prune-tags
    -    option and fetch.pruneTags config, 2018-02-09), fetch always updated
    -    changed tags, so the docs were right. Later, 0bc8d71b99 (fetch: stop
    -    clobbering existing tags without --force, 2018-08-31) required "+" or
    -    --force for that, and --prune-tags was missed: its refspec
    -    "refs/tags/*:refs/tags/*" has no "+". That commit doesn't mention
    -    --prune-tags at all, so I don't think it was intentional.
    +    This was true when --prune-tags was added in 97716d217c (fetch: add a
    +    --prune-tags option and fetch.pruneTags config, 2018-02-09), when all
    +    fetched tags were clobbered. 0bc8d71b99 (fetch: stop clobbering
    +    existing tags without --force, 2018-08-31), by the same author, then
    +    required "+" or --force for any tag update, and meant it for all
    +    fetches. The docs were not updated.
     
    -    Fix it by adding "+" to the refspec, and update the docs that quote it.
    -
    -    Fetching a tag by name is not affected. --prune-tags is ignored when
    -    refspecs are given on the command line, so "git fetch origin tag foo"
    -    still needs --force, even with fetch.pruneTags set.
    +    Fix the docs and the option help to match, and add a test.
     
         Signed-off-by: Orgad Shaneh <orgads@gmail.com>
     
    - ## Documentation/config/fetch.adoc ##
    -@@
    - 
    - `fetch.pruneTags`::
    - 	If true, fetch will automatically behave as if the
    --	`refs/tags/*:refs/tags/*` refspec was provided when pruning,
    -+	`+refs/tags/*:refs/tags/*` refspec was provided when pruning,
    - 	if not set already. This allows for setting both this option
    - 	and `fetch.prune` to maintain a 1=1 mapping to upstream
    - 	refs. See also `remote.<name>.pruneTags` and the PRUNING
    -
      ## Documentation/git-fetch.adoc ##
    -@@ Documentation/git-fetch.adoc: with `fetch.pruneTags` or `remote.<name>.pruneTags` in the config. See
    - linkgit:git-config[1].
    +@@ Documentation/git-fetch.adoc: references from multiple remotes to the same local namespace.
      
    - The `--prune-tags` option is equivalent to having
    --`refs/tags/*:refs/tags/*` declared in the refspecs of the remote. This
    -+`+refs/tags/*:refs/tags/*` declared in the refspecs of the remote. This
    - can lead to some seemingly strange interactions:
    + Since keeping up-to-date with both branches and tags on the remote is
    + a common use-case the `--prune-tags` option can be supplied along with
    +-`--prune` to prune local tags that don't exist on the remote, and
    +-force-update those tags that differ. Tag pruning can also be enabled
    +-with `fetch.pruneTags` or `remote.<name>.pruneTags` in the config. See
    +-linkgit:git-config[1].
    ++`--prune` to prune local tags that don't exist on the remote. Tags
    ++that differ on the remote are not updated unless `--force` is also
    ++given. Tag pruning can also be enabled with `fetch.pruneTags` or
    ++`remote.<name>.pruneTags` in the config. See linkgit:git-config[1].
      
    - ------------------------------------------------
    + The `--prune-tags` option is equivalent to having
    + `refs/tags/*:refs/tags/*` declared in the refspecs of the remote. This
     
      ## builtin/fetch.c ##
    -@@ builtin/fetch.c: static int fetch_one(struct remote *remote, int argc, const char **argv,
    - 
    - 	maybe_prune_tags = prune_tags_ok && prune_tags;
    - 	if (maybe_prune_tags && remote_via_config)
    --		refspec_append(&remote->fetch, TAG_REFSPEC);
    -+		refspec_append(&remote->fetch, "+" TAG_REFSPEC);
    - 
    - 	if (maybe_prune_tags && (argc || !remote_via_config))
    --		refspec_append(&rs, TAG_REFSPEC);
    -+		refspec_append(&rs, "+" TAG_REFSPEC);
    - 
    - 	for (i = 0; i < argc; i++) {
    - 		if (!strcmp(argv[i], "tag")) {
    +@@ builtin/fetch.c: int cmd_fetch(int argc,
    + 		OPT_BOOL('p', "prune", &prune,
    + 			 N_("prune remote-tracking branches no longer on remote")),
    + 		OPT_BOOL('P', "prune-tags", &prune_tags,
    +-			 N_("prune local tags no longer on remote and clobber changed tags")),
    ++			 N_("prune local tags no longer on remote")),
    + 		OPT_CALLBACK_F(0, "recurse-submodules", &recurse_submodules_cli, N_("on-demand"),
    + 			    N_("control recursive fetching of submodules"),
    + 			    PARSE_OPT_OPTARG, option_fetch_parse_recurse_submodules),
     
      ## t/t5516-fetch-push.sh ##
     @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
    @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
      		)
      	"
     +
    -+	test_expect_success "fetch --prune-tags clobbers an existing $tag_type_description" "
    ++	test_expect_success "fetch --prune-tags needs --force to clobber an existing $tag_type_description" "
     +		mk_test testrepo heads/main &&
     +		mk_child testrepo child1 &&
     +		(
    @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
     +			git add file1 &&
     +			git commit -m 'file1' &&
     +			git tag $tag_args testTag &&
    -+			test_must_fail git -C ../child1 fetch origin tag testTag &&
    -+			git -C ../child1 fetch --prune --prune-tags origin &&
    -+			check_child1_tag &&
    -+			git tag $tag_args testTag HEAD^ &&
    -+			test_must_fail git -C ../child1 -c fetch.pruneTags=true \
    -+				fetch --prune origin tag testTag &&
    -+			git -C ../child1 -c fetch.pruneTags=true fetch --prune origin &&
    ++			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
    ++			git rev-parse HEAD^ >expect &&
    ++			git -C ../child1 rev-parse testTag >actual &&
    ++			test_cmp expect actual &&
    ++			git -C ../child1 fetch --force --prune --prune-tags origin &&
     +			check_child1_tag
     +		)
     +	"

base-commit: f7de81456940dd6f3274e461149bba12965de609
-- 
2.53.0

