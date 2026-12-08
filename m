Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796750096;
	b=hB8m76oOdiImSy3ltWtFN/5Aqdp5lKtn3Go3M8sHEfLRg+FfU4gzpU+QO+trzgHVI7o3
	 iGuL3eHpDzw0VyftjDPcY9Xrf0YRoZTuImcf2XsZMvCSDg9qZMY66VoPakJNLT8qX9u18
	 0vbHsd9RYSQpjvORA0+wg2FxGzIeJqONxKPJG+TF/jPDDNObskFxAxtSDtCTqGX7lMPla
	 p09WhVVQlOPz2vKqv3KWOmbr3cFXQyItyWlpDGl7ESZZtUxTRi/d7P/3Qd+vQidbD0Pjp
	 5kzTk8pkHYa0hcHm39NQpWiIl7O1qDX0VF95Dn3q3h8+Uad8ElC+UgNmjgazSSUDbkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796750096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ZzrK4y0bpQ1SioBQ6TdvIL1Dqza+acKZuLkUUQ+f6Lo=;
	b=DM6Ox5bHyB1t/eQqIqBLLAonourLOQhTqPBT42TDR7tSglGOUlZuTPkMGSwhRBPYJYfx
	 nEME/9pgBmdfEz66joa6ztR/xwKAeQvrk3cXkMSVLkQRfyWqAQVko1MuCFH2yZ6y0SfQh
	 kw/csh0i9tETiPvWULF12jKRmU2qjCY3ebmna3+3+OjbDU4fN/WRlEA7YRPht2jEAQEFd
	 bJaQl6S75X2zGVjVXg2yxOroJ8zL8rxLXo2U7+nPvo4F6FNKqRhd7bwMBcljDmAXo1Yck
	 dHnwerXPoHTKsDUC0QF6LGd48EbdM5jskAUH4TGqJr53P8bUoClslBHV5otCKLCl/iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0e28Wid;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92460606A682
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 17:14:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92460606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K0e28Wid
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1b589050416so8686c88.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 09:14:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796750096; x=1797354896; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZzrK4y0bpQ1SioBQ6TdvIL1Dqza+acKZuLkUUQ+f6Lo=;
        b=K0e28Widdpikyiu5725gd0bCfEWsEPeF8T3ZMLPbF0X3dHgbfVKhfn4uAjZ/0kxWby
         vXqr9/AeDUEqjF6ElNkGHljVxt7el3+LtL23jJONWGnl62gB8aIJ+w1agZkp+oTRLR3T
         naVAlqmXzHo//teJNirX9VdYcGg7na4YXQShCVeTZGHfpnIKjcmwjLnTeH7wCC1A/TIc
         pHqAB3kWFs8IcEwX7NJbLy8NDSa4psTNpLRY+q9Z0XxaavjIUFeXIJC8zxp55w76sRkJ
         sRSbm/VTY2Dc/sgDqgsJHNB0iViiMn7aLUkT2WQQ+vl9p7yk5zgMrUxMOOT9wwUdMBlH
         ibog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796750096; x=1797354896;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZzrK4y0bpQ1SioBQ6TdvIL1Dqza+acKZuLkUUQ+f6Lo=;
        b=JyIloifqzcT0kIsNeb+Q3k8M7tDj149KomFJOZCDJVVQ49/h4nG7FNurDuz9JmkF/X
         2kLpJ2LFm0iSFuIIYn6VguVadgi52AhkDxM+Ni46xtlLZkzLfacAYS3eQccR4rljgXv3
         P613I6Ut0t/ugvI65Cr/mHETUBsxu1WWNDO/JHe6I3cFPVyk1YcE8dZo2zdo6W0R+h2n
         0VondcJoEeQotg8OQmFSjAKD6owoI3/8b4QRqgwSbRQPsR3bZ+fqidxxaBlLbCD7GhXm
         Id7h/RGKHTfn52Yvxl8eDXky27npwOwtXrHiREZ5euR4maQTnG/q7kGCgsrtfOxpJAQv
         UUwg==
X-Gm-Message-State: APuU4Z/sLrONTnujsYgARfPbHfgLPWzPO+ZUc2uDtdSpmf0ofo6pc2Mt
	EzPWhcUIrPBvxlSCJDQn2vdfgHtIkfTkivosLn23DDWQBrOTLYp1wvla41YXYg==
X-Gm-Gg: AZFdTZdSWc9CaFytGloVRg/W6t26J29R8BLYbM31xSSLMAuBwUEczmb+ngimA+OUZCm
	8MEpXEYOxlSyCqag08M63G5kuBPRlpMBfHQic6L0bGG0YwNmTbXYmOA6ursS1+9WA5+6RtHl4A6
	GT4v2ajd2IKii9v4+2KrJM2FVGpWoMv6C7hnHmvGb1uIh2YD9JMsiHKDMH5gGd7bj4oGydlLGUw
	ZnFXbPRljgpJTjrxSOw4L4TFmPhDpMo634aOUFO6vKsw9X6KQRtG8BdPAr9UbL8oBrGWj1NibZg
	Fhch+1u8WltyPg7Nn4kqc+vcY8FnCT5+8B2sHWbHH7hK64KBliaZbGpfLiBuoLyJOzwXP8/+wEO
	8A4t37UK0DH3i8VSAz5fc/pZnfU+N8DRwB3SCITs1CeJpYh3T23VhOucwcb/wcxutoApPA6qPEK
	yxGoadz8JtYEF2PFO0J2J2C9bSTlQ5iYWHQAB4TUX0bTBhdZlbOTY2dliQQg8589ayyvRy0Bcch
	EJicZX1pJm/lPQh/lfaFg0uqF2Tz997bZm5JpKtp0nhyYT1682Yg72glknl4XpeWuNYP86Aph0C
	SBI5Uj/kLYxsCaAr7jltnFA93mbGWmDu3g==
X-Received: by 2002:a05:7023:90b:b0:1b5:f6c7:1069 with SMTP id a92af1059eb24-1b5f6c71316mr2792168c88.15.1796750095385;
        Tue, 08 Dec 2026 09:14:55 -0800 (PST)
Received: from [127.0.0.1] ([52.161.180.238])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d646217esm41162672c88.11.2026.12.08.09.14.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 09:14:54 -0800 (PST)
Message-Id: <7de5c116c89d08ca9282ee5efbc615e2afbcbe00.1796750091.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 17:14:51 +0000
Subject: [PATCH v3 2/2] tree-diff: keep saved base length as size_t in
 emit_path()
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Kristofer Karlsson <krka@spotify.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

emit_path() saves the base path's length before appending an entry's
name and restores it via strbuf_setlen(). With entry paths longer than
INT_MAX now preserved, a directory name of 2^31 bytes or more can
make the saved int length wrap negative and sign-extend to a huge
size_t, aborting with "BUG: strbuf_setlen() beyond buffer" instead of
failing cleanly. Store the saved length as size_t, matching the
strbuf's length type.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 tree-diff.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/tree-diff.c b/tree-diff.c
index 38ac465666..2ffd1d1275 100644
--- a/tree-diff.c
+++ b/tree-diff.c
@@ -209,7 +209,7 @@ static void emit_path(struct combine_diff_path ***tail,
 	const char *path;
 	const struct object_id *oid;
 	size_t pathlen;
-	int old_baselen = base->len;
+	size_t old_baselen = base->len;
 	int i, isdir, recurse = 0, emitthis = 1;
 
 	/* at least something has to be valid */
-- 
gitgitgadget
