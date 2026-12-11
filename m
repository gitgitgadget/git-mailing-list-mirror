Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000808;
	b=Ty8MqNsLa/qLEvHZT4igzrWprKTsk4P31KAOJ/qGZoZLANqk3oObEmVmDuCP2k3twF3e
	 QrammFq0JDinNzdpquS2FFuurG8QWJn74nft4SUs0hSwLyb79q+GADVxkmVJXkjqe0Z2d
	 OCVw6KWy4wL6RenguFhc4ozo+FTTgRf5Vy8IrI8w5F9WbQUjP9EYCIv+FgE1AUD/1JJ9I
	 czWLrbsAeJRUTcycjXZjjKqqHJSFka5/A41JYjfIdaj21G2cI351ActAQFsRA0XfqINbI
	 pnCYL4PZQDbP3TBsC8j0ilQkUF8noEfH4naGMutBuFqVUFjl9PblmRbNuZbkHb/wcpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000808;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=j4gAcc/1wf0MP/dFbJ2KPU9iqz+83JbCsPG4Jn7xrJo=;
	b=WCB1LDAy6S3dcwLoPudEY/vJQMzYSkeszZ7crj9oxh5d1WPwNVzyhfr9qxgcOq+1NZEU
	 kmDmFG5TfeOWZGyFnNJkpL3wTa7w3FLaGZ8A0wjeaw34ZuLPK8Z1bTYJrqtuavr2waqCP
	 WLjwIceOQL7qR7GLWoiL8l5ibMVg4K42xBVnmi8YxAR+HqqSSw0KjpuYr21co2JCUqTPd
	 vYAUW2YwCXkdwO9XPpZJzp02PKcEUGqIEoh3NkTIWU6qsf0+drLeRF+VTBjzaP1cV7nIs
	 YkmFDhmaIlreDSC0130XfNXw5gPoxyZTL6kzHkuoSVZzXI+BM4K/oK/4RCHEs4y68cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUaTbc6T;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCF8960A2608
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCF8960A2608
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FUaTbc6T
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so10234615e9.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000806; x=1797605606; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=j4gAcc/1wf0MP/dFbJ2KPU9iqz+83JbCsPG4Jn7xrJo=;
        b=FUaTbc6Tk1an07/RZPj0rZSkiZ/CxFtwvDup8l0UnfYRo7vfe/kKJLRgopau1n6LaT
         4BoUHOTS4DS0jZuJpRm8UeZ97jYy8wVJcJLPknJ7ncY16ti+yjFjhFpB1drxRIjKLI4/
         BEiTZ/UQK4ktoPPlj8iTynwb23U6sCeQH/mHlPGIMqBLSuvGhSRImUxeezXkPSNAG2rt
         BqxwMnwF0sUOPEx0oGG+dlYJUQZU5LnrR/GLxNsnGIJ4ZxNDaS+h4bbXxRmAKsz/OKFh
         +PDCs0dkBi16Vsv0kzHx5RG1tlpOiZ/ZYtEtv3O0jyi6QXAEjzLmmJ0VRB351p6rP1yv
         52Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000806; x=1797605606;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=j4gAcc/1wf0MP/dFbJ2KPU9iqz+83JbCsPG4Jn7xrJo=;
        b=UfMvwoyR+xFq5FiTWHEZRKybFAe2Z2P6eB2yvECFSmrxG8VWlaes7CQYGkMiW55EG8
         KAVSXao6XWtLgRLth/IvME7/NcQjNF/IJAlJHzGs1OH+apBhExNWvZz9lX+2revmCIve
         jxtd9gT/0iah6g6nixa33eCNhdPWSA3pu0CcgNtfb/9yhCoPWWC9dxubhNRoGZlrteJ4
         3yQOiY0ZXahF/B7AQLp0N2H7pv9DXBgXhBe67qCYgFqrqumQnyN3GnnWw80erHLpV9EU
         1o57ZXwxh2JgToqza3g06djn20To9v2AReGdmctfKT9msQeaZOx6P1Zu7MQQ8hNocW1q
         Coig==
X-Gm-Message-State: APuU4Z8vUEg/SHOF5/QOe4pA8ug0OC1eTIt4zKp/2l320iAgzsJC/Z/i
	z5zjt+neTz5K/gakN3u1iGU2J2Td076e3h5Gd5Z6E5dL5p07uc6ukqCq5eIm8A==
X-Gm-Gg: AZFdTZdOcnod+floTraN8Ulk610KSXtq14V56bi89DePCv3Ar5akblff7xyPAmnCvJ9
	icsNEN2BU4MiN1g+vN4UW0sB5d3iHgssjm1tR7ah6E5JCmSLQ6tR83T4Ird7r41KOi0b7zvzbTG
	F35L+kIigFbiWAfWmvVAcP+ooKB8Ba0hCg3c0QIek5X5VQC8Kkt/x0UVdzAkZ9bA0mlvJQpBQ6O
	ikY/Z2xub4KdJwg1dPnDRzCbwNBZj6D2Cvfs3AuCWuMJ2pKFop0Wr4Xkwyrl5htDddbsz20ZQlC
	7jkbVbz5KbMgtWo21tEK/3jw/AF8uNw3/f1YnC9ccek+2NsxRHhYm7Wwycyt+dGWAYWoSc9p8C1
	U4lldgeTLJziZZnRZaLvO03HhWwUJ6nEFXqe2hBt4Gc373LloquM95IrVupSADlsrpBHfAVh5Oi
	Vt7xTSW999+pTGkpv+2wa+4OSB+ayQFlWXP0zc8FoQCd+uy7UgODYHS0DZ398boMw9WcYSDSnmX
	8qExuQpuxMCpRb+pSPHgw5riw3BsS1E+EsheEYCfVcp1L8+U9U8Tynn5Z2ZCLXoCoy0LieQOAbD
	Nc8CqJwTB94OF6l2qFqhEerj0l1MtyJT60/pU+Tkr8EcB1OpeDySpWlwubkwfXAandQemjC3Adb
	XF14YJBM2np020Mkr4bhVFMpkvZUOJyhj10S4hz2/ZHzaOiCk0JYBMZCa5BSPIunIpqn//W1OmY
	u0viWiw20dDYO6DDlp8ou4wzPmUt7aLkxA4ZvDaYgu
X-Received: by 2002:a05:600c:474a:b0:4bc:2f18:889f with SMTP id 5b1f17b1804b1-4bc2f188900mr29963195e9.6.1797000806343;
        Fri, 11 Dec 2026 06:53:26 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:25 -0800 (PST)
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
Subject: [PATCH v3 08/10] loose: remove now-unused repo-level map functions
Date: Fri, 11 Dec 2026 15:53:10 +0100
Message-ID: <20261211145301.1583113-20-christian.couder@gmail.com>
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

Since the previous commit, repo_oid_to_algop() looks up object ID
mappings using odb_read_oid_map(), so repo_loose_object_map_oid() and
repo_read_loose_object_map() are not used anymore. Reloading the loose
object maps is now done by the "loose" source when it is asked to look
up a mapping with ODB_READ_OID_MAP_RELOAD.

Let's remove these functions.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 loose.c | 28 ----------------------------
 loose.h |  6 ------
 2 files changed, 34 deletions(-)

diff --git a/loose.c b/loose.c
index 1f40eb4aa4..351bed5d09 100644
--- a/loose.c
+++ b/loose.c
@@ -161,18 +161,6 @@ int loose_object_map_add(struct loose_object_map *map,
 		insert_oid_pair(map->to_storage, compat_oid, oid);
 }
 
-int repo_read_loose_object_map(struct repository *repo)
-{
-	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
-
-	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
-		if (loose_object_map_load(dir->loose) < 0)
-			return -1;
-	}
-
-	return 0;
-}
-
 static int loose_object_map_write(const struct loose_object_map *loose_map, int fd)
 {
 	kh_oid_map_t *map = loose_map->to_compat;
@@ -243,22 +231,6 @@ int loose_object_map_append(struct repository *repo, const char *path,
 	return -1;
 }
 
-int repo_loose_object_map_oid(struct repository *repo,
-			      const struct object_id *src,
-			      const struct git_hash_algo *to,
-			      struct object_id *dest)
-{
-	struct odb_source_files *files = odb_source_files_downcast(repo->objects->source);
-
-	for (struct odb_files_dir *dir = files->dirs; dir; dir = dir->next) {
-		if (!dir->loose->map)
-			continue;
-		if (!loose_object_map_lookup(dir->loose->map, src, to, dest))
-			return 0;
-	}
-	return -1;
-}
-
 void loose_object_map_clear(struct loose_object_map **map)
 {
 	struct loose_object_map *m = *map;
diff --git a/loose.h b/loose.h
index 70e1487094..e0c7403e0e 100644
--- a/loose.h
+++ b/loose.h
@@ -51,12 +51,6 @@ int loose_object_map_append(struct repository *repo, const char *path,
 			    const struct object_id *oid,
 			    const struct object_id *compat_oid);
 
-int repo_loose_object_map_oid(struct repository *repo,
-			      const struct object_id *src,
-			      const struct git_hash_algo *dest_algo,
-			      struct object_id *dest);
-int repo_read_loose_object_map(struct repository *repo);
-
 /*
  * Merge the mapping entries of the loose object index at `src` into the one at
  * `dst`. The resulting mapping file is written atomically.
-- 
2.56.0

