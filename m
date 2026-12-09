Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815565;
	b=GnHNDBa06qTmlMWb+dZ2i7f7446g8LSzc0ORjO0pig52MNBZbovPXEzIH9t4MpF+6u8P
	 mA7YBETRt23ef3zjsHL3TVigW0/oBHGpA7rjmXfW9iqS4m5IGMqBrpyKsykIlRK86SoFY
	 veDpg4XmhHcEW6WwXz6KaF18BBIgTcbfXqjCj+uirvBBsOaqBMxmr4cswTE69+bHek3bO
	 SylMyRWOXhy+8g7e5yJ4cL/chFVQRA5j5tSAr0gfgRuBvbbPtrwIWa9kiKO8sx34Uuz9t
	 tTGm7VCkDAgHX70x2pBChv4G2HAuMjtYCrvTVXDDxwTq2Am+MNuZ52yB+kd8mvpru9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=uW532nQrc6aWS2Kh84eGerXIr42qAmpwjthiqMF5HZA=;
	b=gAGuevjvUVihOoeYfNoaoos8uARq/ZWfufN/0XlbkrfrT1osM/2K8DpCjF5XSHuem3p5
	 5Pyzlp1K+C8ElhSEdThUVDIVUrq7WXiGnDGnfk6A7Vfz7A/L2L6vpeNhCeDX/tlNAKFP2
	 XKW0/3wj6NpGOCRAmGb5765WPly+VO+vSqYjIiaulL0uUD7Ks6sRwPayJiG0YZPfreqP6
	 EwaP0CP8Qha8CMKSPpz+noV6Z7l01unMXm3mG70L8yduIvSwfPwMfzCkYOzPhPDAuCOi6
	 45cENABYb1dJSmOHBCqBjCGbFZCg1uDuQVn3zukly/BYghVmfEt/go6GeueK28X53ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Prl7a358;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66A8A606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 11:26:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66A8A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Prl7a358
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4a68190a2a7so660915f8f.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 03:26:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815564; x=1797420364; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=uW532nQrc6aWS2Kh84eGerXIr42qAmpwjthiqMF5HZA=;
        b=Prl7a358Wt5UrwHZWNCR2x8vy7yq0QfVFvEM/9ARAv/SXyOPX+Kjx3JT4OjTBn/eVO
         /tyWLcWzpLu39NK4+d/MmdZf/4qpgDcMD18QLk7NYtDsDuDgFJCDoUaWf1czLJfXPF0R
         sxh/OTS8OrUk+5pDvXIHiLRijl48xwzgTMOkTL7duk/+GmlatWMSkgR32fTGytv/9X4l
         AIfG0LIM+4SI4FDiHP47sa0O1ff3gS2IMRsajtl2vw60tIvD6bCA80QGGop1ibRgmlte
         d+Mw3uZdi/zccFuY0JWBsIRk/vVvKg70JmNgbWIkj9GMykeKnFK5dtR8vQgBbQi1v48r
         agpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815564; x=1797420364;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uW532nQrc6aWS2Kh84eGerXIr42qAmpwjthiqMF5HZA=;
        b=s/zq7+un+Uh1YlUM8DpKLbjLcRCJSoubnl1Gz6AEDtHQ3Yp1y5HcDrPgvXhMPUx99E
         W6J7XxMtRalQxT+evqyITRoHkOnJjw6Ldx1xXaw+flsF+JkyJIWLf2FDxxIPb6rTXYFD
         bCBSX4nKNu8t2L4n1tw280ctHaFzw8Fb2XzoTX0/dOlzLZ0yfmAVHcLhDv9BIaeRiMH7
         z5CME/wPjDWm+R3x2WZqY5n9CHjdc8yQ5KLVDE5Xfbxar/kZnJe1yHfTuQ7uQvMJkMW2
         HgIdY/LTEmLJ4j7tnvRxkTR4spgS474Fgrj7I6XikqQe+mKK+2DEhgeC9Xw0QlnzK9ct
         ckdw==
X-Gm-Message-State: APuU4Z8HlD6BomRArTW8o0nSIBmUi2tZ+3hztwBgttkkCbR4qQw6Mshz
	fJ3Dgz6BYokI3iCFp3yXIf58y82D2BuqzSI2dkVXYM5yyxeM4x1XtDZgFSSPpA==
X-Gm-Gg: AZFdTZfFC+krdudIEoZcHf8cZEPyLgYlYxVRfKSuant+6T7lVE42BPtXvEk3V0sUfJm
	dm7BUkg3wv/s0SNInA2rFNsJ19AmPtt8XD3nwC7qtwnWD+dRseYyPB5VbiesACSmEL0fGgBjNh5
	QntCY7PAfRnrbc448hPnd52NbfbmEH/al3Tt6yC3jOn4fxlH3Obxk22YOnwDa/1lJFl+diVhDPr
	wQe9nBMct2CIr6HxYuJQvPCTaibMum0t04MZpzK+S5K3kc+kFP4JNvTz2DozEMKV2ReRu8NKdoQ
	P1aUKAJyeP58OO20SYBbw/OUPK0hmTztlJebTxtDD1mkL+1Nx2Px4ENKoRlcDm1Jgbf+6HD3Kt5
	cQ3WlWWq5x/sVaSePzIvVZfZXrgp0Ib8ZkY4CrQviJlnxJ5NBK3BEqZnJ4FcNzRMlDXklHbFtpG
	OAnfByQc7CYUFtdoy6cio82fgBapmm0fowETxZsGGbURlymUzXOaBc3AhVk3Uoy6drUpYFbHt3+
	uRs10AWni/i1C2R24YO6xogKje0dm81p7nlzweB5dwnOnNhMg4lPbtw0aZ86qYSm+8kH986W+/e
	x/vfZyVc7q+WPQD72rJeI8h/d2+hOmIHgratDPyfHfXHwKH27qflSIIQ3U+689CsxJGrqv+D
X-Received: by 2002:a05:600c:3ba6:b0:4a5:75d2:c104 with SMTP id 5b1f17b1804b1-4bc0ed40f27mr46588165e9.22.1796815563580;
        Wed, 09 Dec 2026 03:26:03 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a521b70sm5976559f8f.58.2026.12.09.03.26.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:26:02 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH 0/5] meson: fix a few platform-specific build issues
Date: Wed,  9 Dec 2026 12:25:49 +0100
Message-ID: <cover.1796815302.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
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

These patches fix five problems in the meson build, each with its own
symptom. A build without Unix domain sockets fails to link, a BSD
build with runtime_prefix fails to compile, checkout on macOS can fail
at random, threads cannot be turned off, and "git init --shared" fails
on FreeBSD and OpenBSD. I found them by comparing meson.build with
configure and the Makefile, but each patch stands on its own.

I could not test 2/5 and 5/5 on a BSD, 5/5 on AIX, or 3/5 on macOS.
Tests from anyone with those systems would be welcome.

I also found a few differences that I left out. Some Makefile knobs have
no meson counterpart, but SNPRINTF_RETURNS_BOGUS,
NEEDS_MODE_TRANSLATION, SOCKLEN_T and NO_INTPTR_T only matter on old
platforms or z/OS. On FreeBSD, the Makefile also adds MORE=FRX to
PAGER_ENV since 995bc22d7f (pager: move pager-specific setup into the
build, 2016-08-04), because more(1) there shows color codes as text when
MORE is empty. That is only cosmetic, and -Dpager_environment already
lets builders set it. And there is no equivalent of --enable-jsmin and
--enable-cssmin from configure, so gitweb always installs unminified
JavaScript and CSS. That could be added if anyone needs it.

Elia Pinto (5):
  meson: require threads and Unix sockets for simple-ipc
  meson: fix define for the BSD KERN_PROC_PATHNAME sysctl
  meson: retry open(2) on EINTR on macOS
  meson: add an option to build without threads
  meson: enable BSD directory and fileno() workarounds

 meson.build       | 34 +++++++++++++++++++++++++++-------
 meson_options.txt |  2 ++
 2 files changed, 29 insertions(+), 7 deletions(-)


base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
-- 
2.53.0

