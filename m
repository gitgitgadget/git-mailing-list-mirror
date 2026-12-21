Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797850037;
	b=SPqNqF4aXTtTv1ERFzzNKV3+sVD7c/65BApBuS1lFwnLAasz9oVMgkY/Rt3x7Twvvq0A
	 WgLr2flYYNEE6KoFP8uiny9D0egNi/nt2dz/3AzuhSW6bQwZvSZVNgy4H3RTJ+/h3oZE2
	 Ysh9TO8FTzUZ9HmZNE6VRy/Xbrbo6sh1OD/QHL6JHwJYrgVUZh/8fF5ETvG2gQK9o+uBl
	 1CrMEP5WYdVpSQrssOxAxtLIDrPO4ecgjWBAF8fEV9JoxQrBWy1EZxbdYRyCSjlco0zSi
	 Loqf3hWr1I3mz5p0EF+HEQ84CSo8LU+nBXtsE9Oph27yP0PBFSPzq7x1euyONPHMPeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797850037;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:In-Reply-To:References:To:Cc:X-Mailer;
	bh=KiWS8ai+4KZ/Uaot3jo2tFqpT+rfa67Vqv4hJnhD2dI=;
	b=I7BrPPUIiMkmKuQMvE3cQyNz4L8N/Dvrqv9arHnQ/3Fk+c9s8aDHEH+z0AmArWG2D8I+
	 7M4xDYfDNHBbbljZIWfEsJBRw/gSqSOs1qfRht95G1UAGtQ0Ho0DHlJCBLoqx68s2oR4c
	 hsqIiMp+/84JHlFT2X9+uq6K4XpFwk50Bs3TffPE3x1/meI0yRgq67kcTDd+vaD9lxBhA
	 Fcpcbxc0EBJf2isKFUrugTGUcr8xLp5K9cb8xo9yKSNpvCbFtIFLVmBrS4QiT3Psh4dr5
	 QXtZjCS955p/QSNyJ85MnN6uLAroakT5+Kh0V+4vxBURV3Qp62NtrZ4z5bF17Uzr9Ug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDtXPwbo;
	arc=none smtp.remote-ip=209.85.210.176
Received: from mail-pf1-f176.google.com (mail-pf1-f176.google.com [209.85.210.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5917B606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 10:47:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5917B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDtXPwbo
Received: by mail-pf1-f176.google.com with SMTP id d2e1a72fcca58-8e9cec84da4so2872639b3a.3
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 02:47:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797850037; x=1798454837; darn=vger.kernel.org;
        h=cc:to:references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KiWS8ai+4KZ/Uaot3jo2tFqpT+rfa67Vqv4hJnhD2dI=;
        b=sDtXPwboJahV+T3EB8ZyMqupERndHw3LN03xbVJJevusjYveG8TlFPPxFgvA48mrwS
         UvX0yTzlQfkggoDtH2Ot/HbNlnEjhmLHJbMN3wEl6xkmQOZvHn+N6xm6dLCS1NBO6n1r
         NHbyOjR8gtb60SmoH+bIWB6wubDniINw6/xAOuyR5ZzvEf6eeRLvWytIZCcfWvEZwzid
         79aMbjz4yJ1kEdIH36OpN7O/t2SqFXRkRE62M2Wlrsfta905YNA4s+LS+7OvK/ORB3P8
         aLkB97pNSpwyWXqH+xfZbgbxGl7eXUAdj3uCdYMe3jY+eoWwYPuy5QuNoC4ps3La3mY3
         SZdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797850037; x=1798454837;
        h=cc:to:references:in-reply-to:content-transfer-encoding:content-type
         :mime-version:message-id:date:subject:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KiWS8ai+4KZ/Uaot3jo2tFqpT+rfa67Vqv4hJnhD2dI=;
        b=gJoftFoWZ0lGJL7+wUJRP5nwQJqdBQ4PZJPvnHTosob18o0keEQqv1P3MYNXTTSQm9
         +XVfqUehB6kPhofKj8+kNZjLcHdwoNbVs9WmjyAv2zww9qH8eb6Pj7y7k2pRNLRSCd9o
         CHf8GFJeLb5J64ePJe3cRo/cnSYsc3XDMBDjhv0t5ImECp0Z0I7vkpJ1Gv0p7QprAbD6
         B6o8UYGnCIF30RUCDWTCIqdyO37pBTyBddTmds+0T7Gx15diGWUORhOCxQyUuoExrlGa
         8rYG8KiT7UKjtqTVOjLr0htrUybjmW8OSu/f9rY/xJS/4yuQZHDeK+9cdRZqmvJoKJGr
         DZoA==
X-Gm-Message-State: AB4q+uG4uU9Fx2H85KkopDQAXMAP18+hGIPU/TsBTfVkvoorfsSNBRe7
	MdL2O5GGaokEG+XNuHsBYg9tEPOa5e5zkWMsCICwFSjknydwu37f+IX2dMD5+g==
X-Gm-Gg: AZFdTZf3S2h/Kc/02FBjGMhFFEqcDljGO+eF//SuLge7R0wwuPwWG+Y26TaWu+1oRk2
	23TUtCL9rsiqrJB1u5FxE76H9y46AtldJHlAYwW4/GBoHqw6sG78ip4aQmw/kvCsSTrrKliAl6+
	oTsNdr/C3fOSRWzEHMn5FCYBHP3ILeLim6Md1r6rmYaJzNjGhKCMm3QXJGVewu1JS6oILNSUYo9
	gDmm3TzAZ5daZu0QHmv3DzP4lJ0KG4O19WiohafcOXFYhU4nRfkDNpz5wiVn4l3YbANFd6hudhu
	Zpb5Sc2Y2uUp3meODvv5p90sYgCzcRTwW/JPS+2Q8z8xY4SJQacZJP0zCkfncThpf5asGZsLnJ8
	dgfpK5OIHu+BVO50vXeAUyaMsQWIaHFpkBDr0V31aPk3yTc4X9i7s3zxhp5/82V/9b0TUTSpt3c
	CpXxxzN6rkOSC3uI3aKiyWY6ri0U3FuuX06A80sknw/KNVgyLgdl3vgM0wYt+4PzIV8h7Z8JJqW
	qtIhmWDgqhQQGfTlQwOvXQO2yG5EE3tsq6k4/FAIdGefxYGJ8IN4Lq33eyBxL+tc3YHdgbt3BxO
	1ijqxn4BqLfE1JEHgoWp+RNKAyfA5PNGzuhKcLfKHp4N4MuPH+siiMHuVP1X
X-Received: by 2002:a05:6a00:94c3:b0:892:a8f1:c53d with SMTP id d2e1a72fcca58-8f24608e40dmr5344342b3a.22.1797850036619;
        Mon, 21 Dec 2026 02:47:16 -0800 (PST)
Received: from [127.0.1.1] ([103.215.237.236])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246098215sm5279197b3a.8.2026.12.21.02.47.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 02:47:16 -0800 (PST)
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: [PATCH v2 0/3] A couple of follow ups related to EXPENSIVE test
 serialization
Date: Mon, 21 Dec 2026 16:17:02 +0530
Message-Id: <20261221-ks-expensive-lock-setup-test-v2-0-1884aa0b429e@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAKcDKWsC/32NywqDMBAAf0Vy7hY3itWe+h/Fg8ZVUx+RbAwW8
 d+rll57HBhmVsFkNbG4B6uw5DVrM+4gL4FQbTE2BLraWchQJigxho6BlolG1p6gN6oDJjdP4Ig
 doIoqLNJbmSUo9sRkqdbLmX/mX+a5fJFyR/MwWs3O2Pf593h4v1X6f+URQkDKoipOorSW8aMZC
 t1flRlEvm3bB+OvuMjaAAAA
X-Change-ID: 20261214-ks-expensive-lock-setup-test-1c3d1a87b961
In-Reply-To: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
References: <20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com>
To: Git mailing list <git@vger.kernel.org>
Cc: Junio C Hamano <gitster@pobox.com>, Jeff King <peff@peff.net>
X-Mailer: b4 0.16.0

This is a small 3 patch series that aims to address the last set of 
suggestions by Junio on the EXPENSIVE test serializaiton patch[1].

This is sent as a series on top of the master @ 2b8f67cf02 (Git
2.98-rc2, 2026-12-13)

[1]: https://lore.kernel.org/git/xmqqo6ayare9.fsf@gitster.g/

CI is green:

GitLab: https://gitlab.com/gitlab-org/git/-/pipelines/3227349460
GitHub: https://github.com/sivaraam/git/actions/runs/50767330368/job/156661274197
---
Changes in v2:
- Added 1/3 in order to wrap the expensive lock related sub-tests using
  here-doc snippets to improve the readability of them.
- Link to v1: https://patch.msgid.link/20261218-ks-expensive-lock-setup-test-v1-0-1e93d4638f24@gmail.com

---
Kaartic Sivaraam (3):
      t0000: use here-doc snippets to improve readability of subtests
      t0000: move EXPENSIVE lock setup into its own test
      test-lib: use test_declared_prereq to spot EXPENSIVE tests

 t/t0000-basic.sh | 39 +++++++++++++++++++++------------------
 t/test-lib.sh    |  7 +++----
 2 files changed, 24 insertions(+), 22 deletions(-)

Range-diff versus v1:

-:  ---------- > 1:  7ae2574d43 t0000: use here-doc snippets to improve readability of subtests
1:  1fb9d8f1d0 ! 2:  fa018f50c1 t0000: move EXPENSIVE lock setup into its own test
    @@ Commit message
         Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
     
      ## t/t0000-basic.sh ##
    -@@ t/t0000-basic.sh: test_expect_success 'subtest: EXPENSIVE lock of a dead holder is taken over' '
    +@@ t/t0000-basic.sh: EOT
      
    - test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' '
    + test_expect_success 'subtest: EXPENSIVE lock carrying our own PID is taken over' - <<\EOT
      	write_sub_test_lib_test expensive-lock-own-pid <<-\EOF &&
     -	mkdir -p "$TEST_RESULTS_DIR" &&
     -	echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
     -	echo $$ >"$TEST_RESULTS_DIR/pid"
    -+	test_expect_success "setup" "
    -+		mkdir -p \"$TEST_RESULTS_DIR\" &&
    -+		echo $$ >\"$TEST_RESULTS_DIR/expensive.lock\" &&
    -+		echo $$ >\"$TEST_RESULTS_DIR/pid\"
    -+	"
    ++	test_expect_success 'setup' '
    ++		mkdir -p "$TEST_RESULTS_DIR" &&
    ++		echo $$ >"$TEST_RESULTS_DIR/expensive.lock" &&
    ++		echo $$ >"$TEST_RESULTS_DIR/pid"
    ++	'
      	test_expect_success EXPENSIVE "takes the lock" "true"
      	test_done
      	EOF
2:  345ccf891d ! 3:  6eed877ac5 test-lib: use test_declared_prereq to spot EXPENSIVE tests
    @@ Commit message
     
         No change in behaviour.
     
    +    Suggested-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
     
      ## t/test-lib.sh ##

---
base-commit: 2b8f67cf026274450a444a363100d33b45040298
change-id: 20261214-ks-expensive-lock-setup-test-1c3d1a87b961

