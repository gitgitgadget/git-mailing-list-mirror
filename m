Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353185;
	b=eh7yaTrUmc45OrPm7W0UnEufbiDOAW8VcoT7Z8WFfLXSLnntt5oJwj1l6aGvoMk6qSv+
	 GorCM/IRiUqOKB88YqVuQpCTeJNSSUDnV80UjR9aM+rfzOnUuw+KMSRJhcI0y3+omzoMZ
	 5v+iZq+uC2DUUwJD+Pj4CBcZJipJlDBQf4I9T6v+9k5XUKCiFNwW1iVx5dqw7DSpeXK+y
	 zqSyWGb+W1+JAJ0sNR63CfouW0q7Hu8DAaaUTGEpbIsJgatnKoa30wjTucdAboIrQMdeK
	 69kmq9rqbTlQxae3YfxoVEK2VqZQ/VDgtIKL548o4EjvdCeNaP96JsdEJFE2sCM3IOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353185;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=72qzPAaFNbd3e3vW+DBEmXOeA7Lpknq00VXXSxrqVsA=;
	b=NXUF8Z3t06r2NxIA8antBEC42m7vhx0kZiY/LHwoaNO1UCFQRZAfT2OU9ZP25E5rkbtY
	 8/HZAkDBWyVZbK0MqvpZt8/4oz0R22vKrg4MlkUGvzktJmziILWkIgI9aiR6A1YukVOCG
	 UjRg4gyzv0pO0XL74ND1HHpK78xI4Epzpd5vwOZyT/PwsQFN4fff91nqEb2wBltHojFU0
	 60h7zCLUd+WC8zNOiIBkEedWS10YOQb13ZEor62LBaeBWoGteYjNRfz7GnCihbpxukrZU
	 wmSthBM+TdbpFfD3dX+n4W5dtVUYJXnYo0C7sHHqF/aNapOMfB0pyALxgWTJCLoq1nQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9pUQKcM;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39E21606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:46:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39E21606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=u9pUQKcM
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38431138772so1248964eec.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:46:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797353184; x=1797957984; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=72qzPAaFNbd3e3vW+DBEmXOeA7Lpknq00VXXSxrqVsA=;
        b=u9pUQKcMVmuVl0pmeu7xPamCG/BWZUgEOvpZpp1bqgFpcKJ/HBXj26+KwQOVRnnXrn
         HjLdrsDVgAUxL9K4MTlY+lNjqKvfJLndBJw2btrIy+/LkJejy5Kvi22hijdHjSguet9s
         vvo35NInCD5rHGb4x1wAwVj1Q9+05ORT3+4vD0PD0vuQEmR8qFOQiKl7C+Wlfp5HNg1O
         nyx7/Xgnj+1xSDm+WCd1ZxmU30/tkPrPmd2z2UufcQFTEQRAWbe9K3Ccqce0WfnackhP
         iDwbyFdNO8k5VZfPWWbHGNUE7tp+VlReziS+jg3YikLJEjFdU/P+O80PSBf4EsRKMTe7
         o69Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797353184; x=1797957984;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=72qzPAaFNbd3e3vW+DBEmXOeA7Lpknq00VXXSxrqVsA=;
        b=p5Z36FlCHRdFDbvojpzEPG7RHJwNWMC9qWZZNBJbgDGOoywo/35IDrsI/3ocTawL3p
         eFAFzheD/PNO7NAOyYmLJhqofrDdh3Mg0l+4VvWY7vO7nZKAfW6ukTbkuKERDqSYawuK
         9ln9zOIv9xrsbEIlgHJGNPn0WBnKx0jZzzg33xHfpLcfKaPATE/etOB3sSgbd6a9akPO
         tADld09xcSmHB60TXb18baeLv0bwaAgcSSjlxuxycMN/IwI7+Kn2XsbIjb7T5FEWVqSK
         8BpFZ474Ndve3QQQd1TvgsW/52P4uoh/lOCMHHCLqv2xnoNpsVS2VLVqKNCAeqo7L2Vu
         Su5g==
X-Gm-Message-State: AB4q+uGMVoOBJcp6bE+Fssp3Gy+610+/xCexIVO2ydKYikLOMe9ekmci
	yDjUUxqr8XpHvl4/VgLgGrmMM/9jmTP8eJbYoFvosQYrkJSl3v/+mAq1qXBUkg==
X-Gm-Gg: AZFdTZfMbCGk/e3SSeNjN7IK5XCC7WLMARMnQpmBSeOVWIRDuiUVJSykjx1nONfy47s
	ul7+rs1uLI1v2E9horaouYlnY2p7pq8XH33Bh2fk3cC/A/m6ozViOIR4Z7WOjlU72NsPirx/hXs
	iqKqYk2mpkAqt8iD9CSwwFtHvqlhP78EHB5Rf7D52RJoGlS0dJqQawYsijOTuJj3fEGOUeX3GyK
	zdOF9zKA97dM2udlqkXIqouYCj98yKpH5Zw7Lyx40pNzJMthsOkJ33lDLdxdhpgUEwIJbXyKjN1
	HP4kxUYBbIRwA72RYscWq1BrAj4tUY/Cjd0u089KV2Hdoz33ho49q8gVrlHMXzeYqIkigGtTcpH
	XJL3qu4jxIQZHCNkOM2WmmsIjICCGc5KfQ8oAezFHHpHPscNnYX5ez47jAUEY2maMeh5/YLGn4I
	dAp3/JUP8FVFZ/NNz3P8eJxQmpHPO/d7LVE2bFcAgT/iE0wCSmxXFivAda/RkSBD/HR0z/aLPA0
	WI5B3yhrDrGrnrMUMMl6so9wxYTYYd07WoRVyZ/u8zjOJ4e/t6bd3/kpzHtLs/hNnxrmFCNciuc
	S3RQjyDBxfOcahfuT0SxZCPVa6UsEQshK0bcNpa71Vt00K1v65U=
X-Received: by 2002:a05:7300:7481:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-38a40b0e935mr3679909eec.23.1797353184046;
        Tue, 15 Dec 2026 08:46:24 -0800 (PST)
Received: from [127.0.0.1] ([20.169.68.37])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a419f7f6csm5942163eec.10.2026.12.15.08.46.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:46:23 -0800 (PST)
Message-Id: <pull.2364.git.1797353182653.gitgitgadget@gmail.com>
From: "Prashant Wadekar via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 16:46:22 +0000
Subject: [PATCH] remote-curl: use Q_() for messages with byte counts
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
Cc: Prashant Wadekar <wadekarprashant733@gmail.com>,
    Prashant Wadekar <wadekarprashant733@gmail.com>

From: Prashant Wadekar <wadekarprashant733@gmail.com>

Two error messages in post_rpc() report a number of bytes using _()
with a fixed plural form ("%d bytes of ..."). This reads wrongly in
English when the count is 1, and it cannot be translated correctly
into languages that have more than two plural forms, such as Polish,
where the noun form depends on the number in ways a single
translated string cannot express.

Use Q_(), which wraps ngettext(), so that translators can supply the
correct form for each count. The plural English strings are left
unchanged.

Signed-off-by: Prashant Wadekar <wadekarprashant733@gmail.com>
---
    remote-curl: use Q_() for messages with byte counts
    
    This is my microproject for GSoC. The two strings were found with:
    
    git grep -n '_("%d bytes' -- '*.c'
    

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2364%2FWadekarPrashant%2Fmicroproject-remote-curl-plural-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2364/WadekarPrashant/microproject-remote-curl-plural-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2364

 remote-curl.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/remote-curl.c b/remote-curl.c
index 7e5917493d..4c85c0418a 100644
--- a/remote-curl.c
+++ b/remote-curl.c
@@ -1095,9 +1095,15 @@ retry:
 		err = -1;
 
 	if (rpc_in_data.pktline_state.len_filled)
-		err = error(_("%d bytes of length header were received"), rpc_in_data.pktline_state.len_filled);
+		err = error(Q_("%d byte of length header was received",
+			       "%d bytes of length header were received",
+			       rpc_in_data.pktline_state.len_filled),
+			    rpc_in_data.pktline_state.len_filled);
 	if (rpc_in_data.pktline_state.remaining)
-		err = error(_("%d bytes of body are still expected"), rpc_in_data.pktline_state.remaining);
+		err = error(Q_("%d byte of body is still expected",
+			       "%d bytes of body are still expected",
+			       rpc_in_data.pktline_state.remaining),
+			    rpc_in_data.pktline_state.remaining);
 
 	if (stateless_connect)
 		packet_response_end(rpc->in);

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
