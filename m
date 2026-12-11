Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000807;
	b=06CorQZjn7yvhO1yBwuEpsNGj6pouX+/oPFnKrLfgUMM/TAhR6XNkxu0gd3X0uupNOuW
	 bMlF/JpNJ32jXysxeBM2dqk1uHxwywlG9YoEfUkDpbVi7Zg/nXZEDeAxcJmvDd+oTKqZl
	 dR49bDH3vASLQhxY+LHhBC7vQXljfSlzdrd4bvRHkTou0a1rnCX3iQHEHKgMupY/C9F3k
	 dSaPHAXinGCA2EDWX60J3S7J2rPqypIqUm+LmC2WI7SRjNui1NbtsGnfbaPj1uJuPAp4Y
	 l6Ld4BXrG/YhVzmbTjSWa491ju0ElEyHLU9giXtDBUgZFTBbO88RJam8yzTpzzPY4fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000807;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/wbZ79PWOnQj678xYNQwQqE11hCUOEQVbCsTeRshcjM=;
	b=JQkoR6Uqde0duNOXkBAV6vIfZrhm94N7pzLGd+q6KMeCeByDNN5+gr1OgrlCgZ5gE9Lp
	 OVU2KNuP1gYg+nV5hcuxJ4ToV/Xy7JFpLdLH6xXssdN0NWcgRyH/YeAwORwo7WoMRHfNj
	 5t0SrSraS4pf7O32zWS4kCL4BVcn1WidLAINDTbXC8Y8wL1c1hF8x5Pjtno5mzA58wQhJ
	 EPoG4cmLI/5/2KVIOEjhN1Tm31QW18Wr/mallaSjsIRZeJOxWsZ8CtI9LsX/alljybTP5
	 VhfKPE67SUzDaD0UZb/22uKJN5aJevSqSIl3Alo3frKvbtFrwwlYZeFawCjTmo3IezQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X41W9Fji;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A0EF606A682
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A0EF606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=X41W9Fji
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-498f5fa5103so598135f8f.2
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:53:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000805; x=1797605605; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/wbZ79PWOnQj678xYNQwQqE11hCUOEQVbCsTeRshcjM=;
        b=X41W9Fjisto8Xdo5vZcve6KavEumcY5T4fJfK7BQeLpEfJxNF4ra3bxjpmdM1Sn+Xr
         BDXlVRLVLJWSj2ynIiavfeh4GKwhAn4LkfMMzn0kRIjVM7b6/6Zci9/0nIIf5yuX0F/0
         b3gkacyCeuoGXEJytOPDdyblNpqBIw9XStppR2ewmu6O9Re5rHAEPDwOCwh31jH8uZWC
         Tk6ipyVpS0xR5BUgBnmui8bkra/ly8MU77jntPpR/HIG3l2JaKZCozUGQseBwWmcEAzZ
         FnSBRfF8g0gay12a82sbQm5/wJKWk5KCZbblMq+D3QUxGGzedmc7jHzxEADpCdVZU9Vp
         8trA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000805; x=1797605605;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/wbZ79PWOnQj678xYNQwQqE11hCUOEQVbCsTeRshcjM=;
        b=iyt12kHLO+fsjoQU5H17ljR2e6ectyN8Q/Y8wc9lqNlHxu+qi2iIymObaJgLBJpzXx
         s5R6dHgIYdtG6gJcv39+p+S0jUiUZKewaIACXHQZahamAEGeMaIcigk2qDES54nJjDSa
         kr8Lk7EHPjcM6iHq7f+P6Jp2WRIySZyLRmK65LP2ZuyMI3Gbq4djov9zys4hlQru0Yjn
         86O3B/H82UQ7AByuKI3CAwcBBgVRJurq7QpWKWCAsWioVxcYQfu9Omre6o+XoCiwMtDW
         LfRB8eYuG+rectWBH7hA1KJV7bXaRgdJ1GFvT537btn0HejgLuboUXOHziVulgcG/UnD
         pFnA==
X-Gm-Message-State: APuU4Z8ORwlkZ1zg2hc8+tpCg+t6c86ho+rlIRNRmKmwQwD6EfLaP6Nb
	+WJ1Vc119ijqndmdqPNwx7JH/MZlIeJxxA+SoI2hFJSWItYwKaztlSbL5jUXEw==
X-Gm-Gg: AZFdTZe1x+GkVcmHMJAargMtCKK7tO0cFp5FvLO0kD8tECbcRiWe0bKfanFiVP+2zg9
	a237xFeUzQ90Q0ZZHOzFHBxGouE318TH1cQX7Lzs2txN41VuOwVDodbZNXLJyIQINDZWSj2UaM8
	Lh46eZpWaTsGOmYK5yJOCjHW+pLoSQQ/cybDx9ZnDhyQqIMB4ykJYZQV2jzitGvh/tBrIGLJ2KV
	YDMAtbplMN+7dHl2uBpikEuHd2HGI7SpArfcLcxbNv1M+EkqSEMKbKZvWxfSHKC/zsqBJVfa35E
	bhtgMeTeJeyh4Rh3gSVt6iGy93/XBCPaCaw2GQcweZ0i6sLIZyQq4s3mJxzw3sbZsUU6jKzmEjb
	okT5qHKbpst7oYjIM+dpLdwCytYwpoZc0phXRqJX9ewpOycVDMeepLJKOl/wwSHpDAOWoSpqPp7
	ngjKli/EmnOOek5KPYdPjNdaeLN3SzfLigsT00+qK9Jo9YENLW3wXX0KwAp87OBMcWhhwGUPwg6
	fGFFiLk7j1nKaoc4kSNrTAFWvQNbAz8+NVz364ak0ddizV9Bji2Nu/EX4ZQW+kxcdPVnfa+d3r1
	nbeH9+pZaVYYeV6JW/vMXoytsxY7Hi7Vj28w5rBHs9XiXgkXPZCIrU1uy8V3X5Xoya/U1xsH1+h
	39X2M8YPPjltdWT73/T/uh3Qzuz41rifgjgYb9BS32K6k/D76L6hDJyBntt9x7/uQ74lWIQWpMY
	uHblYgKZYedNprqfyGs7OxCVBS1RqiDvL/IBef05g=
X-Received: by 2002:a05:600c:474e:b0:4a3:59c9:a754 with SMTP id 5b1f17b1804b1-4bc27a183f8mr52746245e9.22.1797000805104;
        Fri, 11 Dec 2026 06:53:25 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4a86fcsm55805835e9.10.2026.12.11.06.53.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:53:24 -0800 (PST)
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
Subject: [PATCH v3 07/10] object-file-convert: implement mapping in terms of object DB
Date: Fri, 11 Dec 2026 15:53:09 +0100
Message-ID: <20261211145301.1583113-19-christian.couder@gmail.com>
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

From: "brian m. carlson" <sandals@crustytoothpaste.net>

Now that we have odb_read_oid_map(), let's implement
repo_oid_to_algop() in terms of it.  We still need repo_oid_to_algop()
because it does some cleanup that needs to happen so that our object
database backend need not deal with these issues.

Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 object-file-convert.c | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/object-file-convert.c b/object-file-convert.c
index 63ee18630b..68b2fe29d9 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -7,7 +7,7 @@
 #include "repository.h"
 #include "hash.h"
 #include "object.h"
-#include "loose.h"
+#include "odb.h"
 #include "commit.h"
 #include "gpg-interface.h"
 #include "object-file-convert.h"
@@ -35,18 +35,7 @@ int repo_oid_to_algop(struct repository *repo, const struct object_id *srcoid,
 			oidcpy(dest, src);
 		return 0;
 	}
-	if (repo_loose_object_map_oid(repo, src, to, dest)) {
-		/*
-		 * We may have loaded the object map at repo initialization but
-		 * another process (perhaps upstream of a pipe from us) may have
-		 * written a new object into the map.  If the object is missing,
-		 * let's reload the map to see if the object has appeared.
-		 */
-		repo_read_loose_object_map(repo);
-		if (repo_loose_object_map_oid(repo, src, to, dest))
-			return -1;
-	}
-	return 0;
+	return odb_read_oid_map(repo->objects, src, to, dest, 0);
 }
 
 static int decode_tree_entry_raw(struct object_id *oid, const char **path,
-- 
2.56.0

