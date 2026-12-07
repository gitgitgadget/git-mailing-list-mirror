Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650940;
	b=jgD92UhHh1JuAur/A3t7mXnVVnIPyAdBDjTM4CIQ6j0rCvk9yNc12gKqrmHS75zWfyfO
	 RmppUa/SamNRlXK5RnAa75oFLtQFDMZcZrYS09F6jveIP2AektUWMcBLa1e4UrEsOJ+Pf
	 JCjyYpsUJR8maZJugg7QDZcc+U0c8G5au82lwkcb892AjfqOtHSq+fseFGcLcLGgXh+F8
	 dtFmiFbXmsypg6e4RgBXyNLnTnh2u8+KRSBKYGR+e7T0MET64uPAdx5K8jeleD+Y863Jq
	 poRuDRM3plm8xJUI1pyDWrQgtFjXbUEDqBg4mwC/Ly3rIck3U75TyVjLHZ44xi3/roQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650940;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=r5mvuhKl+/HbEL1SnIAUB3cKwBnNdpch61ES72RYhsY=;
	b=uoyIlVheu9PMyLpSrRhLfv669JlmO4n55eMw1TrKK1qqlHnbZhRoBncRU5ujr7jZUDsf
	 2LYsdN1x8oxikxZgQTc4oHotuDrJ22cJEIfS25XHE7CIdCL61X5SmxMti0ZVwJl/ymnC0
	 Xw6y8v6T/fQU9zu+iMmgDcgl2NmaSeEEg+z77v51hUV/tB7Eqy9koXOA2hdmkWLeAkd0f
	 VGF3McXrcao87ocTOQ90JykvLYrEnZsvnulZZpEIwLYB9NznOX911gOJ8igeNSD+OoWzb
	 wUOgbbG3pL8k5ZsY7NBC73v9DKRgp1VY6CM/px3oEsVBqLR7JVZ2MfBWa4mVGmKAu5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV6IuIHI;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A2C606A684
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 13:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A2C606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BV6IuIHI
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b51871c5c4so30458477b3.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 05:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796650933; x=1797255733; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=r5mvuhKl+/HbEL1SnIAUB3cKwBnNdpch61ES72RYhsY=;
        b=BV6IuIHI+G52XehDumI0+5FS+WHyZzTgZtMndYecaTKa9YK+1jvAfRnWcdAClNezq1
         LVCqVC0ay+REcbjz+3IiauSubQIfsnEnqWjfoRY5J22gYycU+wJG43eJ5vD80OuPhaJy
         pt0UP8yv0dmuFSwcU4Fz0U/K029o8IgdAckoUve+o0mhgQvDIbiUzcfPrWPmPKjiuYPL
         G5TLyUI+paWpfl9zh6vBsN6zWrpiNOJp/DIgW4xzUpNXK270ZIkmknl8nRHqKiKthFj1
         hF4ThEewZJA5xsFYV1mPYeS/JPesbwR/pp5Cndr7nAI2xPRipgQtr0yZ3vZquhF897Z6
         9Ytg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796650933; x=1797255733;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=r5mvuhKl+/HbEL1SnIAUB3cKwBnNdpch61ES72RYhsY=;
        b=pnsQoLN9QFzBcAH3Sq3ZpOtT6sOLbvwj63SRoqeFLZMTew4tS0z0HHf1jgTN0OxjY7
         k8be814V1quhdQ8OimtefwJUsdii1JxrLkhuOLOvxpZ5xwsw7t1g2XHCmTzJZrZ9Csqs
         EoMvjGHWZCPIuAAC7ciZmUNYOP8jSp4TzMRsbbSWSAuNUhgAg7puhRZ/f5meDON38imr
         I55ZeGwZU2dHxotUYorKmNBRG+yXruAoMUHDhyAniT2mkkoI7IAGbM/9NfNWX3DLJhiY
         1bUP6esn0xpkUtR+hj1sNrKeSbuX/sF4CBNU/977VRt+tOokHrWLce96azoeMg1wpfMN
         TYjw==
X-Gm-Message-State: AB4q+uEjVQY9suEqdOmXWOq1dZzoZSAMMlVRPggZPUUzHbbgm8pON+K6
	Xb/LZ20cBHYCcIMokPVQe9qRjjgtOWCdq5ufxtZm2giMG4YYPDBsYb6j+FUF/Q==
X-Gm-Gg: AZFdTZee7epByDau0Py8jEG+DCOpbwN81Z52BD90YlbsRw0zEbTse2y7F8CMGIc52WJ
	qwPb/qo7nFo0eb7/fIX96GGcA661WqemfnVdivD3AXXn8YC1AuoB9LLsg8Ht9tAFO1Lgc+J8nTx
	F4RiObIvObKm2/jLrMHe4e+UXJ5jidfnnLp6tgcK5nbtYiVGoas4rrPoFk3HhtmtfoY9iefT6zp
	nv7gmdthP0UQsfypblhqUcN2msvZuSOOeoUySTAOs7gT7hu71mXE2gVZB5cgDxw28ouyACOrnTy
	s+vbZ6+Lomq0SdENk/yWHx0uwyFcj4tGr0/94w7x9YlQZug92Em6kR92kDJ2lqjmtnIJQVyfx3F
	sucj6H9fOPWWl9HlaCXUL+Gu7/qcnGB0M1BFpfUVDQPPwpOgpTcLTt4QEJE56mHAVx8MOqPo7qK
	jmHWyUqDQkW6p30AFJQtmAJM0KEsQLobjB45TjQ8xma7BzX+ese+5/cYk3Yrt+KoC1QIriNyrO+
	RMzFHy+YtKs+9nH758epsmZICYXXN569FNcKTgMsVw3qdEucMTPrPh6sFbrkEl0yS3JIr2OXPjN
	F5vFhUhISbl6qB5+hkS0InYKn9ien1Xd
X-Received: by 2002:a05:690c:6081:b0:873:5c6b:a321 with SMTP id 00721157ae682-8b660daa426mr45277167b3.27.1796650933188;
        Mon, 07 Dec 2026 05:42:13 -0800 (PST)
Received: from [127.0.0.1] ([172.215.239.50])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b707847ed7sm22973477b3.15.2026.12.07.05.42.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 05:42:12 -0800 (PST)
Message-Id: <pull.2330.v3.git.1796650931170.gitgitgadget@gmail.com>
In-Reply-To: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 13:42:11 +0000
Subject: [PATCH v3] blame: free the suspects slab at scoreboard teardown
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
    Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

cleanup_scoreboard() does not free the blame_suspects slab.
setup_scoreboard() resets it, so calling setup a second time in
the same process loses the previous allocation.

Free the slab during cleanup. Release the references held by
the final blame entries first, because blame_origin_decref()
needs the slab to unlink origins.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    blame: free the suspects slab at scoreboard teardown

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2330%2Ftetsuo%2Fsubmit%2Fblame-lifetime-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2330/tetsuo/submit/blame-lifetime-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2330

Range-diff vs v2:

 1:  e2a56e357c ! 1:  8e7ef52427 blame: free the suspects slab at scoreboard teardown
     @@ Metadata
       ## Commit message ##
          blame: free the suspects slab at scoreboard teardown
      
     -    setup_scoreboard() initializes the file-static suspects slab each
     -    time it runs, but cleanup_scoreboard() doesn't free the slab. The
     -    only current caller sets up one scoreboard per invocation, so the
     -    slab remains reachable until the process exits. A future caller
     -    that sets up a second scoreboard would overwrite the pointer to
     -    the previous slab and leak its allocations.
     +    cleanup_scoreboard() does not free the blame_suspects slab.
     +    setup_scoreboard() resets it, so calling setup a second time in
     +    the same process loses the previous allocation.
      
     -    Make cleanup symmetric with setup by clearing the global slab in
     -    cleanup_scoreboard(). Each final blame entry holds a reference to
     -    its origin. Freeing those entries without dropping their references
     -    leaves the origins reachable through the slab. Release the entry
     -    references before clearing the slab, as blame_origin_decref() uses
     -    it to unlink origins when their reference counts reach zero.
     +    Free the slab during cleanup. Release the references held by
     +    the final blame entries first, because blame_origin_decref()
     +    needs the slab to unlink origins.
      
          Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
     @@ blame.h: void init_scoreboard(struct blame_scoreboard *sb);
       		      struct blame_origin **orig);
       void setup_blame_bloom_data(struct blame_scoreboard *sb);
      +/*
     -+ * Releases the global suspects slab. Callers must release all references to
     -+ * blame origins before calling this function.
     ++ * Release the scoreboard's resources. Callers must release all
     ++ * references to blame origins before calling this function.
      + */
       void cleanup_scoreboard(struct blame_scoreboard *sb);
       


 blame.c         | 1 +
 blame.h         | 4 ++++
 builtin/blame.c | 1 +
 3 files changed, 6 insertions(+)

diff --git a/blame.c b/blame.c
index 126e232416..61e1a45650 100644
--- a/blame.c
+++ b/blame.c
@@ -2935,6 +2935,7 @@ void setup_blame_bloom_data(struct blame_scoreboard *sb)
 
 void cleanup_scoreboard(struct blame_scoreboard *sb)
 {
+	clear_blame_suspects(&blame_suspects);
 	free(sb->lineno);
 	free(sb->final_buf);
 	clear_prio_queue(&sb->commits);
diff --git a/blame.h b/blame.h
index 3b34be0e5c..aab5843bb0 100644
--- a/blame.h
+++ b/blame.h
@@ -180,6 +180,10 @@ void init_scoreboard(struct blame_scoreboard *sb);
 void setup_scoreboard(struct blame_scoreboard *sb,
 		      struct blame_origin **orig);
 void setup_blame_bloom_data(struct blame_scoreboard *sb);
+/*
+ * Release the scoreboard's resources. Callers must release all
+ * references to blame origins before calling this function.
+ */
 void cleanup_scoreboard(struct blame_scoreboard *sb);
 
 struct blame_entry *blame_entry_prepend(struct blame_entry *head,
diff --git a/builtin/blame.c b/builtin/blame.c
index 48d5251c6d..332795d18f 100644
--- a/builtin/blame.c
+++ b/builtin/blame.c
@@ -1323,6 +1323,7 @@ parse_done:
 cleanup:
 	for (ent = sb.ent; ent; ) {
 		struct blame_entry *e = ent->next;
+		blame_origin_decref(ent->suspect);
 		free(ent);
 		ent = e;
 	}

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
