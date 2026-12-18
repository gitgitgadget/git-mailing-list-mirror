Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582510;
	b=rW54WO56WgXVt75OA+pqtIfIPVxooD1YiZaXrm1ZCXwmOUlZ7waj4dLqsj2hFcEQl4Io
	 OQicMO52nncqL9W3m+p4N7O8tFx56yH2x7ro/nsCJkp/QIicCxHbNE7+AG5IzGPttTHOz
	 wIrydr6vbVvD1hm5iEw7LO66l35pZ/gk51pyOoCBpNs2bvjzrWJCBY4LuxlxaMkGhOdcI
	 urVjilEVZ5YyFizcP4OG6lYfXBl9x/YXYh6yKexUtxg/rDJ0ZmcT+UNiroKPAkCQONp+N
	 aM4H7XN0IC2ndAt3L4SjBGzEDZ8dWr6tWJl/aAXHZYDeStobWVNgbolxrlW3tCxPGbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=XtMxWBC+0I5WgM5hG61h4tKJMKcxgSVRqFgIcl1BJqo=;
	b=dMNOWM0KnrfzD3VcB5PT74hbVJV/yhcWSO2BEY696B8Q9bQzsYFMNHyehT7KWNwVq4zg
	 6xWEupOkd1NhgU35grZv8pUFTUnh3WD93k+ztuBAVrINnuDHhgPu7apfhcbf4XJU+K2Hq
	 0KRzh2MZDeMk7MAwNswy66Bbw2uy29tkMTneGcCLF8Oc3QawH0YsOZQcWs9j673+6j9Fd
	 OT5T3d+ZBPgTMhQUNyeZnlN8nI7zvUoNPxhlZpA9zdGYVw++yKblio8i93IAfOg6yakjX
	 yot8OHUgn2aIj6oiAf6tm0ChyvBckZBX7I1s/QV5mzqBiPQC6JWnMdy9HgkZnZvCD3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIUt2pS;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B100B606A32E
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:28:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B100B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eOIUt2pS
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce3ef8368d2so307044a12.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:28:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582509; x=1798187309; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XtMxWBC+0I5WgM5hG61h4tKJMKcxgSVRqFgIcl1BJqo=;
        b=eOIUt2pSB35hzHBvlZlqv6Xp0Dt9Thc3XccRbTMNI72xEs/j4+qecCGQNQvLBvq1+e
         Hc5dQxPA4T29EnZ0WG5PKASpnOtkIm3+cPLg3PTdWCmjXBHbbTKO0+49Yq3/DinJl3Bj
         PB+VNXNLG06mzagzyUA/1wtpAjDfKd4SUQ2A2RPlRji9jpd/JqWlkkHb1+g2aR9lnIKG
         AneVyN9p77pRF73AOb9edNpF7dfLD65TP9AZ6Y8dVurdHMYpQz8+brxxOn77oW6UtmMM
         rEP9iJRV9Y80hYEfjFmrxOQzHDLkJZmaONdMF3V/Ws2QZ6EnTbLJOwEX/Obr0uO2u2H6
         +SJQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582509; x=1798187309;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XtMxWBC+0I5WgM5hG61h4tKJMKcxgSVRqFgIcl1BJqo=;
        b=hn+TgFFJViIlu036XZRTXBwGDctG7DD14TcGVfMVP+utPXnIUWlVCTuPsE/Rl30+6P
         U9wbjTxovXWrvKJOBymzA4F/Et8ZSLdbseV7kW6GdU9Ovv2AU2Vb4qFpuxQcc8u9UkIC
         pIs/adkdg5Q3x9BbPZQpBIJAbTZMXl6iZ3ETuJhYH0noHHYJ7mTiP+BwE2vMl/6oPkBP
         9aLqdRdXz0AAmtCV9BR4J6ybQmHlJDfBS9ISPC72t66/tb1BFSI84raGwbcb/DjtXEKv
         EYLeC2Ecwh9oeNd1KdHhPRJ4eaZWS0+/Pc6RhvJSK4ACPHkpPIfV61x+Xcpk0fsw+pEd
         uG6Q==
X-Gm-Message-State: AB4q+uExAfnXOQxDiOvJIUnzShy2xnYLyhdHMd44JmM4elWmr11Qob/J
	mrFGDV7EQcHamzBq4iTIgbqmA1cCBF+M5JNlLoIIQmT+Eu9wjT/9PDfifeaxvw==
X-Gm-Gg: AZFdTZeJrIRTPhlpEInRpk5K1tHiR83WfN7foevXIj1ZCytRSqPazFjxWBC3IUWCsDy
	aiPiXsUML5KwGALCUKxhkH977OzQ7eaV+/zhdbDdO+GwKmrA3tzzeHfkuAudIoR2l1ySs3g+bio
	FLgOLwH7JbR/9Q48CELyhg/+Tu/UAwsr48gQ7L0fK1ZMNhqG9LnJL6y2S8OG52YHXN2baGa/jyF
	J8mCKa/kH2y6ffF4X9XQVKQfThGDfYaPPjqSY1HjvPstvl002F+2S7/zIOgxDGP4n5xcj2cbyCh
	vJZChC03cvNCUHBGaDa6AwW90pMcE6cbRb45IdZoUj492Nt269kXlX4nh+JVhpw+3+vgLdyWOyy
	NYkewIw9ovVkAR1Wo53O3FUoPzbnU95Feb47WdBgQaKPahG1/87JsLK7imNwmzNCcEXDIe88GtB
	NcXIjDw5miVHKMIj+YkLaGveHhsOybNvBIXazoOCwEmSs1GZnCCf9VX4bYohf2mVPg5kiogdebr
	njxSqrL9ETjof8snr24zvPGYIvAF7kbEJ8jHMmxPWGQhrv7d0D2OO77JqBXgDstxjZ2s5ZfQ8EC
	JoGNa9mwdBR+l0QmR14aUFVuEvF8SdHhnMTw3mB4NgdiSDjQIi/v5VWplQQwqvr8vvYIqGAKbdE
	zbo6c4kHlFRsebpsIFOf1yNVv7iipEOk=
X-Received: by 2002:a17:90b:2fcd:b0:3b8:b72a:f171 with SMTP id 98e67ed59e1d1-3b97012e1damr2531291a91.16.1797582508859;
        Fri, 18 Dec 2026 00:28:28 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20224820a91.17.2026.12.18.00.28.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:28:28 -0800 (PST)
Message-Id: <1a34c7fe8e02e19ddf6470b71be00b83a3f4456a.1797582504.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com>
	<pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 08:28:24 +0000
Subject: [PATCH v2 3/3] remote: reject invalid branch names in add -m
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
Cc: Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git remote add -m <branch>" does not check <branch>. It creates the
remote, fetches from it when -f is given, and then points
refs/remotes/<name>/HEAD at whatever was named. With a name that is
not a valid ref, such as @{u}, the command reports success and leaves
a symbolic ref that can never resolve. With "-m HEAD" the symbolic
ref points at itself. In both cases every later "git fetch <name>"
reports "cannot lock ref 'refs/remotes/<name>/HEAD'".

Check the name up front and refuse HEAD, so that the command fails
before any remote is created.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/remote.c  |  9 +++++++++
 t/t5505-remote.sh | 14 ++++++++++++++
 2 files changed, 23 insertions(+)

diff --git a/builtin/remote.c b/builtin/remote.c
index 7cc478dde8..620227049b 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -226,6 +226,15 @@ static int add(int argc, const char **argv, const char *prefix,
 		die(_("specifying branches to track makes sense only with fetch mirrors"));
 	for (size_t i = 0; i < track.nr; i++)
 		validate_tracked_branchname(track.items[i].string, mirror);
+	if (master) {
+		struct strbuf ref = STRBUF_INIT;
+
+		strbuf_addf(&ref, "refs/heads/%s", master);
+		if (!strcmp(master, "HEAD") ||
+		    check_refname_format(ref.buf, 0))
+			die(_("'%s' is not a valid branch name"), master);
+		strbuf_release(&ref);
+	}
 
 	name = argv[0];
 	url = argv[1];
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 2bd8709cb8..6abed1ddf0 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -280,6 +280,20 @@ test_expect_success 'add -t with an invalid branch name' '
 	test_must_fail git config get remote.badtrack.url
 '
 
+test_expect_success 'add -m with an invalid branch name' '
+	echo "fatal: '\''@{u}'\'' is not a valid branch name" >expect &&
+	test_must_fail git remote add -m "@{u}" badmaster bar 2>actual &&
+	test_cmp expect actual &&
+	test_must_fail git config get remote.badmaster.url
+'
+
+test_expect_success 'add -m with HEAD as the branch name' '
+	echo "fatal: '\''HEAD'\'' is not a valid branch name" >expect &&
+	test_must_fail git remote add -m HEAD badmaster bar 2>actual &&
+	test_cmp expect actual &&
+	test_must_fail git config get remote.badmaster.url
+'
+
 test_expect_success 'without subcommand' '
 	echo origin >expect &&
 	git -C test remote >actual &&
-- 
gitgitgadget
