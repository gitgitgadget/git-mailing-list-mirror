Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479212;
	b=jiTKG/PvUwCwsSwa9dqUz4yclje4Ez3XjBIBOvSZZ04s4j6HkgppKbHjEx0QmSd+wVCc
	 HRmOnw9bagOpsE0SsWu3FB7UjfTlK2aqkovMAwOz57gD4+ccsaysIV0E14pdNITKy9LFI
	 wqUBE8E7ENyfZILJkD7ArhTlB4pyzj/i/szWsRWJQArifd8PuRDL/6DBM/q4ZDSOoKr+S
	 joYXsH1I2b2P/W6Up0UssdSC+95PBt0VcQLNL65kr+eu+W9lRytiLRXSj8quSfuXXdXOO
	 odZeUdvUahGOltjG66Oh2x2QxZU2jNrwhw9ZHrotxXyRKft3dhzIxZnnaekBBZYWSfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ILs5IgnxaTodri82318dqFyOYlshkutTDZSwNZxy26k=;
	b=qyCoj2gwS4jr/NfBEM7jFhtTGd5lYyLCDIdN3BRQopsxWDeAZ4vt+1rITKDmZq7+fpRy
	 z9UBNTUkimTUnYmgKFz8OcYxrjHxAVTWqRsm1v7dzWVksmYsoFlhd74bEgd8I1qs0VBzg
	 aUkTYoagUmRkb8cN7hZx7kh9yFU/NmXwBUiEEcb/007qJDGFt+xWEZbM94WxgZ1NNkvuG
	 WHglgdJ0lPYNzxszuiZNVTMmN1FHjvjJ0zs6Ha9U17XbFfA+FV4W2xTQkZFKScc2/uFa0
	 asN9EVRh0Ok33lGKrS6rm/kdgmroqWbVDQUC330xn2FbddrYVKLsrgSAVsvKhvcVVtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="HRG/OjkB";
	arc=none smtp.remote-ip=209.85.160.174
Received: from mail-qt1-f174.google.com (mail-qt1-f174.google.com [209.85.160.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67530606A682
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67530606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HRG/OjkB
Received: by mail-qt1-f174.google.com with SMTP id d75a77b69052e-56026665960so83613261cf.2
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479211; x=1799084011; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ILs5IgnxaTodri82318dqFyOYlshkutTDZSwNZxy26k=;
        b=HRG/OjkBJQivX801bTH+qzNWoueqkW31HPAEz7Bl0TgcablI6XLqgyD1lHadmts6un
         sePjk6ERADIPcg/VbE2NIvM82d6Mc9e+2kJREnAPdDbkzcH4CV7AdNCyNAHP0Qb9I/Xo
         6MfbR1axaZGYL1ex+Z/bMT94DYF42j2LlOSacIlQVXzoZPkgWLZBrUapxkBDiI5UScJx
         QcHd77gostZXFQ4u64zfdIGFBd9ASkQBhreciJxk/6kJYh0+gGnIS5loIE91ZGAdE1dZ
         ksNjxBq9u6Z+cvF0vZH33QW7h7322gJqxNVAc3kRTxvaMSIkRABZPnvpXkcpL5bv9hmE
         M2gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479211; x=1799084011;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ILs5IgnxaTodri82318dqFyOYlshkutTDZSwNZxy26k=;
        b=UrpIDooLnOnGLdfEJetgDby0vnk/JQpFfJi5uA9jeDuzdS4118gxN8vfglPPbBkdGi
         VWUAHd1gscWFVEDc7ezLMaEqkEE4OxVd4D1nH9yr0BrhclOGqWpR/mv3rjUlAKbpFLeZ
         crD9X+Eq/7jOClh9tiXQlSTI4oIrk0l1fXO5QlVsbaayXHTLBDJhu8Yc+VejnnbJo5X+
         sRcaDEs7k5evT46waIvxExUn92GzX9UajuBti+4vWJm6+xbLE7qxgpQl30tuiP7rzQLY
         3xZ/j2GnKNwzQrX+/8l+06mGZ3SRP0TLJ5K0qPKf8HcLaU2Fnfm9GrqSRYptAaQ19cvP
         xc8g==
X-Gm-Message-State: AB4q+uFnPa2kjH0YOCig9GJHAOw5wg38MfCer/FAJIHa++IhkLuKKvwi
	vmG3D+0crWdsFiz6w8IbYkzGKLWsnOMnw6QoeoaOrPRnhZB4nr4qXQh3MnF6ATEz
X-Gm-Gg: AZFdTZdDtSCAe96QL/ZZ5AAwl9Qb4xypEwUcQSUaN1jEBYmjflM6MamTHVkxOsBZsT8
	m5uGrxKDqcW5t/t1dFWpOfWLZe3i8RfPc444831+0l9P/2h2R90p2quWAQfyUWQCFI5+wsWYM/s
	UbFcbLBvphJxj0o+6VvcMvBbPLZBCREktQ2KsDmjIF5kk24uBNouM5MXAZNLeakaeVccoOMSw2y
	RWRj+B10Y09FgK12RM5vHzQEV5qVY+AcdlDqckdmC7/auKBJ5280kkGMrpW0Z7rEOZkcnk1ZLTB
	V19KxLFTs5RAtcLb+fcKk7je/2j6tejrB2k6Ua+MoOp6S93Gx9HiWqea8BLBMLMmjkXk8LBhhpZ
	NPIUdhckBzxHRB6VSftRaJRbiU9TbZq7U5MO3Eb/T0s36hsarqn+yBSvS1zcThZrde4RIW1NG+J
	Gb0tpqw9ZF0Z3NdaOsF2/SyY7VD+zvPbww0RFiW9p5ZhGSobJFh+1s0oBsPIRU5iA6ZBONWnPVf
	M0dZDCrDDwgRqAaSKfPIifwLKJ3JkRNVLtdvyVAsHJp14aioJ63QEgn9YbalYm8dWpACHzXOlsw
	zxkD1H9n6VK9rWcaPpeClJgdL6qKL5pUvgWvK61emlyHqnL9L19Ve1/Qiuo30ZgnEkVqijtO2w0
	=
X-Received: by 2002:a05:622a:356:b0:533:2c5b:d668 with SMTP id d75a77b69052e-5608f4d5c06mr324384471cf.30.1798479211441;
        Mon, 28 Dec 2026 09:33:31 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a68591fsm237084871cf.27.2026.12.28.09.33.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:30 -0800 (PST)
Message-Id: <209bd79db131c016bcc8f3994b839a2fb691d47b.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:21 +0000
Subject: [PATCH v3 5/7] push: do not take a push of another branch for the
 current one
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

When "git push origin other:topic" is rejected as a non-fast-forward
while "topic" is checked out, the hint says that the tip of the current
branch is behind its remote counterpart. The current branch was not
pushed, and pulling into it does not help the push of "other".

Give the hint about the current branch only when the current branch is
what was pushed. A push of another branch to its name gets the hint
for other branches:

  hint: Updates were rejected because a pushed branch tip is behind its remote
  hint: counterpart. If you want to integrate the remote changes, use 'git pull'
  hint: before pushing again.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 t/t6040-tracking-info.sh | 24 ++++++++++++++++++++++++
 transport.c              |  9 ++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index e959dfd3bc..fdd8a4dcf6 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -908,4 +908,28 @@ test_expect_success 'status.compareBranches after someone else rewrote the push
 	test_cmp expect actual
 '
 
+test_expect_success 'push of another branch to the name of the current branch' '
+	(
+		cd test &&
+		git checkout -b feature22 origin/main &&
+		advance work22 &&
+		git push origin feature22 &&
+		git checkout -b other22 origin/main &&
+		advance mine22 &&
+		git checkout feature22 &&
+		test_must_fail git push origin other22:feature22 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        other22 -> feature22 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because a pushed branch tip is behind its remote
+	hint: counterpart. If you want to integrate the remote changes, use ${SQ}git pull${SQ}
+	hint: before pushing again.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
 test_done
diff --git a/transport.c b/transport.c
index 4491443b28..61dd52cf17 100644
--- a/transport.c
+++ b/transport.c
@@ -891,6 +891,12 @@ int transport_summary_width(const struct ref *refs)
 	return (2 * maxw + 3);
 }
 
+static bool is_push_of_head(const struct ref *ref, const char *head)
+{
+	return ref->peer_ref && (!strcmp(ref->peer_ref->name, "HEAD") ||
+				 !strcmp(ref->peer_ref->name, head));
+}
+
 void transport_print_push_status(const char *dest, struct ref *refs,
 				  int verbose, int porcelain, unsigned int *reject_reasons)
 {
@@ -925,7 +931,8 @@ void transport_print_push_status(const char *dest, struct ref *refs,
 			n += print_one_push_status(ref, dest, n,
 						   porcelain, summary_width);
 		if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
-			if (head != NULL && !strcmp(head, ref->name))
+			if (head != NULL && !strcmp(head, ref->name) &&
+			    is_push_of_head(ref, head))
 				*reject_reasons |= REJECT_NON_FF_HEAD;
 			else
 				*reject_reasons |= REJECT_NON_FF_OTHER;
-- 
gitgitgadget

