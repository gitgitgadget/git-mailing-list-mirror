Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918453;
	b=QLNLkR4sxk9KBjF96JWQ7ZDflOlR/3JpioKzGrDQSa8/jjFcLzfv3MulTrOURm5QmZfg
	 Amo9s7fE4L7JIk0WH2p46j6pL5p3hu3LLv0ZpeX3D9zomcv8lsnykLSDliHnPuW0tq/Hh
	 H2SQbUCwClT8n8uhQoEDXcu30BClBNNWXIUowp/0kco5D+sDTg7GRYZ/oG6GtWNRywTWy
	 HBgIyxCl0vNYFNi03Bv/pTo3OgbtAj6diXiUCTiwQCmXeBT4sXJ2EXlrbZOPTTMGSmVSP
	 41pHculN+AbEWOIZr0UkWwAMGR6PMf/twwjOTvDc5vFFnljb+ycCcoLQYPWXv6hQoyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rSo651VobJ9nPfI7GgmJuge6bQ0mkRmK5n3vE5u1SEg=;
	b=wUj2ANow+4WznLeKWbe5kOAbV5qcav0LpHQiROToA3zuSPtiPtTRySVQp5slkM1ogm8z
	 d84zv6eKC5JQb/aM1lLjOywcgJ/ARypVmlYa3FlGl1HzQZnff7u8cFKA+kPxJMh7X1TeO
	 YUdcJbSDHJXGznrL7DYHJ14HC4BZaoztMZNylXWkQ0hrwnmhlpke0Nu1Pd20ccdxsonHT
	 6tqQHFWibx663NO/UCqcv+V9JPtcpQtpRhSsGQZhvTNthAky0LFeCZHoRUiEINoieRiC4
	 xRjpIYEa13idKbXlogIPk88SGnTBVE24EXOXTXmz3ApOpAyyfI5q5sbjrn/PiAAYznw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=ixBPyKqI;
	arc=none smtp.remote-ip=209.85.219.54
Received: from mail-qv1-f54.google.com (mail-qv1-f54.google.com [209.85.219.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC858606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:47:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AC858606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=ixBPyKqI
Received: by mail-qv1-f54.google.com with SMTP id 6a1803df08f44-92110499585so4154336d6.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:47:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1797918451; x=1798523251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rSo651VobJ9nPfI7GgmJuge6bQ0mkRmK5n3vE5u1SEg=;
        b=ixBPyKqIo2bDaA4ZlPJb3dUrWFLaF4isB5D2tSygUtTnJhlq28aG9yigSpmHskS4Bn
         xI3dq6ZGXu6szdSPZsPvraR+GcHXxL7BZ9yjd0VX9w4MF0IAzMY2Pr2M/k7XOFiYSoPV
         jIfcVHMvRAqwAPujRLj2KKLoLOPPcsyVjNlDI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918451; x=1798523251;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rSo651VobJ9nPfI7GgmJuge6bQ0mkRmK5n3vE5u1SEg=;
        b=KMubUM17XjjrVn7JJfXVZIX1EcJJW1R0RBH30wztQEiBtxKbi0xrO+3eIzdxKYeD3G
         Yf6bdvQmV7v0rdb8tFcfncJUn0AqRqracQr6SmclIBn3+djIZyzCew9mFPXrHZyVL8Rr
         fZ8MnyWX9XUxlOexHvPBMJY8p2Ci9Gn92BtwmdCowdXuBxRQ133Yiv+WcUgFhBLC3JAu
         nxg3PNXDa3hN6VQfpf6vKAD3XktQPqgT57nfbunsLp2BcmoOeihVcJcYgIDfxANH1UHX
         BzPc2uIU65e43syr4I3nBqEHdNOtyD7kjcmEtvjyDDA+9jntE/c6mk9yfpx+R0Ok92GC
         ACDw==
X-Gm-Message-State: AB4q+uFtHx7MPMdlANsT9Fvl25x8BvzUf+MocLHQqeFc4janG/Lc2Lir
	7JdWzdwzWOjzdlxWoq2+8onV7fH5kREdh1LJoQWxX7fR5dg+kV8cU5Yy7YZ4cNBKLK3WlEzgUAe
	v1Jn5IA==
X-Gm-Gg: AZFdTZcV4UF70eAfdDBPQOMsHdI1oKoFvY9CwmJM4Hmww9IHJMoBTZKNRym/sMAig28
	bJv7ZaMO9n+9u6Fy7vR4OJWaiZaT3siSW/lifS74vST7oaes2NOeH0S9vsP3hxZLk9q+VMaF0cr
	E9tC1Zvp9AcLqIad5m37Y7Z6W++SAS6WiWS/8cS6RJ+1KgMXo/Fb2V/oFIPi+HOHm2bTv2kZgvy
	Joe7DoShxJryJOTAwAhIlraXODotUhchhIz4jhTUUtM20yCgTbfzgcG1M2FiJW4j9WuoFHTIw+O
	2BEkE1Nfr5OAVIV8JjyTMfqqFj5IRaS3MdLPsD/X+Q6vfQT66J/I6OyLN4M1pLRGgdfWkNd/lMz
	h4LfISlM4M5E4BtOsZ2plUCqsh6aexs+bqz+f/M4FrjmoGFfpvu7sQpWmRFoDH7EqbscjwvhMzG
	kPXwWqkMqrFnEYB5Tasy5HE3RhudL2k+wNJVnZaaNUDjTQLXiOwDGvdiEB7CO9L7qIZ2tT4bWTD
	n8N24GYhzzG9Eln/m9B89SEzuxkV1/gBCfCRPd3YRZbwWfhsn5Cl5WyWZQ4hoxXZu7Zr/zR6UiF
	4Uh9hGFPW7wNjr5/fQmZMOEbHh+iwz64bif2EH4=
X-Received: by 2002:a05:6214:19ec:b0:924:85de:b48e with SMTP id 6a1803df08f44-9249fd7fdd6mr21493296d6.26.1797918451679;
        Mon, 21 Dec 2026 21:47:31 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92478e771dbsm66487546d6.14.2026.12.21.21.47.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:47:31 -0800 (PST)
From: Ben Boeckel <ben.boeckel@kitware.com>
To: git@vger.kernel.org
Cc: Ben Boeckel <ben.boeckel@kitware.com>
Subject: [PATCH 4/4] describe: reuse v1 commit-graphs when computing corrected dates
Date: Tue, 22 Dec 2026 00:46:46 -0500
Message-ID: <7608969c081e82c421d55c96c63d0fae56d525bf.1797912638.git.ben.boeckel@kitware.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1797912638.git.ben.boeckel@kitware.com>
References: <ZNffWAgldUZdpQcr@farprobe> <cover.1797912638.git.ben.boeckel@kitware.com>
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

The describe walk now orders commits by corrected dates regardless of
the generation data on disk. Keep v1 commit-graphs available for
reading raw dates and parent links while the walk computes its own
ordering keys. This avoids unpacking commit objects unnecessarily.

On the reported VTK commit with v9.3.0.rc0 removed, Hyperfine measured
362.6 ms with a v1 graph when describe ignored it and 40.3 ms when the
walk reused its commit metadata (20 measured runs). With the graph
disabled, runtime stayed at about 375 ms.

Signed-off-by: Ben Boeckel <ben.boeckel@kitware.com>
---
 builtin/describe.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/builtin/describe.c b/builtin/describe.c
index 2a6f0b85c4..7be50d704c 100644
--- a/builtin/describe.c
+++ b/builtin/describe.c
@@ -735,16 +735,6 @@ int cmd_describe(int argc,
 		return ret;
 	}
 
-	/*
-	 * Legacy topological levels can rank unrelated commits differently
-	 * from corrected commit dates. Ignore a v1 graph before parsing any
-	 * commits so both cases use the same generation numbers.
-	 */
-	if (!first_parent && max_candidates &&
-	    generation_numbers_enabled(the_repository) &&
-	    !corrected_commit_dates_enabled(the_repository))
-		disable_commit_graph(the_repository);
-
 	if (!all)
 		for_each_ref_opts.prefix = "refs/tags/";
 
-- 
2.56.1

