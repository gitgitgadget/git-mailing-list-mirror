Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609126;
	b=XmtrJGKu7B/rWO5+SJAmJqpJcMVTGCu6skSoTnCBLU5D1Cr8XgcgaQVEQEWWeiSZOgjx
	 FZfHCLOestYBsR5fMy22YnAg3OLvjowK7nTAe4Qk5XjNhnkPrU+NHMKCArJkwowsb2G6b
	 1ZNuOEr++3R4P6pRrcnQbqoQUPxssM3B3H6XIPUuypTcgiDshxB1HAMX3UHDg6UteBqZR
	 8tcWTDRDCCtQiTpF6CgWfET+PCTLaQ5vHEFti0fglAeLWZ6snuTzZXAZiQdI3Gql621Hm
	 yVXkg/ULC02r0WHeNhdtoky4HHgE1PW82HMtYX1JuPbW5W9Pp0ktYJJUFAS2QIPu2Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=kx83+HhRmFQImCLyeKpWLqEVlDx1WXFHRuFvQgu7bIA=;
	b=dVDfhwXFJUex1VvGZPANKGbeIsNblEjUzttQ0aHD9bbyqo6GZBmacw9MaBa0NPZWs0UL
	 4PWgZJrYMXwfeq0Pb/hKqp7PB6uuFhgP6kBHHqeKNW9RWF0ct4+lJabSE9H0jUB6KJQYV
	 M9WuUWVYj/32B0NCYbL+yiBlU1lWv8VzBQnAPVJS5Eb8vAbS+jRcIyPY74XAkqDrXP9Js
	 gMls/j4FCAUy6TZeYiZzGy54M3qutxlcB5BjZpHv8H2EAbXNb1/NhFVJ/Gusv4IqvlmFB
	 6AmDLb3QqWAgot40558pmAKibBlDaLaVDczzFWG6xQIY5wf1sUs5ytscM5a4hx+0sNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKKOCpYm;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4345F606A32F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 15:52:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4345F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RKKOCpYm
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b546061d58so5022304c88.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 07:52:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797609125; x=1798213925; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=kx83+HhRmFQImCLyeKpWLqEVlDx1WXFHRuFvQgu7bIA=;
        b=RKKOCpYmZ0Pk0XGlgtq6QPs796wdg8vNKJF5FCnc8XOGF8i3iOylexJV0orss5Hg4F
         lwz2bzUjKPUKPodltYcPnIhnCnGWUNCtWvyBWIsQrF51cFo0Nki33OeWrTrli6OFH0un
         6huYP/mHyGefQJgg0aF6r0KV0jzz1Eyd7CWKmjpxoHivxD2GldS9ms/y+Gf0E2YCj1cR
         VAsK2cUrbcNRi4oLvCYt5JXxZ8ifLgKYrSB6F9XUncwHKK6xiOejF+qfMoB5BQ6WUeHg
         VslALQqILAMxPrklqSdOVX7f1sdVMPBGbNfacnqL8arYskxOCDY7ofdXG7XeFKEF2Tn2
         dBMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797609125; x=1798213925;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=kx83+HhRmFQImCLyeKpWLqEVlDx1WXFHRuFvQgu7bIA=;
        b=r5ahRC8DfqR5IuziPKlf0fVbq5QAxfflgn5waYGI6WwpmGZ9wYyV9nxOBRBTgMEiUV
         RZGdIs8N0DY+FibKKQUrysbD/fLj7NXBIWSvQSfT79SJRKej3ks5ResgTAGdjH4i6zlg
         axuCoeMJT85Xtk/0nxF0MfO1/RDB4PVcat0f1VthwnrYp+/a1+UIjjZ9P+X8cuLdV+7S
         OwfmyR70WuQATTISuisKX+IMxGX4Er1ncduXfdduwBlWRvDrJYHOnCfffIi4zxVcBpxR
         LBQdwGhFxBhgH1hlAdAyjj6uJfA05M5tIJgvI2yodhsHw6aXDipB1mjOW+pTDJqAJP9c
         QINQ==
X-Gm-Message-State: AB4q+uFd3Dn+/3W09L+wO+9vEeSmZc1ZlRnw3rO1lqylvgQ1MYLj3lwK
	mAMQaFKr95hWjBHkyr1onyxSY++mi8S90nODF45sDKcu+ufssJNGNSYJzxRiGg==
X-Gm-Gg: AZFdTZfVcQpdOuBVRf5YI7thJ1FuS/l4PDXhvO2C+wxodNS/we34g4heK+E82OV7ZIy
	i1ZgI0ra1BNBvEoHT0vbZCK/qrTee69NnYx9WGaQO4qcNOEKs3XApprQq4Z78bu0x7VUUjTknCW
	kAguO8TAPoj8MNfXttdjH1fyfn5M1sjuedutb/t90PX+MU9TfApFEQhuvI+AzL8Q6yZRsLK/mxl
	LKe5/gpBzX88fZBMI7HIAQjaW+kAVYP2IBNacnoc9zSn/s6tU3HDtujxP3NBnOlpM3Ibtqspg5s
	q9WaMMH6wFZMWGdyE5mMYY0ObXndS5HiOwpisuOz0b2qe6YRCSdijknhjtZ8fJ/UYoIx+3HSldj
	80vb8gCOyXYkzL0U+vmnc56qfYZe1hPSyfeuo1iZHEe/U9SteDxcFa1THiggJAgh4hjrA7iDyJe
	2sYL9/RUitxR8pB14xHoOwvnRezyNzvm7/GPcqUdgpnatbEfoWv+gQ/M5/JjsBps54/lEXuba/k
	LrLPhR9FeZCrETZsthPas89X9LPnbmDkhiwIhl9tDW/1CgEb5ku6GzpGcOh2WR9Bf/3ZKwBQxb0
	r5IRQeM5cMMICsjciHJSQH1W/yWOz6WiMeolmO/dcdtA8hy/M91o
X-Received: by 2002:a05:701b:4519:20b0:1b3:b455:93db with SMTP id a92af1059eb24-1bc0b673e60mr5198941c88.24.1797609125213;
        Fri, 18 Dec 2026 07:52:05 -0800 (PST)
Received: from [127.0.0.1] ([134.33.81.172])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841bdb5csm26961008c88.9.2026.12.18.07.52.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:52:04 -0800 (PST)
Message-Id: <pull.2375.git.1797609123818.gitgitgadget@gmail.com>
From: "Sam Reis via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 15:52:03 +0000
Subject: [PATCH] upload-pack: acknowledge a wait-for-done request without
 haves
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
Cc: Derrick Stolee <stolee@gmail.com>,
    Jonathan Tan <jonathantanmy@fastmail.com>,
    Jeff King <peff@peff.net>,
    Sam Reis <sam@sam.dev>,
    Sam Reis <sam@enroute.sh>

From: Sam Reis <sam@enroute.sh>

"git fetch --negotiate-only", which "git push" runs when
push.negotiate is set, sends "wait-for-done" in every round and
expects an "acknowledgments" section in reply. When the negotiator
runs out of commits to offer, its last round carries no "have"
lines. This happens, for example, when none of the negotiation tips
share history with the server.

upload_pack_v2() decides what to send by whether it saw any "have"
lines, and goes straight to the packfile when it saw none. For that
last round, the client then dies with:

    fatal: expected 'acknowledgments', received 'packfile'

and "git push" prints "push negotiation failed; proceeding anyway
with push". This has been the case since "wait-for-done" was
introduced in 9c1e657a8f (fetch: teach independent negotiation (no
packfile), 2021-05-04).

gitprotocol-v2 says that with "wait-for-done" the server waits for
the client to say "done" before sending the packfile. Acknowledge a
"wait-for-done" request even when it has no "have" lines. Without
"done", the client gets "NAK" and a flush instead of a pack.

Only negotiate-only fetches send "wait-for-done", so other fetches
are unaffected.

Signed-off-by: Sam Reis <sam@enroute.sh>
---
    upload-pack: acknowledge a wait-for-done request without haves

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2375%2Fsrijs%2Ffix%2Fwait-for-done-without-haves-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2375/srijs/fix/wait-for-done-without-haves-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2375

 t/t5702-protocol-v2.sh | 16 ++++++++++++++++
 upload-pack.c          |  5 ++++-
 2 files changed, 20 insertions(+), 1 deletion(-)

diff --git a/t/t5702-protocol-v2.sh b/t/t5702-protocol-v2.sh
index e5e73eb407..c24b19d6ca 100755
--- a/t/t5702-protocol-v2.sh
+++ b/t/t5702-protocol-v2.sh
@@ -912,6 +912,22 @@ test_expect_success 'file:// --negotiate-only' '
 	test_grep "$COMMON" out
 '
 
+test_expect_success 'file:// --negotiate-only with no common commits' '
+	SERVER="server" &&
+	URI="file://$(pwd)/server" &&
+
+	setup_negotiate_only "$SERVER" "$URI" &&
+	git -C client switch --orphan lone &&
+	test_commit -C client unrelated &&
+
+	git -c protocol.version=2 -C client fetch \
+		--no-tags \
+		--negotiate-only \
+		--negotiation-restrict=$(git -C client rev-parse HEAD) \
+		origin >out &&
+	test_must_be_empty out
+'
+
 test_expect_success 'file:// --negotiate-only with protocol v0' '
 	SERVER="server" &&
 	URI="file://$(pwd)/server" &&
diff --git a/upload-pack.c b/upload-pack.c
index 11a8073f11..6f0a7e301e 100644
--- a/upload-pack.c
+++ b/upload-pack.c
@@ -1816,9 +1816,12 @@ int upload_pack_v2(struct repository *r, struct packet_reader *request)
 				 * they didn't want anything.
 				 */
 				state = UPLOAD_DONE;
-			} else if (data.seen_haves) {
+			} else if (data.seen_haves || data.wait_for_done) {
 				/*
 				 * Request had 'have' lines, so lets ACK them.
+				 * With "wait-for-done", acknowledge even an
+				 * empty list: the client may have run out of
+				 * 'have's, and expects no pack before "done".
 				 */
 				state = UPLOAD_SEND_ACKS;
 			} else {

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
