Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511179;
	b=GGqs8lRQWXvdxAjyBat80X3J/bmrzPbDt3hZmsnnMuj4ITpGb7Lsd9IaDxzblZuiHJj9
	 qY4FA4Rr3jpqbemfa3tUYyhT3YXQRxOFlTSji1Tz4G+wZtZ8qzSHriQiMoNYgaGC80Qu/
	 25f4n2RPg4CYFEfvCclGjRItDQP1jY9vS/FVg+t31JKzyMBX89OSzA8eJ62az0TFKm9zI
	 095WOtLbw7q3wI0pi4t0SYSgOfN9l0Hy6fFCGMNSms6oL9m0lKE17g2eF4UshUUsvA31r
	 3JYMGATksqFDjibTV2HWGffnHDjI7mnxFu8uWDI1kDI/B5ACSZqnoTdY6LcvbcmUM3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511179;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xRovQL5igBVDu0qoWmtl5a49iQ9eEOtILA080Bn6QUg=;
	b=VIEK2Q90PpHSpl+Ol6TtUDtiWCzp529Adamz9xKYceihlHOX/26/6YDUoMUbwJODFiFc
	 i8Ux521kG676dsB84xRo7UDQUtEVi7qw47RQft+n3FdlUhVhTcYX842dm3L333+rFUd0e
	 7ztSdvDhcIBi9//2ESQZ1UbcLl3GaUNODv4Bs05ehVcmAOw6d9T91GoO+qIhrbtrq1FwL
	 7HWg2y7HuTxNCdxMYQKJFkxCzLXXP2Dnk5a00P2TA4hcI5Afy7iDSJXkqvIS2vd1z0be1
	 VJD4xISqOKeMzXFMjXXg0n97uNp+Q7KbYmXYzlu2LpfS+AQU7dB6tXdtZY5rMRp/CPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7fzyxm3;
	arc=none smtp.remote-ip=209.85.219.45
Received: from mail-qv1-f45.google.com (mail-qv1-f45.google.com [209.85.219.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D9AF606A32D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 12:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D9AF606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B7fzyxm3
Received: by mail-qv1-f45.google.com with SMTP id 6a1803df08f44-924480e90edso5656066d6.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 04:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797511178; x=1798115978; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xRovQL5igBVDu0qoWmtl5a49iQ9eEOtILA080Bn6QUg=;
        b=B7fzyxm3Xe4zKbcZ6OHvynwLGGTXaTVtNi8EOoZey4cIjje1mC/7Xx+01lEagnTKfZ
         0jj+L0DZhiz8dJczKsCRCWk+svCVtiwemKwCGsLRyrGOJGHQ0mH6C96Wx0CzOA7EyYOH
         BmAx2x6nYPnJPut4GutQ4nmKugUG3+cT8tgH9m3fiE16gg/2XwSPvXvg30Ow5XZjJxp3
         9dGxdy0ZLzTxSBzTFAy/VIdhcBHNwcySlWfoxeW4NSZhgYxSN5Gvp5FJ1yHIrjQoebqH
         BMebAfNWbvPC4hvsTPuYtLz6AfBHFl3ouiNCEZ0cVVsMMWnsSLPA6j6eOpgc5fZ5gKtP
         Cjtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797511178; x=1798115978;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xRovQL5igBVDu0qoWmtl5a49iQ9eEOtILA080Bn6QUg=;
        b=uJUYru6l7pJtsC56eDyO4ghW8adnne8JwP1hBJBOq5WBB2HmMebeOFwN9P3wWjmeo2
         xyD8DsIQwEnPGUtE3cMUy2wnldUvGVD1ed6qGBsl/c95e4oLLewzwUksla3dHCfejebA
         JHLL1D9l7RKCnM9wx35x6BkcDlfoiy9ciyaueNP/+wMYEAR7kzSDqMHf2mZBiv/PkJrC
         WkrTacFgAZTh1DtRbmk9Qt+IumzV0Ko4FU6+t+FQrhl/JjeYaNAMozz/f7iEyT0ToEM7
         aEOmfkwHwR89h9Q+gCkXNPvgX82lCs39JLPZHJUXD3NKlEcf1XQnD4ApfD6GLgB4Rueu
         ZOUw==
X-Gm-Message-State: AB4q+uFALOL/hiL3Z4l32mGGn00VYg5OUs7QK74A9v/86Hj5VpJKqVP4
	Y4G3sSp5uP/iGBQuWrcju25HNnWW3P6DISNuXZpUKC+BodlOhdKYg6HH7GxKrj80
X-Gm-Gg: AZFdTZea4Nk9Qr4YSrhtNeqznv3QCf4Vw5QjdCi7WkroPb9fXr2G2WPufegS3Tej18v
	7lZH3LwOZsWQZeoGRO7rJM9r7fAtIYqeNCwzYNMxmShx23o2H6qoucWbI2kWXAnJo6NVFlFrPiE
	hkAaWGaKxeq4cYgRvl3Y32QKa5IoT9RmL/SGriv/75KY7PEQ+H1IRBnG3S5FevPrVcS089g6nzu
	RknSXp3pUIdPdDFAxBMFeQMgYGgshpcU59IrCCYiYwI/UGUXBJSoxsKfq4Csr3OzenmX5CFaQAk
	Nqgh1bJ9M3Lk6Qy3nDNM/tljzKHDHZdw4BsmTTc64rFqRiep2lJh0mvoTxNchzwcSrnyFBZ2f5N
	KXY+JNBAPmdJrQSqdx5Ikdkk5eNemDtnoiQkMKJjYswmiSDRCK7w/xgGzrhzsQnlFSKgfw4OZed
	ZnvghEPF4djtOQ9G3qXNaY7jJo/wNoTGr8If9VcfN1PteRVu/4l70xoHoPYcpC3mwhRzb7fWd2A
	C+E3RnRuwttqsnDWNKfE+KZZxQ5WeJ5vieoeVhgKPIWJz+G9tvg9qGUZ4rJI+k1o+KT51rEnQvH
	w5OXcDaEjkAbPV7UavfUeDh0bsl4HLDauOVuyvy9CYCaX/c+nasVxw==
X-Received: by 2002:a05:6214:3101:b0:924:32ad:d43f with SMTP id 6a1803df08f44-924532adee2mr30363736d6.7.1797511178186;
        Thu, 17 Dec 2026 04:39:38 -0800 (PST)
Received: from [127.0.0.1] ([48.217.155.30])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-924357fd35fsm43559286d6.23.2026.12.17.04.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 04:39:37 -0800 (PST)
Message-Id: <pull.2503.v3.git.git.1797511177067.gitgitgadget@gmail.com>
In-Reply-To: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
References: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
From: "Ophir Bleicher via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 12:39:37 +0000
Subject: [PATCH v3] difftool: handle invalid paths without crashing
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
    Junio C Hamano <gitster@pobox.com>,
    Ophir Bleicher <ophirble@gmail.com>,
    Ophir Bleicher <ophirble@gmail.com>

From: Ophir Bleicher <ophirble@gmail.com>

An invalid path can cause make_transient_cache_entry() in
builtin/difftool.c to dereference a NULL pointer, resulting in a
segmentation fault:

$ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
$ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
$ commit=$(git commit-tree -m BADCOMMIT "$tree")
$ git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
error: invalid path '.git'
Segmentation fault (core dumped) git difftool ...

Check the cache entry returned by make_transient_cache_entry()
before trying to use it to check out the path. A failing
make_transient_cache_entry() has already emitted "invalid path '%s'"
when it returns a NULL to the caller, so all we need to do is to
return -1 to our caller to abort the command.

Signed-off-by: Ophir Bleicher <ophirble@gmail.com>
---
    difftool: handle invalid paths without crashing
    
    An invalid path can cause make_transient_cache_entry() in
    builtin/difftool.c to dereference a NULL pointer, resulting in a
    segmentation fault:
    
    $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin) $
    tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) $
    commit=$(git commit-tree -m BADCOMMIT "$tree") $ git difftool --dir-diff
    --no-symlinks --extcmd true "$commit" HEAD error: invalid path '.git'
    Segmentation fault (core dumped) git difftool ...
    
    Check the cache entry returned by make_transient_cache_entry() before
    trying to use it to check out the path. A failing
    make_transient_cache_entry() has already emitted "invalid path '%s'"
    when it returns a NULL to the caller, so all we need to do is to return
    -1 to our caller to abort the command.
    
    Signed-off-by: Ophir Bleicher ophirble@gmail.com
    
    Changes since v2:
    
     * Updated commit message
     * Emitted the unnecessary commit creation in the regression tests

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2503%2FOphirBleicher%2Fbug-difftool-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2503/OphirBleicher/bug-difftool-v3
Pull-Request: https://github.com/git/git/pull/2503

Range-diff vs v2:

 1:  0a29a3cdf3 ! 1:  ccb50b2d1e difftool: handle invalid paths without crashing
     @@ Commit message
          error: invalid path '.git'
          Segmentation fault (core dumped) git difftool ...
      
     -    Check the cache entry returned by make_transient_cache_entry() in
     -    builtin/difftool.c.
     +    Check the cache entry returned by make_transient_cache_entry()
     +    before trying to use it to check out the path. A failing
     +    make_transient_cache_entry() has already emitted "invalid path '%s'"
     +    when it returns a NULL to the caller, so all we need to do is to
     +    return -1 to our caller to abort the command.
      
          Signed-off-by: Ophir Bleicher <ophirble@gmail.com>
      
     @@ t/t7800-difftool.sh: test_expect_success 'difftool --rotate/skip-to error condit
      +test_expect_success 'difftool handles invalid .git path' '
      +	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
      +	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
     -+	commit=$(git commit-tree -m BADCOMMIT "$tree") &&
     -+	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD 2>err &&
     ++	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$tree" HEAD 2>err &&
      +	test_grep "invalid path" err
      +'
      +


 builtin/difftool.c  | 2 ++
 t/t7800-difftool.sh | 8 ++++++++
 2 files changed, 10 insertions(+)

diff --git a/builtin/difftool.c b/builtin/difftool.c
index bc7b2ea443..8208ade472 100644
--- a/builtin/difftool.c
+++ b/builtin/difftool.c
@@ -336,6 +336,8 @@ static int checkout_path(unsigned mode, struct object_id *oid,
 	int ret;
 
 	ce = make_transient_cache_entry(mode, oid, path, 0, NULL);
+	if (!ce)
+		return -1;
 	ret = checkout_entry(ce, state, NULL, NULL);
 
 	discard_cache_entry(ce);
diff --git a/t/t7800-difftool.sh b/t/t7800-difftool.sh
index 0079aa9da4..a1b093a385 100755
--- a/t/t7800-difftool.sh
+++ b/t/t7800-difftool.sh
@@ -929,4 +929,12 @@ test_expect_success 'difftool --rotate/skip-to error condition' '
 	test_must_fail git difftool --no-prompt --extcmd=cat --rotate-to="3" HEAD^ &&
 	test_must_fail git difftool --no-prompt --extcmd=cat --skip-to="3" HEAD^
 '
+
+test_expect_success 'difftool handles invalid .git path' '
+	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
+	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
+	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$tree" HEAD 2>err &&
+	test_grep "invalid path" err
+'
+
 test_done

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
gitgitgadget
