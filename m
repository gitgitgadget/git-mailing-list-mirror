Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797858501;
	b=Lnf6fiQfW/QYd10AsKFNvkzDdwbAvv3YWEfl/SATMqLJio0MX2H+wBAJ6xmNvq/PcKxd
	 GRnRSdjpCAjy4ZfgL4yQtjmNSNU649CE6MiSzQ4ZB6oGHQtZxn6SQbwzST1k5EieZ/xWA
	 13Pw4gsSdYazEagajGRYUcAaMBXlrCoCb5ferTTs4LcCom/BDSbRF+MCueaPji2H37X3c
	 VW2TbwWr9w7nOnJYnv2XRO+SyILTPkdebYeWinwjwvnprYvDKddcsoQXIRYl9LUq9vbwX
	 MWsJV7xhhqkgVY/VEPS9hGETvPL5hTlZf95UVpH5A43FMI9sPtY8hKjkv/3GDVYsxAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797858501;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=k+FixnZnoWbLYw4Y9a/sOrvwwcevDSVdaP/lB4IADc0=;
	b=YV3XituEruoWG+L6tdAlW2tZDVMFhUVj/IvfqJyFWD7zlGzHnsGFsc5H4TPKaKw4KOTH
	 nUsGsgSPF61gsQzk8SmWWUztZ1ixrRrYn1G9w1VGTKOgNWqq4VjbuP6x+XR3YatLl4J3d
	 GgfnN0zKkxNqQjyY92/FJ1+NyALFez9s65GqasMAmp5t76ZkALCb/yM7Yx0MUZ4HwCbI9
	 o1uJSokID8ZwA7OS1ZCidXy4ALo1io/OrFFodLwhwwKLEyTsqjQdNY0+XVRGFivbT3PJG
	 Uqr5CVRIN6gjspoNRfhZwHn6LLJsgs+ICWxE9Dm1K4ifNhj+yTUw3UyjY5tBePszauQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIsOGFUE;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68F3D606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 13:08:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 68F3D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lIsOGFUE
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f5a104417eso895865ad.0
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 05:08:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797858501; x=1798463301; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=k+FixnZnoWbLYw4Y9a/sOrvwwcevDSVdaP/lB4IADc0=;
        b=lIsOGFUEIr8oZniwqFaPkrsPXaRIOtT1ymocXnOmh4d4HIsrLc1O9NgLdzuWFzrgrV
         HF8tkq4jas/Z8d7MddTUUsz6RUiEiHs/bjII7MxAx06oQ4ECmLHLmHKsIDpZaMrrGgh3
         JJDFUPcMmLMeJUfwLZZBwdsrgkj0lZMpD8L+HTekliI+zhPnJjwqk3h2c+Gl2mWyBHS0
         Z9f8ScJxdD2pu++PdktCDfgY13dvAkOld8hw6uyd4kh/1NrQOZgx+AXBq0cPAJwXxsZI
         wYl2goRjBcZR7oWQrkEYbwL5r9+Iyu0D96uPQzKFUyz/60CJwt+4LagGxDKfIBBxV7+0
         TnfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797858501; x=1798463301;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=k+FixnZnoWbLYw4Y9a/sOrvwwcevDSVdaP/lB4IADc0=;
        b=NIGZPJ1tsYZx1qV9SMBJH9XBQRcFC83cTZYHH5PcmPebdaBrHZj/pw1rctCVcw+bYN
         +FAgHVAd8yYPUsm7GNBVI69gA5E055Vk928azNaT5+2n/frUwORjApcztDw3q3LImzsN
         xXfanZzYjSX/mxSQUSXhIcCClQmUKXKLqzQbpQBFqA7r+a2RkhAD4tnexCR8xc0esBbV
         wqkPIoGdWtv9jxZRBKd6Pfh47en6xnHMFODHolqSZ2kOlPxp8pr1wlvL9l8eddONt7Yx
         DbSO+UqhWpEaPJA7jb+6qnDy7jc0dfn341KCledruvtQfoe9vYZtrB1igRuO6ZPHZYs5
         Hj0g==
X-Gm-Message-State: AB4q+uFqCz0yfiye1rgOw6H4+VUuiKsLh93+9i7CaSfMsevuT+E9xwne
	o/kmZN9zMapdkNPq/zIrnm/hmH0qM9nVNxaHMlVFzCdTLu2YsWjG+dT1CXbyKtWw
X-Gm-Gg: AZFdTZcvqYg5JzjcYB4kb7gGEpHQVEtFSF8PABp9jL45CZ5gCT4dNb3ch8WBVWDrTa4
	Ck0pR17mHeG01mArzbgN+hbsGPMo9RGX3knbsmYtj2Fyf5KZACeBuV5bzMO/pzhH+TGrvSW9g7f
	F4E+6A5SoZd2ENpDneJlxNv5Mnhep9zit3InhiEpGW3TrdEWJg8gOGx+7x/gMXLSPFWodgf/iNS
	Wmsu1MxaFxF5ptHCjn7jMPrYn5If5PWijhLPifioSXV8QRjCvzxqbH9sRsJQ/4FSEbrqf0KO0cC
	OAWVmrj0KmUGAsBvMvi5vNKbFXkzT8gqb0yVYRj5/xBNUksq00h02OjSzWGuF53xWGFsd7ilHu7
	j2l2Kv7ex/cepHjb8I9mZ0DQrNlu5LOuivu7LJoi5aJnyCXWW8eKaL2mDmAupPrAga7+OKlY8c2
	ZN63/sfZIGpyVnqOJp+56NAlz+dYOZllbEZYJMVBHIGwTO+uCTnGbWCW7ySEnSQ9YTkRaoxd2eq
	BB9tCsCSazDFxeqQGBEGjvPg2+AVaA9BwCmKsdcJK//KS6C6OSHs2irnIbD3Jo6+bw7VCOimmYQ
	qKegypKvtEweRdDfKlRpgpp7PUdNCMFM7+QUMRwd/f+yxX9Lig==
X-Received: by 2002:a17:903:ac8:b0:2f7:31df:acfe with SMTP id d9443c01a7336-2f731dfd3abmr17344675ad.10.1797858500614;
        Mon, 21 Dec 2026 05:08:20 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a50dc98sm45854695ad.42.2026.12.21.05.08.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 05:08:20 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Juri Berlanda <juriberlanda@hotmail.com>,
	Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH] shell: give custom commands their full path as argv[0] again
Date: Mon, 21 Dec 2026 18:38:08 +0530
Message-ID: <20261221130808.787818-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM>
References: <GVZP280MB117888E6E482D2BC9104E98ED8492@GVZP280MB1178.SWEP280.PROD.OUTLOOK.COM>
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

When "git shell -c" runs a command from ~/git-shell-commands, it used
to give that command "git-shell-commands/<name>" as argv[0], the same
path it executes. c75841687b (shell: fix leaking strings, 2024-09-30)
stopped overwriting "prog" with the result of make_cmd(), which fixed
a leak. But it also dropped the line that stored that result in
user_argv[0], so argv[0] became just "<name>". Interactive mode still
passes the full path.

Programs that look at argv[0] notice the difference. Gitea, run as a
custom command through a symlink in git-shell-commands, now exits with
status 1 without any output.

Put the full path back into user_argv[0]. Leave "prog" alone, so the
leak stays fixed.

The tests that run custom commands use scripts, which see their own
path as $0 whatever argv[0] is, so they did not notice. The new test
lets the shell binary print its argv[0] instead.

Reported-by: Juri Berlanda <juriberlanda@hotmail.com>
Signed-off-by: Abhishek Agarwal <agab0323@gmail.com>
---

Notes:
    Juri, to your question: I do not think the argv[0] change was
    intentional. It came with a leak fix, and that commit does not
    mention argv[0]. This should make the gitea symlink work again. I
    did not run Gitea itself. I checked argv[0] with a small program that
    prints it, and with the new test.
    
    This is based on maint, as the bug is in every release since 2.48.
    t9850 also passes in a SANITIZE=leak build. There is no hurry: it is
    an old regression, so it can wait until after 2.98.0.

 shell.c          |  1 +
 t/t9850-shell.sh | 10 ++++++++++
 2 files changed, 11 insertions(+)

diff --git a/shell.c b/shell.c
index 76333c8068..699b6a1b43 100644
--- a/shell.c
+++ b/shell.c
@@ -218,6 +218,7 @@ int cmd_main(int argc, const char **argv)
 	if (count >= 0) {
 		if (is_valid_cmd_name(user_argv[0])) {
 			char *cmd = make_cmd(user_argv[0]);
+			user_argv[0] = cmd;
 			execv(cmd, (char *const *) user_argv);
 		}
 		free(prog);
diff --git a/t/t9850-shell.sh b/t/t9850-shell.sh
index 27cc49bbd1..c18c6fb8e4 100755
--- a/t/t9850-shell.sh
+++ b/t/t9850-shell.sh
@@ -35,4 +35,14 @@ test_expect_success 'shell complains of overlong commands' '
 	test_grep "too long" err
 '
 
+# A script sees its own path as $0, so let the shell binary print argv[0].
+test_expect_success SYMLINKS 'custom command gets its path as argv[0]' '
+	mkdir -p git-shell-commands &&
+	# BusyBox runs the applet named in argv[0], so the link must be "sh".
+	ln -s "$SHELL_PATH" git-shell-commands/sh &&
+	echo git-shell-commands/sh >expect &&
+	git shell -c "sh -c ${SQ}echo \$0${SQ}" >actual &&
+	test_cmp expect actual
+'
+
 test_done

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.56.1

