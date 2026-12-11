Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000809;
	b=swYxoGpkYAxs0+OzyLugHK2xe6KnczZCQsQNqgqts2HkRjaTrKhk2SVy5gPy6YOj/BXV
	 AcZ3TxVLoUC5Px3NfXrRf4f1mLvZJTz0UdyohqIq4EIEdJQYS3No+8EpM/heHwxiHz2Ho
	 aIL1eNvkKoRVVGnjOiih9pubK8+TjNLkIYhcj4fVo5kENHgfGLP42dFrxHssql6Y7WVTX
	 T1QtmhR1dMhKLY/2QN4xil/vzuh4g+1qQxuwUMfqgur4Oy33/mCmNjfVzOBB7OPtlReas
	 X8PDXDQLZc/hExJDwMHLFXMUTb3MdCRRw6GlHoSIjx4TdYiCzLyC4QdOTYXzp2KIFRA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000809;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=T5s0BRCTbDXuFvkMXJmK9g5YewolpFpBoZFwH9OARd4=;
	b=H4G5hmazDvQnhz9O/zqg7MaRuuJU8XzH5x2Ifeu1KsS3nqdsUBLZzqsiG13YPEcJlMZr
	 YjuS1EMF85xgAZ4FJhuymKFqpI3pTDHbBwPkX1q+B/qL3cMWQfIW95RzWsdDzjKezG97K
	 n1urUapXDtIl/4N+ZXZJdMZ4/EbNVnKrLRF45stW2FV/XKZgzUyWex/RshH0FL/OMpkck
	 JN/bWhPH5O8JaAQ/SsD8c347i1NyhMUaWWs+cHinPDNWZC8X93ERGS3/zgKjmatMTnHxt
	 L18WHf6tel3KybeGqI5A//oyqXLV41v8AqLwTHrevPHcRnsaCwxPhSMDugFTrV0f0dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6+sfG3O;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 148D860A2609
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 148D860A2609
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r6+sfG3O
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bb5b8ef642so10233625e9.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000807; x=1797605607; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T5s0BRCTbDXuFvkMXJmK9g5YewolpFpBoZFwH9OARd4=;
        b=r6+sfG3OJrKifYq15abyh1MIh8GnQ6UZoScVwQpr7+Qa6RuEbMb85FAAvmfpVtVCAM
         CbykyBhEVLoMt0cUNffF9cWkRrnFtbImVr006qOjygjti6XjbESsPMgjEbBNYzB4DUXS
         bRlosPQ3sUuGbmCNRr8TR734/zg14+ouNThEG17kjkFgbR88z4k50u3LLnhgl+tz/rGW
         RaW8etl8FbJe5GbgV0gBBQIZJtm7JZ6HHjFM1YhDw18xWrGXFrejgZtlpuBmpnAfZgng
         U/VGjQJOoTk53oOQQuPzYSzAlE3ebS1vxWA9+ArgxiU+AdyVzeGFItTifS98+XdYrEau
         vWIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000807; x=1797605607;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=T5s0BRCTbDXuFvkMXJmK9g5YewolpFpBoZFwH9OARd4=;
        b=CmRNys7km2Z7ZyF6zxYcFCP5AEkxvOoJWrwLihmUvRBX/veXck5Pp0FMnwdu3umPt7
         1flGiZi6ILFpbo4W0rmwaDvMEQncOg9sawmgyn7qCUPXA7yafNoXa/RYnk57Wxt2WdSz
         f9gMet9fre8CeFFmxYnGs94uSW0LZ3mOiffcfru1yf4gqK6Cmsrtrd/UxnkpPvAHCa5O
         s5VcKElAT89fzfyl+khwmhseomAyDorN6dT3hXdKHdvKM4FlhxLfUPeNBNi/K2ogZ2+E
         q10kootwSz42wlWLGDlfbxPDobLPZa2Nm4o9vPxyE2AOLZVoJb+oRwAHzr9G62MDOztS
         81yA==
X-Gm-Message-State: APuU4Z/U4m4e2tsoozFG/z2PcwMXZSjBmKZkOIxc20GzLNowD3vqo42l
	YTZRi6uMjDElH9wCrW0JB/uyEI9xcDIbpcyDyHR3Pu2O7U+o5gT4NAakiuqaOg==
X-Gm-Gg: AZFdTZeXxuszVh3yASSWzCAdDVNwKXG6+YCEyPbMfWWGjc7+K2hsbtCe+uuto4YYDxL
	o+B989KpuXNLWw8QHGB9eXaS6PPNpKxsUxQBM1DG7Zg1jhHTmYS6UDvn3qrzC+xp37SdllvMhiH
	EgpM0OCbfTkn6V1uPT5BzyP9R9TsC6QaOdqi4ktDPGWzjXHii9BkpkswpUXQ8EicmL17vhKFFEY
	B/FRWxBoLAC0em8KsfdlVxuyQNutdc3/CA0BRFZxggrt7dl49k7GnikzlM9d+klNNu9WLBmXCcb
	NrY1+8LAAwHi3E4OaJ2Kftg41zXaxPiJRqoQ/GKc/qrgrS3SPIgsPcrNlhRd15+7tauPmDqNljz
	CgxKZ/mxkSySZF/77PtVtG9eFcUCCgRrEkvNsvQmKVeBku6ZRHNRH7tcnpkpVE/BRQSEblIljMw
	5i2FGb/dv8mg3q8tad0MojjRmETyYIMlyO/u6lSUDxRIzFzjy8WRc2FT/hRng+t+effTz1jW0eX
	1WVl6FVUfaHV1M/BYB05AjSEOWcGhv3hl8RK1ifK8rewsbBpnYT3hKtaMGHBlDu3gvAHlIVbCns
	RaWySmlt052NLimKJ682NvTVeL1mfLhm+vmr40UBlA0uoYjMoNg2/g1WXR4k3//UKN9HuEi2418
	H+nxtLiwuSGzsBIPB8/A6Bs3LmjdQnJ20spJtOOVvPJJtJfFCACIySECEnmWy3tX9PhXqiMgTQC
	ZCQVIkv+6EO41/Z542H47fjzSLgIu6+JsxoEohQuc=
X-Received: by 2002:a05:600c:1384:b0:4a3:12fb:1ef1 with SMTP id 5b1f17b1804b1-4bc27a40508mr54694605e9.29.1797000807387;
        Fri, 11 Dec 2026 06:53:27 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:26 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>,
	Patrick Steinhardt <ps@pks.im>,
	Elijah Newren <newren@gmail.com>,
	Jeff King <peff@peff.net>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Ben Knoble <ben.knoble@gmail.com>,
	Kaartic Sivaraam <kaartic.sivaraam@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 09/10] loose: export loose_object_map_read()
Date: Fri, 11 Dec 2026 15:53:11 +0100
Message-ID: <20261211145301.1583113-21-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261211145301.1583113-12-christian.couder@gmail.com>
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261211145301.1583113-12-christian.couder@gmail.com>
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

loose_object_map_read() reads a "loose-object-idx" file at a given
path and adds the mappings it contains to a `struct loose_object_map`,
and optionally the compatibility object IDs to a `struct oidtree`
cache. It doesn't need a loose source, so it could be used outside of
"loose.c", for example by the code loading the loose object map of a
loose source.

As we are going to move such code to "odb/source-loose.c" in the next
commit, let's export loose_object_map_read(), and let's document it.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c |  6 +++---
 loose.h | 13 +++++++++++++
 2 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/loose.c b/loose.c
index 351bed5d09..9e99b2f4f6 100644
--- a/loose.c
+++ b/loose.c
@@ -65,9 +65,9 @@ static int insert_loose_map(struct loose_object_map *map,
 	return inserted;
 }
 
-static int loose_object_map_read(struct loose_object_map *map,
-				 const char *path,
-				 struct oidtree *cache)
+int loose_object_map_read(struct loose_object_map *map,
+			  const char *path,
+			  struct oidtree *cache)
 {
 	struct strbuf buf = STRBUF_INIT;
 	FILE *fp;
diff --git a/loose.h b/loose.h
index e0c7403e0e..4b9cb4de71 100644
--- a/loose.h
+++ b/loose.h
@@ -3,6 +3,7 @@
 
 #include "khash.h"
 
+struct oidtree;
 struct repository;
 struct odb_source_loose;
 
@@ -17,6 +18,18 @@ void loose_object_map_init(struct loose_object_map **map,
 			   const struct git_hash_algo *storage_algo,
 			   const struct git_hash_algo *compat_algo);
 void loose_object_map_clear(struct loose_object_map **map);
+
+/*
+ * Read the loose object index file at `path` and add the mappings it
+ * contains to `map`. If `cache` is not NULL, the compatibility object
+ * IDs of the newly added mappings are also inserted into it.
+ *
+ * A missing file is not an error. Returns 0 on success, -1 on error.
+ */
+int loose_object_map_read(struct loose_object_map *map,
+			  const char *path,
+			  struct oidtree *cache);
+
 int loose_object_map_load(struct odb_source_loose *loose);
 
 /*
-- 
2.56.0

