Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000805;
	b=g6DmGpm8gHiy9MD9JyeXzLn1BcmCu/mgakgf7i8QstO02AycIWqDb3YevG5kq4ivWltw
	 QQN0trbVW6rKrBuF1HeXLGD+Q+s2L3is/cIQX2cxZyqtnSLRpmUCdcxgCYFgH7AW/IvSk
	 wzmy8mQEkbxRtlViDtUaFYvl2lJvBhJawUXMeKJcR4zG1djG9bdQXhnpI6HkUkCZ8GHFC
	 kP0EkvqKfnNB01+toUFDRbS7zcFtgbBapsj8mG/YZ7LbhTEpeqsMWq4cICFhsZ4dznTRF
	 6yIZD13mhLq1QZCkGStLF86tAXc7fvMfUnsUlBGPUWMNvBrezILDvkP+RFF224MSntQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ro2KseKHyuHroYi4vl9qZ8APJdCztPYayijrRWd5K/o=;
	b=riF0F+gCY0n6gcSXi/RonXX4td57HLbSlMIIRB+OrU6Fo/0xjEvJN4VK4S3amYStCRwp
	 XZzI60T7RujQaCzGHF3Ill03uw0HeODw/aE3AIphST56ulKqy1Vh7pI9CDXZo9VPJyudj
	 uPZo8aYGvVapPCW6tEygYQLBoFJq3vnE9qFZllESOJg+ADqD7bUBFWf0mdS9PzJtOylwC
	 rOAob/voaQoyhw0E2u1+fpMAcRVLhv+TPbvIGPUKEkI3kKrv8p4ZTpIawK3geQfICbB3L
	 zMFVsIjjL1/alybEFXV1PPigW9s3ZjyfnF4yGOzwvTdVOomk0JrdLoE5SwTkQNwTdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DrWkztc2;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4842606A6B5
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4842606A6B5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DrWkztc2
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bc2ca6bc6eso4233825e9.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000803; x=1797605603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ro2KseKHyuHroYi4vl9qZ8APJdCztPYayijrRWd5K/o=;
        b=DrWkztc23PetXyRGtXQIz+VVDSP4dJB13mK0ElGCC/VBMkn0U/CnyQ5s6SJmlYNJF2
         sD+u+BTYoPJU2ETU2FjJOuMxTrit5edK8PUlKealD71eLf0H+NfdfBva6wEJoW0x8YPp
         SG5uginIUeTQjQmsS1GeumJkRPtJQhhNTD/BPme9nW74Xl+mLiPX+OZzIJZ8HkortzmM
         2Dl2bIPFR076CMZGWo5gSnNneKUYuO616C5h0+7h4WNmi3GQkSLduvGc8nfa/SRbEmZM
         LP9//U1SWjqKCLFeUvguB8RNXYSAppsoprFjLDVw1Y+KsAKSUHYsts9+zBVLdJdPk5Tk
         G4DA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000803; x=1797605603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ro2KseKHyuHroYi4vl9qZ8APJdCztPYayijrRWd5K/o=;
        b=XdcTTCMob8mDFBUXWStEIg+Fg0v4rOmo7RUOFHCOXu0rGKnUls6cXujamReRSQ5mSh
         QbWPxacbmWCz6BD/ONok/HT304kH/iXUc5ZzuUBxP164SDt/zSuOICQxP0S47YAQDzMr
         h9d3W/fa1h/DlWGHERA2kscbHeBILR6rcZkKTAbjcyK/7s5DIyJledr+eajklWOoM6ZC
         qzESO8KAnEsYACc5BpNkBkFlyFU0i/kjWuvumuByKlWu5iKbLDO7Ku7c71pJX9XA47Rd
         CU/L+3rX0t9xLYvXk1sFblm3il/iQDe+69DwZ6SE39ENACxtf+kNfiUQgnUq8uXwplYG
         2Jxw==
X-Gm-Message-State: APuU4Z9diZ8NBy6P9tK3QP+HhL8jVZ6i+F9nLzoF2k59BGzGcq6+8Z1r
	QWh+j8aQvZIPeDMtV2Z6Vdc0ADQCdtZ6oZNYPDfpz4Zamc/0tlu9SOOj7SVHfw==
X-Gm-Gg: AZFdTZdkFmqwA6GuawIuINwq6It3moMsrj0g396f6xWLCNOMVApZVmQ8A/82I6o4wkt
	kpP2TrFRElGafZroBrrzQt/+rOkFCcPWpevtEL5/p8+851KGShlOybYYdmA+u64bGUnScN2TFnD
	l33bb1v8i7EbcShFVUNLRl9ST+vMN2gJlL9qgTBOtc0pDF102Jk5GN2rnf9modmFtPj/5M5/nAs
	XJwzk8iJTwhkjZ5uL6vTZLGCJcmS0KVotJiXEwZJZ+83vfCbr/i2Ac8RPOvRfIQ6wqP6JpYpeYi
	HofiI/12nNRUsjgn932sInUvaKd7Bx6dyICNZG0scaMMtCGEoywpV6VPlOQtoEdki9Z3eNzzlfh
	1Q/sTpg4OXdxkrS2lpNL76vUhYf7tLXLRYrl6BQLxKsMupPNF0p+nnKoTkSnY9ywD4D4CFNeti5
	/k+S5fmhJvaDA5bbGOeUi+xINjj4xqn81iApBwToo+5ylGC8BWvC5+jYB0WJwo+3eQeHb2+urXj
	FR4K7o7+q+o3FU8gkRsoCi7hMoZH3OOstd3wKdQ8DUrrjnJPPsFGOBzaV9Y7XTb4lL5lDe8sgH+
	vQMUMtSboQL9TY94qrtXOcwFJnXSu530Q1YY/p+F2gnhrthbH8p4h/kwL3cxTN9+Q46vNnMzw55
	bfY8dpCoTGs+FRoDJOV//VJM7Wfm5FizZEWdkfN8B/8ApBBiAR4V4BK0AZdUe/4h08zfZQ6LwED
	Zxnymj16nob0/txJ3oiLebEExVQOQEEZJEwLyTDVE=
X-Received: by 2002:a05:600c:c16e:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc2c7a9cd1mr34439895e9.2.1797000802795;
        Fri, 11 Dec 2026 06:53:22 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:22 -0800 (PST)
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
Subject: [PATCH v3 05/10] loose: move adding mappings to "odb/source-loose.c"
Date: Fri, 11 Dec 2026 15:53:07 +0100
Message-ID: <20261211145301.1583113-17-christian.couder@gmail.com>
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

repo_add_loose_object_map() in "loose.c" adds a mapping between an
object ID and its compatibility object ID to the loose object map and
to the cache of a `struct odb_source_loose`, and then appends it to the
"loose-object-idx" file of that source.

This is not about the loose object map itself, but about how a loose
source uses it. Now that "loose.c" provides loose_object_map_add() and
loose_object_map_append() which work on a `struct loose_object_map` and
on a file path respectively, let's replace repo_add_loose_object_map()
with a new static loose_add_oid_map() function in "odb/source-loose.c",
and let's move write_one_object() there too.

loose_add_oid_map() checks that the map of the source is allocated
instead of calling should_use_loose_object_map(), which is static in
"loose.c". This is equivalent, as the map is only allocated by
loose_object_map_load() when should_use_loose_object_map() is true,
and loose_object_map_load() is called when the source is created.

Based-on-patch-by: brian m. carlson <sandals@crustytoothpaste.net>
Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c            | 27 ---------------------------
 loose.h            |  3 ---
 odb/source-loose.c | 33 +++++++++++++++++++++++++++++++--
 3 files changed, 31 insertions(+), 32 deletions(-)

diff --git a/loose.c b/loose.c
index fc71082d2c..1f40eb4aa4 100644
--- a/loose.c
+++ b/loose.c
@@ -243,33 +243,6 @@ int loose_object_map_append(struct repository *repo, const char *path,
 	return -1;
 }
 
-static int write_one_object(struct odb_source_loose *loose,
-			    const struct object_id *oid,
-			    const struct object_id *compat_oid)
-{
-	char *path = xstrfmt("%s/loose-object-idx", loose->base.path);
-	int ret = loose_object_map_append(loose->base.odb->repo, path,
-					  oid, compat_oid);
-
-	free(path);
-	return ret;
-}
-
-int repo_add_loose_object_map(struct odb_source_loose *loose,
-			      const struct object_id *oid,
-			      const struct object_id *compat_oid)
-{
-	int inserted = 0;
-
-	if (!should_use_loose_object_map(loose->base.odb->repo))
-		return 0;
-
-	inserted = insert_loose_map(loose->map, loose->cache, oid, compat_oid);
-	if (inserted)
-		return write_one_object(loose, oid, compat_oid);
-	return 0;
-}
-
 int repo_loose_object_map_oid(struct repository *repo,
 			      const struct object_id *src,
 			      const struct git_hash_algo *to,
diff --git a/loose.h b/loose.h
index 3823103a97..70e1487094 100644
--- a/loose.h
+++ b/loose.h
@@ -55,9 +55,6 @@ int repo_loose_object_map_oid(struct repository *repo,
 			      const struct object_id *src,
 			      const struct git_hash_algo *dest_algo,
 			      struct object_id *dest);
-int repo_add_loose_object_map(struct odb_source_loose *loose,
-			      const struct object_id *oid,
-			      const struct object_id *compat_oid);
 int repo_read_loose_object_map(struct repository *repo);
 
 /*
diff --git a/odb/source-loose.c b/odb/source-loose.c
index e6d908229b..111e7c877e 100644
--- a/odb/source-loose.c
+++ b/odb/source-loose.c
@@ -843,6 +843,35 @@ static int write_loose_object(struct odb_source_loose *loose,
 	return 0;
 }
 
+static int write_one_object(struct odb_source_loose *loose,
+			    const struct object_id *oid,
+			    const struct object_id *compat_oid)
+{
+	char *path = xstrfmt("%s/loose-object-idx", loose->base.path);
+	int ret = loose_object_map_append(loose->base.odb->repo, path,
+					  oid, compat_oid);
+
+	free(path);
+	return ret;
+}
+
+static int loose_add_oid_map(struct odb_source_loose *loose,
+			     const struct object_id *oid,
+			     const struct object_id *compat_oid)
+{
+	/* The map is only allocated when a compatibility algorithm is in use. */
+	if (!loose->map)
+		return 0;
+
+	if (!loose_object_map_add(loose->map, oid, compat_oid))
+		return 0;
+
+	if (loose->cache)
+		oidtree_insert(loose->cache, compat_oid, NULL);
+
+	return write_one_object(loose, oid, compat_oid);
+}
+
 static int odb_source_loose_write_object(struct odb_source *source,
 					 const void *buf, size_t len,
 					 enum object_type type,
@@ -861,7 +890,7 @@ static int odb_source_loose_write_object(struct odb_source *source,
 		return -1;
 
 	if (compat_oid)
-		return repo_add_loose_object_map(loose, oid, compat_oid);
+		return loose_add_oid_map(loose, oid, compat_oid);
 
 	return 0;
 }
@@ -985,7 +1014,7 @@ static int odb_source_loose_write_object_stream(struct odb_source *source,
 	loose_cache_mark_seen(loose, oid);
 
 	if (compat)
-		err = repo_add_loose_object_map(loose, oid, &compat_oid);
+		err = loose_add_oid_map(loose, oid, &compat_oid);
 
 cleanup:
 	strbuf_release(&tmp_file);
-- 
2.56.0

