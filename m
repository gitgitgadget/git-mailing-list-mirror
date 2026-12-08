Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796729757;
	b=P+WaptuZdbiOLskfzQS8oHnIZG7ysHNUqX0BG2Ys2WxKiMrXapPwHSpMoBOJLQWAiIJx
	 ktJQefYUaI3ToHwA5g9apBaVa0VyFEu68hpGU7Bg+icZTRYTZYlauzPuLaGINn2gMxK6f
	 DkWfMm2BsMILAwy7DHZzdKJHsMHgEDbzMWjOe7Ct2lCl3BlZhEDd9wf3lA367Dw4Amy14
	 Bhom9yoo9F+R9ATD42HJpFRBHOctZEQhzV5JRKs84b6OWMFrG5qSNIrAb/nitTkmP5IBo
	 gzPkJJ/hT5UmErvEeI5vqhtSF3MvH7DS0zAqaQrvcHpboePfxTtivN2Obh94v2bG0dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796729757;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=X2vF0ZTfG1i1SDdYOoj+6142Q03xYI9W+0mIlQenLmU=;
	b=uNsv0fNaAkuXwwC7zNE4lAvW937HwQ8D2uI/uaM9druiu0T96DXoymI0TL/ahRCOtYxB
	 6sEbJz1VFb8uibD1mxCERjDtol2K+e0KMIPXZA+GR0XRS3Gt83KmfxY7dAgdG3fAe40U4
	 BBHxWC2x/tNUS6BYZoCHyHckG1mZFQfpPmJ3VuX1pi/C3rfa3yJXZN9V37kSs+EN7f8fp
	 0ix5Gfau9SR3sGfZX30pmCJj6Q3lj5OeET/VNihpHa9HvyO44m/rWEAE8H8322cfwQKC0
	 1p5y0kpxMPxu21uvTtDIkG4Wj8EtMHnuOewmv69bSdPtP6V2JvSb6rECH/0xz4wTokQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8JHN8Xk;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D37606A69B
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 11:35:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D37606A69B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c8JHN8Xk
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-492f0a1b685so3656703f8f.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 03:35:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796729755; x=1797334555; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X2vF0ZTfG1i1SDdYOoj+6142Q03xYI9W+0mIlQenLmU=;
        b=c8JHN8XkPAGWjmhIYh+lH5F1gLhHs5piG0MiIVyqkOIqTSJCCYQUCXpiue/BCgKxGv
         nebmkXt+N1ITJAedQ0nU5EAoRgoL/06Rtp54tXYeo1S3hHddeZBLbFyrg6h4LKECl/sV
         DApnX0oRoI9Gub9rfm+mDZ+rUS3WUze/zAdUEMEVBOvhkU6pC7Y2t6Q/wrg4gCbaAlS7
         1hubHj9/dAUOm11SMdnGOrpCaN3rxTxiffihbcAG2834MUVoZPRtpQxs2o6Y4ByCoZeP
         XXL4qa+nJHEa+dCxrEB4emww6aytD1bApbskNGchWCnu31zIuvINs3gNqn9XCMjhiPAa
         40Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796729755; x=1797334555;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=X2vF0ZTfG1i1SDdYOoj+6142Q03xYI9W+0mIlQenLmU=;
        b=FjVUMVYtjCt753B4dlpV+Q/IMl0B9rEtSQpOiZIvHS9Hva8F52Sz/8zFG/wYkmqtCy
         0dAXxWMLTQWSRnu1Y4HUFrSVWQZ0cKf1XMVc8/HuLt/WbtcC2jfiTjrS2uAQQRrJ5irj
         va5Cut20bz6ys33dgjlq2aFBdg3QcBw5hEpOFTAZQO073IIGknqRtpiLArI5L+GqykRU
         4nRHoSL5URkopMzA0DrTOFFfuEzMzledb7S+K7EEF0puRnWB7y2CaAKU8Ob0k0nIVg/O
         t2MbyhL/FQm6jiPfMflCZZ4xYtdBgqRm7ZflmVJHi8UN6SSK4zz7uzoqC3Cdt0Vv87c2
         azjA==
X-Gm-Message-State: AB4q+uEzxBGDF5ZB7Uc/+UGOs6CDgHcs5BZY6HWZKky8Z+jJnFt5uThc
	hJeU8vt53IZwAe1LxQTMx0qOEbgFRknYbG9VdqHE5utJdLvmy5S3R73HId8rkQ==
X-Gm-Gg: AZFdTZfU+8+IF1n2gE9QfXkdRXacviTxhVnzAOQ2xFSEU+9GP5HZYt2enHZ+PP6/9NQ
	iilD8RWXRqf/CYDkZRICXAnqHXICU2Kbj4nwaiNpp+CGFnboQCffF7apU22HR8M7zsnQ8Ev623L
	1kWYeMT3FBBERMJEUzV0w5UU1Yr6Ssw36T5gcRLsx+z3Yvo4HYNYsiU+guJrRCfv9UBKwKIFcAg
	/lqqs9KuC2YZ+YGCyXfWV8/x8ji8+/Pm57t+doMaqJG75l+0U2LS/5Ri3xfwDsTdnDa2wQ2HbcN
	rxTGQDuL5W+GwRZEIwyJDbJWpNUFloejkwPL7HfNa5JtPYAOc0QVAM9hb2c8bhsi9+yRgBOxJoO
	cfLgCNb6L8NJpi95cz1sdPA5c1A48oc/gIBIsk9j/wEJXkyAYYM8xS2/xDxibxxKPuJ+eWsbCfu
	orNqGlx0GviTJHPRNkXBSN8JARDMpG8ujDrldL3ciQ+abUiurAhWaSao6ClO0a+AhfcV6h7mNdI
	K1vRX2QqjikNm4kXwSj+qoEd3DM6EgqW7MBP9ttLhJcWTaVM0pHSXm5Cc3genN3pyRTY1vifKar
	NobdeIjknYQy4/21lgIjzFoCQLA0JKNbGwdZsnvtdvToQ3FNtQ==
X-Received: by 2002:adf:f0c4:0:b0:48d:ff06:c626 with SMTP id ffacd0b85a97d-4d1eb12551fmr20815921f8f.35.1796729755011;
        Tue, 08 Dec 2026 03:35:55 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d17435e11fsm31721268f8f.51.2026.12.08.03.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 03:35:54 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	=?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>
Subject: [PATCH v4 4/5] cat-file: use size_t for the length passed to batch_write()
Date: Tue,  8 Dec 2026 12:35:24 +0100
Message-ID: <f29bc0282fcca141a0e0989b0c21baad5d86de3f.1796728916.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1796728916.git.gitter.spiros@gmail.com>
References: <cover.1795069177.git.gitter.spiros@gmail.com> <cover.1796728916.git.gitter.spiros@gmail.com>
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

batch_write() takes the length as an "int", but its callers pass the
size of whole objects. On every platform, an object between 2GiB and
4GiB gets a negative length, which fwrite() and write_or_die() take as
a huge size_t. "git cat-file --batch" then dumps memory past the end of
the object until it dies with "write error: Bad address". Larger
objects get truncated. Blobs are only affected with --filters or
--textconv, since they are otherwise streamed.

Both callees take a size_t, so just change the parameter type.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 builtin/cat-file.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/builtin/cat-file.c b/builtin/cat-file.c
index 8870a210ec..c846fe3116 100644
--- a/builtin/cat-file.c
+++ b/builtin/cat-file.c
@@ -425,7 +425,7 @@ static void expand_format(struct strbuf *sb, const char *start,
 	}
 }
 
-static void batch_write(struct batch_options *opt, const void *data, int len)
+static void batch_write(struct batch_options *opt, const void *data, size_t len)
 {
 	if (opt->buffer_output) {
 		if (fwrite(data, 1, len, stdout) != len)
-- 
2.53.0

