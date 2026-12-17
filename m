Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497519;
	b=trEbmzI9NafMncSveWC0wX5z6oN+Cm9K9E0+qqo9U3bfD8DsGnxIFassLwTU9wxS18mM
	 gPPd8CkIdg0XrSdzbg5CzO/Llh7KEmJPNp4aVmfJR5rssKEKPWro2ISG90fgxTjLxap5/
	 imsNWPmf+PbPO1GrgWl3SeqoxKwnY8x6F7AAIBwCVISjBQ8hfNk0JsKedKzXgCPhnNC3S
	 zdjXoVZEn5kp9V5O6dtaEe6gNwvq3z3RqaCdi1H/HxdYCcOJcb40J2swBLSeHAl3Ni8oG
	 ZzHtRzizKLRgqm+Camnr2uALez4CtTevrs/mDEhCzeJ/8g8znklfsNK6NTiLOv99KJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497519;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Fuvkot+/RxubJa5gDSQd4wQl4In/X0JIXGFHGv99IzQ=;
	b=Yw/EEO9/xavM7hqY8tSlOO9vXWvpO17jkXUrl1/hNEQG/GI7skVpu7bO3+KV9yl1dGhu
	 kdycCQTDrJXg7bVlcyAfwnTRasaAbrPdFJgK7kslgzTA41Xm+DMrWMvi0bvJQWKtKaJmp
	 5n55G7rn6m0Ekj+dQcdKLkrqUskxHauT8ZrSO6tCZMI3ZBLul1yQ9bqbe0iOnkjAZjcnj
	 WMXsbDbACO6FbwkQ/4s1qRuNCZ2Sa6JxTnRtbJjDSH8uJOMM+XNevLO+9Jfr2JVS/78Vq
	 pykCZ9chmKM3O2GV/f8oahwKXQAvhiZU1g5BqeKWshHWLmnqerfDZNa2+OhHE+2ZVIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2GZNyDm;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0892606A33F
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:51:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0892606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g2GZNyDm
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so3743685e9.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:51:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497507; x=1798102307; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Fuvkot+/RxubJa5gDSQd4wQl4In/X0JIXGFHGv99IzQ=;
        b=g2GZNyDmIe6JqVO+SZZBA86SdAwwzBgWmmBP4Hn/ky5TlRqiLChrbEV9mU0x0ZxM2k
         7wUjEU18sRRE/DovD6nRpRHedku7mm71LnxZLktOqyn6tkq4mzUXLpdKEGws1ElYhMlc
         p0ojX2hN44F/QL5Fl5EaqX3xxso7o4QFZfLy5L9LMoLB6pazNN/WTZTaIA7DF2SfN7Gs
         DCVSTZSBC6tuFDwTz/PWLbtf5lzeViEy6Aap/POkhu9Bvk+WJTClRTL5bDLupY6yoea/
         VDx5SYmpoUa9sWPDkNow2bK9HRaz++KiWgYzea6QLdLC3LCRbghP7mROO6/G79yRkDwd
         41KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497507; x=1798102307;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Fuvkot+/RxubJa5gDSQd4wQl4In/X0JIXGFHGv99IzQ=;
        b=oSO8AhI/NFBx+bZlVMDDe5v9UWAs6T91AdPP9nI6ylDlgiEnIspa1ZRF6rODONKD11
         XFDjmYt7j29I2kB78IBz3VMCr8l1QQgCC8eKzq1pzgnXeFk9skBifiJFTMB7SPSr1PYo
         uNmg4++1M1O7F/7867zWlKDTf8ne/q191ki2f+44lIRMnnObtuVtcMMumXpe+UmB/vgf
         U6g8vNpakvCu/IrGwZG6eWrfuKvjtrSc4NF7G/NU196d/4RzVlvIitYFkEVy3+Sld1/R
         1oylwsFJ4qjsysUKwpdT5LH8e43lcsSGqvIyaV6Kvod45gufpfeOkSC6ONmtiuxpumSy
         nhmw==
X-Gm-Message-State: AB4q+uFskDWFtbLbQyFItlDMYFVIFMa7o/cf0exDItfVsiilYj3heffo
	2QZY234bT+os2ZXheYK44SO7Ur079K4rESxHqEJ8d8xquI0XNq7V6pyxeK2ubhf8Qx4=
X-Gm-Gg: AZFdTZeVuHF856DKFbSMQ8L+mbUSF2B+oSt9DT9ruOHEusa3XWyUkGNaxUTwxnRnDhM
	eFX7Y2NAI67zrFNORNEgrnbtVKxchwsd/p2DU8UahngYPKu8R0XVpvMpZt8jyMEarHKqYJ0VNAu
	LSvyWGYIVw3svue5JxHzKkkXmCmsA5YHNbitSUil1+dwM2ZQLrogxCiEsmevee9jTuBG0CHPuAJ
	IWcsdttN4nryJpOJVZ5kjS82Dbjva/A5NZbwEHtop8Y7UVAyq0dFhq9T+cL4Lf+Z2r6WxXSkFPJ
	BFv1M7lnc6o8Gjqk3jU9wXb8aT3PQT5bGtw5WeXgZwS/GCoJP0raeKFN63becJkjdb1RJqJwawx
	O1Rrz1o4qFjKOVw9t2fc3mXuKt8h/pXdpYs+R7a8JKi5Hc5nrgp5S59ULra9L9LlKLhWZngo1pV
	SXC0OwBgLtPME8zUgncUiA1JFtkfMg9EC91wZwbuaMG2dLZaRmgCn82oP5F6dH2eeaoCdXMZ92u
	XWvXaF6qoMqAc1GwklwYlsgKy/CI8bB4pH4WX6IF+fHg0GzoGuYhVZaqxeUrvldHD1DtZh2U5Es
	NkpOZLBpAfFBllN5ibnZkvkn6OIjWXduEQDWdFHhzVDILfEtLw16ffKD6yaXFS+bAlp32ZAV7cA
	=
X-Received: by 2002:a05:600c:3b8b:b0:4bd:a0a3:4dab with SMTP id 5b1f17b1804b1-4bda0a34f72mr12356745e9.29.1797497506828;
        Thu, 17 Dec 2026 00:51:46 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm185082035e9.5.2026.12.17.00.51.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:51:46 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 0/2] fetch: document that --prune-tags needs --force to update tags
Date: Thu, 17 Dec 2026 08:51:43 +0000
Message-ID: <cover.1797497491.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797430656.git.orgads@gmail.com>
References: <cover.1797430656.git.orgads@gmail.com>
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

Changes since v3:

* Renamed check_child1_tag to child1_tag_matches_testrepo.

* fetch.pruneTags in config/fetch.adoc said it keeps a 1=1 mapping to
  upstream refs. Added a sentence that changed tags still need
  --force.

Orgad Shaneh (2):
  fetch: test that --force clobbers a changed tag
  fetch: document that --prune-tags needs --force to update tags

 Documentation/config/fetch.adoc |  5 +++--
 Documentation/git-fetch.adoc    |  8 ++++----
 builtin/fetch.c                 |  2 +-
 t/t5516-fetch-push.sh           | 33 ++++++++++++++++++++++++++++++++-
 4 files changed, 40 insertions(+), 8 deletions(-)

Range-diff against v3:
1:  6ee374acd4 ! 1:  6e44fba0e2 fetch: test that --force clobbers a changed tag
    @@ t/t5516-fetch-push.sh: test_force_push_tag () {
      test_force_push_tag "lightweight tag" "-f"
      test_force_push_tag "annotated tag" "-f -a -m'tag message'"
      
    -+check_child1_tag () {
    ++child1_tag_matches_testrepo () {
     +	git rev-parse testTag >expect &&
     +	git -C ../child1 rev-parse testTag >actual &&
     +	test_cmp expect actual
    @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
      			test_must_fail git -C ../child1 fetch origin tag testTag &&
     -			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*'
     +			git -C ../child1 fetch origin '+refs/tags/*:refs/tags/*' &&
    -+			check_child1_tag &&
    ++			child1_tag_matches_testrepo &&
     +			git tag $tag_args testTag HEAD^ &&
     +			test_must_fail git -C ../child1 fetch origin tag testTag &&
     +			git -C ../child1 fetch --force origin tag testTag &&
    -+			check_child1_tag
    ++			child1_tag_matches_testrepo
      		)
      	"
      }
2:  ddd16353aa ! 2:  ccb192c0d0 fetch: document that --prune-tags needs --force to update tags
    @@ Commit message
     
         Signed-off-by: Orgad Shaneh <orgads@gmail.com>
     
    + ## Documentation/config/fetch.adoc ##
    +@@
    + 	`refs/tags/*:refs/tags/*` refspec was provided when pruning,
    + 	if not set already. This allows for setting both this option
    + 	and `fetch.prune` to maintain a 1=1 mapping to upstream
    +-	refs. See also `remote.<name>.pruneTags` and the PRUNING
    +-	section of linkgit:git-fetch[1].
    ++	refs. Tags that changed on the remote are not updated unless
    ++	`--force` is given. See also `remote.<name>.pruneTags` and
    ++	the PRUNING section of linkgit:git-fetch[1].
    + 
    + `fetch.all`::
    + 	If true, fetch will attempt to update all available remotes.
    +
      ## Documentation/git-fetch.adoc ##
     @@ Documentation/git-fetch.adoc: references from multiple remotes to the same local namespace.
      
    @@ builtin/fetch.c: int cmd_fetch(int argc,
     
      ## t/t5516-fetch-push.sh ##
     @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
    - 			check_child1_tag
    + 			child1_tag_matches_testrepo
      		)
      	"
     +
    @@ t/t5516-fetch-push.sh: test_force_fetch_tag () {
     +			git -C ../child1 rev-parse testTag >actual &&
     +			test_cmp expect actual &&
     +			git -C ../child1 fetch --force --prune --prune-tags origin &&
    -+			check_child1_tag
    ++			child1_tag_matches_testrepo
     +		)
     +	"
      }

base-commit: f7de81456940dd6f3274e461149bba12965de609
-- 
2.53.0

