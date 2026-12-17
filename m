Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522550;
	b=uOZdF2mkmuraO24FOqx5IO+wBb6AEtNNqBaUsr0TAdkzZgEa+WnLRxTi5vc/RwaW/q5T
	 0Z58aoqbUv9WD5oQX58pnDjR7ImegQx+1xvoKy/arauu8PplhfIKlpHV4hhweM4L/Henp
	 s4gqqgFpFKddTHpH6lyNBDeMQK9iKK4mJ4obYMF7CQ4s+53SkInM5AIRgq//dSi3cOE24
	 qMZ9h4tZ7mogDliGNMwXMdfPp2H1/nDHPFyrbLK+ptA/qoe+3GN+Sut+jKRxsaq+Lf65k
	 cy6aGL3M/xW+/NfXTz6c0S2I5oT4FEPCaeud2vJZZp5FMoq1FwFIg7p9+seQ11glqyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
	b=ND/32BRb+wKYICogIyni3195iG34dETGv2d8wty9VV6jiEg+nWEwOJsjMYK4nSu3nrRk
	 iHQEIjHvb1+XxWlwIc8mckNhFONQpZCgZRa8luqH+kUIIaMZ4eBPzWdGhklybr8VPCFIH
	 iskfEQOZvLi9Rc6fJAmT2SJVTEEHZSBA7HuFMjbliAFux2yWWC5Mgddzl+LK6JyuIhIMm
	 Pox1SVw3xJuMw94xlJsa95+Qjnw5Qq/YIo9tuCEMoflSEHwzzAhp4+5R8Hx+ST9A6vXJ2
	 Yn1EhNUICBD2A0xSygIlKK64wEbhKOXqOOWgh6VT+0TeKYLV/x3IxA0MtXctIAwl1sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajmW7gci;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6A05606A323
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:49:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6A05606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ajmW7gci
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so708174f8f.0
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:49:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522548; x=1798127348; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
        b=ajmW7gci0594JHArDIjqk6oqixbv94eeYIT/kGXaI0qqq51/KwybN3/9h5oaTLw41U
         r5wBE4uSi2+z2PoKSPKHrUOFNdUzFADDczNtFU8XCb7lnPftB9pVc4dDlhWl2ofnDJ6L
         fYlV9KpZFlTTfVEk9ZXFMZQwZH2b/Fgv3FGBeshPH3a801VJYYCQBrE1+4AWZdJ4CyzF
         N/gw8K8emypboCnBzg2HFQZIZtn10Qb/PZJDHP5S7JBKvR7zQlnzqIAwdRdQFHUQmQrQ
         02NelRlwd+7YHUNNmoYdkczoaNgfyIGE72eWg3nyvXIZFm4b5dkShIIZyviCi3x7UKlH
         Guyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522548; x=1798127348;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0vHpW4OvjVTmOZZWthA1IHzcoChLH3zsemWbmAFSr0=;
        b=YVfYC5SVrA1qaLaPeiVixg5EevJR+jQg7XH4T6PTqHwJK9DRXrSxwOpBujpZjs8No9
         h02Wb1d4TQxF2v9n9MFuXGHlmfmIi0qXM+2C1gVYo5SmNy4VvxlrUPP4Q9WtDlkHlKZp
         aowNTL4m3+SUYYVzxLBl2b+MxUt2YLl0I+SwArHgPV9YIDiv5Ph3+z2JWwEbOabLdRqc
         NNfnd+vZzXtt7jxxGmwxvpRjB1ghf+d4weDIWtLLZ94WS/e77AwXjv8TjzEkO2VH1BZB
         LS8pTuCLRnSxjUoiNMcns2Zi1s+K9/3RFPhqKiJlfEoi020jUsCrQGneF1HJzAZkrqc8
         Duhw==
X-Gm-Message-State: AB4q+uGPXyLjSEBKVeDOiAGFUqLM3le32xGo0tRsbh33pVziat4p3i+n
	kc5qeigLDVi9yzIvnS9V3uittEJhjUz7q38ilQe4pP3TBfrCAi9V6cMZV0KZaZV0
X-Gm-Gg: AZFdTZdZ/sMj+st/Bjh4Q3PoOeTQcJZ/AChYGLGcQK1LTMeBsB1fNNbI92RsO+lhtga
	/rqFfPtn3Jr4mxpfFdh4XhmAR45AI5hNvKHWTrrYlqWfyUihrNNfd4Zi9dKzYaxU/b26boTUcef
	j0OT8rnouCaYWlC6J++vCEBeVpP/FOeT2jlaP7/9G9EwuZ+TXPBIPKXFoCVtEIGTfvND9fQK7d3
	HdM7R9JQLFNgc4/lo4NROEspdJsBee70lRYu1q376cXv9uTZlHsUWFiCvws95EXwcQTYPdc8G57
	U+dtKuaGkN2eJv0aSN/jW01iHKmtnPMYZIdAGFtoUEU/w8+AQoB7zP6wnsJb4ki5g9W8euHxccB
	/vf6qJfmDKNZyN6XsUtaGkODpC65B6t62pRc6eu5oJA89mIC9/EDeKrcX4+BgdEmPc7fTYOK0cz
	Mnomtr8DXLhxYoHcylAYjvE6OlNs3uq9XImUNilcLxLjt7fwpclNupgE2z5VCTfTnejQkQ3s6gV
	gT4fivk2CGNkc1Xfp62pwzykkfy504+FjSXSO3JY4FuBZOganPx34FlBHUy3OMLZreK2oxrb6qU
	RUna5hfH+p4x7dWi9Jezk/SukjWZBNFyCdw3VCFV0frNzPd58ZkCVEe4vWJt
X-Received: by 2002:adf:e19e:0:b0:4a6:9f2f:414b with SMTP id ffacd0b85a97d-4ec1eae7695mr4834024f8f.32.1797522548154;
        Thu, 17 Dec 2026 07:49:08 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm16436780f8f.29.2026.12.17.07.49.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:49:07 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v5 1/2] fetch: test that --force clobbers a changed tag
Date: Thu, 17 Dec 2026 15:49:04 +0000
Message-ID: <6e44fba0e219609298dfbf5ba72e06bcdbef4e2e.1797522525.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797522525.git.orgads@gmail.com>
References: <cover.1797497491.git.orgads@gmail.com> <cover.1797522525.git.orgads@gmail.com>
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

Changed tags can be force-fetched with a "+" refspec or with --force,
but only the refspec was tested. The test also didn't check that the
tag was actually updated, only that fetch succeeded.

Add the --force case, and check the tag after each forced fetch.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
 t/t5516-fetch-push.sh | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
index 2f46ddc9ba..0c65d24e4c 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1160,6 +1160,12 @@ test_force_push_tag () {
 test_force_push_tag "lightweight tag" "-f"
 test_force_push_tag "annotated tag" "-f -a -m'tag message'"
 
+child1_tag_matches_testrepo () {
+	git rev-parse testTag >expect &&
+	git -C ../child1 rev-parse testTag >actual &&
+	test_cmp expect actual
+}
+
 test_force_fetch_tag () {
 	tag_type_description=$1
 	tag_args=$2
@@ -1177,7 +1183,12 @@ test_force_fetch_tag () {
 			git commit -m 'file1' &&
 			git tag $tag_args testTag &&
 			test_must_fail git -C ../child1 fetch origin tag testTag &&
-			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*'
+			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*' &&
+			child1_tag_matches_testrepo &&
+			git tag $tag_args testTag HEAD^ &&
+			test_must_fail git -C ../child1 fetch origin tag testTag &&
+			git -C ../child1 fetch --force origin tag testTag &&
+			child1_tag_matches_testrepo
 		)
 	"
 }
-- 
2.53.0

