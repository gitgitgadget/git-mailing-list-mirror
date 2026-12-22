Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918436;
	b=Obdmux9smYXGumQt/s5E51oYzrl3rklRhK6ynlokkYlYaCRJRvxHllsYOqaM/VU93rBt
	 UiTEUzSD3GMtizZ1+NixdbIlMaerMwvuZQGnmoY1jnB9cpAWOr8PqazX6tu50ACv0Gtju
	 zKEAtW5OXv9HRAKgp2h4p5RbQkG6M0mC37dm3Ek30337IMaOXPRt4ISuwVRJ9D+FEUJ00
	 soGeFPSPI2dgS+4LEVUxrBQhivbFVn1uU0RrsRyqj4Xw4Vivuxpg3MrqrNewdxOf7+fPK
	 HTw8nGGD2leAzJFhhMqvER6JByOKKxT7NVXMUysHhwmVfHYQUaXpUb8Yfn2wbekxVNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918436;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=0Vh25EhlWGfcGdivH5dEoarWGuo8CRDrOMBhyOww/fc=;
	b=C6n1FwLFOpEorwMlwm2oonlQBZH2Lo5X84b4oCgmggvuIh+j/SCwBIFQarDFuua3tTPN
	 +8fEP1B+n+WcCxUrIZPy/TkkjZzDdxDyH8ha2w3SuKpdAMLn3t8nM2oZPfbOYGv/nvUm/
	 WAteaOT/J0k3E3FTFEw8z4yKWKZLdfGKIy034xKDCN4VDaVp01Tb9CQ1c+Sgpwudq6d7+
	 jtCe0Y8J/xgRfn8LqiVIO9Pv1br0ljZrRnsf4lCA6AgOj5NJxHRnFykaVFt+5OuG91HOC
	 cEcschb1XD8TdrJBZvCjQEr422lggjg0G++GtIKHumjWR1pSfwOC53Pd/dwuJmmckkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=n5wFUPgk;
	arc=none smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41136606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:47:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41136606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=n5wFUPgk
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-56081eabcefso3577801cf.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:47:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1797918435; x=1798523235; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0Vh25EhlWGfcGdivH5dEoarWGuo8CRDrOMBhyOww/fc=;
        b=n5wFUPgkVQJDusCZO0WuVFQH6hwXK3hPIiD2o6x8lXcAQ4eGHTgNYlFR+TOT/Zjuah
         JuzHBZ4r94SOu9Ey3s7kVniMl6emoEkFLrGqvkPS2rQTemT716L7Eg9hPQGRbCyjspW9
         iONBetltv0eEraJU7PNvgpZNGifN/oYlsAPa0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918435; x=1798523235;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=0Vh25EhlWGfcGdivH5dEoarWGuo8CRDrOMBhyOww/fc=;
        b=fqqaAckwgPDrP9a5mQ0bPKYskDt9FrGisv2rpjgajhL7S0QfTmXOosBMEKs3R8hVRF
         A+a0uRnhpxJdQfMEalu0UsXFldDs5bQKw5MDMjMmtQRgZ9C4KgH9UKiTw0KO6y580kUJ
         CXjB36wI2J4TZ+6/KNuDwav2wYswPpgvkNH3RM3rB/SEpBcLi8wV5165bpc4j7so0lOi
         izGRWDPq1rOo5tda49mM4JxxLo1IZnG/vg00/170YQ0U/wg/1Qs4Gbhrb7yrE9nOEwBj
         ziED02QDWOX8cpbkYDdp75JjxpUO49IXAw4zBuuTA2oO9+ZTwawynm/S3gG9oJ1SGuSg
         ORvg==
X-Gm-Message-State: AB4q+uF+PosnHvgDYyLfsMvTrmjr27kDfRWWHnp3jwhpWsUMkzpqdF/Y
	CpPiyMFaocOCPq8q9wQVnuT41KjRH9xYGeDh6KfABL4UHuEAUCHj522QcQyEkiSNTvR7fpobZfW
	AlCHHnA==
X-Gm-Gg: AZFdTZcfroNBzsq4cqWjBj4nX5pTGulDZv058hVmEQEhz7+2bi2oPCt4HjB7b+n+IgW
	Db3IdSbOSHNhwMzq05bby6hbV9iW7T4CYcuJP2l8NYu+UERfkvQ6ZLKSlH8eJnD7YLbaMOqfYtz
	2PyqhqBqrlU1Ou93V8baEQ8a/PFNGsjcPIp3qqajtBY1v5KyMaGy1QlHITOVSjXCg2+g3ihOvCa
	bsHNBQg1OsCCydSeFQ7I95PmdlcLQDLXOYYtl2EnPKgZEqa3mPk2V2XRjKjSO7djYs9GxbzM2lY
	4Ag6B2yTWPTfXXubrSp7HEZYSljf2fmMd5dPz6jgKUzkKD6pULqIeaRR4u09ywfH+iMIiyxCweH
	Ys4YZpYrE3/hVPJkYnQ0rLU31vh7UX9Ab4N/5Q/OF8+4Xa7bu9tDcZ7RBQFmHILmRYuGmO5fuFG
	ww/hRgcrxqA7GBaB6/cZnkKI319oHQy6ppElUkqK7D601gi5O1fAIKoFHecyIXaZqCWbLbV8CsC
	HhxIENa/Hvbn3ObdCOUO24EiFW9xrrnain1Czfcz8aoreWs36cREmGfWemHHrVFARHp1LgthSpd
	MeG5jdXQd/k1tzJesubimaFTocPF7PPUBWxcWdwbz2TmPv3rQE+iV02o2j8=
X-Received: by 2002:ac8:5992:0:b0:560:2aa9:f7c5 with SMTP id d75a77b69052e-5608f478981mr19426871cf.36.1797918435187;
        Mon, 21 Dec 2026 21:47:15 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm83428721cf.27.2026.12.21.21.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:47:14 -0800 (PST)
From: Ben Boeckel <ben.boeckel@kitware.com>
To: git@vger.kernel.org
Cc: Ben Boeckel <ben.boeckel@kitware.com>
Subject: [PATCH 2/4] commit-graph: take const commits in generation getters
Date: Tue, 22 Dec 2026 00:46:44 -0500
Message-ID: <e37f05df321516bd86cd82f9be5a649bc5e0d807.1797912638.git.ben.boeckel@kitware.com>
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

The generation getters only read the commit. Accept const commits so the corrected-date getter can be shared by the generation walk and a priority queue comparator.

Signed-off-by: Ben Boeckel <ben.boeckel@kitware.com>
---
 commit-graph.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 983c11ce85..2b22e2cd24 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1619,7 +1619,7 @@ struct compute_generation_info {
 	struct progress *progress;
 	int progress_cnt;
 
-	timestamp_t (*get_generation)(struct commit *c, void *data);
+	timestamp_t (*get_generation)(const struct commit *c, void *data);
 	void (*set_generation)(struct commit *c, timestamp_t gen, void *data);
 	void *data;
 };
@@ -1698,7 +1698,7 @@ static void compute_reachable_generation_numbers(
 			   "generation-dfs-steps", steps);
 }
 
-static timestamp_t get_topo_level(struct commit *c, void *data)
+static timestamp_t get_topo_level(const struct commit *c, void *data)
 {
 	struct write_commit_graph_context *ctx = data;
 	return *topo_level_slab_at(ctx->topo_levels, c);
@@ -1732,7 +1732,7 @@ static void compute_topological_levels(struct write_commit_graph_context *ctx)
 	stop_progress(&ctx->progress);
 }
 
-static timestamp_t get_generation_from_graph_data(struct commit *c,
+static timestamp_t get_generation_from_graph_data(const struct commit *c,
 						  void *data UNUSED)
 {
 	return commit_graph_data_at(c)->generation;
-- 
2.56.1

