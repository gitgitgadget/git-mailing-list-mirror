Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797717343;
	b=ObdLU3RPqMh0iAoTc9jyXJaiQM9gXxtPzPc70dbIqAIV0KD6aMLc8hA+W8EQlmw55eEL
	 mNl1CzakPN9tK3BsK2zNVdLxJ1oUhg+xSTeo1ertIVj/p+uwRKwINO7fN+kkYN8X2oOaq
	 S4ku+ImPR6U7gOrLYa7arK3WSEIOigOPjgnAtW+BYOqIZid7EH2YZw2CpFcJJDjHtgDwD
	 elsOWHHGiEbzLqmDyBnX/x6A3DEcgZ4bu/nqsGTETdbtuxEwOMcAi4oz+dZeZAQB3vxrh
	 hr0K1ndY7rxTLFDZDeY6A/FF077FH8vXZLCNLuYFaroYxmrrvt7iODA+aeKdg75VDOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797717343;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=3g1rCfDs2gey6ovrWbMTZe/lctFAI7mIyjXg+UWmP7c=;
	b=yOBb/xoLHYPf3Gl2t/ExnoJFbm0fH/GrrtNDhSflLdQVhth9pI/yGzSVSUYIfc6FTkcu
	 PVAzCyL58UtKDNBipiCIgIuo/KJ/SmPegxIci38ZH0eD/h/1DEd6e0L1KVwRqgxw+deA3
	 elsvqymdMsuWUFI+SrcCZVvzTWQfMl8KHSmegGMYOykoDjYk8uXLEPjrEQV3Ee2227CiQ
	 kVG646MgLJxfsQllTCCyYabfWsyDGOs7Pcxo/iK6izN8GQ7LX9K7yQVqBp84VTNuGiFeI
	 +oC0mRTURfyNfQRmHdAUx+Epn3V5CClB54NzALf1zOKL1WOnpW1yjH8/5dTZNmf+O1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3y8WmuT;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91B36606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 21:55:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91B36606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Y3y8WmuT
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924848e9a9dso120606d6.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 13:55:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797717341; x=1798322141; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3g1rCfDs2gey6ovrWbMTZe/lctFAI7mIyjXg+UWmP7c=;
        b=Y3y8WmuTMqyP/sz9evjmGIp2KyosZla2BjPX9PUFyBcgO960QfdpIvqZU1lQHI47Mf
         SW1Nw5PqRs+frPJTekb6zW+IqadVKYZ40zAll2WRLuz0k2/d+L6tfKqTVQrEWijACql0
         /hGig4Ze56Lipy5ktUlqdbTylI5dU9XOsgVo/WAmo92KJLAk7WkPagxDtXgHFtZKXSMz
         PED5yOhID0Gyf/eBuC4xsewy5sa3UA6D8jV2HGSnWJ9D2SKgboKbxkGyU/qo2YKZcYRX
         nx8dprKBcVgLGzHaD7P/Jlfy4cMgn2M5xvc1fRrx24QrwFlOnovxBw98Mpv9201fjOBT
         vH8A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797717341; x=1798322141;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3g1rCfDs2gey6ovrWbMTZe/lctFAI7mIyjXg+UWmP7c=;
        b=vn/HBiikx2UzUjR9wlJYpmiA9o7hbDCyRMRLXp2l+ZziVXw2oeE5DNynvWMne1h3Au
         ad35Nikz4nmj9XUVTjFRj59K2iUR7pDxWVCZFhYlwLxxqQEui7t/8DqEXZrOn9IDfleY
         HynLXtV3cmRFvRcTr1L9wCD/tFDll31i+AjX02zR2m9iCQfQ9g2AvaK6kkl4KMgrDVKO
         EIvI4EI1qXlYbtpOdLJkVYExohJXGWxvcMMj2UmS4bCGFiTJ5eu2NOfL089PsnJUMSdh
         fji2C04ZfhdYx1Z6+sXED8BI2VPd51MrxClzijjnbeQPf6w+EE00pRnvQCv2r4OsOf/S
         Re4A==
X-Gm-Message-State: AB4q+uEEgt8smnY+8FqwzdjCm0o47iMUL1sUklE/sYm0p8BQsN8QedzV
	7lGokYcTOxDVg0MY+d+MCc+Le2cGtOrDUZQzE9HBcP4wa1p/mxT8aBafix+umg==
X-Gm-Gg: AZFdTZei0oDgwtZgyjL9+GqMGGuGbkIjErHzyxVfzUsErH3RM9X9u+8cAwu6QAAd5yV
	H8Fg052QaU7EBFdKe62g0Bl25XD41gG06HneQPjf8zqqoXRPpCanvfHKnxxUSqFALhCEYRbVISH
	b6ZUAPSIpMuuf4LnKJSqeDFUPxGzASG52tetGBFHUKTRLuUkd3omY6ASq6hbLidZNy6xfR7JlYT
	A6ZdmTi2r6O67p2CACGxvDlLAoc/adDNreK6lO9ZVTWcbKPOLGsllEhpvyhytyTrhCMJ3PINmBj
	fiSfwUGbGz+IcOljJtDClMRtJzL3RbNEuvnosreLejI9vJByX90NO8mKLNwZbymdYcB/Me9qVyb
	FssnkgOsbeRbx0KqTxnxzEtILFQraffyrbPDpu3EvrV5uNZJD6VlUaanaTsm5hpI7H3ktkB/E5n
	3aGCL5uO4LLDwrAebk2ep+IOUjD5YNoK9lxHVU/RNk9Hl5UxLwWevXr8y/COLrGrvIYjNGSvPHE
	+ODWrVZQQUOqkrNm7DjJ6gKCGiW26IkXS39YUz7BswvivlWZLO5yWFl1WLRAYqlR2DFV4usmXI7
	ulRURmIft+uzMQkoRAVHPip2+SeDaGZdo0oIXdPUPJvPL+RdUgwkjUIV
X-Received: by 2002:a05:6214:850e:20b0:924:77ff:1bbf with SMTP id 6a1803df08f44-92477ff216cmr27383446d6.1.1797717341449;
        Sat, 19 Dec 2026 13:55:41 -0800 (PST)
Received: from [127.0.0.1] ([135.232.125.183])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef2206bsm20126256d6.22.2026.12.19.13.55.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 13:55:40 -0800 (PST)
Message-Id: <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>
In-Reply-To: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
From: "unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 21:55:39 +0000
Subject: [PATCH v3] credential-cache: do not return expired credentials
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
Cc: M Hickford <mirth.hickford@gmail.com>,
    Junio C Hamano <gitster@pobox.com>,
    unlinkedbyte <ygm03@protonmail.com>,
    Pol Acedo Montagut <ygm03@protonmail.com>

From: Pol Acedo Montagut <ygm03@protonmail.com>

git-credential-cache keeps each credential in memory for a limited
window of time and relies on the daemon to forget it once that time
has passed. Each entry's expiration time is computed from the wall
clock, but poll() (which acts as the expiry timer) measures its
timeout against the monotonic clock. On Linux, that clock does not
advance while the machine is suspended, so a suspend/resume cycle
pauses the expiry countdown, and a credential that should have been
dropped while the machine slept survives.

After resume, a new connection wakes poll() before its timeout runs
out, the daemon serves that client before calling check_expirations()
again, and lookup_credential() only checks whether an entry matches,
not whether it has expired. A cached credential can, therefore, stay
available well past the timeout the user configured.

Make lookup_credential() skip expired entries, using the same
comparison as check_expirations(), so that lookups check every entry
against the current wall-clock time and do not return one that is no
longer valid. The skipped entries are removed by check_expirations()
on the next iteration of serve_cache_loop(), right after the current
client has been served.

Signed-off-by: Pol Acedo Montagut <ygm03@protonmail.com>
---
    credential-cache: do not return expired credentials
    
    Changes since v2:
    
     * Signed off with my real name, as per the [[dco]] and [[real-name]]
       sections of Documentation/SubmittingPatches.
    
    Changes since v1:
    
     * Reworded the first paragraph of the commit message to make it clear
       that the "window" is a window of time, as Junio suggested.
     * Mentioned in the commit message that the skipped entries are removed
       by check_expirations() on the next iteration of serve_cache_loop().

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2522%2Funlinkedbyte%2Fcredential-cache-expiry-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2522/unlinkedbyte/credential-cache-expiry-v3
Pull-Request: https://github.com/git/git/pull/2522

Range-diff vs v2:

 1:  dce2e652ab ! 1:  8383b328e8 credential-cache: do not return expired credentials
     @@
       ## Metadata ##
     -Author: unlinkedbyte <ygm03@protonmail.com>
     +Author: Pol Acedo Montagut <ygm03@protonmail.com>
      
       ## Commit message ##
          credential-cache: do not return expired credentials
     @@ Commit message
          on the next iteration of serve_cache_loop(), right after the current
          client has been served.
      
     -    Signed-off-by: unlinkedbyte <ygm03@protonmail.com>
     +    Signed-off-by: Pol Acedo Montagut <ygm03@protonmail.com>
      
       ## builtin/credential-cache--daemon.c ##
      @@ builtin/credential-cache--daemon.c: static void cache_credential(struct credential *c, int timeout)


 builtin/credential-cache--daemon.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
index 65cc619bec..4e37260cfb 100644
--- a/builtin/credential-cache--daemon.c
+++ b/builtin/credential-cache--daemon.c
@@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
 
 static struct credential_cache_entry *lookup_credential(const struct credential *c)
 {
+	timestamp_t now = time(NULL);
 	int i;
 	for (i = 0; i < entries_nr; i++) {
 		struct credential *e = &entries[i].item;
+		if (entries[i].expiration <= now)
+			continue;
 		if (credential_match(c, e, 0))
 			return &entries[i];
 	}

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
