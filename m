Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351967;
	b=wHa3/XE1sWaEJHBnG5/zlJcdzm6G7yCqINv+wpAceGmKkvnDA+qrmMtGXotcJX4FRC57
	 prHFiWm03cPLpwUoCzZ1QJXRCWpKMCpPIxd5I3DTqbIJyaM1UmdGW3yhKyuc67G+pspcA
	 LedESu9Id17rA4XUf/BoCjFmvhj4cNYZy35ZBxnLQacM1LwULbJ6zBtcnvSZ3zV26dvmk
	 3q0CUf8zHY3h+lq/FaPO5Y/Ai3DxJxKI9akwvmc19+oRS9n09hxCbsroS4u98MYb/MQZ9
	 K1/gugWgnkTyw6RuDp7ON6Igk11fTztQoCBHgxoaA4OyNICYWN1oZeBo0nizyH2kBPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351967;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+r3QOQUVaxEGFGYxxHnSyqUCqFSTAPA8rdwy3icrtTE=;
	b=YmFeOO+POyTCmMee+nkQqraBtzy9QsHRWwr89FMoWpMDYEa+NO+BMyB2omTzgBiUzLvw
	 KulHu9ZbbG+WgBHuw37KXowWAV4oxGwN+wvR8l7RFXk/igg8Llp0g9709K9kA9kFJLazx
	 JeHIyPa3V0Pf/mfJRcn7whPm+V4Ih6vPP8zG5yVqucaBmKqi6RDbqj+5WGpJZ5L3m1wqj
	 JiT4P13ztWP8vwLY9hgfkPJwZ7qhCkzj9GWvw4Bjlc4ZAD7PIFJaVs9R8+4LHhmg/BS1y
	 y8b52HEFxg/xhdWYS7EAOAJShKd4KTuHEiXZW6KBGl+U22im/8ffLLdwQoZ0UU4xsZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7ZMaqfI;
	arc=none smtp.remote-ip=209.85.222.179
Received: from mail-qk1-f179.google.com (mail-qk1-f179.google.com [209.85.222.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3835F606A327
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 06:12:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3835F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7ZMaqfI
Received: by mail-qk1-f179.google.com with SMTP id af79cd13be357-95284f2cf2aso449744985a.1
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 22:12:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351966; x=1798956766; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+r3QOQUVaxEGFGYxxHnSyqUCqFSTAPA8rdwy3icrtTE=;
        b=K7ZMaqfIpHCCMEnI3i9vZCRWfMIwy6osSsRrWstg9ehK4PEPQwDYEeZkfrddJP4Eti
         78MitTB/iyiqBwS3NTjTkjLa2DNlJ5jcA5NYrkGfMQje5za+B1ExpC1DKijk2vYAcHLW
         X65wzXQlG/hXowzMCydrb7rG9/UyBaoisvxKUPjLcnoJIQzpgW7bH4VKYhJXrgWrXYUq
         lT/C7d/qEaBcCP8r7Jkw0eAg5JsoA8lEQroZ6VOkUeTQhyIwuAoS4btGefbNpC1GyByX
         kLVE2l2Yqi3a0T4JXxSxtOeAsk3DGmee+WoaWrqS8lqRfigTEZAUnfeX1xwJQebaoY31
         exYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351966; x=1798956766;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+r3QOQUVaxEGFGYxxHnSyqUCqFSTAPA8rdwy3icrtTE=;
        b=bp9CbW7vYmWTtpcdLCmvfmBca54LM2r54Mh5NvKHWfxjJD5ihXlHT6Pwb40saYS+tM
         TSrhthqafLKXqxxh1y7UNTOawiBgKGwr2QVIRsuByQsIUBeLFrg1GR+t0D4BeRqzwXO2
         O0XJMWJt+F7uTEM4JwcNWDdUeR9RJa1qWyzHM89mdz0LakMXKgmvk7zRYXzXULYblJ2P
         sWom6nV55ICE3pncb+Hk6czjMaZy67Ki/MQTmv207NxJn4eElp9OM6UbFQIW3R74qbpw
         aRe+yNc/AHslIIBjampVUsy+yhWgj2IZe5EIilqTJ01w6ue/OVMWII0Irktes4mS9U+R
         qusA==
X-Gm-Message-State: AB4q+uHRaaGsqiguYXFVL1JOdag687aiDBTCE3KwS5RO56S8q7/RcMHF
	YRQMqmC8SrXxHAIMDNzhM9TJh27WIjyki0wVBkOhcOwtnsOYKIoNQAJfqMurQ5o=
X-Gm-Gg: AZFdTZfw2byzuiemBTsEyJpldFSpYte3xrMEueRz4qgYYinUjzjZyrxbn0YLhGxJsWv
	EIj31D8mHjDfqWlNZLKCb13JdWL4+dusb/4dTxdTyuhLXPPYCMm+R6H5oHp2cBawCyLmx1FmfSr
	vtUbTVoZeEHheu3oG46qDlW5fDbiSotQGq9tT1rG1hV/AdHyeenK2YavXJS2wN4COLFPFxM1qgq
	GE8CaplnRzXG0SFZOs+kC9EvFGGrYBQa2f7Y/+PEHUuV7xDv1h3UAzomD3+rkj2wH+0M3VreiL0
	Zc4gnd8OOPnB/OmSEzIBCIP1JFCc1kazXh/otcuxDGDwdyD7DmMG0Q10Z6tipkjfGDIME6Hgui0
	kE+G86XqFK3vGmpxhICYcz2GRECtQnbmuIK6mMxyi/zTG9KJXBLFJ/XTpCSgUjA/chdyFHiEqL/
	NYebekLuLMNz1PNP7ylMChD01jUolRK0JNpevvwiy4TUtSiXP6LVFsojMzKs0g+HDbKzkMhY3/O
	KQosGOWztHd4/kS1Aud3jw/5GmB1guVK2+h6TVXI9c+d30OOJGoT1nFH6+2LaJh2trGJ+Cg4NWr
	5ieLjvpoyYhxuGf9LIlSD4jiVt7rgLvTUZtCjj9NrJP9PfPnQpZeUMbfDXx3CCNpDHCFWAHMmSI
	myh4riyxYzSRnJE4l2EGy4YfmdcC4k6KbCi90jWix0iJ1ADMH4LknmHBJg2p3f+S97p9DXCwWXh
	7zmS2/d8xCKbPvZLo0/CcUdnL7whx1Au8WYDKR8EuDT7MumdAzCw==
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2acd with SMTP id af79cd13be357-95bd2262b6fmr1385267985a.68.1798351966172;
        Sat, 26 Dec 2026 22:12:46 -0800 (PST)
Received: from Darkbattle (pool-98-116-248-70.nycmny.fios.verizon.net. [98.116.248.70])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm88958596d6.38.2026.12.26.22.12.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:12:45 -0800 (PST)
From: Ayman Bagabas <ayman.bagabas@gmail.com>
To: git@vger.kernel.org
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Karthik Nayak <karthik@nayak.im>,
	Elijah Newren <newren@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Neeraj Singh <neerajsi@microsoft.com>,
	Taylor Blau <me@ttaylorr.com>
Subject: [PATCH 2/2] chunk-format: stop using `the_repository`
Date: Sun, 27 Dec 2026 01:12:08 -0500
Message-ID: <20261227061213.2073-3-ayman.bagabas@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261227061213.2073-1-ayman.bagabas@gmail.com>
References: <20261227061213.2073-1-ayman.bagabas@gmail.com>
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

write_chunkfile() only uses `the_repository` for trace2. Pass the
repository from the commit-graph and midx writers instead and drop
USE_THE_REPOSITORY_VARIABLE.

Signed-off-by: Ayman Bagabas <ayman.bagabas@gmail.com>
---
 chunk-format.c | 7 +++----
 chunk-format.h | 3 ++-
 commit-graph.c | 2 +-
 midx-write.c   | 2 +-
 4 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/chunk-format.c b/chunk-format.c
index f657fc4b56fc..062b788623d8 100644
--- a/chunk-format.c
+++ b/chunk-format.c
@@ -1,4 +1,3 @@
-#define USE_THE_REPOSITORY_VARIABLE
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "git-compat-util.h"
@@ -62,12 +61,12 @@ void add_chunk(struct chunkfile *cf,
 	cf->chunks_nr++;
 }
 
-int write_chunkfile(struct chunkfile *cf, void *data)
+int write_chunkfile(struct chunkfile *cf, struct repository *r, void *data)
 {
 	int i, result = 0;
 	uint64_t cur_offset = hashfile_total(cf->f);
 
-	trace2_region_enter("chunkfile", "write", the_repository);
+	trace2_region_enter("chunkfile", "write", r);
 
 	/* Add the table of contents to the current offset */
 	cur_offset += (cf->chunks_nr + 1) * CHUNK_TOC_ENTRY_SIZE;
@@ -97,7 +96,7 @@ int write_chunkfile(struct chunkfile *cf, void *data)
 	}
 
 cleanup:
-	trace2_region_leave("chunkfile", "write", the_repository);
+	trace2_region_leave("chunkfile", "write", r);
 	return result;
 }
 
diff --git a/chunk-format.h b/chunk-format.h
index 3b6ed9e205c8..e5d7ac934671 100644
--- a/chunk-format.h
+++ b/chunk-format.h
@@ -5,6 +5,7 @@
 
 struct hashfile;
 struct chunkfile;
+struct repository;
 
 #define CHUNK_TOC_ENTRY_SIZE (sizeof(uint32_t) + sizeof(uint64_t))
 
@@ -30,7 +31,7 @@ void add_chunk(struct chunkfile *cf,
 	       uint32_t id,
 	       size_t size,
 	       chunk_write_fn fn);
-int write_chunkfile(struct chunkfile *cf, void *data);
+int write_chunkfile(struct chunkfile *cf, struct repository *r, void *data);
 
 int read_table_of_contents(struct chunkfile *cf,
 			   const struct git_hash_algo *algop,
diff --git a/commit-graph.c b/commit-graph.c
index 9e2223865ce6..605118ba3700 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -2198,7 +2198,7 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 			st_mult(get_num_chunks(cf), ctx->commits.nr));
 	}
 
-	write_chunkfile(cf, ctx);
+	write_chunkfile(cf, ctx->r, ctx);
 
 	stop_progress(&ctx->progress);
 	strbuf_release(&progress_title);
diff --git a/midx-write.c b/midx-write.c
index 3038bbfad260..b8ccd46cdf8d 100644
--- a/midx-write.c
+++ b/midx-write.c
@@ -1683,7 +1683,7 @@ static int write_midx_internal(struct write_midx_opts *opts)
 
 	write_midx_header(r->hash_algo, f, get_num_chunks(cf),
 			  ctx.nr - dropped_packs, ctx.version);
-	write_chunkfile(cf, &ctx);
+	write_chunkfile(cf, r, &ctx);
 
 	finalize_hashfile(f, midx_hash, FSYNC_COMPONENT_PACK_METADATA,
 			  CSUM_FSYNC | CSUM_HASH_IN_STREAM);
-- 
2.54.0.windows.1

