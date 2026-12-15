Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797316493;
	b=sQn2ajuD1QsKufDOsjWWsDHF6hjxBLMOXCke2rr0EldFCxNGLWRFlfuQ0f1x0asOmXQG
	 ViPG8/DRr9rLVVVphSYYif1ebBsDVJ5ajEdaKRd3Qxs4f63GBMQixTVygJh0iTl9aCR00
	 u+RVtUWvjAwPRGhRhEhm/t06I3ToHXyGCr+30wjYtUT7eMMkFJoMgK2jJyjigDNy4AtGP
	 P7IRXptS2dPlor4jZmUfy28NBg5lf0VhTX3E71VBPJJ7ZABJH5JjSevjBYLX42IEsHp/9
	 JABu8zxqyV8KkSTBYVVq8uHc64jwqQwI5jhRCxQ3rtq9Hibnc0L4FiN59kJsNK1BmVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797316493;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KrVc93hAwSJgxiLVjNRPAWuw/poiCsRTankvHNllXBc=;
	b=VqhLarp2uQL6xIpREDyhWBGM9tiuaonSFQaTf/7l/uPje4qGp8b/gsWWLsYgBwflQsfs
	 HsfBxkjapLq4XdDFEm9jvXyhhOLd+/XxX82sk0IqK84602QAVxE2FIQpoNLQQmIzmQ56q
	 rAKGPfMU9Gh0Kh25OZu+w8u+ynch2Vit1IWT7JatPGWHy5O0EILldYuToTo7fDKNToDK9
	 e2bXFlU1v75hjrx19TdpdN40mcpduIuqD+AddKV/S7/JzYe6R/8DA6nImysVGRzdyO2CC
	 gmAoGN2LxoOVk2zrdSAu5JUQvCgtrmF0FKM9fnuLf+3wzNfCF3RshqxCEa3W9P4v9Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYDHNoZD;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4AF9606A329
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4AF9606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LYDHNoZD
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-386bd881d39so793243eec.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 22:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797316492; x=1797921292; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KrVc93hAwSJgxiLVjNRPAWuw/poiCsRTankvHNllXBc=;
        b=LYDHNoZDg5X4B2pDHfaqKeFEnBjel9egdh8SxfPZkLmL1ROG9c4J19RE92iSXJ7qFq
         q+RaxVqE8t/BMKGBKic/j2d9CBfDTSM1YBYl4sBUVqSdvdZHBfHZ/ZxWa9XAL8Isf5XU
         ynyPAZzBmxji7+4AasGe0d1Iy7ToOcL6Le9mxeBm7btU5vOqkRAOrVQM98kzcx2q0Qtx
         eX8LhGMCLM8ZfVNtU+Bn0gEuDfoV6wQTjWMqkjssEBg+oz48yvN0OQ/fH8gRLdRJrPTd
         0/IZ47R6IrGLLDZzHJkstY1qjyHL0Tch5B6J2etiecvVyD2yij63a/mJ2aaVKqEh1Go3
         jXBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797316492; x=1797921292;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KrVc93hAwSJgxiLVjNRPAWuw/poiCsRTankvHNllXBc=;
        b=YtfJHkdhtj+gi6n7WiuKtmkC/nvfWxU6jRbIMO4gymlLTht0ZZOWMUi3TXbpfuq1nc
         PGvbVUHzV7RgvFxsRe+p9NebdhOkAm1WreuTAzM5WxwcTl4Lf46WkuT4VZ/wyh+x0yGk
         wV4rmn2918Tc2/Rckrz3Yvqu/wYKkhjTFevWKha8sX86vkMzSK6wvHlRlIh7NqCPF7uW
         opy2k9uf4OUId+rFvuI7ntH6b6inLk5AZIEMW+PICng0asfJWxeZbXEIqW7JHg0fPd9c
         vDZa+J/EgIHsE6THUiikpSY8vWCInxvS/ozhp7gFVU/nZBiFo/k536y7ilK2USG/Y7Xt
         zaNQ==
X-Forwarded-Encrypted: i=1; AL+hErEkeumZ+oaTmleLr83HcVSIQSrjXoGU1lMqT3cno3CXLZXHRm5FL5/DeVr4x+Q51qDxids=@vger.kernel.org
X-Gm-Message-State: APuU4Z/QZD2HVHDClGMRbCeSYBfL3LNnrLci7gnlevuinq/V74THLSea
	/m04m7nsKu9b8fcXzw8AJHWoQ/pXV3wTY/ji5I3tRMH0dNGWJQ+cJcp622vvxA==
X-Gm-Gg: AZFdTZfoHkZs43BTeAmpiPv/BONXW9CnP5/Tf4Eo6mKwjwZB4pG1ar0giidLA9STDpa
	+dprj6NXUBPCqY/xYDKNKJnsvR2LJzYK/Z5lAhT721FQQSXsg8VgPKrMP6lKaV3jk5ZKhGb+uYi
	qYdCqET3h3gqsQCYbp/OWWI6G/LWI3ZgZncUtaLp6VU3Uwpu6awq+0hdJJzgFzcLxnwB+EdYNHf
	+xx9Eboo/50tpoCldAuDCprDJJJvIArALMlDTlq+h0uLeSo1MAOyLSdhKZCGSsA1nLlwXI/yBQr
	t2D2tg0I25GTdI29wAJk0kodJyvdAIwMF804qC3L6kSlXTrDhE/NsjiQscfkWBeIp6hEGhSb7yM
	SWyC6dvCGrvWIgKQi1TG2lcfmKKsqrSBjrRaJ2RKV5P6AxbsQOnspaVsPEN6IK3MrzrS6WmQEPs
	T4qhwnEewM83+95torf8ucRvcMFtnUBGBhFgteF2welC1gyFvY8Qe2CJ//aov0rhAzha3Qzk6uE
	q6g8tyde1fP9dRK5AZQnAAcCaIoTE6id2RD4TLlowtz7J51ZMWZtBp8L0YliFNBNh44HO4ieKVT
	zmkWgKjflQqRMz8ejfi4plYF4kU3wNSPaCkmQ9oyEJkjOZoNkwH6Kr8VOyE6D31DJxu7HhU2Xom
	7De6qmS/ctuOZq85gAH9Hstp1hkepnl7L2fq6u95cygN6faiQOZWDNSE+WLKjmBlUb+Hf6L000f
	T8+waNIvyCiDn0GMtl6KTlcToSNjAxHwPl+g==
X-Received: by 2002:a05:7301:380b:b0:387:4cfc:7ea0 with SMTP id 5a478bee46e88-389fc803ef9mr9785458eec.2.1797316491760;
        Mon, 14 Dec 2026 22:34:51 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a3a2d9sm2434361eec.19.2026.12.14.22.34.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 22:34:51 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 2/2] ci: speed up gettext setup for l10n checks
Date: Tue, 15 Dec 2026 14:34:45 +0800
Message-ID: <c9bfbba17fee6c9e6faf9d478eb30ae62a2f7c02.1797316198.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1797316198.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com> <cover.1797316198.git.worldhello.net@gmail.com>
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

Installing gettext took 34 seconds on Ubuntu 26.04 [1], although
the package itself took less than a second to download.  Reuse
msgfmt and msgmerge when available.  Otherwise, download gettext
and unpack it locally to avoid a system-wide installation.

Two CI runs checking the same commit (47191454b1) illustrate the
savings.  With the runner's existing APT index, gettext setup took
1.7 seconds [2] instead of 34 [1], saving about 32 seconds.

If the download fails, refresh the index and retry once.  The index
refresh took 14.5 seconds in [1].  Assuming the retry takes the same
1.7 seconds as in [2], this would save about 18 seconds minus the
time spent on the failed download.

If the retry, extraction or tool checks fail, fall back to a regular
installation without refreshing the index twice.  Expect no savings
in this case, as the failed attempts add to the installation time.

[1] https://github.com/git-l10n/git-po/actions/runs/49436869250
[2] https://github.com/git-l10n/git-po/actions/runs/49438154210

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 41 +++++++++++++++++++++++++++++++++++++-
 1 file changed, 40 insertions(+), 1 deletion(-)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 4fa382a501..06ea01064d 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -97,7 +97,46 @@ jobs:
             -- origin "$GITHUB_REF" "$@"
       - name: Install gettext
         run: |
-          sudo apt-get update -q &&
+          if command -v msgfmt >/dev/null && command -v msgmerge >/dev/null
+          then
+            exit 0
+          fi
+
+          # Avoid the cost of updating the package index and running
+          # installation hooks by unpacking gettext directly.
+          dir=$(mktemp -d "$RUNNER_TEMP/gettext.XXXXXX")
+          cd "$dir"
+          updated=false
+          downloaded=true
+          if ! apt-get download gettext
+          then
+            sudo apt-get update -q
+            updated=true
+            apt-get download gettext || downloaded=false
+          fi
+
+          if $downloaded &&
+             dpkg-deb -x gettext_*.deb "$dir" &&
+             multiarch=$(dpkg-architecture -qDEB_HOST_MULTIARCH)
+          then
+            bin="$dir/usr/bin"
+            lib="$dir/usr/lib/$multiarch"
+            lib="$lib${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+            if LD_LIBRARY_PATH="$lib" "$bin/msgfmt" --version &&
+               LD_LIBRARY_PATH="$lib" "$bin/msgmerge" --version
+            then
+              echo "$bin" >>"$GITHUB_PATH"
+              echo "LD_LIBRARY_PATH=$lib" >>"$GITHUB_ENV"
+              exit 0
+            fi
+          fi
+
+          # Fall back to a regular installation if we cannot set up
+          # or run the tools from the downloaded package.
+          if ! $updated
+          then
+            sudo apt-get update -q
+          fi
           sudo apt-get install -q -y gettext
       - name: Install git-po-helper
         env:
-- 
2.98.0.rc1.341.g74b56ebf34

