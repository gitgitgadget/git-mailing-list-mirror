Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796887059;
	b=CDCqa+dFw6xlBhFkrjnpJBFt2zCk9Yf4vDt0VOVb1q6PqB1wnwEhn00BxoTsLjpNw7Qp
	 cHVSdPeDCgqZuAb5mHUqHfrVmw1xrRvg414lNI8ttOlwBFXRv8XQ6/y4XXzRIHyh33OvK
	 vdG6Z1zB/ry8OBaYuDLbvNPWuJx74hJedt2Ixn0zwuJRI+0SOljmPKHMUvnelDngbM1dr
	 fUfBjsgRm46mgFuOMNsb7lywdXe0YG2Ai0nin1zakBnSKoTgLq66UwnUe7hkIUs43G7Z7
	 5Y7RuX8cz2MXB4gxZdxOz7sM3zxOHrPN0GiNUOKKZ85ZYH3Rx174HbS+mlbO811vYwQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796887059;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type:
	 Content-Transfer-Encoding;
	bh=f4CuQN6Q8UJ0ID46Xvo3CNVgz7JsQQAWhO4m6bV1FjE=;
	b=OFTTDAeeLMdYnj8EFAV8IBh8/y73ib5cpwEHCVfQC0IKZeRkhllaB/97zpE/6FUB4Q9L
	 LGa5WJL6dxq+Tlf3t8vqdpksXIOBYn1s2yBXxtbCU0/kLDerbMfFo0EwZDJ1XfB5g9Mwm
	 i/5bEC62hkmynr0G0V3bkLGpI4MiZSosurDzpkD3zJWZR3h+dFW5Pj4By6B1H+5U7kwY3
	 iuZpb3X6Zan1yisOKlteBMXaXg8RBFW3aNABSto5nh05b8AOCePS8JrvdAYC7jKxVaEwh
	 rGmA+mMTDE8zBiBFGiKkMHKdAioyWxd1fAOTX1fqLRh1vg/znkRBTuPxbBYoqFelcmA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHiyW2Gt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.181
Received: from mail-qt1-f181.google.com (mail-qt1-f181.google.com [209.85.160.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0F3A606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 07:17:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0F3A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AHiyW2Gt
Received: by mail-qt1-f181.google.com with SMTP id d75a77b69052e-55e6287f7ccso3591581cf.2
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 23:17:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796887058; cv=none;
        d=google.com; s=arc-20260327;
        b=g2o+EHk2c2LZ+d7P4dF350rM2VCCmembNGzZy4Eog6xVctIpL7ZwKb1Rjm3XwdQk/r
         e/mgdJDYyWEKQDNn7DI7hGOtaPj7+D6d2re4tmQYYkBgWpP1nHCRpk6VTxf7dGjEzN4s
         ZhWOyJolwE+xaDCdJDk0ZFKvRcMjjYik61SXFlYJ7+AVZbuX3s/53jotbrnFMkqZI+Zf
         zIiiGxjhptPt7j4uB2JAXNq2RMjej60AMOzJxpKX5pwsnCT6o1R/fs0gedjoQOhC/KkF
         ldb/1qsFQySrY6qpJFv/sXVci9hKAM6PBV8Ux2sOUXXcp0riaifmGu6KABv3m7fI6uWw
         nsMg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=f4CuQN6Q8UJ0ID46Xvo3CNVgz7JsQQAWhO4m6bV1FjE=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=Fw6D7TsnP5ppqlJG4hGsfcqoQSKcAAuiLfgCtjFzU6ErD1pq1t3ijJKfTPH70581Oe
         HRagtKRq2chY3zeUFpa1zGVojREB0QZOmD0BnnsJ4i1vMbuyjvhTihn3Aqp1Nfa7m0ys
         OtcnqPKMOQNtnjKmZu0cqJxsjgFGQTly0FYr/j8R9lBtIIb8Adh0hors38ADUvQ9RHim
         5B/4g57MJI/ULGNnCDZ2lAToWOMSEE+19zfeJYzPwoNKdny79d4OmGtJjxFCrucKCtBE
         GWPDf5qu42zwfbJPigfBJMbfWFEUNmsNjInbCMw/ZGW1BDCbDtMiwp6gLgSgYHGJTgHV
         MFeA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796887058; x=1797491858; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f4CuQN6Q8UJ0ID46Xvo3CNVgz7JsQQAWhO4m6bV1FjE=;
        b=AHiyW2GtQYYvBexGpzUhnZ4FN3bpPXlcoYA7tPRJEeSFMCdk1OuGVGX8q0rtYDBcq3
         Khv3QivHudnaRMXY9x17YmgKmgrqLYMyCFe059I+9nESOrkWnpvMMfiVMkVK1YJcm8fx
         Ud6A2AkpWlPIM9CxTU/YSwWsfZfJ8i6zibTjRrkMbD3YISB47vR8dQj383pysXUx/BKm
         jKeA+AM0wA1wKXzrKzsTwc5ouXUkAlCwE+Kk8pp+F0IOiDE874WcT+kATUHyPTXPJ00s
         YqVgI523VmBRvhJ32a/zlU7XcA1G+sU0jdG+5kDH+CAaY6o3GdKSL7BymObw+oITjcga
         /3rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796887058; x=1797491858;
        h=content-transfer-encoding:content-type:to:subject:message-id:date
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=f4CuQN6Q8UJ0ID46Xvo3CNVgz7JsQQAWhO4m6bV1FjE=;
        b=L9G/QmqMFtKdv4xSFG7gSfhVeP4QPwlviBLmcnhgyJEwf2kDoNTXC3JZGt2UaJjTnt
         tDE2VOkiyODVl319BsmQQRWBydlaYKjVXK7dDD4V8+/L+qp6g3dVeVs4T1lugxGuaBpd
         PmoFyTIMry+sdbMHOzarKx/dkUWNy1gad7TIyQnag9ERqQ7ILqDWvWqkIDvPst3uH59i
         2UVliKq5mJ2T4pBh7CAAldzO7WWQ0ZVxm1uvs483w13Q3TkxKVbkkRHvxmspqdf9C/cK
         8+y/V0LniHCmdCj5tOYp0qqzJXB7ITiv1Jaz00prKLmGjbv7I67JVKIdhJgvL1hmvT46
         xDUA==
X-Gm-Message-State: APuU4Z/N+k/UJdCHCQBgCFQirWZZkF4giL9ModBW72KAf6bppn7R/+lU
	Ahlfa3lgfbP2xHinRD1OUJhZxOCbqPLRFtclmaGMRUrL0L/pDIY3cbfyCmRLAfmbfeaECtrLNeR
	bEulfj4M9Is0wdRwCYAoYI8PKqP8kQIg9U2BMgbc=
X-Gm-Gg: AZFdTZfuU4SKOzYtWQyQiwcmRrdxEOuNbCZA4toKBJOEUabmVnISOxCblUi3ZvL9NSs
	Xlop0yW3d820ULab61Kb5IxqO8IKnxJfgKSbSbOjlK//DsxbGvdJCLaDwk5t2qFR6M9ogyn2jMf
	zSlLvstdLtc/ZtiNR/zewoarLdYGgk94QE12ICvXvwfTnt6Ki/9huM4kXQwbB+9HiT8VhPg/+Ci
	iuUUqYSx/6no+6GHErVlSNG7+PEj51RMYMu79HD9ZyLKWqiQUpKhIBwVrbxV9e6cd+vNxntviqb
	5iRs/CLsH5gjal4EamEXbURBZQ04EzEKTf0sesvnEHCRJYqtfdpFSM7YjNIKO2kYJHK6BwedexO
	YJcRfVd0TFy8Tip/h786n075yDmrzLFD9LeEwyA==
X-Received: by 2002:a05:622a:410b:b0:535:f92d:5c00 with SMTP id
 d75a77b69052e-55e7da829f1mr68492741cf.76.1796887057570; Wed, 09 Dec 2026
 23:17:37 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?6KW/5r6k5ZKM5pmD?= <kazuaki.nishizawa@gmail.com>
Date: Thu, 10 Dec 2026 16:17:01 +0900
X-Gm-Features: Aa3M54p8FJyScbvdzf1ezPkRslt8XDySqdxL5l_qMdZhmRcrcWVvcH5kQ5hoYaI
Message-ID: <CADANwb7KsDywO4k=R0mDS85m85rh3x=hGNdysyFvAZ_QTVBdBg@mail.gmail.com>
Subject: [RFC] Transparent tree-based tracking for archive containers (zip,
 docx, xlsx, etc.)
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi everyone,

I would like to propose a feature idea (or discuss possible approaches)
for handling archive containers=E2=80=94such as .zip, .7z, and zip-based of=
fice
documents (.docx, .xlsx, .odt)=E2=80=94more efficiently in Git, both in ter=
ms
of storage efficiency and diff readability.

Problem statement
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

In many enterprise and documentation workflows, specification files and
reports in formats like .docx or .xlsx are tracked alongside source code
in Git repositories. Under the hood, these files are standard ZIP
archives containing plain-text XML files and assets.

Currently, Git treats them as opaque binary blobs, which leads to two
major issues:

1. Poor storage efficiency (ineffective delta compression):
   Even a single-line text change inside an XML document alters the
   compressed binary stream of the entire archive. As a result, Git's
   delta compression in packfiles becomes largely ineffective, causing
   repository size to bloat rapidly over time.

2. Lack of out-of-the-box diff readability:
   Running `git diff` yields only "Binary files differ". While users
   can configure `.gitattributes` with `diff.<driver>.textconv` or
   custom `clean`/`smudge` filters (e.g., wrapping `unzip`, `zip`, and
   `xmllint`), doing so requires every contributor to install external
   dependencies and manually configure their local `.gitconfig`. It does
   not work out of the box from the repository configuration alone.

Proposal / Desired behavior
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=
=3D=3D

Rather than teaching Git core about proprietary office formats, I would
like to explore a generic mechanism to treat recognized archive
containers as virtual subtrees (or decomposed inner objects) configured
via `.gitattributes`:

1. Storage-level decomposition (Commit / Object database):
   When tracking an archive marked with a specific attribute, Git could
   transparently unpack its entries and store the internal files (mostly
   plain-text XML) as individual objects=E2=80=94or store the container
   uncompressed/decomposed=E2=80=94so that standard delta compression works
   effectively on the modified XML files.

2. Native diff inspection:
   `git diff` would naturally show which internal files changed and
   display readable text diffs (ideally with optional pretty-printing
   for XML), without requiring external third-party scripts on every
   client machine.

3. Transparent checkout:
   On checkout, Git reconstructs the archive container in the working
   tree so external applications (such as Word, Excel, or archive tools)
   can open it seamlessly as a single file.

Questions for discussion
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D

- Has a similar virtual-tree or built-in archive filter approach been
  discussed or attempted before?
- Would a built-in clean/smudge or diff driver (leveraging zlib, which
  Git already links against) be a realistic starting point for ZIP-based
  containers, or would tree-level decomposition fit better into Git's
  architecture?

Any feedback, pointers to prior discussions, or thoughts on feasibility
would be greatly appreciated.

Best regards,
Kazuaki Nishizawa
