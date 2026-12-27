Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351965;
	b=sjY089opy/ceaPU3i+rp4/HXetkwmLgGgh3CXjZDvSZMN858BZ9AUqEf/uRSKIHdysjc
	 8cISsN2UjGcv++cDK0TNzimRtal9aRNNXt386TVnD335ZaQE3+AAVMBnZOkyB4Pqyri03
	 lNcerwtVFe5i1GnvIUiWz/qukXD3AX6VhtRlEw8aYb+1rSk3knWmzeAmo9mpLAM1Vbnuo
	 4MQP+fZH70IgDNp8m69POb74PBo7QXk/mwV+DnrI1wDWHVa7+HHdX3KfBkS0GLFlOU59v
	 WMFAp7ahkHI4yRvlcYK/fxlIO3evOV/OMzvupmGcMLpmuPH5tfiC9gPW+xMKG0YrB5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351965;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E2L4GVUKY6N2Ww/aPEzv7ElXbMW0af/JHP+4gkAXdCk=;
	b=a0JuCyP2kXhC3CjCvijUbxFjpw3LInD3YR4d/FVQ97QwHCB8gAVAhBZgjWwpnBz9tKPh
	 sdTC/wplSU4uCusc/qDZWBUkTCE3vqKh5oWMIGKHYFn00ja6sr5yAAXH+oVOEODzcqrxr
	 WMd1ZcNhvONVoq6HjQsQm4a8VP7XaaHihtz4GL5+i+ojAxVXCtRQMfG3/qzmJeB5UjXo8
	 bQCkC589cHL75fyvO8Wu0ROEuOyvk7wYmNZw2zGMot5QAfDfdfZaT8D4G5o/McAzvHnpd
	 TyIXF6BN5c3dKCIPOSunDKfBYD5ZaGgSKcZZBuOLxrDHtMni2quRUZJada/MMphoZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgN0kERz;
	arc=none smtp.remote-ip=209.85.219.50
Received: from mail-qv1-f50.google.com (mail-qv1-f50.google.com [209.85.219.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6C96606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 06:12:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6C96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sgN0kERz
Received: by mail-qv1-f50.google.com with SMTP id 6a1803df08f44-924824cbf5eso51047826d6.0
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 22:12:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798351963; x=1798956763; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E2L4GVUKY6N2Ww/aPEzv7ElXbMW0af/JHP+4gkAXdCk=;
        b=sgN0kERz0+EATFhJJ21yQy8IfGN9Q1gPWLt7TBLs4xT04bEW0ntA8T/F1zYs308lUs
         jUPRdy7eBIrdVL4RERww0asoL65LVKAugzh0FUU0pUF1xLheLoUtfF8oQ/6qLi7WnLXx
         3b+pvqCSnjL1nLH8zg5GBK6W7i0h9kTQB5xUJTJNWAZ+EOZZvyjupqTR4GyQIKwpjWU0
         hI38GzEDu0UG+lfYAOT1FByIGA/hSQTtFHR81hlz0qHrBG3eSyYwOKJf+SW/SL7OlMAV
         2n9Pxc+1lP7HeLj5dsHm8emN0J2IkJdY1FioNnPDbD6ftr8AGtOmEcGqd5C2CHeXsZCc
         mtEg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798351963; x=1798956763;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E2L4GVUKY6N2Ww/aPEzv7ElXbMW0af/JHP+4gkAXdCk=;
        b=nQmu1DDF8erlvL1R4hUBCL9HyV6x5k0LZNsRwhkw1EH3qjVEZWQhbTW2RFCoTKd5xJ
         fZef5N+CSMsk8NRoH4v+Ks26Be3l6RvXMCvY/zFYK3+8wEg/OALRIVMCaby9lv5oe0xp
         vz7n/3shfodwgYYwA+Ctxn5sdhiyNuG3TcW28mFeB0cO6iieaWuBLNxRzcuq6X1B2dTp
         zruRBxrn7r2vi45XuWObL6gOqAbZVi9/T+uRooxinaA0l1Lsz5eYiPlTvnRRHd6SB/Lw
         EuyBkY4jgAsj9pXgaPp1ghv7ToH/Sa7YFPqMeXbHAViIbAoBQ8fw4Mdh6HZm4kNG0VrM
         rOpA==
X-Gm-Message-State: AB4q+uFa63OZ/zyuiumkyzMwSoGRB2uz2PRPBIwwaLK7O5yrrTLB7qWK
	oRFG4N55Fkgqkv+CDbGiQedoEg4OHEn+UifvSEXT3WxxdYU+p3vWvQzDcr9oAt4=
X-Gm-Gg: AZFdTZcCgLTwdsmU4m4ZfbFrb7JYK1Y8iGwD+xHsY7LDNOiHvEaJcMy/xPPoWnojEwI
	HhE5TQC3slaK6+ZsJCOYN6uDwaENhD9TH73L0xDLak8PX9xhhth0qIr0PhT8C7Kyw3WM+O02HtJ
	si5ntcQ3e8ZPDthhI80RUf1itPa8pdOtiVg7wfNtnRbFgCwEGwhc5KTcKmYwk1ftRLRnZJbZwYu
	gkZwLfMiN6j0C/5CAiziVmcIDgkrLJfA6LBPYlJfLdLNWIMWPj/z5PwxoahnkfKzqVWg7u++U6d
	uNYxzEM3bCIpoWtZlLqlh+m127lrKTG1N79f2L2kMs5qYxVe9GvnEZrvJ/8DZERiIB43IwfUXWo
	vUZSxDx3lHKtdsMqsEzwADZO6DDdJ3ZxYH3LJiHxpAqKTZmTOT8ZmEsj4t5mNRtLSqQNpvTXmZx
	PylGG7ncmm3QNNp96VkAAov1y62Zoti9WbM9UBhLD/FV9y3k1BAr5H16jzuzJmSD3gYBbSXpHRX
	ig1aowTc9XLiUFaNlBS4V5C89rOYB2HKHTdXuAfC9IHtlEa2FliWn/Hx6F7ZklTb9r0Trcu2y8+
	/qVo2fA7NihF8YWTebbrtn9c6ysdEzRmLqXzyScGOXuPqE3vVpTA48/KwHzGopxtqUSd4NG9th8
	C2OOyDRCE0gxmpx1yizwgFEljQ4sW/qlCAo6VGKrIu/fCfpOPqc90fhfoHrzlXmW7wNzcOhT9C9
	3gMFI3pgXO/O8Ac63GCIAl/1Z+I1Q3VroNlxghJC1ncXIqwMazuTuh0INmhtKctSPfZsOOd3Y=
X-Received: by 2002:a05:6214:8319:10b0:924:9ba9:88e5 with SMTP id 6a1803df08f44-9249d02b978mr189775686d6.22.1798351963504;
        Sat, 26 Dec 2026 22:12:43 -0800 (PST)
Received: from Darkbattle (pool-98-116-248-70.nycmny.fios.verizon.net. [98.116.248.70])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9265863599fsm88958596d6.38.2026.12.26.22.12.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 22:12:43 -0800 (PST)
From: Ayman Bagabas <ayman.bagabas@gmail.com>
To: git@vger.kernel.org
Cc: Ayman Bagabas <ayman.bagabas@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Taylor Blau <me@ttaylorr.com>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>
Subject: [PATCH 1/2] chunk-format: pass hash algo to read_table_of_contents()
Date: Sun, 27 Dec 2026 01:12:07 -0500
Message-ID: <20261227061213.2073-2-ayman.bagabas@gmail.com>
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

read_table_of_contents() uses `the_hash_algo` to validate chunk
offsets. Both callers already have the repository's hash algorithm, so
pass it in instead.

Signed-off-by: Ayman Bagabas <ayman.bagabas@gmail.com>
---
 chunk-format.c | 3 ++-
 chunk-format.h | 1 +
 commit-graph.c | 2 +-
 midx.c         | 2 +-
 4 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/chunk-format.c b/chunk-format.c
index 51b5a2c959a1..f657fc4b56fc 100644
--- a/chunk-format.c
+++ b/chunk-format.c
@@ -102,6 +102,7 @@ int write_chunkfile(struct chunkfile *cf, void *data)
 }
 
 int read_table_of_contents(struct chunkfile *cf,
+			   const struct git_hash_algo *algop,
 			   const unsigned char *mfile,
 			   size_t mfile_size,
 			   uint64_t toc_offset,
@@ -134,7 +135,7 @@ int read_table_of_contents(struct chunkfile *cf,
 		next_chunk_offset = get_be64(table_of_contents + 4);
 
 		if (next_chunk_offset < chunk_offset ||
-		    next_chunk_offset > mfile_size - the_hash_algo->rawsz) {
+		    next_chunk_offset > mfile_size - algop->rawsz) {
 			error(_("improper chunk offset(s) %"PRIx64" and %"PRIx64""),
 			      chunk_offset, next_chunk_offset);
 			return -1;
diff --git a/chunk-format.h b/chunk-format.h
index 212a0a6af183..3b6ed9e205c8 100644
--- a/chunk-format.h
+++ b/chunk-format.h
@@ -33,6 +33,7 @@ void add_chunk(struct chunkfile *cf,
 int write_chunkfile(struct chunkfile *cf, void *data);
 
 int read_table_of_contents(struct chunkfile *cf,
+			   const struct git_hash_algo *algop,
 			   const unsigned char *mfile,
 			   size_t mfile_size,
 			   uint64_t toc_offset,
diff --git a/commit-graph.c b/commit-graph.c
index da65cd3deb91..9e2223865ce6 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -432,7 +432,7 @@ struct commit_graph *commit_graph_parse(struct repository *r,
 
 	cf = init_chunkfile(NULL);
 
-	if (read_table_of_contents(cf, graph->data, graph_size,
+	if (read_table_of_contents(cf, r->hash_algo, graph->data, graph_size,
 				   GRAPH_HEADER_SIZE, graph->num_chunks, 1))
 		goto free_and_return;
 
diff --git a/midx.c b/midx.c
index 2d4feeeadeba..e995d337d6fa 100644
--- a/midx.c
+++ b/midx.c
@@ -169,7 +169,7 @@ static struct multi_pack_index *load_multi_pack_index_one(struct odb_source_pack
 
 	cf = init_chunkfile(NULL);
 
-	if (read_table_of_contents(cf, m->data, midx_size,
+	if (read_table_of_contents(cf, r->hash_algo, m->data, midx_size,
 				   MIDX_HEADER_SIZE, m->num_chunks,
 				   MIDX_CHUNK_ALIGNMENT))
 		goto cleanup_fail;
-- 
2.54.0.windows.1

