Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522549;
	b=4fwxGozj7eiBo5cNp3WvQTOCwPQTQgr2lPEJVOvgfQHSKYVltUYdGYRp5uKZkCoKMNvk
	 nV6sIR+tzOlrSxcxXWsJpdrwL+vGW1zBwhYWLcWCR0NjbFahAeO5nhhYIVezvdLduckst
	 G9myJR+UBsYCYdm26jzDR1S/swUvnLlKIPS/1gfGUDVsgKLpNDhphjY63chGYx4LeVhCs
	 CT63H9yNUUK2YYH4ygiaHPDItdoCwsYaVM7vLBwHCMA5+9B6mJ/vrvMdwygFcDl0bVfwd
	 1la2MdtqpIJj9PUZOvkmBc9RJP+Rg1QEfL6vX3UpBQu4zyDbEptkFE7meX7zfTRwGVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522549;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=AqS07A/N1eYIm+S6DtAIzfZO2rm2tHUaZG60UDxesoo=;
	b=4paUqhfV6Uy9pRGkyXn3DOQztB2coz8MowDynn//sE7gUBo8xiUdQEMR461lPf3QLBFt
	 h1QYjSxjEBA9MQ3Czn2SaQi679l3/sP7zIOQVhb8zHNEp3z32EFfeM6DW+ptshuUTO8OD
	 SLRG7QyIq1tNLgpWjdir2j8TeZwAPJKokdx3Rjg1QCowGD2auz4u7lmlmg21pO4o4qMLI
	 7mXAFEgVby36UpoGzjk42uBbe5k/Jpp7ojjhb7TPkTUzhJnBVQO02Y+r/cLAhbmMnTdZI
	 lnnvMXncdgOskpG15JlX+MvYcQlR8Z18kV/cP0XtuloeLhYJN7o2yaw6WfQQq2mlKWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLtRJ4xn;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B56E606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:49:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B56E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lLtRJ4xn
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1c346855so9193385e9.1
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:49:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522547; x=1798127347; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=AqS07A/N1eYIm+S6DtAIzfZO2rm2tHUaZG60UDxesoo=;
        b=lLtRJ4xnuRw4CLBMeUU6u88EGGkRX6fsYTisRudxyJIkCJPyPOD3LrVdm98ZGPuVSh
         ArhVaYlIvugTqb4mCjhOErhEPyF4otgunJVIcS+wcemdzipUndp0C4sSR18fvVkHUA0a
         7lXrTPQpKp3ZSwupQO6xJimJuItLSbXKRRVbe2xnYFOqtBvie1hnQSzlSpyQcTazRpqk
         k93mSqvX4MpdKUkh/Cetdu+bgvr6B6o8H9hXr227nKwtD/OENVSe+hTgaF1sUxgv9pRT
         Zw4RIVDVdkuZaAwhR4vlWBuMuAaA4LZwc+gkhVGPoI9FTbRygTwH6ZwI2TjW/+6pzc2s
         uf9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522547; x=1798127347;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=AqS07A/N1eYIm+S6DtAIzfZO2rm2tHUaZG60UDxesoo=;
        b=XPFxYMcjZUbGxItLbB9J1ip0p8nDpgbJAl9QPB/T1WX1sx0zNAvXu1yuZEOxHf7Jbf
         hr/6X7LhXYgAoZDfoha0OiFyLcFEEJl31Q6OyDuRHFL8yeurakyGF319HAh/fk4J3hzv
         CNrJDlB4hcPSBgmt9Zducdy5cLUXGH4HjuUlO3MhGJRqi3xqJGSmd408WCXkOUXjeN0m
         S/4V4CzpfIex9l98T8Z+/2hmdUCZSBZki2t0vRByqzMab6muAce3vCPR2U7ERK+a4dWQ
         AWRfCyOtmS7ZOhq3i710kbJYILwQCrAibEztQrC3ZZAyLGBL5/lb087TEk2XHVp9w0aO
         1qdg==
X-Gm-Message-State: AB4q+uH7vMy67oIm+XXMM0pbaxZA2ed7bRhbzZUj5z8goOntRk17pOrJ
	iFzRTPK1CkqWf0Uapc+U/p2NcJP7XVqV6kxFZzTK57/AeYVP60cgER6V+Ax+gwVG
X-Gm-Gg: AZFdTZdJABvGQ0QUE1L4EEQ29W4yfUwKuq8DsshfGYCUlws9Pdji8e+bn3ZnbIlXCnc
	SkbzA6QmYM5xpsFJs3etEFBWjMmDobnDQ4jXR9OdtmKjKJmBFpzbv+AS6WFHj9ND8fpNy+s+s9d
	Tl1bLCSJXDfcL1fGNdzwzgxwMTyrZeMo20l0Xzhs+qk+6KzaxodOjn5sw49F2KsZyyX9836IJnO
	6r1+OztrdwNGSmW+VWRi+bVd+180AYZqd/DOaowpyZMwE2IukVdjaovpUlfWOpc89dTIQWwOo8e
	rZPKi4nq8/ODTPgkpmf8iF6JKkbxRHfqlx/BvxCV2VrCrhFDQw2xbO5nsm000w8jZMuGVthmHaa
	NmAoLtMcdAKOpqPkB+f66OzIq1wpUXngOh+7SE5iu3gJ622xuEJ4tTqL86IKs1jZxk/8XuJ52Rv
	6iynmfFv8iDaDMkFpW3kulJdP5zO0aoqnRQMrLHWJvzHWZFCQGiKtP64iTCpOqxCHQMLaQHCxom
	9Z1DHpjRY8WfThjo5m3L45enzZxZJN2GCpsLOodKfovxeuC3aFCFZskmMoukqIwLyrx3C6tDK9c
	28DITuK5wXvIkkqvrzZxAYZ0miePsHIQhnFb9ZB/7WUqTMlwdl+rnO+mbSkL
X-Received: by 2002:a05:600c:4f41:b0:4bd:a1a6:70e1 with SMTP id 5b1f17b1804b1-4bda1a67578mr24392405e9.12.1797522547278;
        Thu, 17 Dec 2026 07:49:07 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm16436780f8f.29.2026.12.17.07.49.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:49:06 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v5 0/2] fetch: document that --prune-tags needs --force to update tags
Date: Thu, 17 Dec 2026 15:49:03 +0000
Message-ID: <cover.1797522525.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797497491.git.orgads@gmail.com>
References: <cover.1797497491.git.orgads@gmail.com>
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

Changes since v4:

* Reworded the commit message of 2/2.

* Moved the --force note to the end of fetch.pruneTags.

* The test now also checks that --prune-tags --force prunes a tag that
  was deleted on the remote.

Orgad Shaneh (2):
  fetch: test that --force clobbers a changed tag
  fetch: document that --prune-tags needs --force to update tags

 Documentation/config/fetch.adoc |  3 ++-
 Documentation/git-fetch.adoc    |  8 ++++----
 builtin/fetch.c                 |  2 +-
 t/t5516-fetch-push.sh           | 36 ++++++++++++++++++++++++++++++++-
 4 files changed, 42 insertions(+), 7 deletions(-)

Range-diff against v4:
1:  6e44fba0e2 = 1:  6e44fba0e2 fetch: test that --force clobbers a changed tag
2:  ccb192c0d0 ! 2:  fe82cf84af fetch: document that --prune-tags needs --force to update tags
    @@ Commit message
     
         The PRUNING section says --prune-tags will "force-update those tags
         that differ", and the -P option help says "clobber changed tags", but
    -    a changed tag is rejected unless --force is also given:
    +    a changed tag is rejected unless --force is given:
     
            ! [rejected]        t1         -> t1  (would clobber existing tag)
     
         This was true when --prune-tags was added in 97716d217c (fetch: add a
    -    --prune-tags option and fetch.pruneTags config, 2018-02-09), when all
    -    fetched tags were clobbered. 0bc8d71b99 (fetch: stop clobbering
    -    existing tags without --force, 2018-08-31), by the same author, then
    -    required "+" or --force for any tag update, and meant it for all
    -    fetches. The docs were not updated.
    +    --prune-tags option and fetch.pruneTags config, 2018-02-09), because
    +    fetch always clobbered changed tags back then. 0bc8d71b99 (fetch: stop
    +    clobbering existing tags without --force, 2018-08-31) made every tag
    +    update require "+" or --force, including with --prune-tags, but the
    +    docs were not updated.
     
         Fix the docs and the option help to match, and add a test.
     
    @@ Commit message
     
      ## Documentation/config/fetch.adoc ##
     @@
    - 	`refs/tags/*:refs/tags/*` refspec was provided when pruning,
      	if not set already. This allows for setting both this option
      	and `fetch.prune` to maintain a 1=1 mapping to upstream
    --	refs. See also `remote.<name>.pruneTags` and the PRUNING
    + 	refs. See also `remote.<name>.pruneTags` and the PRUNING
     -	section of linkgit:git-fetch[1].
    -+	refs. Tags that changed on the remote are not updated unless
    -+	`--force` is given. See also `remote.<name>.pruneTags` and
    -+	the PRUNING section of linkgit:git-fetch[1].
    ++	section of linkgit:git-fetch[1]. Tags that changed on the
    ++	remote are not updated unless `--force` is given.
      
      `fetch.all`::
      	If true, fetch will attempt to update all available remotes.
    @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
     +		(
     +			cd testrepo &&
     +			git tag testTag &&
    -+			git -C ../child1 fetch origin tag testTag &&
    ++			git tag oldTag &&
    ++			git -C ../child1 fetch origin tag testTag tag oldTag &&
     +			>file1 &&
     +			git add file1 &&
     +			git commit -m 'file1' &&
     +			git tag $tag_args testTag &&
    ++			git tag -d oldTag &&
     +			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
     +			git rev-parse HEAD^ >expect &&
     +			git -C ../child1 rev-parse testTag >actual &&
     +			test_cmp expect actual &&
     +			git -C ../child1 fetch --force --prune --prune-tags origin &&
    -+			child1_tag_matches_testrepo
    ++			child1_tag_matches_testrepo &&
    ++			test_must_fail git -C ../child1 rev-parse --verify refs/tags/oldTag
     +		)
     +	"
      }

base-commit: f7de81456940dd6f3274e461149bba12965de609
-- 
2.53.0

