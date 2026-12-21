Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895401;
	b=nPsS+rW+aYlXqOih8Pz+hxysLynZH3JREfSzUVXnhBHH1N1c91Ln4HTVkxPR88gpDyCa
	 G/D8HiOwZFTXnW/VOzS71BUVcTLpB409sippHz15I8574Vezc6Brby2Viu+DKVJ7LFdAW
	 N06vmYITBvCUtvtGNfyZPvmD8Alv6xBrUz0mQiQ12BsxC6JRP8fnChjFnvF7jzvk/boD4
	 iXkQG3axIz4KTyksqJ/f8gvP6aRiC1FhQ1ZSg/LIIyX2+XLcKSVTC5ZlWxGR3uAJVaV5N
	 rqza/P2lWDH5uTyV0ChQJarhKcE5zpBVtcFE736RdFG4irE+WVQlCGXQLB8IKBs/r9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=N0sUZ8VmMiKEo25i0ycgoEh3L8MXAOFIEJgnQ3Hm0VQ=;
	b=dA23ZCwrPjkZmUFgxJIiiYobxuFAKECh7xDnaxD3bPhE21bTn8rV7884A4qOALJoTzB9
	 myImhHqyyqMks9Nncm24I+oziw6DM0zfXegMn/dEKbNVCD4FcqgcZOAalXHyTRPskwvrO
	 i5vzqBsSE2k3mA9uEyhbCioUXT7Jf8ASuzGcN2+p3SFvmgDSNdo0sfyb65C4Ribh2mIdN
	 crLvix2HF/vj53SA6wc4Dd6qV7C9jCpIaA5AkxVX5lWByRQKbGHYcOseXyd7vAOeo/q5G
	 wAdHsjL2NwA61fjgDsWzDu0vG62JhnZhZFcEZnYyMvcQbX4eoq7Fh8KRACYjrw4aG6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eutW2HPi;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 324E4606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 23:23:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 324E4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eutW2HPi
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-7206decfbc3so150401eaf.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 15:23:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895400; x=1798500200; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=N0sUZ8VmMiKEo25i0ycgoEh3L8MXAOFIEJgnQ3Hm0VQ=;
        b=eutW2HPiofcoukPltpY63udfwdibejaPGfQ2ZvyQVV9lkP1IhLZ57m5MRQPBEIpeTt
         RsO57RcOh1Q/KgJHS24nKsk+wqV70QMWRIeu8EVit2Qc8Bks9z6jOQzH6sFDo/skZU6L
         r9jbeLaFuGizSmae22ZC/CQGvq1q9/v4jdGm7nxrU8mBNpe/BrPrjAEGHteIawO5WFOp
         8jtL+1ZmUm7g91sgxnmAU1bykZdhs723BJagJn/94brPvHdi1j85fVugP/8RaL97Hda+
         bNzzXTOhqhtuxPh3VHbr2J2bHhWQFemWPjnRqVoT+3GF025HQtvEcgIhbNL/XXwKJgrT
         diGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895400; x=1798500200;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=N0sUZ8VmMiKEo25i0ycgoEh3L8MXAOFIEJgnQ3Hm0VQ=;
        b=ksYnkGCmVQMBW0V0OOcxyVLM3bCE9t7ggS6ZRxgxVRvUujkdlpkUWGn5p/6W+rXE3/
         vbVSdtx6+upSdpVDNTiTTjEf0Q90QVs8/whtT0CxC1t8frvHEWrxTX+ieFBT7je41mnN
         c9G4UMB3leR0qOrRwKn+Rb5H6tIbyYjAR1OFRmWxObKnyEOKi7Bhf68gTOR3TiA/8UVV
         acVfL1XhHX9hI+PMRzKIkOAVYVyLmk/XnpQcVcKpUfs4I2NyHAM30IwrjecLGuvvzJV1
         Su49JVkre9lOH6FMklwTIZcLnTuLlQpSGk0LPovoRDxW4DvBhzfuhmhP+YUb8cNeZi+a
         UJbA==
X-Gm-Message-State: AB4q+uGzLReqC/Ng3JO8Zyp44F3TUh32pLNMSzCscXkpOVW11vLSeok/
	9ZCX0S+YdQzwQcPi2ZDuY4cLUbgTsbutn0Ikj9qS1wgdKaPIojr5qXa7c6UGpA==
X-Gm-Gg: AZFdTZctAtcUwi+IJCnlENf2O2mXNR6YdFAjFhQ0DjQQlEXBgsaFLFuONbaJWCWbJDc
	9BKznoQLOJ8pmIQCc1b/CQhVKA0RzUmoEQpGre6GiQSp6DaczJtVKnQourRsK7sUW5gBBVR28V0
	Hi4/44dBjHi68E8F+FNoguLXj/qTnv1We7bl5AGLNslotn/vudDHkYY1LXgsSSOtYgW0e65XxAD
	alyD5H3Yg3/CWGlle1Bs4NHzT8EyPc4Hns8NJJ3EJwsAkZc4kjtfyu578mqX7AS4knZVnI5/nBg
	zghYJelWoI6CZ3L7lyANMz+vCIaASk9+llcVW+AtIAKKDhloO5tqctUqKiyKZ0y6wjH/uQumEis
	H6etjt3GEdxGBJBgLuw0pBQRN38JCr/lZabyOIuhrvDSUoshkKSVz7OxkAcb0dErFLStznvuQJp
	8kFJhB6qd1WehBHKGJPrCIUECEz4iJytUlSJAZkMPs0PrABmyjiVftt82orcMY2zICyWTPXJfSh
	RYncDmV9nF+WiLvQ87zcExIuJUPkjjOy+Z3zrvXf8MmKMwEeNJdpcA6V4WZRt95ECxVjGXJcZVS
	v9M9wGJieGKL67SBa4xJYyijeasih6cvF/CXC15bdsUUK9r8vDE=
X-Received: by 2002:a05:6820:178e:b0:71a:facc:5a3b with SMTP id 006d021491bc7-73ac79c3996mr211087eaf.83.1797895400018;
        Mon, 21 Dec 2026 15:23:20 -0800 (PST)
Received: from [127.0.0.1] ([20.29.29.51])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664cfffe76sm10003301a34.3.2026.12.21.15.23.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:23:18 -0800 (PST)
Message-Id: <pull.2533.git.git.1797895398179.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 23:23:18 +0000
Subject: [PATCH] t1092: reset the templates before making them sparse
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

The "worktree" test in t1092 can fail on Windows, with "before/" and
"x/" expanded in the index of the sparse-index repository.

Since 223ac7fadc (t1092: set up repositories from templates,
2026-11-11) "git sparse-checkout" runs in fresh copies of
"initial-repo", where the index still describes the original files.
It leaves every file that looks modified and keeps the directory of
that file expanded. When that happens to only some of the files, the
"git reset --hard" in init_repos does not collapse those directories
in the copies.

Run "git reset --hard" in the templates first, as init_repos did
before that commit.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
    t1092: reset the templates before making them sparse
    
    The "worktree" test in t1092 failed in a Windows CI run of an unrelated
    series, see
    https://github.com/git/git/actions/runs/50780959104/job/156709271637.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2533%2FHaraldNordgren%2Ft1092-stale-template-index-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2533/HaraldNordgren/t1092-stale-template-index-v1
Pull-Request: https://github.com/git/git/pull/2533

 t/t1092-sparse-checkout-compatibility.sh | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/t/t1092-sparse-checkout-compatibility.sh b/t/t1092-sparse-checkout-compatibility.sh
index 5d81ec54c2..e5bd8752e7 100755
--- a/t/t1092-sparse-checkout-compatibility.sh
+++ b/t/t1092-sparse-checkout-compatibility.sh
@@ -144,7 +144,9 @@ test_expect_success 'setup' '
 test_expect_success 'setup template repositories' '
 	cp -r initial-repo full-checkout.template &&
 	cp -r initial-repo sparse-checkout.template &&
+	git -C sparse-checkout.template reset --hard &&
 	cp -r initial-repo sparse-index.template &&
+	git -C sparse-index.template reset --hard &&
 
 	# initialize sparse-checkout definitions
 	git -C sparse-checkout.template sparse-checkout init --cone &&

base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
-- 
gitgitgadget
