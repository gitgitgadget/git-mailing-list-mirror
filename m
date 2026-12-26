Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.72.192.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316639;
	b=w0BypREptgPN9A+3q7nvFD27LNKAQmVrStEbl6BtSe281Gz8u53U6pt6yTAbjmSboXWS
	 foGzumWY50+hcXdbW4gMP/Sy12anOWtHnON5X8dekrGQTpeb06n30ccIINFe5CAl2UH25
	 T0piQwJUOSEGRxf4oATRwoGFE+1jcLht7iMGPpzpl/v1SCrNqChCjz7AA2NU8utRHmcj8
	 cOxX2vW1gK622Wm4pP4/zselkW7dI7LKGXDwmW9YDUf/W2STIpNCQhYmRhX076KowkAXn
	 XqK6JrKKx3cn7EW7ZfbAi+Mjgr0l81q4W8muMB0Tb3yH1Mi7i1I7kGUjjPgZcAwvh7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316639;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=nN446g25q6/eueFuZLMosp+a6utdy1qhmGLDhix59Qs=;
	b=WgjvcbR0I5TVY+edbomYM6nAX0kRAeqLyXu1g1k/G3ptoq/IGLhr3CugiH3lCvTzOHvO
	 YG9IdUyvIceH4W0L4pZyGDM/4titAgSNKbrcdMvlZK5R9314lh66rZkPBg8XkI6Y1YkPN
	 Qd1rj3ZyZhKEScbvViyPXLOh2gRWmGQRvpdPhMo+u2/Vq9Krss37f0ISPunH9n6s2b3pK
	 FpcMkoB2d1F0fSknL7FWu5tQ+kg6kHk2sA4zK0hn6lt5jwCimaP2kT5G5sNFzddYUhSJ0
	 4BIBU5pFXlzMJ4oPYXmgWgpRpukFCMtx9In5h6pL9FCcylb/Y4PPg53j6Wu4DH3Rh5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=mg+5lQXw;
	arc=none smtp.remote-ip=217.72.192.78
Received: from mout.web.de (mout.web.de [217.72.192.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAF0B606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:23:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAF0B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=mg+5lQXw
DKIM2-Signature:  i=1; m=1; t=1798316636;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:blpYWUn7KRjwXuj9Z+/olCUeQqXR
   PMLouYGnCZfto0/pAkHM6x+4cAE0U1vQ9sRn5OS4QKhNqKBbGPdTwq3IPddKqggKRb5GVkk9S1C
   vjBzsFep/Hy0WJXpl543IPit11pL0xHLaHI+i4xqiy+hALgqlppLjuxlciGHmDXr5UjoeA8lgyF
   4+98t3UlhhHl9qfxEOJWTLAkcK8ZZMbtKLyxn46XaBcxciRQZqRxumuG6Etk3+1gQG/j/IcIFbh
   qodzZJve7rs1BbkO0EsI6NHtPNIopU8nfLk5eYUdKzRTWYNdhMxtJvIUnm6cTKYteZ38W6iVnb7
   rN7CT9/pjVhRZQ==;
Message-Instance:  m=1;
 h=sha256:
   exlre/iCOTJw8x7pThyzYMKfglUbXRZMEGPcLu+t6qo=:
   buVL95TsM6rMZXvWp+ICMjSUY/Bf/V15QPsuWU7Lei8=,
  sha512:
   l7UFRD9hTtL2J4A/5oQe9YLElwCke/4uu6Hs0J7tVGb1Rx9PRNQb6dKKaGij/omNovNXEJVNojhQ790IBoztYQ==:
   rvgml4FJfME2EgS/4zRdP88GQ0ukY+FhU1WL8ic9/98K28qDFPGaRXQ9v+pN7KKIh8dsKDEPvbV5Fxz6A8KxaQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798316630; x=1798921430; i=l.s.r@web.de;
	bh=nN446g25q6/eueFuZLMosp+a6utdy1qhmGLDhix59Qs=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=mg+5lQXwl/YcV70Jh7bl2h0jKn0oTNSCVLRonlGf1tepp+IMlYPezgDR1wqWG8Zk
	 73XXp/uI7siE/peAlq2SP8HDKxxUwGOm1v0IakUhi4sHhjvAMXTyI0OSvzUe+zt3K
	 ke4zrNrfR5J6eFNI9ndAiqjf9eO9NULjshkXfVCv5kQkQAtrxyFgAQa8J9VpJ6PkD
	 fOFC4LwH0MXwFjJkb/iuYnja1IweIYHZ1dV1xZqD9Bz2+Lyf/5ilWAC0tQnW++rHk
	 Az7R4njzgktAJHreIqw5ExAK7GGRfV7lYeQzfT3kIjneKtI85NrMCk/5P48g123IG
	 m00gzU7/vpU3n062fg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb106
 [213.165.67.124]) with ESMTPSA (Nemesis) id 1MdO9K-1yGt7e0HPk-00aJbZ; Sat, 26
 Dec 2026 21:23:50 +0100
Message-ID: <eddd4134-e44e-49bd-9bed-938ba64c841f@web.de>
Date: Sat, 26 Dec 2026 21:23:49 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: [PATCH] grep: look ahead only once with multiple patterns
To: Nikolay Eremeev <nikolay.eremeev@outlook.com>, git@vger.kernel.org
References: <AS1P192MB1495D17C5F0D09AE6DEF53E0EC25A@AS1P192MB1495.EURP192.PROD.OUTLOOK.COM>
Content-Language: en-US
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
In-Reply-To: <AS1P192MB1495D17C5F0D09AE6DEF53E0EC25A@AS1P192MB1495.EURP192.PROD.OUTLOOK.COM>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:muAPLyLh2bvOyjnOcF4NB/sWM7y21H7Lin7afMjXI8bwqwnyXBh
 AR1gGpwtL8dj7Td365RQnZvDb2pNDHJ/zWyMIzz4bZLQQ3iY5ucC3dyxPRHCcS4uUyODXZP
 y7uxKUr9M4TZh87slTnTFDp25OBKv+H/Gr0E0r9VzlBjI0QyuVxACwY1tmGRh3y6oWDl6hU
 4454sDOJ02Ed2mCRxj7rQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:jOJMJ/naIj4=;TwR7h1OkQW5GhIKdSksmCaaPstM
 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
 d/I=

grep_source_1() calls look_ahead() in a loop to find the next match in
a buffer.  This can be costly for big buffers and patterns that only
match close to the end or not at all, but it's still better than first
splitting the buffer into lines and checking them individually.

If combined with patterns that match frequently, costs multiply, though,
as _all_ patterns are matched against the remaining buffer over and over
again.  Prevent this quadratic behavior by calling look_ahead() only for
the first hit if we search for more than one pattern.

Provide a basic perf test that uses one frequent and one non-existing
pattern to demonstrate the effect:

Test                                                     main             =
  HEAD
=2D-----------------------------------------------------------------------=
=2D-------------------------
7810.1: grep worktree, cheap regex                       0.06(0.02+0.27)  =
  0.06(0.02+0.33) +0.0%
7810.2: grep worktree, expensive regex                   0.44(2.92+0.20)  =
  0.44(2.93+0.21) +0.0%
7810.3: grep --cached, cheap regex                       0.12(0.17+0.21)  =
  0.12(0.17+0.22) +0.0%
7810.4: grep --cached, expensive regex                   0.45(3.06+0.07)  =
  0.45(3.07+0.07) +0.0%
7810.5: grep worktree, frequent and infrequent regexes   2.13(13.31+0.27) =
  0.10(0.43+0.26) -95.3%

Reported-by: Nikolay Eremeev <nikolay.eremeev@outlook.com>
Analyzed-by: Nikolay Eremeev <nikolay.eremeev@outlook.com>
Signed-off-by: Ren=C3=A9 Scharfe <l.s.r@web.de>
=2D--
Alternatively we could cache the position of all patterns, to avoid
searching for the ones occurring later or never repeatedly.  This likely
requires a thread-local store for the results.

Or we could build a single pattern by combining all individual patterns
using alternation.  This likely requires slightly different handling for
the different types of expressions (-F/-G/-E/-P).  It could provide some
additional speedups depending on the engine and the patterns.  It could
also hit some sort of pattern size limit.

 grep.c               | 2 ++
 t/perf/p7810-grep.sh | 4 ++++
 2 files changed, 6 insertions(+)

diff --git a/grep.c b/grep.c
index f9a26e30b69..d39dc6b7aed 100644
=2D-- a/grep.c
+++ b/grep.c
@@ -1669,6 +1669,8 @@ static int grep_source_1(struct grep_opt *opt, struc=
t grep_source *gs, int colle
 			 && (show_function ||
 			     lno <=3D last_hit + opt->post_context))) {
 			hit =3D look_ahead(opt, &left, &lno, &bol);
+			if (opt->pattern_list && opt->pattern_list->next)
+				try_lookahead =3D 0;
 			if (hit < 0)
 				try_lookahead =3D 0;
 			else if (hit)
diff --git a/t/perf/p7810-grep.sh b/t/perf/p7810-grep.sh
index 9f4ade639f7..4038908b24e 100755
=2D-- a/t/perf/p7810-grep.sh
+++ b/t/perf/p7810-grep.sh
@@ -20,4 +20,8 @@ test_perf 'grep --cached, expensive regex' '
 	git grep --cached "^.* *some_nonexistent_string$" || :
 '
=20
+test_perf 'grep worktree, frequent and infrequent regexes' '
+	git grep -e some_nonexistent_string -e . || :
+'
+
 test_done
=2D-=20
2.98.0
