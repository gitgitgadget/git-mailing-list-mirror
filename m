Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796990740;
	b=WbEKChtMUx56SUmh1O8HRIhvQZPYINmXdBdNjlLLrpqw8vw2ukD7xVNNUiltNA39lri1
	 joIcFNxYFIX14Fk8HXfL5cCSViH08aZNKqwKSGAp6uMXZ1oTX2hryWrqKiBjh3j9N7P6l
	 4D6Jp7G9zn19HuwPktXmbVg0HkFyKkbIKQtlzkS/NlTegRqHW2zKOor7o4dSPDLlB/CMd
	 kYZGwATy/gaq6HriOAHlcpSV6OHWZY5vdnFHyhMjBVrLzujN6TrTjakNCDTBcfGxygcYz
	 lDnVfKfYApTcUEHBuEB6gjYvW+wbJbbDXUo/lL5a8vsm0VzJZAGy9VU00bo3yN5mROw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796990740;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=AMSO8wgkQjcdpMm+/WBE+rmwKXlrkfnoRuASTag9kZU=;
	b=wqKirjmEWWkNYrmuDZrDkUo0fGklY6//hrahomaD/7wT+T7Qvrjo9hxdD+L6jB3+ZV9q
	 l3aD5kzckBJbxkTtETNueSwEbMcZIloIdw1YxiI559gLZ5F+5bCmP29Bm1qWCukzZA9Pd
	 J9VjEbp86YM0YB9nuPv7hjnpCMOnVaMMBflc5bGN/WutaEwtJHxpuM3YSnCyjiQzqMUOd
	 xsVtLU3coLQtBUXT3LIzWzETjY1JxEpg5q4Lp+rCwRbKOSZOY/VOjxAguCixYMLF0YQ6b
	 s2lB5OVvKUYqlDWugqKVnw/+RxOOJpv20UVnhJ9a4r3i1/Tud3b20OXp5BGIJGNRLdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B58qVnwi;
	arc=none smtp.remote-ip=209.85.210.53
Received: from mail-ot1-f53.google.com (mail-ot1-f53.google.com [209.85.210.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5AFD606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 12:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5AFD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B58qVnwi
Received: by mail-ot1-f53.google.com with SMTP id 46e09a7af769-862aca1ed4dso340108a34.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 04:05:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796990739; x=1797595539; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=AMSO8wgkQjcdpMm+/WBE+rmwKXlrkfnoRuASTag9kZU=;
        b=B58qVnwiFnq9cqHIK4JjTSPO5earCAMDCUU53FS1uSA7Leg8k4yH1tTcWMbnRIwYpS
         SP6vEpX5hz4gigp/tIbFIdPjeAZ3faBPD+DcqopxJ1awRU43vzDebaXlqWOJvZBjmO9w
         6/9I1gpEi6lVSSdU3PTKzPDm3hJicsOZK2pdcx2E+WY10d1Q0LZ4Fo6EzFh6NzQADqyo
         I+UouSQfUlBJAYMtU5aHDBQtshx8HdXcbRUpxfTgI5TYpJMMypxy6u7LLXzo7JvPcTrw
         X0pER0aqNccBrh1ak4Hgb2u5Gy5w9xjIOOmVq6sY1Nyz/rhn67W4S0hq0sc5GlhcjxKo
         UrBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796990739; x=1797595539;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=AMSO8wgkQjcdpMm+/WBE+rmwKXlrkfnoRuASTag9kZU=;
        b=e3aaxyts4nCFGJS94eEeu8y5aedBtO5kB/tzMUSrDQ3tCnaG1ygjCnXDsqUKe4rBhm
         6dTbr1eKHm1LnZMo8jNqqgvrq2v/ziow64gGgf2qGdB0pgYtp2Gzqm5QM2pUzwjiJz2v
         aladRvGhveB7G/dpJQk7KZXImmICEC7YRvCQERFCsEcEF/vnXGUTOVoL/6FofypG1G+0
         wdHuuqcmbG3qSQ0aXUpvfNYERtSAPIIYzoa8BA7GSxPbyl0LFT1v/qeXqQOR58To2lLG
         vmN+AIvCtJr2aQpONeyV9vVtIfqtRGTgSKAUQhF9YlP6O27rvgtEoQrD2tOyCY1/Rj5S
         MwVA==
X-Gm-Message-State: APuU4Z8H3eax8LpGLkq8f8ezW3GNdfnyYQYF1pMTIiJzkboxzcxl6mjJ
	ynffADkE8JZ52fIeKjZNZJMJqgRB0xXXgKQ7jye67KwnoeCvszAgMPFUYYSP3GQB
X-Gm-Gg: AZFdTZfGi/nJyztfnEqD/+HOfsM/k/t3t9xeArKLycEPurL3o+SeQGj2pT5tI7f/81y
	qm/20DfxYk09u/iJEQlmrfEKUhmQoBCG8+kj4ztOt2rTJ8hcfg0oRVti3+lT5wHRO0t3ex1y1lf
	bUolo4JCN+5CaMvEqwXc36NCsIAO/JJgEuBjn0ebVp+4gy0/16ssmC+cFzovrTEd0F507eUQjLa
	FPthi1fT76vGcBidjNY7GHFElC3lTC06V+Gr9Da1FXobFlw1Nev6oNzG2Oo8DfGQKNE5IzeFXvN
	/osOe4iJZ5mHX+FOyEoYqTwdyE2kDxrXlPVergBiTfvCC0EhyRjqsS52y56Btm9l9S/0WNhg4xn
	clR3h7nWEsvn8XdJs6XsawlrIrnvCMl+mvU+Dk6vAg/LP0sF4iwa+ui1QoMa5SWPKC1U64DU8jI
	+HEt7yRLxRoMBNK3u7N4oRKzZa4aAkH77uOkd1y5/6hGiztis2FTzdklq8rBod7+HBuVqA5ZOzD
	ebK8eaOhOoBzalzokk887TRgbQC0SK50lXzdNhdnoy5lrzn4cFEyZhIm0nUIDlwIurJEUQGsotY
	ukqpJDu7zaw/PaS9P7tBHNj48Si1vgk=
X-Received: by 2002:a05:6830:921:b0:862:ba3a:f057 with SMTP id 46e09a7af769-8645bf96348mr3169296a34.5.1796990738532;
        Fri, 11 Dec 2026 04:05:38 -0800 (PST)
Received: from [127.0.0.1] ([20.64.49.210])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460ac76c3sm1437965a34.3.2026.12.11.04.05.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:05:37 -0800 (PST)
Message-Id: <pull.2330.v4.git.1796990736543.gitgitgadget@gmail.com>
In-Reply-To: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
References: <pull.2330.git.1795664230820.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 12:05:36 +0000
Subject: [PATCH v4] blame: fix theoretical leak of suspects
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
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

When setting up the blame scoreboard we also initialize a list of
suspects that we may blame to. In contrast to the state of the
scoreboard itself, this list of suspects is stored in file-global
context. And while we initialize suspects in `setup_scoreboard()`,
we don't release them in `cleanup_scoreboard()`.

In theory, this asymmetry could cause us to leak memory in case
`setup_scoreboard()` was ever called multiple times. We don't
though, and because the suspects are stored in a global variable
their memory is still reachable upon exit. So this leak is purely
theoretical at this point in time.

Fix the memory leak regardless of that by releasing the global list
of suspects in `cleanup_scoreboard()`. A better fix would of course
be to move the suspects into the scoreboard, too. But that requires
a bigger refactoring and is thus left for the future.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    blame: free the suspects slab at scoreboard teardown

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2330%2Ftetsuo%2Fsubmit%2Fblame-lifetime-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2330/tetsuo/submit/blame-lifetime-v4
Pull-Request: https://github.com/gitgitgadget/git/pull/2330

Range-diff vs v3:

 1:  8e7ef52427 ! 1:  d1d5410d20 blame: free the suspects slab at scoreboard teardown
     @@ Metadata
      Author: Onur Gündüz <ogunduz@gmail.com>
      
       ## Commit message ##
     -    blame: free the suspects slab at scoreboard teardown
     +    blame: fix theoretical leak of suspects
      
     -    cleanup_scoreboard() does not free the blame_suspects slab.
     -    setup_scoreboard() resets it, so calling setup a second time in
     -    the same process loses the previous allocation.
     +    When setting up the blame scoreboard we also initialize a list of
     +    suspects that we may blame to. In contrast to the state of the
     +    scoreboard itself, this list of suspects is stored in file-global
     +    context. And while we initialize suspects in `setup_scoreboard()`,
     +    we don't release them in `cleanup_scoreboard()`.
      
     -    Free the slab during cleanup. Release the references held by
     -    the final blame entries first, because blame_origin_decref()
     -    needs the slab to unlink origins.
     +    In theory, this asymmetry could cause us to leak memory in case
     +    `setup_scoreboard()` was ever called multiple times. We don't
     +    though, and because the suspects are stored in a global variable
     +    their memory is still reachable upon exit. So this leak is purely
     +    theoretical at this point in time.
     +
     +    Fix the memory leak regardless of that by releasing the global list
     +    of suspects in `cleanup_scoreboard()`. A better fix would of course
     +    be to move the suspects into the scoreboard, too. But that requires
     +    a bigger refactoring and is thus left for the future.
      
          Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>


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
