Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798654799;
	b=yuGXVXj6lzSDE/iJ/O1DGWeZujsgGX6KHjG+NC7UEY0BCpELzVtqoApi+/dQ8D211nU1
	 Yiko7V3UMc2elTSI+V5h14o26pW+IEH3mIw2wA1m46/8HK0g2dV7vlA2ySGNg0Lj1Wu6P
	 Xev98xQlBTo5R36WCLcizbRrDJ8Vx+NpopKC3JrgcCaAf64dr8S+DbZ8K8Vzx+swCdgOj
	 j84sWSnxP76+e5aAkJx1psd2chajtZy3nOi78YerCpjwIcSZYjhiyFniaYGybdRZ4diPv
	 Z0HuHQNGIFrTJyqL7tM8COAhi4irR4sx4SgxoEbJEjKDkh/LvoQgEOIJK7as0g1lfsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654799;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=MzbJGwE1BLayz4J6VXSBTLXodUuCcxaEGDkuZsZ/NZM=;
	b=zhD827V/d+ebRGs1hme1sm7E9NKx+bI3iLnwgPj9QBkBNkjdttLfOpk3mC6Fs+gxaHKT
	 0/VsyABEGp8hvfLugxoua3k+kyGK/Jouc8FjnqPUn3FRczBdVHmRT923owg/SXGBu+Hoz
	 8kjT4c9tA1tn7WwhotNHhHQJ6dt3jqisw8VJMz2nifKKfZa7TyYq0vs0eu7yIR21NcF1W
	 CNk5OoMNldau0TZLIEopG2f97wP4FXzn6nBKDt0e0jCh1ybDkZcM7+nUugFSNfec4AZXP
	 us4l0J5h4M2FWraRzEO0iDt/WJGuKgykeMpBO9JiBuL0u+lxiv+OIvoQ+spy6SPPVng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiKQD8+l;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91A14606A683
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 18:19:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91A14606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HiKQD8+l
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3bc1dd0b316so2608281a91.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 10:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798654798; x=1799259598; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MzbJGwE1BLayz4J6VXSBTLXodUuCcxaEGDkuZsZ/NZM=;
        b=HiKQD8+ljElz4sTYznzdwRqDdJRLEkIQIccSqo2tAP3jHNbW5ADpCgBzrW9zRB3HB2
         /fRRV3f53RhOUAPhMNxNrGo2DiZ/iQATr/d7rNOwCtaWyjL2jN6EqI6u1Sjr96+gyefM
         lL9YOdjGhLpsHh2g75a/wRrx4LELT3kivN0PlrXxZwz5vGZAXA88KdMNngxBPOfDSpRf
         GicZcaefPXoFEaLyPiipXCd2/lCiCj+0yZj/kzp3CgikmzMAt/1QetflXhCsb1V+MRPB
         5bXqku7IwqiMc9Hj0+o27pQYVvHQOEwz6Ztd4OHuKS4bjQaBeXM9bMQOv9+4kTYh0Loq
         dLLQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798654798; x=1799259598;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MzbJGwE1BLayz4J6VXSBTLXodUuCcxaEGDkuZsZ/NZM=;
        b=2FY4RGyToAQFBkwcAt2+xT7/GtGHEU8ANwYMY6877BdDP1aEoCxw8s+PprjJQ8wkWA
         orapx8OIDwxRDKe/p9pGe7iqZQ7Sf947uOAbDpHtL1cvR2KenQ0emOaXUs/WkK4e6ucY
         +0rv/WgPXzeptRJ/6EqvuiSwUVLhxKFJ5NHon2HKCanOzuODCGSRatZAf1zKcx2rhOX1
         iWpYVZdxaYvRqjFxqyNR8aMKje9GHG93kRMYhVCFxCFsrtx5erk0dyX3vRqPT/WtBeTh
         cpzzhIANhvn8YaHgorR2uQuoFu4llmvRKWHpZ7FJnM10IZHioGOXDs+nzRIYbp9MP6aZ
         /rbg==
X-Gm-Message-State: AB4q+uGt8oaDITWkVO/BSNu1nU0R1DBxyQaYK5A5yJLtz4eAhdwqw7dA
	zvvy21xn4qSKA3BERyNmtzjgDSBPzXA1fbMDmAZZTiPTp7B3f6DwdvHkY3MZKg==
X-Gm-Gg: AZFdTZf+pxfwKfv7OnVUQXpmhwM8gqmAJN0TNhDsozROt0iuA4EHLOrKQib9C7xXi1A
	HWpPIRy/4MjpW+9yQXLgTO2drMrUUoSZkovcjHnYbFKQgDs6Xxax8PpblH1WYEpCtp3FdD60FKd
	BsJcO7ESdvRGoOVDM5bga6dxclEhlryaM2PoymQCvWLwjsgTmbRn02P2zc/W4BZ20p0ndAdKTpf
	u5I1K+0F+G9tf/+w5J+McszLo6S7+DM0pMEtquigK3PLjSkh7yBx+Vj4XeycXTj3pleeC8dx3qp
	/rEkoSZm1Kxnfx4YGdrMT2hXDZZLIvz08KSpLFKj52fMb9A7a7uylvKvj7SZZxeWQDVxUKUeJgW
	trBb8t62+t9Aga3zQ9SyoOOEKxpCQhy76ShLNyroiOrvSNV6KfRnnk/Z72n+YlmuC5dXcGiqvnr
	9wF6rnKFpWCZLGAy0WveUSwh02aUDk4Di6X/7R4uunuPopBaQVYJikc35N8e2mVqlxi9pDzC5uW
	plUfVByGhwk5uEf/kjvVI5vhSJE/UGECb6n823Bnom18tLz0l3gRNectsoJTU1eP/P5gMLS4jR7
	wNNE5kAwgUKMmw0CNtl0sanJd6FEbAZjlz47BlwQ/xGH32Eh5ohGkQ==
X-Received: by 2002:a17:90b:1dcd:b0:3b9:6a50:d4c9 with SMTP id 98e67ed59e1d1-3bbbb4c6d7amr20091928a91.47.1798654797841;
        Wed, 30 Dec 2026 10:19:57 -0800 (PST)
Received: from [127.0.0.1] ([20.120.164.96])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb9190443dsm52078275a91.3.2026.12.30.10.19.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 10:19:57 -0800 (PST)
Message-Id: <da85779643e27199e86e15cf45041fad692d1f3d.1798654795.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
References: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
	<pull.2403.v2.git.1798654795.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 18:19:52 +0000
Subject: [PATCH v2 1/4] hashmap: add memhash_cont()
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
Cc: Silvio Ney <sneycampos@gmail.com>,
    Silvio Ney <sneycampos@gmail.com>

From: Silvio Ney <sneycampos@gmail.com>

Add memhash_cont() alongside the existing memihash_cont() so callers
hashing paths across directory boundaries or base/entry pairs can
continue a case-sensitive FNV-1 hash incrementally without re-hashing
or copying into a temporary buffer.

Implement memhash() in terms of memhash_cont() and add a unit test in
u-hashmap.c.

Signed-off-by: Silvio Ney <sneycampos@gmail.com>
---
 hashmap.c                | 11 ++++++++---
 hashmap.h                |  3 ++-
 t/unit-tests/u-hashmap.c | 12 ++++++++++++
 3 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/hashmap.c b/hashmap.c
index 3b5d6f14bc..61619761ff 100644
--- a/hashmap.c
+++ b/hashmap.c
@@ -26,10 +26,10 @@ unsigned int strihash(const char *str)
 	return hash;
 }
 
-unsigned int memhash(const void *buf, size_t len)
+unsigned int memhash_cont(unsigned int hash_seed, const void *buf, size_t len)
 {
-	unsigned int hash = FNV32_BASE;
-	unsigned char *ucbuf = (unsigned char *) buf;
+	unsigned int hash = hash_seed;
+	const unsigned char *ucbuf = buf;
 	while (len--) {
 		unsigned int c = *ucbuf++;
 		hash = (hash * FNV32_PRIME) ^ c;
@@ -37,6 +37,11 @@ unsigned int memhash(const void *buf, size_t len)
 	return hash;
 }
 
+unsigned int memhash(const void *buf, size_t len)
+{
+	return memhash_cont(FNV32_BASE, buf, len);
+}
+
 unsigned int memihash(const void *buf, size_t len)
 {
 	unsigned int hash = FNV32_BASE;
diff --git a/hashmap.h b/hashmap.h
index c8216e47bb..dd974e6205 100644
--- a/hashmap.h
+++ b/hashmap.h
@@ -109,12 +109,13 @@
  * `strhash` and `strihash` take 0-terminated strings, while `memhash` and
  * `memihash` operate on arbitrary-length memory.
  * `strihash` and `memihash` are case insensitive versions.
- * `memihash_cont` is a variant of `memihash` that allows a computation to be
+ * `memhash_cont` and `memihash_cont` allow a hash computation to be
  * continued with another chunk of data.
  */
 unsigned int strhash(const char *buf);
 unsigned int strihash(const char *buf);
 unsigned int memhash(const void *buf, size_t len);
+unsigned int memhash_cont(unsigned int hash_seed, const void *buf, size_t len);
 unsigned int memihash(const void *buf, size_t len);
 unsigned int memihash_cont(unsigned int hash_seed, const void *buf, size_t len);
 
diff --git a/t/unit-tests/u-hashmap.c b/t/unit-tests/u-hashmap.c
index eb80aa1348..783400af5d 100644
--- a/t/unit-tests/u-hashmap.c
+++ b/t/unit-tests/u-hashmap.c
@@ -357,3 +357,15 @@ void test_hashmap__alloc_case_insensitive(void)
 {
 	setup(t_alloc, 1);
 }
+
+void test_hashmap__memhash_cont(void)
+{
+	const char *s = "dir/sub/file.txt";
+	unsigned int full = memhash(s, strlen(s));
+	unsigned int part = memhash(s, 4);
+
+	part = memhash_cont(part, s + 4, 4);
+	part = memhash_cont(part, s + 8, strlen(s) - 8);
+	cl_assert_equal_u(part, full);
+	cl_assert_equal_u(memhash_cont(full, "", 0), full);
+}
-- 
gitgitgadget

