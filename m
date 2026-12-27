Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798373699;
	b=o7O04cOdjKxJ8zdpX/5oDbx1dNAt614UX8Sq6TjMiLGpQBex6R16eWE2RoF6//PkB1xw
	 dM7bjNLFlsg/qq/Uup7G5aKGefBPSqcElTd7mO7+xtlFecTw0gp38BRtE4NAbNvOQFrHc
	 s0TyPlmo+13V+XLla7fk61zllyFX/9V91Uoh4SaYZf1AaVFoedMw3sc5XP36EqZ9nm4C5
	 QchZPmjmVD4qFMDAJbl+uPGi+00x4ib1Y7fsZndpcFEC8mPSSqnxJ8LTEnjrQJ5Ovlr4s
	 Az+D6pLpkFlyrIFQsiS6ok2gOhw3/xOVCC/rR+QLD3Pkizi//C/PvUxuAE6FYAjieKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798373699;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ucl15oQKVBMvcFJlvIKC1pNAbPrDfXMF53JPNc35I2U=;
	b=LpEQ8xWD0AU6BKJsuDu/glP84l9TtnJmXxqT9MSCQlENcdmTf1quRXIt+Ca56oTFZgIj
	 rL4OToKvrb2B5f2zXtkvjXTb74kTbfssnGKkJnnZARXxGVeQ7qXtwDgmuemTrnD8FD63R
	 tqbIvgkkjJdF9hoVdotLF7TFGM7e4NbtveuG3NOKEuryFioPY86vgeLuo2qyXzmEU26cb
	 SSnbYpwsC1x3/6EGvuwJovXxki6nmykmjlgTWE9jfMoi/DIHIeW6Gs3DPEo6ZN+CG5K2b
	 dTA9ZiP6p/k+MYj0FF/GxO8KfqUlbwthvMJdABUQiL3yGwgeVjZaS/TzOurxNT8hljA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UlhrDz+;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42810606A32E
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:14:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42810606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0UlhrDz+
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4eff4679153so3819887f8f.2
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 04:14:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798373698; x=1798978498; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ucl15oQKVBMvcFJlvIKC1pNAbPrDfXMF53JPNc35I2U=;
        b=0UlhrDz+lUZqzi+6l11o+duGyeVjv1wx1b89wJoqqdsosMCkWrGMNRfuG42PAihbIY
         GSYmkXVd4AcBPSxIPBDm2X6GsfyJ6IjlBoR1FI29RYPoLaXsnMj1SX8uLT9MDwaV6xTi
         I7QOv6G7LD358QIey/Gw5jck0aV/EfzSzksY/QdvQGI+j61XzyYrcGMQMd3y1Q6Rrcbq
         u6Y3fobmqQWw43rz+4oENGKmEX4TwYp8Wi1GpaCspZKC6Hd4UsLDNVXkURN+6HXzoLD8
         5XYiQtA6nKmYPQ/0VcM63XmvakXXqQ4cnUL4cpK8BK5HFuTVrBeYAGZVd1OLz9mp4SvT
         lLOA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798373698; x=1798978498;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ucl15oQKVBMvcFJlvIKC1pNAbPrDfXMF53JPNc35I2U=;
        b=Je/aVIhaLw2aqfTQyw+v6TlzhLldQQ4fr0EF9exEyYJ0S0CZpyKqLO+gffPwRMfxQK
         NcY0/aJi7YK51z9TAybvPjTmQWgpsn4ndB4PeSPq2mDw3bwxMqe43AKe5UTZMGipobts
         vnnTllEkOnLlYq+RE6OsDFbJAD/vr3nNhLdmK035WsfbBx5mpLXMpnoIOj2AEBEJ/P+S
         I1OL/eNr50hwmX1utVYleayKVmv3/SSozwW5zY+noj4xOGhT0fGtch5mBOPnZkcr6SEB
         GXZP5Q2fnrPT8yRmLyH1ne08rySJyxp6tSBFXupcCQmd0mrByCH0USIFD3cyE4UkhUCa
         zRFA==
X-Gm-Message-State: AB4q+uGHZYFs4/B1f3iU7Huhe0uDmQeYBh7Dg0aifg6qwS6tz4A0c/5l
	KY4kqnAkJlJrAAZx0UeDo7RHKesch7+yvFXAiuIYS48ytliyua4pefqUxYBO1Q==
X-Gm-Gg: AZFdTZdTxMxL1om2sWUbnl9xIadgBiumDAV/qRKRd1tX3pj0ZdD7n1SvbqdIE+1maBw
	7ZF7eFM3fOcJXlQaE5WeWXre856EguKucEsbtAf9pCbvbqaOxNSQ0kIpfY7bFYjWWq23Ya7UAkL
	IVLnA9rR0pls31OSgPOLWn5IByjcj9g1r3tldleWPpNvWlJVDcgTaT8UxsXrrsta9V+tCE5V0tM
	9LWQ+itER/WQsWEmDQg2wAtl1oSEolTlvaJzcbetbkCmZmDAd3hbB0QQj/0foD2KQtbD8WaY2VF
	26lbkJtQdUCuf8RNnNRp6Cv2vpwnoI5wv0nfwXzLd8Pvmxcg0GpW9X4g4StMogIquu9jacatRfR
	5wgqtcrF1kjvdsEKHhA9m/QGfSZ9W/MwUGv1rOwWmFTTcxQGNCDwHMmVS/tKTmVCN3svJQnFLfe
	L/kPDkRvgclX8Q/QzjzL34UwoKSCmi4kMKeWXFHS0iHRWH+do/VU4u2qEZYbWfU/EQ+p3Emn2x4
	OaxC+KxvFdREprdiDugTpR5LR+cuOUeqKzukpZYMvX4g61hgsxQEC4/3Q2zxhMKbSqEM2K3UMeI
	Q4fWEHPfXh5zzDJxLM7d6Rr7TaIf7Eh5/NjDYQEE6Q4Z2+xGxJqCtcrnYu4yfvfRa5zUqkRDlvj
	/QbDoKZPVpFcogD6/
X-Received: by 2002:a05:6000:2301:b0:4f1:4e90:4d24 with SMTP id ffacd0b85a97d-4f14e904db0mr15400375f8f.37.1798373697553;
        Sun, 27 Dec 2026 04:14:57 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.46])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f01653ea71sm35066770f8f.13.2026.12.27.04.14.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 04:14:56 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Alex Riesen <raa.lkml@gmail.com>,
	Brad Smith <brad@comstyle.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH v3 4/5] meson: define DIR_HAS_BSD_GROUP_SEMANTICS on FreeBSD and OpenBSD
Date: Sun, 27 Dec 2026 13:14:43 +0100
Message-ID: <415716014c9619a33086b056ba30c3a3da780577.1798373497.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798373497.git.gitter.spiros@gmail.com>
References: <cover.1796971361.git.gitter.spiros@gmail.com> <cover.1798373497.git.gitter.spiros@gmail.com>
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

On FreeBSD and OpenBSD, a new directory already inherits the group of
its parent, and an unprivileged user cannot set the setgid bit on it.
Git handles this with DIR_HAS_BSD_GROUP_SEMANTICS, set for FreeBSD by
81a24b52c1 (Do not use GUID on dir in git init --shared=all on
FreeBSD, 2008-03-05) and for OpenBSD by d584219107 (config.mak.uname:
update settings for OpenBSD, 2025-06-01). Meson never defines it, so
"git init --shared" fails on these systems, and so does t1301.

This is not tested on a BSD.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
 meson.build | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/meson.build b/meson.build
index d0457979d0..e7b076c5cd 100644
--- a/meson.build
+++ b/meson.build
@@ -1303,6 +1303,12 @@ if host_machine.system() == 'darwin'
   libgit_c_args += '-DOPEN_RETURNS_EINTR'
 endif
 
+# New directories inherit the group of their parent directory, and the
+# setgid bit cannot be set on them by unprivileged users.
+if host_machine.system() in ['freebsd', 'openbsd']
+  libgit_c_args += '-DDIR_HAS_BSD_GROUP_SEMANTICS'
+endif
+
 # Configure general compatibility wrappers.
 if host_machine.system() == 'cygwin'
   compat_sources += [
-- 
2.53.0

