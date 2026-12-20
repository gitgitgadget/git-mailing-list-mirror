Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797733220;
	b=1kwm1IR2qzMy+jPehaQa5Bhzn5Fe91kWTbJdmVSn7CjKFESlo3Avej0uUKu0jFXW34i8
	 2K1foqfsGCX9c/PAZ4uaZ8dfoas9PjjPPqOa6Rcw+UaCHnRxIwCv+YsjMtvP8Qcy10Nti
	 EZK6X7k6o5hl6wlNUc9DGCh8VtRiKMGuCcUa8639iaUvoMEZcHUubiEHRDqKcFgrJQtcq
	 at+COTrpYRsy6tuanwRXBcHOgGWPApQYGH9ZmLN3kQVeioNpYzv0L/GSEeo0dvIxE5/qc
	 OUsj/pFHbAifVKr8nBeJCSAjEcd4wEx0oKrW63gT/Mb2UZWpAtb0e3fd8nDtBVwMDFw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797733220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=khUS9XlzsoLdG0nR7pGxK+2gOUpKGqseiOPBFNYWLLE=;
	b=yztDX5yPiLigiXexQMTwVQiIf3FiWowZWhp4Hac/7BoLLrimeB4VXFvmEdQbsS4/e1P6
	 ZGk/R0GiFmB5Rdvv8aE5WEX44vHbob9QKxWv5HXVO2vSbp/9f4RprhtTun5flaLlyVGXH
	 M8rgUBhjSC9B/nbfroRHDZpmI5HWLIXa2xVntHejhl1zD51zZRjPfZxI8Y1kpMpZ0Hy4z
	 Q44XyE+7CjuTwkblXBxGU4/rhvS2+2KvhleGsOUSq4iC+LIUaXJooCDLgXa2ccWvkdAf5
	 C3Q5AvPaSEASLfyHEfQ/QcEkqXYlSxroYIEScE+RDr0GTtle+TsWStpWZT1z1UmA2Vg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzqihRh;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE469606A32F
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 02:20:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE469606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zOzqihRh
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-49d05d51553so20259395e9.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 18:20:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797733218; x=1798338018; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=khUS9XlzsoLdG0nR7pGxK+2gOUpKGqseiOPBFNYWLLE=;
        b=zOzqihRhtbeXaduMNvcGsREXurjCg7fOXQlhMi97LtMflloqvWsRZv3nJ/NgZPw/tC
         W2H9tOiI1IKm/BhOMGyqYiONHV0dorEnNBpsOskvGosj/nLRyJC35dt3jFwNvPqiNro+
         OlvoVz2likc4NdGyiSANZX8xIGUEj017CTLjCdriR7fymDUB6wY6fUx11d/NpkuZBw8i
         pmAFu3vCCXuVoBl3+4DNbRteHRgSM7ztFMvEGXcv2y5LDell8V6tsiooBSL8pHd2oSfr
         SJeNlj4AirAXxDEnE87qHfVHUSQDr2XdppEjOGQpJopJudHk3lKQWyKB+mEpdkwzxu3F
         jXvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797733218; x=1798338018;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=khUS9XlzsoLdG0nR7pGxK+2gOUpKGqseiOPBFNYWLLE=;
        b=qTtP9othePb/981HCXgLrN64Lf1eNsxvfob8Z8xcAv7IDZrzgCWLfbQ3lYPXV8/5Wl
         88jM7zfQcGPxDeKb3SVtTAii1n7ZrdBGz38yDVC9f1k+M2+3mFIjldGa/C+R1lnwHUTe
         e4GINKyNsu2mD+hoPgI7ppGhE3p7dzfXicftOh1jq3CcceCbY34EPxmwSm1NQmga1ui8
         A77FcpMh8RKHimx7ydzV4LUqJPrs1UPX1Z3pYPZUYzME5wu+QKRye0vyRLoSnUs531JO
         xyE+qYso0wQzEVLVzZlI0SiwsXv6a7aZsUBWG7JM2Kiox7iEhlgDObhbFYMHsO1a4UEV
         Bjcw==
X-Gm-Message-State: AB4q+uEaHYpBqSHah6Fo2wOPBdJ38ZlwFbH85Hep+MZ1VvwK0Uc+y8Yx
	/6bih3fYdH/8l4VTBpeOhvO5vruN8TSJW44OoL+6BBSqRz431XrPmOZ+kwP/Zg==
X-Gm-Gg: AZFdTZcCtAzN28Mg3aS7AWNeEOgeNYsbLhrCmaG7rbU4cLETUYtLPl09TaFVjAjre/3
	gsatiCDIcCrxGrYxYJFckp8oa6OU0tuhn9ebU6kNxZZPqyx8EDKbPY1xxbvkzSWB8LlEBOFwsk4
	XD8R2M3fgvBvo68nOTj02moOgpTlrfIn9ln89w84JHKVyR/W0Il5ek9OTy13lvndbZDZPyvqFaq
	gyXpmytNmNha8HkPG61jscFHdjk96qx8q8q0oJRqNZgRF2QAXDAQlhGc9moO0hx72BRNGgZZACf
	rdIUKxZmBU4Zkv92tVOrj4aueo3Rozb68LVj/dqBnwEt3e7cN6qRLolQEUQomyOd3VNy7sJrG4h
	4JX6lIYUr0uPJdjlUVnMF1i6Y8Q/DCAr7dkA/w2c6R3ww0vZDY8RiHJtzb1mviGgojKcYtEeZde
	l5z+cf8cMFoBfoZuPV3fDtc9nDPfiYPEWMNo/5hEoZ5dvpkArUS0nSNXscqJu/wte85Z/aO/ZRj
	6ty6NT1z9uS8V/XLqBqVwK1JoI/cmNLMB3rQZ2GuAFyLhKCxilEar+RSeDOxMs1BbyBHs7JS+Sg
	32J7SRbGtY0GXV84hqs31JmMMYTKeBMouO9sBdIN614F9Qb1FjHVSBj8kf9hGlNPWTkFR+aOjfm
	pUU5Ky/iIpgVMMpB+fq/nXjcJPGlHf+m0azINAxf89l47M/+UFn8rLHfZRocgPH5Mp0sCVIkPJD
	o=
X-Received: by 2002:a05:600c:6303:b0:4bd:b99b:cdc4 with SMTP id 5b1f17b1804b1-4bdb99bd135mr13906925e9.2.1797733218143;
        Sat, 19 Dec 2026 18:20:18 -0800 (PST)
Received: from HP ([102.0.122.31])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm110412205e9.0.2026.12.19.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 18:20:16 -0800 (PST)
From: Tanga Joris <tangajoris@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood@dunelm.org.uk,
	siddharthasthana31@gmail.com,
	Tanga Joris <tangajoris@gmail.com>
Subject: [PATCH] apply: also check a "diff --git " line of exactly 11 bytes
Date: Sun, 20 Dec 2026 05:19:16 +0300
Message-ID: <20261220021916.1602688-1-tangajoris@gmail.com>
X-Mailer: git-send-email 2.56.0.388.g09a996e1ff
In-Reply-To: <CAKrRMNo39+LZu1KajF1TUSfd1USdmYU8+BjhpuBhCw=zWgTfSQ@mail.gmail.com>
References: <CAKrRMNo39+LZu1KajF1TUSfd1USdmYU8+BjhpuBhCw=zWgTfSQ@mail.gmail.com>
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

1406cb9253 (apply: reject a "diff --git" line at the end of the input,
2026-12-02) only compares lines longer than 11 bytes with "diff --git ".
But memcmp() reads 11 bytes, so a line of exactly 11 bytes is already
within bounds. Such a line, "diff --git " without a newline at the end
of the input, is still skipped, and the patches before it apply without
an error.

Compare lines of 11 bytes too. Then this line is rejected, because
parse_git_diff_header() finds no file name in it.

Reported-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Tanga Joris <tangajoris@gmail.com>
---
Junio pointed this out in his review of the previous patch:
https://lore.kernel.org/git/xmqq5wx6f1ry.fsf@gitster.g/

 apply.c                    |  2 +-
 t/t4133-apply-filenames.sh | 19 +++++++++++++++++++
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/apply.c b/apply.c
index 627f2fcebe..fda336cc94 100644
--- a/apply.c
+++ b/apply.c
@@ -1659,7 +1659,7 @@ static int find_header(struct apply_state *state,
 		 * Git patch? It might not have a real patch, just a rename
 		 * or mode change, so we handle that specially
 		 */
-		if (len > 11 && !memcmp("diff --git ", line, 11)) {
+		if (len >= 11 && !memcmp("diff --git ", line, 11)) {
 			int linenr = state->linenr;
 			int git_hdr_len = parse_git_diff_header(&state->root,
 								state->patch_input_file,
diff --git a/t/t4133-apply-filenames.sh b/t/t4133-apply-filenames.sh
index 43d67f2108..a9cb75953c 100755
--- a/t/t4133-apply-filenames.sh
+++ b/t/t4133-apply-filenames.sh
@@ -188,6 +188,25 @@ test_expect_success 'reject a patch with only a "diff --git" line' '
 	reject_empty_git_header only_header.diff 1
 '
 
+test_expect_success 'reject "diff --git " without a newline at the end of the patch' '
+	test_when_finished "rm -f g" &&
+	echo 1 >g &&
+	cat >no_newline.diff <<-\EOF &&
+	diff --git a/g b/g
+	index d00491f..0cfbf08 100644
+	--- a/g
+	+++ b/g
+	@@ -1 +1 @@
+	-1
+	+2
+	EOF
+	printf "diff --git " >>no_newline.diff &&
+	test_must_fail git apply no_newline.diff 2>err &&
+	test_grep "lacks filename information" err &&
+	echo 1 >expect &&
+	test_cmp expect g
+'
+
 for old in /dev/null a/f
 do
 	test_expect_success "reject \"--- $old\" before \"new file mode\"" '

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
2.53.0

