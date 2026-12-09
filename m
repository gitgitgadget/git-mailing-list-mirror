Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849804;
	b=shp6jfZQWElOXYM43v6iEAfPimUh3NgzZeuwjKvdqf7G8LvrehXwKvE8hqloKsBJEesk
	 LkBPQcXrWeiRpOrhHuspeQms2Un4bRFZIJP2vuIOdf7VwlUQuZG+MXGacWWR7o8NZqkT9
	 hzdEOnBlznhjESg89jor1v2ldyoxGwCpUL30FSsqEkhw1dUaqtl+Wp35Po5LqAJIRPKj7
	 jdRVhPoDMQl7hO/lcGr3EpaC2askaNFyhrkI5RFMMZn/vRqjggLtX/vi4F6auXWhen5w1
	 bKwwOzs43wMXXI39MsXeKI1efYlqn55b1fop/RyIvmgB0eWhzVVlRpaPErtfu5N8Z3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849804;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=pSeHlGhsZuhzHcDWoFiHPN44XHB+DWVZsY9sds9mBQw=;
	b=WjupmV769UN2Hpy2vZ1X8h2yuICVdYjIxpwEngXmmP+xfnOpL2gNx26s5fVXruRR78Fe
	 86vcaWcJI03/wGnqEDdr8uQ4YI164DdEA2/OPkP7OrojZr9daNWIM1RX5lcq5DFVH5x/8
	 PQczVR14CQxokPuuEwOy6kyHrEms0gGyB8lrTh03mm3QGJ+6aB4g156ZNJfW6JgEXiD3z
	 76XfBEO1cco5ILNghXcDJBgBuYR2f5YlprU0YAY37iAkFI2zkEtDykjbZZHHfODT8mmf4
	 qtPtOfkNoXAf2h+C8mU769+LoZq6dtmk6uO9i62znplXYzOaHf7l1g2SScVWoweERaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntvZyk6H;
	arc=none smtp.remote-ip=209.85.161.45
Received: from mail-oo1-f45.google.com (mail-oo1-f45.google.com [209.85.161.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15C1A606A680
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15C1A606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ntvZyk6H
Received: by mail-oo1-f45.google.com with SMTP id 006d021491bc7-70bf1671c21so816964eaf.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849803; x=1797454603; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pSeHlGhsZuhzHcDWoFiHPN44XHB+DWVZsY9sds9mBQw=;
        b=ntvZyk6HDcgIEaxlWhRsUkc80EYHojJTMRaehzPChfMTFNos9407tc/I27vhqPbXx/
         y1aCgxW1iO6gY9pG+BpUSq8w427A25ucom+OV3i/CfDbV0kaFKxdU44tiPZm0eJQpl5T
         TO/Ws0EVv2lIyO6keCgITSqxdMB8QFmF0lvL+nV6IsU0FQE97uQ2LqmxqRdnQerVscUI
         6MBPSRU7qeOHxYkkC6aV80RxXrHuP9hYAQWdUcV2HIISgIhF8xRaPSlO63PI8TB8Iuv4
         sDttGAvTj1IWSVqYygHhhImRtOvGj0e6BeujqrPP+UEF+fWSYCqvTk5+0tkxonaa7GQu
         v0hA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849803; x=1797454603;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=pSeHlGhsZuhzHcDWoFiHPN44XHB+DWVZsY9sds9mBQw=;
        b=RfnHlWs5R+A2ojMqn81bz7o1msZESGnnfT2DVTPPPVqF906n9uHzN8ATV/Dq3zKdl0
         D9P9uDGdRNBfDFafOi9wqpXY+eD/xAixjvGXv/c9GKfSGMoBXerFeuVJroidWg4WI/Ef
         4Agcy0VBQD0kMUZXE17Es/cU3Tt1J7D5TStR7b/ru2Yu2OXBXhHC0oZTr64ODAGEppvv
         XxaQ1W3iA+NvGBNvd6/HyA2OT9N0JGs2YWihepE8MAciw2J6OXplih4OO/eECyCYphxy
         mWRzNiwce44OZ1dS2gufbjY3/MSdpmwTa2uQd2xLVlnznalAtIlBBnaiIwnT7O6FoOW0
         es8Q==
X-Gm-Message-State: APuU4Z9xIP6mhUy8hrZ73ANP6uJLQkXRS/Nf/K/NTV0Vgf75GrxZ8AHs
	+DNjxZG+0hk3wHO6fzU0rutIFwF1mylhXSkf5zuzS797B//fdFP+sn1JlvKa5g==
X-Gm-Gg: AZFdTZdRpsPhQClMzucBBNH7hX2XnICdRpUU3X08uMqoHzCrEIThyPYO8L/F2YRNaV9
	eqAS8vfx/ieZaAhrpyhtjrnYcdKZ7ke5nmGom6XGGe56dnoHQ/bHDvb2zBFESICrhBwFcyeCE0X
	YbQhvgrAQPN/c5hr7tdnhQynAtA11v45uH3b15OLWxwJTrkj4X0zcU6EupUEp3hP+uLK5Q79oJx
	imOZnN3KOP4VXanAhx8rGK/tmUC1sql/coiDnQJPWiXNACAQyGYaeniM3K8wTf/1p7QfX22RX0L
	pGd4CCuUPh0CJjG5+Wwu+ISaZI+xo1o0BAz+eRgVc2SGyNoToZTot/hwpPYZ4uIYwUgKPJhFvDy
	if9F4NmEh5LSk/CJHHeiPiKQPtXXN8nDG7QoMuKw+p5uFO5o13ygApjsUiS/V0dWVM/X4Ecmp11
	1DAEKVx5gO8B5EvWCyqL1/WnAyD5eanuefhepBu5RWMfZEll/k5OnSMH2/L43xPtyfN5bM3kfFS
	gQBMGuKOZNMKUZC//8x/mfrIwySHh7bDeum+7VkVkhueNcE+A0G7a/M4tKE+xLTT9uyG3oRNM1m
	zuZBk5EA5Cng5WE5gvSN8ka7DosJ0KRyrEHa8KyB3vnSPoz/r2h6gbob2t3pvJ/D982HoF8RcOO
	OByrhkzlKU75s
X-Received: by 2002:a05:6820:2215:b0:71b:7929:cb69 with SMTP id 006d021491bc7-71c29a4a902mr3290705eaf.24.1796849802968;
        Wed, 09 Dec 2026 12:56:42 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:42 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 4/7] builtin/receive-pack: abort transaction when objects are not committed
Date: Wed,  9 Dec 2026 14:51:49 -0600
Message-ID: <d811307a7b81c4be4bfd4727a3130075a1790b3a.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796848278.git.jltobler@gmail.com>
References: <cover.1796848278.git.jltobler@gmail.com>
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

In git-receive-pack(1), objects received from the client are written
into an ODB transaction which is only committed once all checks have
passed, right before references are updated. If any of these checks
fails, `execute_commands()` returns early without committing the
transaction, and the caller then finalizes it anyway. This leaves the
ODB pointing at the freed transaction, and the quarantined objects are
only removed by the `tmp_objdir` exit handler.

Abort the transaction when it is not committed, and only finalize it
once it has been committed and references have been updated.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 builtin/receive-pack.c | 17 ++++++++++++-----
 1 file changed, 12 insertions(+), 5 deletions(-)

diff --git a/builtin/receive-pack.c b/builtin/receive-pack.c
index e1cc430d0851..b768d8d03a2c 100644
--- a/builtin/receive-pack.c
+++ b/builtin/receive-pack.c
@@ -2065,11 +2065,12 @@ static void execute_commands(struct command *commands,
 	struct async muxer;
 	int err_fd = 0;
 	int run_proc_receive = 0;
+	int committed = 0;
 
 	if (unpacker_error) {
 		for (cmd = commands; cmd; cmd = cmd->next)
 			cmd->error_string = "unpacker error";
-		return;
+		goto out;
 	}
 
 	if (!skip_connectivity_check) {
@@ -2126,7 +2127,7 @@ static void execute_commands(struct command *commands,
 			if (!cmd->error_string)
 				cmd->error_string = "pre-receive hook declined";
 		}
-		return;
+		goto out;
 	}
 
 	/*
@@ -2136,18 +2137,19 @@ static void execute_commands(struct command *commands,
 	for (cmd = commands; cmd && cmd->error_string; cmd = cmd->next)
 		; /* nothing */
 	if (!cmd)
-		return;
+		goto out;
 
 	/*
 	 * Now we'll start writing out refs, which means the objects need
 	 * to be in their final positions so that other processes can see them.
 	 */
+	committed = 1;
 	if (odb_transaction_commit(transaction)) {
 		for (cmd = commands; cmd; cmd = cmd->next) {
 			if (!cmd->error_string)
 				cmd->error_string = "unable to migrate objects to permanent storage";
 		}
-		return;
+		goto out;
 	}
 
 	check_aliased_updates(commands);
@@ -2172,6 +2174,12 @@ static void execute_commands(struct command *commands,
 
 	if (shallow_update)
 		BUG_if_skipped_connectivity_check(commands, si);
+
+	odb_transaction_finalize(transaction);
+
+out:
+	if (!committed)
+		odb_transaction_abort(transaction);
 }
 
 static struct command **queue_command(struct command **tail,
@@ -2644,7 +2652,6 @@ int cmd_receive_pack(int argc,
 		use_keepalive = KEEPALIVE_ALWAYS;
 		execute_commands(commands, !!unpack_status.len, &si, transaction,
 				 &push_options);
-		odb_transaction_finalize(transaction);
 		odb_transaction_free(transaction);
 		sigchain_push(SIGPIPE, SIG_IGN);
 
-- 
2.56.0

