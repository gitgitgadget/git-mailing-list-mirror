Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798629557;
	b=m+h6fjduAG6OfLcnltCGxjkDShPJC6952VVbVXHgggV17mN44ieGTZUfd1K7+P14ZBWV
	 EJM7MyxV2Q5VgOqdaixqrIab4ACptUvCqFn4YloFci9saqkWWNq6z0JDU/tdolZQiW7WN
	 8Ivgn5wmj8mygC4V72TwotHVuEgdAk7jNMQyppd4BYmW+rLV+EwwaJDIJ9q2c006zGUhn
	 kGjkwg2hcx3+4LwJNnhRZnHjwU/QojgBAyPAKTMA/0OoNsbH5Z/wE5rjV+zSQ/GfU5R6b
	 0J95wPXd+Y/hA6apIDbXwo9ej+Eac2Nky9FeYDEKhbLQUVde74kJnXfMaY5ccKW5Tug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798629557;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=M/taZ/fGHVsN7l68ZnMaHDZq5nTFQhztpSEZI+lYH+A=;
	b=idrzuPYRkOIRrtaVhlQQjUqOSKCU2kGr2RjMHLNVJoE+DkAAAVq0pwxTlJo0ckL6DXkM
	 D6bV5i1AlzghG/s/88HuXTwrlA5dGmq5X+MNCqqZO6B0YLBlTJA6+G1I651yY4EMD6yU+
	 jKD+u35hgHTnbpngq3IxHtelJktGzm9Mcl0Bit0ni4H7O6La2roqdqDrZNLC5It+UZPki
	 s36S1GWTKO5ZN0mZ6lAWbdyxySc4QGvBrRsDYLERjyRGJwJEHTvd/sTnrTobmwGjVvYeV
	 DA1VrSXzDiHPDsQbA8Bw1OL6Pcdq1jk2aZwWBxIHKVF2WZPLDOjOmZ6xVP/gGAw0KAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Ut6hpc5/";
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15F6B606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 11:19:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15F6B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ut6hpc5/
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3bb70e0be6fso4533239a91.2
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 03:19:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798629556; x=1799234356; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=M/taZ/fGHVsN7l68ZnMaHDZq5nTFQhztpSEZI+lYH+A=;
        b=Ut6hpc5/njE1lA4sVn3RYt9mzKizBoRLpxPMu/Gy3lCUeJbi78cPfRBJoOic3lTsNl
         j/1QGkHXyn7+W1P5z+jPjKVFWTzz4f0tEmWoEG1LxPtm2CmWLprLc7vGnz+uugP1CFjR
         wofihqxzFZpUeVQCv6dxqMJgb+dFem3T/9T6RfHdEfuTqnkO4gHz1dBtYHc+IoAAVogA
         ixEu69LE5pqcFcEGvqJcSZw047yT4/nYjh2hEjJ62bUbmITz8SjjP+PGgIeOts0YQLQW
         KM50VtcYRvmi0BrLSo+mmvQjGJ9vqu4yS++uBaBwjUX4yEAr/kODns39xsDfFJ/wTdgv
         86fw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798629556; x=1799234356;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=M/taZ/fGHVsN7l68ZnMaHDZq5nTFQhztpSEZI+lYH+A=;
        b=tjb7RwJmy4nknLCXTL//lJ3+hOQsgekPKul1mFnQjtF4AcrgG/nIIhxVA2hlR5+vDC
         4ieQo601OXyJN3eCABK8rjTIVCjwSfB3YpBb59BL8wR5dcZDBgoSvnWDlDdNFQp8pDmT
         1hBvdmqhFFoZrBP3jjnrlDBvjZoZbd4jR4wZSulsm0iqDKey8YsCAVToYZllcXYXYgHg
         wqHrXI212yVt1QIYW7OFMiYgz2gg3Qy1NbC9WRIyX8qmD7k2x6shjVX4rs/KToLfnChY
         21KwlGMEgfdoT6hL1JhfS3Z9uRim3WH3G7DWdp4lIcGWjdv9cLpI+Gvw2ZL+57JeZKQB
         my9w==
X-Gm-Message-State: AB4q+uFaYdhm6TJUio9Segcjvj8joLTRKHR4HzLAMiUe6wWHB5JM0W+9
	6r3QOmC2nUsAmIgFe/1XeWCV6u39G3BwAfIHROQ/BqtoGv70JsDML4HthO6/MA==
X-Gm-Gg: AZFdTZeI4z3H/qf6P5FNhX6qC756wcpB7yXViy0yNfcPlEa3Sub+o5HbFfuE56zc9fe
	c/UNRUsSju613a3yZJTp2awtTYOrSZ3Vn9RG2YhgeYOavD9dERAwSR/3BerREbTMEXRxE0EF6V9
	XqZarL52W7WvbuAEPa2TBle/GD+YUnle1va6yfjtU9A3Sgtg1bx45BerNzWFkaicb6sfJbaa6My
	6FG9iJvrm9Tl44t0s7TiTLJcE0gsLYgIwMkdg7CiLSA7MwZU945SWYkgiQbmrYqsYjjBIjzOaGw
	YsZaD7wXdMgJReiVVBQJF9hJg+nX+ZP5Ab49H4EFhS4+g4xORr+7VGshJltd+zjWyoi5j2CbO6V
	aHfqWBuoX4kF0WkmH1anarypLgDR6eTrsyOwrOMqQv6bgqcO2np2hjSkqZPe3uk56zu24e7K2EK
	4jbI+aGHesqYYTaxZ/VWXhyK9oxb1b2U0+L5qwRGbU+MZdrUkc3LH7M+4Iy+MAb8/WeeIBbjq6U
	gfbxZJ9SAkcycd3MkorOB96q/UQmoDmf76TGPEfr4YSLBhYOGiD9GfaJLN6m5Dryc/bo7RqjahT
	AckAjueymHI0I5K46nJMHFdvoMlVAxDlKuNp06KtO/hNLeCp1XnSOQ==
X-Received: by 2002:a17:90a:c88d:b0:3bb:9f9e:3b4a with SMTP id 98e67ed59e1d1-3bbbb48d674mr20565237a91.15.1798629556330;
        Wed, 30 Dec 2026 03:19:16 -0800 (PST)
Received: from [127.0.0.1] ([20.57.180.167])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246294ab8sm24756193b3a.52.2026.12.30.03.19.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 03:19:15 -0800 (PST)
Message-Id: <pull.2403.git.1798629555.gitgitgadget@gmail.com>
From: "Silvio Ney via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 30 Dec 2026 11:19:12 +0000
Subject: [PATCH 0/3] pathspec: index literal pathspecs for dir, tree-walk, ls-tree, and ls-files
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
Cc: Silvio Ney <sneycampos@gmail.com>

When given many literal pathspecs, matching paths against ps->items scales
linearly with ps->nr in both dir.c and tree-walk.c, and in ls-tree's
show_recursive().

This series adds a flat open-addressing hash index for literal pathspecs (>=
16 items, no wildcards, magic within FROMTOP/LITERAL/GLOB, no trailing
"//"), a lazy thread-safe ancestor directory table for
tree_entry_interesting(), and wires ls-tree and ls-files -m/-d to reuse it.

Benchmarks on a 50k-file repo (plus a 10k-file depth-8 / 200-commit repo for
the last two rows), median of 3 runs on macOS arm64, NO_RUST=1:

ls-files 10k files : 1622.8ms -> 13.6ms ls-files 10k miss : 794.8ms ->
12.6ms ls-files -m 5k : 807.2ms -> 14.1ms ls-files 2k dirs : 345.2ms ->
11.4ms diff-tree 10k files : 88.5ms -> 17.7ms ls-tree 10k files : 830.8ms ->
12.1ms ls-tree 2k dirs : 22.3ms -> 7.5ms log 200c 10k deep : 195.3ms ->
14.5ms ls-tree 10k deep : 656.5ms -> 15.3ms

Verified with DEVELOPER=1, NO_PTHREADS=1 (pathspec.o), the new
t6138-pathspec-literal-index.sh (15 tests), and t3004, t3100, t3101, t3103,
t3600, t6130-t6137.

Silvio Ney (3):
  pathspec: index literal pathspecs in a flat hash table
  tree-walk: use a lazy ancestor index for literal pathspecs
  ls-tree, ls-files: reuse literal pathspec index

 builtin/ls-files.c                |   8 +-
 builtin/ls-tree.c                 |  45 ++++
 dir.c                             | 207 +++++++++++++++++
 pathspec.c                        | 373 ++++++++++++++++++++++++++++++
 pathspec.h                        | 123 ++++++++++
 t/meson.build                     |   1 +
 t/t6138-pathspec-literal-index.sh | 231 ++++++++++++++++++
 tree-walk.c                       | 107 +++++++++
 8 files changed, 1091 insertions(+), 4 deletions(-)
 create mode 100755 t/t6138-pathspec-literal-index.sh


base-commit: b8df996a24bc06948c56486b388fbc1434fcb18b
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2403%2Fsneycampos%2Fliteral-pathspec-builtins-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2403/sneycampos/literal-pathspec-builtins-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2403
-- 
gitgitgadget
