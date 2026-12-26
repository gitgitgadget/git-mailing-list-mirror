Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798255738;
	b=fZVEX4w1JzcisOIGJkDJRruXcZhB2OX10eSOwmzZ5x+DTPKBTySr8c2y7JWMnN5Ezo+6
	 QgpAQPLCt6wluQalrljlMgyEqd8WL2ABWDzfJ5KoqifDHxaVmViLksNy7K6Kx1dALqRrn
	 XuhblWQePWQ8tukr8VxsmcMXCWIlI5AgOhENjMZ7OOApipHQ7Q5OEKdbFM0vr/BddiYnz
	 sPHhLbbFUQHpurEPOYMepgvTKaXDaVORBAmuN7NJsP6x8+zNzr4eobShPeECqtBqD940k
	 q0sseHuXaYBg31rCRrzYpCe5W9RdALmon94H/Fzk6Hxee4skGm+cdX2ZBi6CYWHzqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798255738;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
	b=LsF91n27+FAbq/zBT/PRxDpbg+pWSv9NGlWjr5OFll/5AZHJ26LRqEwTDFKacF++LIKz
	 9vS3afEa0Y4WSr2VdiRE5obuUQXtcNF+Ete6m1+Nunmm85WVZhr96nOMRHQZm7oODJiSf
	 bwqSZT6HrriN33Cw5VEwlPMyp26HdZXCyVCXHDP9ahEIecYAxLAyqWa5EW8YfyfDKTqi5
	 uQ4+OxNK9KKx0OC2aPnr2k0aKw22HkckGtBeWFgkEaTeFdzwmKXErg8X0minjjyiz/aaR
	 tFXGlzLgupVAjJaH/Q5/Zl6Kd73FECZpI7UuVkY0pMO1BKwuNF6ENG89YeDdz/5wKxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="t/gVM5Ti";
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FB09606A32C
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 03:28:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FB09606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=t/gVM5Ti
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56077e73778so40909411cf.2
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:28:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798255737; x=1798860537; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
        b=t/gVM5TicmxMGQRt/iGtPe2wDZQEaJrxrj/Uz2IOxEgZnGhzxNNX0ZA9d3p45h0eaZ
         rCJgUj0PDK78m+xX9twNai8bF8A/c/Z9n3tCyRDbisiEw1PpY21MfSdhcc1tfHg2DbUc
         pjSLBcMawSbL2hMpBQizUsKYW3JJoVLqgJzZc5kxN4MZbIDHdBymJUuK+ug3q+95M9zD
         nFz3d8GqBbEJTrCsZf+1GqLey5t/aT7+nXmuU50owKHA02C6o+23Qvewk9DmRHVSZRW4
         6iFph4ewNUI/ZVMwphIjxlUrtX36Dhi/GRcYmVRbAPZUWLiZwZm+91bM49ilpFMy/p+j
         HktA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798255737; x=1798860537;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0AyLxg6F0w2Ii2ad4si/0HNX/Xtjl0fftRqFiHyK+gI=;
        b=fu7EwBKTEUQTOTY9BDm78DV857T03S8Bj0MeRHu+O3IJTrMlBcZXxPeyBbt3Lz6n2H
         BI+XPactMbNRGXiDuOT+nmKKmsizTs20BnU3sogG59h1mwL8zmxrvEv2Yg4kaFbTnVRP
         HvQkz6MWuNc30Sela66dwtEHEeBNXcKG3zGa+xcSCWU1cRqDLb8VpcKqu1NnAaBrSvv6
         GqYn9S84AL42fIjRZQ4KOTEKd1A1TYHRTE6jMzzQREiI/z9NnyXfpp+NiJhnHwgux+rs
         OEoJURH2k3mXYwMWY0/LPz+NRP3F4Yt/PMxtLuVW2jPBiBjoycVC0rxi9c3EhoUKXhUV
         iTxA==
X-Gm-Message-State: AB4q+uFuoX4AWF24x4f2UEuHE2uD/qAxAz3tty/mfprI45GeWvvzTYfz
	kl9dXjYbeDYUqvGVteeo41UALtBOcY+aIu3YhCJRDAHtNnE43dPFALjjaSoFlxG/
X-Gm-Gg: AZFdTZdEshuqoWhRSv+qeiATGcTNo19klXOemRJnKx1gArTqK1CX0K1WynD9ryS2feJ
	iNr13UAWLbBule/B5EOSDjFiTKejK5ClfYtirX/LClcBk3Ybo47PoSSn2kD2snbR2maFPB7fSTw
	Nj7/nBVDb4q0OqxBbMpN1UFmIaMNL/8tk+nq/GE8lpS25LPCn07e5Ujy2atgSIVaVW0qvpAbDmJ
	5q+GPUUR81EifWukFnDsdueWzbSoG75t3OXrvgEVPWBhpj10NIkzWey0iTpiivbZJR5/xesfuwO
	1F3tijE1QoAG64dmvYhPsqm/STxunnZU2zN+bQFdVavt9KRqH5yHfAI+QE3fAboe3VTawB1lTFS
	9dK3YKwDg0o73EHdGs1LB8i7xSO0XJqJrXxlKVAUn3Nt2CgVLoMxrroRXg30VMqXU33h6qGqSEQ
	Jeuw9Sr3+g11c9H+rXiyxJbD4yB009XRwmi28NPzPHytbx7Lx5a0o3SwsdUUGcAiS+u3jmM37lg
	6kg8v0L03ETrBX6joPupcw9Rtit4QdQUXORLz+6TOeNr2uAhbTdavstT107UKuNVNF4yHtbjmYR
	pppQfJBVYxwzN/RjX0lZa5b3N1DknJPeAXirvjAEACOv8TawVrj+tQ==
X-Received: by 2002:a05:622a:4017:b0:560:8e99:dc33 with SMTP id d75a77b69052e-5608f47ac3amr235556221cf.34.1798255737260;
        Fri, 25 Dec 2026 19:28:57 -0800 (PST)
Received: from [127.0.0.1] ([9.234.181.158])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5607c73cae7sm148419901cf.20.2026.12.25.19.28.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:28:56 -0800 (PST)
Message-Id: <1abb05bfda55d33b567ca62366408aa645eefc2e.1798255732.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
References: <pull.2396.git.1798255732.gitgitgadget@gmail.com>
From: "Sumit Kumar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sat, 26 Dec 2026 03:28:52 +0000
Subject: [PATCH 4/4] fsmonitor--daemon: use Q_() for the stop timeout message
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
Cc: Sumit Kumar <sumitkanpur2005@gmail.com>,
    Sumit Kumar <sumitkanpur2005@gmail.com>

From: Sumit Kumar <sumitkanpur2005@gmail.com>

The message "daemon did not stop within %d seconds" is marked for
translation with a plain _(), which gives translators a single
form for every count.

Use Q_() so translators can provide the forms their language
needs.

Signed-off-by: Sumit Kumar <sumitkanpur2005@gmail.com>
---
 builtin/fsmonitor--daemon.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/builtin/fsmonitor--daemon.c b/builtin/fsmonitor--daemon.c
index 4161dd8282..9dc453142c 100644
--- a/builtin/fsmonitor--daemon.c
+++ b/builtin/fsmonitor--daemon.c
@@ -102,7 +102,9 @@ static int do_as_client__send_stop(void)
 		if (elapsed_ms >= max_wait_ms) {
 			trace2_region_leave("fsm_client",
 					    "polling-for-daemon-exit", NULL);
-			return error(_("daemon did not stop within %d seconds"),
+			return error(Q_("daemon did not stop within %d second",
+					"daemon did not stop within %d seconds",
+					max_wait_ms / 1000),
 				     max_wait_ms / 1000);
 		}
 		sleep_millisec(50);
-- 
gitgitgadget
