Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797876061;
	b=1YuVVpju4OvGOBU6jGMCtaisblQu8TewAM8tgz17iLQxjO0vlDQIDuB7MeUfIb6+ttSA
	 nABCO+nSSsr8qBn1wV7jnSyxJCgYyf+9GSwX33JLYYIy209qF27CnLbHTS89yzxz5AsS9
	 88YSr3/rPaZ3sT2an6MCJ7Jk5SrYM6nKUfpTzhrjqbJV+PIH6JRwPR+DJ4eYX9f0eqX8o
	 rXqBTEMEGkUGLlv7p3zHyCSz+sUN8ltnJ4aGHiVvOFwRAFB2qr4/CKL646PyxgaP6g6Z6
	 veBmp9yF7RomaYdi9C82miYOltXRoVePxOYw+AStxtbfA2fmYhm8Gh/0algehDMcPKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797876061;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=otsZo1AI017emJ1rjB+Lh6U7owEjmDj3qtz3YW8at9E=;
	b=say1O2rY0ndlSGtxfQsmULp1sd5ruTNBm3sqPP4hcPZkz/mL8tz4+qcMCmIwqA6LKcdt
	 IyNvQUHJng38uInMScpzj3QcmH65U9Nnrp1GHQbW03WorUqYW6l3A8d7mfx5AnZ6dTcVr
	 ywynhj79vbD6F7XTNIOrgCxjJYXnCxvtLrQbajAto9EYKmgu5alhnApy9u10kXJAaCv/0
	 76qYBWpPzyu9FDsFzFTwiGcyorqrtRZoFubbokQXndTrgHFBxLiw/7PvuOhM8UkDOUqRb
	 hG9G/An85dXOOHPQfOMm77xzicMT5rDotCqlbaPJ1LbvppYck9GmvA2XUzEriZ6+UkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVrra7VP;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 045D460795BF
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 18:01:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 045D460795BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sVrra7VP
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f7470ce351so559945ad.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:01:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797876060; x=1798480860; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=otsZo1AI017emJ1rjB+Lh6U7owEjmDj3qtz3YW8at9E=;
        b=sVrra7VP2eF2cN4sLnqzhaowV+PmKfSDtnmi5plcNkgKyMwapvog0tOOWeZ0mxiDQh
         XKyjJ1o8zpCaep6VZxdXEoeECk3DzZpwjNKznMXM75btoVlCjMdJajA4uJ+MOpp9VBS6
         rWgsDnHgzQcjuCXmZEteiQkilpp5+dRm/nnd8liuZmh2z4iCzgVJswFnXIUy26Ro7UJY
         /x3truv5qV8r8uXTOtFr5gOFC2h+ucSOdD6TcxMym2F/h2qSpdjBc80NLCd2whkyxGp7
         D5+fV8xq7EAYOH+X3rcPr5OHbnY6ka+KzjFxpU7lKZOZpfc54CioSUa4uulaO/yCjrZd
         ewyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797876060; x=1798480860;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=otsZo1AI017emJ1rjB+Lh6U7owEjmDj3qtz3YW8at9E=;
        b=HljYAfaxTCQUXsxLVsv/3Fojz6mdLt+CVr0fTn+b+OwuNUGePPjGopua3CLhU0S/nA
         Zt+/3r/elWrDuf1v0frjiQNwEgSRjv7PmJeShk+hkBmRWGqj+p+vTOs99UonCrtGJwj6
         qY43HDvbq/yC5MsQE/S7ERWWLYv+N3m82YsNS1oZaMRLgRfuaoy4ZhOBYSeI2qTivFo7
         9q+B0KQOeotR/KZGzcRRLjGlZfpM8zani+hao0iL08dYzMsedbAevcEIb0D6BMNwnoM9
         xdd27nbifam9YmK+vbJZhj4XFLt3ghNadn2OhnBd7F5b2bMUKJROfCS3rxfB1cFEcSkT
         IgFA==
X-Gm-Message-State: AB4q+uGl8PSdphLFcoPYjrbXL3hFhIKyb6XavoCNHLv3T+csJ7ZFjbqz
	nheTlNgifqQ1jiZlpK3yfuyqgznc3JzK8U3jMbYa/ZaFDfGVGcs61TJKpIImVQzD
X-Gm-Gg: AZFdTZcj3fiqnShGqatMBUKG9WVmDbnkHJgh5vweLF/AzJ7w1Y0eAKC4tI0ZIU+E6O/
	CqPlUCBCq2R+qGZ7IdB7FNwsq5+/4lNCeNjB+V4rFhE8gNPJdOQzFPr5JGTjq9JWCwXkgo6vbXM
	JnYAU6TI7oA7QXtLbyF28IYr2LHfVEtLfAPBN496szhRoU2mP5zx2G9hSkdoh2HJoA8O0yyWc4/
	JACTltJQmPCYPzwEyu9VlFWM4QcQrCEhhZeixIAHAt/AxRa3xnETP218hCPW5o9gYWPUQ7dVwmb
	jafd2rTAo18rYhGLJPGtpsOXOGUvFtx5OoQ2GX149ERuwnDGrVIGjwHmcxncc9HjqUYaTha8KmX
	YkpNTRcJq2vK+0jOHaMrgWoSugUfjnNGuw/VGXiL69K95laVfEVjYe2M4cqS5xKNrQAyAqzAKnO
	POeo+Pl5hxPinMAz7kotXSWqsIOOYmmpgjfA1OQqTf3eNnFIhyiDRudBWd1pWKtj/QWJwHpf1fF
	2oGJ3MmgZaC5CyaLXAsDN7zyfa7RDqOCs4bfiKfJVzdoOUlSjmk0NNNU9XMxeB3qWRW6dukxtZq
	EqhknRwgaSKbpk2TQtfUwLKlBgGumfCGIGmc0qJCTLWsYMky9VZqivGbNmbeEB8WcTCvK773PhX
	0FNb67TOPX2Y+9ogFJw8=
X-Received: by 2002:a17:90a:5c83:b0:3b9:4926:7df2 with SMTP id 98e67ed59e1d1-3b9b421e6c2mr4360241a91.31.1797876060153;
        Mon, 21 Dec 2026 10:01:00 -0800 (PST)
Received: from buddy ([2409:40d2:103e:b375:7f5e:b3cf:fee9:8e3c])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm1363088a91.4.2026.12.21.10.00.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 10:00:59 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>,
	Claus Schneider <claus.schneider@eficode.com>,
	Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Subject: [PATCH] t/lib-submodule-update.sh: use test_path_is_file instead of test -f
Date: Mon, 21 Dec 2026 23:30:51 +0530
Message-ID: <20261221180051.125706-1-divyanshuchandra9027@gmail.com>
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

Raw "test -f" assertions fail silently, making it harder to diagnose
failures in submodule update tests. Replace the three standalone
"test -f" assertions with "test_path_is_file" so that a missing file
is reported clearly.

Leave the two "test -f" checks inside "if" conditionals unchanged, as
"test_path_is_file" is noisy when negated or used in normal branching.

Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
---
 t/lib-submodule-update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/t/lib-submodule-update.sh b/t/lib-submodule-update.sh
index f591de6120..81ed8790c1 100644
--- a/t/lib-submodule-update.sh
+++ b/t/lib-submodule-update.sh
@@ -770,7 +770,7 @@ test_submodule_recursing_with_args_common () {
 			git branch -t replace_sub1_with_file origin/replace_sub1_with_file &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 	RESULTDS=success
@@ -789,7 +789,7 @@ test_submodule_recursing_with_args_common () {
 			test_must_fail $command replace_sub1_with_file &&
 			test_superproject_content origin/add_sub1 &&
 			test_submodule_content sub1 origin/add_sub1 &&
-			test -f sub1/untracked_file
+			test_path_is_file sub1/untracked_file
 		)
 	'
 
@@ -958,7 +958,7 @@ test_submodule_switch_recursing_with_args () {
 			: >sub1/ignored &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 
-- 
2.53.0

