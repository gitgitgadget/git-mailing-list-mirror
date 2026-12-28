Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454307;
	b=PfpS+x2GxAy1FjLfAJ55Wt6hen/jaU6oji2dVySAVaCdKukJKn3nLkvxgn47ytwOrbDC
	 FhYICrxpjKFeSyeQGjMcckwGaTG2qJGmyLNt9d/NL+hBg8PezbMrNmPkqyD+NFNL/BDjT
	 j9/2uiXO/sIweUSScdMoow2aLaqmyos9zo8Mibn1o3mlhI0e4wp+qtpEIp3ay9Cq2DyVv
	 S6dRsLNBsCQjXEJmlECxI8TnsWGVA3uA9Op2Dqv/5s8gk683scOvOnHv0YQArQ80cS9Aq
	 XhRNTvclUpUmTzomP7Gt3eXz3rVqScOz2QKxnj4/uunPOVqhLOrwkkWxhNqDagrPAQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454307;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=C8iMR7kW6aA+kg7eEbIwT4RoIxsCbQdEDm3C3Tf4C7s=;
	b=v6PAJ757ybu0C02HIvhXgFM4DBxwz9FOGH48zpgcI0kOJc0Ya5bE3iTIA2iE/+S4pLx7
	 UIiYMT0WgCAIvl49YNvsoTsbo48EXL9AF+xRZKftEZoz8xh/JVItTnHbV+v/QG/XCSTPF
	 BgcdoNzN5tn2dM+b6TlDEHIF6zX9YkYFD6+vDM0hewxKi8T7TDjY1sTuWGeXEJKcEHsDl
	 /sy6Wp8FkzI3Cr6KjUle2T7niCIPeph63+yAiHDJ2Tm0wuaP0jCxdBO6Lja5OIeo+QAFk
	 Rf0mEe17hDpaQHLwJIxp7HD1tGPFZKmvJgRSl9ZN1cqsfuCELYOvAAAFk1rP7iGqU/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSVYtx2g;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 947C5606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 10:38:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 947C5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TSVYtx2g
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd84544573so34957155e9.0
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 02:38:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454305; x=1799059105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C8iMR7kW6aA+kg7eEbIwT4RoIxsCbQdEDm3C3Tf4C7s=;
        b=TSVYtx2g9dunxx3X86XMiWqqONtl2YWFyhiDgW1IcH3PNlw013mjsCaurreYzJlF1w
         lgx8uaCP1dqc/ExfLTzpZDCljf7BnBmmrTyQa6+MhWQSlxVAKgIBaYDnJeDuftLmMyxK
         +fnfN9oP073E+ncsy5Gf/J+VmWYtUPWiq5B9Wdc6aS1HbdEaN4KsWKdBrDsd8nP/fw6L
         vcWvjnUUkEBL9ChltQDUXs5wqs8VNvdlMVeOCtrkOhDXH7kmpzlbyBuZ5EN1yUITKSfm
         PxE/qWSPlGH1I1y0hYL+D4fD71xscVwWXhEW3PY6iXHUFmCHtlbuWkSEvYMLbt6UnQNM
         U9nA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454305; x=1799059105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=C8iMR7kW6aA+kg7eEbIwT4RoIxsCbQdEDm3C3Tf4C7s=;
        b=z4YaYA/kT33r9F4bSdeVeheoqsABW296EKdmHECzdvuc6tT9yS1yrnrH/GgsZSfbYx
         R1by6ykfBEXdHVvsWJJ8i5iB0dkZ4jHd8hWiPvTA1GWVO1Ul75INmpMJXcvrkS7lpJ5/
         zA26n9MpMKdOefvbp7EewSIicBrxy1cdMLtNzYvXFUo0x/typYAts4il/q8lVzn2PSkZ
         fRKdf7BUmyrzV6n2LgUabUOhKjvXzzuP7dHA7N1So1jKy778tRvK0FeUFg0R1rUD7c62
         QTmbwECoa/W94XCs4KluarL3CP+g8W2adrfguG9C5pUfrsgalC8+gKHfkz8OfJhiv3AR
         kI6w==
X-Gm-Message-State: AB4q+uGyK5ZjppD9iURXjonQDlvdaUAFIxIb+3v0fTzDKdh/u3Df93o+
	vfwzLkMvQj4ZItbcSa+VGRxS8SclzN1l+CpJEE91Tx6ohgduN2r6bcPMAqsS1pSK
X-Gm-Gg: AZFdTZdBcOOjvK8geZj87YjsMikvtF3jtvD+8gUoHhArTYgbFs+a0R42XIv1zye9X9g
	uvimX7vlqvpJjUGGpOOswGn+lyAw+aYz875JHS4OR7zOAE6fGxsXhX3kxHl2cv1wbolQm+P/m6H
	PmmYDEoD+DnLFuUwi/2ZoYbMGsDk0KgsG0mbIdxIzqZdeL8AzqLhmxsjoYUEkQLkoJGAeCW/T1S
	39NdzJnKwROEKhYENNl5cmDky7mtWWcIXvzvcU5xCNrG6bqWsUjZE4SQeZVhFWrPyFK+331vIAa
	2ktIdnHArk4dtkevRZe3Cb9rEAd7aosS3DIgh3/0IX8qC+GdtRz8wtDMuubN6B8HuLPNh7KgV1R
	kyTA2KwWnPJRFBxKup9sxhRQnU6yisdUJpKAu6E+Y0ehm3nS06BoLcK9LwIF/PmClDOYPpnLAH6
	jzmERBaafu7Kx6t56SbD/7EFMtVhQl58UDE0LzWTbyKjzpaxOPX+p7Jky7HNP8+76hibzlrgMCG
	5dD+uLrB+07uDNQEEAxibQlW6UNqPR85KNcVoLBQs6OlL0p7B51yrahsolTwtXoHxcHe+4+HEyW
	CyMlFl98xk1dLbMNTQRRq1ZvU0nyDxvhq/pZI63ArvjipWqhlrqEJjKjp1fGgWrhw30SXzagBJU
	aQC0ntuI/5tw6UhRYGpq9KozTSgO+1DRfssOEkhX0s2llEhdEIc7+uprxTWzTBHF8JBqUNeC4x9
	jpTcZ4FOSncWaBPsgtAcX5nQApE/y+TeS1wXbphH6f/JcyacEB
X-Received: by 2002:a05:600c:468f:b0:4bb:7987:fbc4 with SMTP id 5b1f17b1804b1-4bdcf8af11dmr323545265e9.19.1798454304921;
        Mon, 28 Dec 2026 02:38:24 -0800 (PST)
Received: from localhost.localdomain ([102.88.166.8])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm549174075e9.2.2026.12.28.02.38.23
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 02:38:24 -0800 (PST)
From: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
To: git@vger.kernel.org
Cc: usmanakinyemi202@gmail.com,
	kaartic.sivaraam@gmail.com,
	Okhuomon Ajayi <okhuomonajayi54@gmail.com>
Subject: [PATCH 1/2] blame: use get_oid_hex_algop() to parse MERGE_HEAD
Date: Mon, 28 Dec 2026 11:37:50 +0100
Message-ID: <20261228103751.38465-2-okhuomonajayi54@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261228103751.38465-1-okhuomonajayi54@gmail.com>
References: <20261228103751.38465-1-okhuomonajayi54@gmail.com>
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

get_oid_hex() relies on the global the_hash_algo, which may differ from
the hash algorithm configured for the repository passed to
append_merge_parents().

Use get_oid_hex_algop() instead and pass r->hash_algo to it, to ensure
object IDs are parsed using the repository's hash algorithm.

Mentored-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Mentored-by: Usman Akinyemi <usmanakinyemi202@gmail.com>
Signed-off-by: Okhuomon Ajayi <okhuomonajayi54@gmail.com>
---
 blame.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/blame.c b/blame.c
index 126e232416..40521d7b8e 100644
--- a/blame.c
+++ b/blame.c
@@ -158,7 +158,7 @@ static void append_merge_parents(struct repository *r,
 
 	while (!strbuf_getwholeline_fd(&line, merge_head, '\n')) {
 		struct object_id oid;
-		if (get_oid_hex(line.buf, &oid))
+		if (get_oid_hex_algop(line.buf, &oid, r->hash_algo))
 			die("unknown line in '%s': %s",
 			    git_path_merge_head(r), line.buf);
 		tail = append_parent(r, tail, &oid);
-- 
2.56.0

