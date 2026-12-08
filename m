Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723019;
	b=dnuLoaWgiTYRQ6E3EzF4WDb5xZ0IxQJ15258uPcqWtEA2cHqirIOZ4kXjutMXLS0efO1
	 1/XKNMKlg3C25ApVga/YY81iVvr3Rypz4xy7WsXkezZN4DJ0y8UxS5xORjikRFKEWPxmC
	 FLNgau5uCFpLsJ9nYMyucxUGAlvoueUB7AuKQP4zw3wziLZrtzl7Z9kqQmj1lduwsdlh5
	 0T8QAHqG1SsNbDdZOK6qBJEHqbsJMrALl4vkmGA2CUb1KoAQmbkyqHTLI7zcvn23xNCSw
	 N5lswof5v0be3uEngR1/eVfcBwmbpMoXWwESVK1spTeEG0nDyr11JNUGzeZfFzpJZYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723019;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=rhqt7IFRNaKTUxqA6mWcBDdLbylwRdPO0xnLulBI9/s=;
	b=Yn21Ezolf5ocTCTOnujnQvjC5nm6S+P+gP7bvDPOFQVWEFb8KEe5191kH6tOjc1zQc4D
	 tl/pIVHu7bbB5LReE1U6uxE/l9gTzhbVlyBqy8zfIvhYvahucEJH2QgmC90wXGiBXqUdq
	 MOeeWXHLC6T37MgqnH0sd4DMyI872jL4ZO05ul9KdGSaXVWtn4RAiB2xW2t5F2yEuOB39
	 +d2CkvS1HtRwJffTaYx2dgKNKHdAD54uvUyqbRry+kuhia82FdAQYE7GQnCBNI+RoqQcR
	 Elqnrva4Crvoo0ptlQ+u+u13L8uSSAy7DrKYjRWBYWhcCTRgs+d9uzLVDwgAYvsD4IA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFzHINUI;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6B5B606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:43:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6B5B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aFzHINUI
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f03920c477so38192835ad.2
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:43:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723018; x=1797327818; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rhqt7IFRNaKTUxqA6mWcBDdLbylwRdPO0xnLulBI9/s=;
        b=aFzHINUIltVe95ylHM9swfJSnEoJO9zU2INvnMw8Tola+ue4qqF3hopp4gXzLGIFrh
         kU8gCaIAaIVp50DvVNh8GCN+VXrwfeFo6nwHmo3+Mzsy7Zo6hBoHq6dGgs6ooDMsxuOU
         lugsS62s7B3JNXyV2IZKE6Ll29tkH1OeiuuM1voImeMTlBIf1ZQxIQaQa2+YOGi3wf3j
         jGPskTIlCv+fAlBmsfTs5hOIkWCFkrHOEGi3B9WU5xbNnQD5enCOH7W7m5sX5/2UVOB8
         IYzg2Av+QOCtDBNtqypWJTmo9pSAw0cUmfYhwrId9imwfq+udhjm2E9RvgSjMTJ5Wkna
         fA9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723018; x=1797327818;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rhqt7IFRNaKTUxqA6mWcBDdLbylwRdPO0xnLulBI9/s=;
        b=JBrKy1vbFQvqGmc76MKUmTQy1p6nENbdpKq46vVTXMbBFxb1E3EiGB3pKxKjp+Yl4u
         SFDCHFWYD6WWTsbyw5nZTNycXsTjNcL8B+09luWoLxDjpqvY6tXsjMofLWfxM35w6K81
         b1R6zgz1ugmtDL1OGH5alLJ9WY7fSnwdZNb626swl10ji/iZA+PJ+GVESMzQvFGpGt1M
         4MIs7CoZUD0Slv8VMjkiq+YX2zciLtksCFn4ASSGsAon+uw3yi/HjitfZQnHBK/W36pj
         503YmikzTGmt+XsDhf33vyKKf24hWJz3RgAb/NT1S55ra7CG0V2deHpGlijJX8ruHaso
         WMVQ==
X-Gm-Message-State: AB4q+uGYfa90uxPYmpMuiyh7EP/bLevSAftcmDye3emMyoBO1anz1hHU
	2NFWbjd+JA+mdx6XwyagUkxbHLgM1mgL0+OLhSqO06I7KsfIqUSLHxmXcwAbsw==
X-Gm-Gg: AZFdTZeFWC9Eg5ml/XQu3gy+K0ifqFSSmtFcAWZoPUZ7iPDOcINz72iAgbi2FP7H0jl
	YhJSrf8GChvwUe15ZD+DBVmViUCxs7LCn4+W9OUhrJWwdPDXnwyWVD1JR//p2A+YWtUqRBY+b4K
	GA1v6sQoPwGZ5s6ssWKfBaKRFuGZFlLJg/aKl0I3p2KEKR4GRQGYEtV3AG2RIFf544oi3kZqxH3
	6IRW10TPHyug22GeIqWluvAZp42v/vRI59WnX04RjypZBIGGzkQK5NeC3HGZaiBJVgnqBAFL9wK
	zFKNE/B7R6Tax6EDM76nnKYubmsj8zk4PyO6M6krKgX72tWiU1n2BdY+4w/Thr5UR63Tw/uls71
	SPEXYLUI39l/3ehRTIFxosCLZLCCTw5tSSiFZECtNQKFFFACxSSfObcPQwMWsOn8h9Fjc1SKSYG
	8cxk17DgyqBEcn9qD78+aCPof27Jg2LDSdiJjhUpshexPlo7xfy+hOeRVnSOUKLa3El2/32ysIM
	ysqgUWi6f8Tq92L5pB8PcoWQp/cz/J64sE3vD2RfjpUIZz7mYpkNWDSggnfyR32e6ipBKsJB4ns
	Sg7WhJGkmKie7LHWRp7RYcZNEaJYfsw=
X-Received: by 2002:a17:903:2f85:b0:2f0:4ebf:84e3 with SMTP id d9443c01a7336-2f1ba25a6afmr129710695ad.60.1796723017987;
        Tue, 08 Dec 2026 01:43:37 -0800 (PST)
Received: from [127.0.0.1] ([134.33.70.29])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b7960dc9sm66434585ad.58.2026.12.08.01.43.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:43:37 -0800 (PST)
Message-Id: <pull.2464.v4.git.git.1796723016575.gitgitgadget@gmail.com>
In-Reply-To: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
References: <pull.2464.git.git.1793104847288.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 09:43:36 +0000
Subject: [PATCH v4] Makefile: let ccache cache objects built with the
 precompiled header
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

Since 8d3a673147 (Makefile: precompile "git-compat-util.h",
2026-09-15), rebuilding Git with ccache is almost as slow as building
it without. ccache refuses to cache a compilation that uses a
precompiled header unless its "pch_defines" and "time_macros"
sloppiness is enabled, so it runs the compiler for nearly every object
file, even after a "make clean" in a tree it has already built.

Both settings are safe for our build. The precompiled header is only
pulled in with "-include" ahead of the source file, so no "#define" in
a source file can come before it, and none of our sources use
__DATE__, __TIME__ or __TIMESTAMP__.

Enable them whenever we build with the precompiled header.
On my machine, "make clean && make -j8" with a warm cache goes from
about 100 seconds to under 30.

Clang also records the modification times of the headers in the
precompiled header. After switching to a branch that changes one of
them and back again, ccache then misses for the precompiled header and
for every object built with it. Build the precompiled header with
"-fno-pch-timestamp" to leave them out. Clang uses the modification
times to reject a precompiled header that is out of date, and make
rebuilds it in that case anyway.

Only DEVELOPER builds know which compiler they run, so only those pass
the option. Clang has had it since 3.9. Require clang9, because Apple's
clang reports its own version numbers and its version 9 is the first
one based on a newer Clang than that. On my machine,
"make -j8 DEVELOPER=1" after such a round trip goes from about 170
seconds to under 15.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
    Makefile: let ccache cache objects built with the precompiled header
    
    With ccache, building after switching between two feature branches gets
    about 6 times faster. The first build of each branch gets about 25%
    slower while ccache fills its cache.
    
    Changes in v4:
    
     * Drop the compiler probe that ran on every make. config.mak.dev now
       adds -fno-pch-timestamp for Clang 9 and later, so only DEVELOPER
       builds get it.
    
    Changes in v3:
    
     * Build the precompiled header with -fno-pch-timestamp when the
       compiler accepts it, so Clang builds also hit the cache after
       switching branches and back.
    
    Changes in v2:
    
     * Move the CCACHE_SLOPPINESS export from the precompiled header targets
       into the ifndef NO_PRECOMPILED_HEADER block.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2464%2FHaraldNordgren%2Fmakefile-ccache-pch-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2464/HaraldNordgren/makefile-ccache-pch-v4
Pull-Request: https://github.com/git/git/pull/2464

Range-diff vs v3:

 1:  2190ea49ec ! 1:  1c19ba3fae Makefile: let ccache cache objects built with the precompiled header
     @@ Commit message
          precompiled header. After switching to a branch that changes one of
          them and back again, ccache then misses for the precompiled header and
          for every object built with it. Build the precompiled header with
     -    "-fno-pch-timestamp" when the compiler accepts it. Clang uses the
     -    modification times to reject a precompiled header that is out of date,
     -    and make rebuilds it in that case anyway. On my machine, "make -j8"
     -    after such a round trip goes from about 140 seconds to under 20.
     +    "-fno-pch-timestamp" to leave them out. Clang uses the modification
     +    times to reject a precompiled header that is out of date, and make
     +    rebuilds it in that case anyway.
     +
     +    Only DEVELOPER builds know which compiler they run, so only those pass
     +    the option. Clang has had it since 3.9. Require clang9, because Apple's
     +    clang reports its own version numbers and its version 9 is the first
     +    one based on a newer Clang than that. On my machine,
     +    "make -j8 DEVELOPER=1" after such a round trip goes from about 170
     +    seconds to under 15.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     @@ Makefile: PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
       ifndef NO_PRECOMPILED_HEADER
       PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
      +export CCACHE_SLOPPINESS += pch_defines,time_macros
     -+no_pch_timestamp_check = $(shell $(CC) -Xclang -fno-pch-timestamp \
     -+	-c -x c /dev/null -o /dev/null 2>&1; \
     -+	echo $$?)
     -+ifeq ($(no_pch_timestamp_check),0)
     -+PRECOMPILED_HEADER_CFLAGS = -Xclang -fno-pch-timestamp
     -+endif
       endif
       
       dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
     @@ Makefile: compdb_args =
       
       $(PRECOMPILED_HEADER_USERS): %.o: %.c $(PRECOMPILED_HEADER_GCH) GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
       	$(QUIET_CC)$(CC) -o $*.o -c -include $(PRECOMPILED_HEADER) -Winvalid-pch $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(EXTRA_CPPFLAGS) $<
     +
     + ## config.mak.dev ##
     +@@ config.mak.dev: DEVELOPER_CFLAGS += -Wunreachable-code
     + 
     + ifneq ($(filter clang9,$(COMPILER_FEATURES)),)
     + DEVELOPER_CFLAGS += -Wcomma
     ++PRECOMPILED_HEADER_CFLAGS += -Xclang -fno-pch-timestamp
     + endif
     + 
     + ifneq ($(filter clang4,$(COMPILER_FEATURES)),)


 Makefile       | 3 ++-
 config.mak.dev | 1 +
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/Makefile b/Makefile
index 4c84eea6e2..d137ade3cb 100644
--- a/Makefile
+++ b/Makefile
@@ -2906,6 +2906,7 @@ PRECOMPILED_HEADER_GCH := $(addsuffix .gch,$(PRECOMPILED_HEADER))
 
 ifndef NO_PRECOMPILED_HEADER
 PRECOMPILED_HEADER_USERS := $(filter-out $(COMPAT_OBJS) $(REFTABLE_OBJS) $(patsubst %.c,%.o,$(THIRD_PARTY_SOURCES)),$(OBJECTS))
+export CCACHE_SLOPPINESS += pch_defines,time_macros
 endif
 
 dep_files := $(foreach f,$(OBJECTS) $(PRECOMPILED_HEADER_GCH),$(dir $f).depend/$(notdir $f).d)
@@ -2944,7 +2945,7 @@ compdb_args =
 endif
 
 $(PRECOMPILED_HEADER_GCH): %.gch: % GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
-	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $<
+	$(QUIET_CC)$(CC) -o $@ -c $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(PRECOMPILED_HEADER_CFLAGS) $<
 
 $(PRECOMPILED_HEADER_USERS): %.o: %.c $(PRECOMPILED_HEADER_GCH) GIT-CFLAGS $(missing_dep_dirs) $(missing_compdb_dir)
 	$(QUIET_CC)$(CC) -o $*.o -c -include $(PRECOMPILED_HEADER) -Winvalid-pch $(dep_args) $(compdb_args) $(ALL_CFLAGS) $(EXTRA_CPPFLAGS) $<
diff --git a/config.mak.dev b/config.mak.dev
index eecb12c111..53c1ac1f08 100644
--- a/config.mak.dev
+++ b/config.mak.dev
@@ -43,6 +43,7 @@ DEVELOPER_CFLAGS += -Wunreachable-code
 
 ifneq ($(filter clang9,$(COMPILER_FEATURES)),)
 DEVELOPER_CFLAGS += -Wcomma
+PRECOMPILED_HEADER_CFLAGS += -Xclang -fno-pch-timestamp
 endif
 
 ifneq ($(filter clang4,$(COMPILER_FEATURES)),)

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
gitgitgadget
