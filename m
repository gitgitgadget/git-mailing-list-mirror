Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797325150;
	b=qxOlAd3SdmKYJalRfV3veAHnu0PdGhOCYLuRwCgp+O+wLE9L1Knxjux2I18igpG7J0bz
	 EDvj1Ch0ZgxpFaJ5I6BQ0OMM9IMd7P83ECEUfBQwJlUDTal3sjf2482aTgKqG9MbfjXCh
	 kl7emf6xvMggeOGdTjVwbSMojW1Q8+HE/Q5w7TibOwmsOWvwW5AIOxNC+hroLhjVgoZth
	 h7UqioGCx1MePsz4+pohMKIA6rjXZ7WNJlLbdqJxarR12H7CV/PQCKQLN87QM8IbdsvC8
	 huBxMqCOP0nz+9sSnSHrsYGPkIIYG8YTkpOcmlEf6BXpFI0BuVTCeOF/npf7SbhwjVA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=+t5Hd7am4cHWbL+eBY2cNFh9uAAXKY2TpEGXdjGfR9A=;
	b=IoGLtdrhRi6hpSkfHDi8Rxqi5F0ky726O1QXTCxQH/9ESgojXz8gy57wDNcwUdzmr04F
	 OkNmCzX/wcAfQSrTfaqgx96Kv/cPgQuORqrv8Mjvdv3QDttrBti5b49XdoQuzpjHWf/CA
	 0v0Ax428/aOn30Dzlo5aMCdPyx/bcRZyWoNGS36nqBYsYT/ka4KX0kEBKzNmwz6NQpHhc
	 kpp0EH9/Nsjg6sr2qh6qxScXAgODWetyQjFtPxsQxNyq96SXzVh2IRM9avBTGe7tiT9fS
	 i4TxlVpBLxRhTotvx1Gzsx6jCWMi8tRIjgkpK1/6kgPsM+La4i9qd2B37aRriXZrqwQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6Y1piiG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9270606A322
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 08:59:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9270606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b6Y1piiG
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55725f83eeso68935366b.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 00:59:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797325148; cv=none;
        d=google.com; s=arc-20260327;
        b=a4/V8dzIPbhzfao3w3ArBj3v4fYR04fhltz0Tu98F5HqT7l851oaQeCmxbFB4Y4bvw
         mcKlzK2uW16BpsqE+p98XtYEoQyxpCzSekFXLdmPM/AUvBIibWqiwkeYRyaL69mzbapF
         cKN2clHZGhz7cGfBaXRLpltTe2ylwNqdHLTCvq8Zc97h507MYPPVo1arfy3hKyNMoZQ8
         nwxVc4kwN8OlHHGIywH/ZKwmYLAI8cTqSRXQnhX4zEVsD1ZAPJNzml9iu7rxoqGm5h9s
         o5ZlcsAy/Nl4BWdMFcMuwVh0rn/18CzDRV7DSFg4yDKtQxpkRnd7b0+hJPGPcDQ6uasZ
         kENg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=+t5Hd7am4cHWbL+eBY2cNFh9uAAXKY2TpEGXdjGfR9A=;
        fh=1/3dtt18tXnIvB8syWQ2wTvDn6umrk66dlnjmb+I9bo=;
        b=bcBuhYpKxH7zgPCuFwpSOrf99eBqZMwjKfkwyQhQt6Vur0lfsRLuXq8zVUKhqpfNv9
         QjDA4dZNmYle5yXELmM8FQtLMDXfbLB8ama077cHDM5IRWxvl/eR/4EEJTbRZslbOAls
         7pNwC4du94NlKiiFE3u7FIeX5T33UaMp5W2XCHcdC3Ip90XLPolT6CdO/RrCWZixBvAp
         yIS+KZzfT8R+koiqszu2HCPJlkxuZ28oZP3shJ3gABorLxm7AJ+zf24KxXTOmYvB/e+v
         1Zpou5bfLmt9MFnLjLIHAXkdOPCmP5c4bMRbA1WNsnj5ZzdDKoCKhTIcHLNdB8kBJzZv
         RTtA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797325148; x=1797929948; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+t5Hd7am4cHWbL+eBY2cNFh9uAAXKY2TpEGXdjGfR9A=;
        b=b6Y1piiGZW0HBECwfDGKfA/Y1l5XH/l261doTQzprmzKae+aNEr60kW2umVp+uKPJd
         cFNaOp+BaO8j4hKRB2j9kkSoDXB+QZu1zzBvVEiZn5U9KHOqfxG6bJBfJdOByWtfsZOu
         cmGyCs2vHNk505QwLV82IhWfIDw9kEcAunRCWpWoR5uu/eWkayOfwKwKDMqfgzSV2+8n
         BU79wzHv3M48kmOSsQZF+fBbUCsajM+X0PXGWWZ6Lq0x4FQ2XW0Mbz2U0trH64LTui/P
         Sa+8TKfJYMqRjcNA3q/sEklX0Bu3y6v0UICBnuQN5cEKJ+khQlnQSL8u4eDvA5oyTzds
         YdKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797325148; x=1797929948;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=+t5Hd7am4cHWbL+eBY2cNFh9uAAXKY2TpEGXdjGfR9A=;
        b=xd+6D1MnIsrmQqferDMDOyrYTzMpdJf0+S900oY13CqVExiGBjnDrKQDetmb5ABYBP
         ROCapTrApsjWotJbfY2+zO+s+aql3yKBtBa3c5jR/6zPSVCDCVb/JQihA+Z8Aihhzwrr
         i42L9fDcM87kpweL4qGr+R72aQTDzVvc0b4pg8r9eE0DMp9XcjXO677adKmndVmuoN23
         wa6z3JbvljjicX5MrDcX0ykNhyRVFqmPu5GCidjmzYyXoTIWP149Vmyo6dWplAHUUcFN
         Rs6rEsuG5lpukOJziNY1KqNhici9At7IYabFA9tVy2OgKxG3OYKgnEqGXFI2eVngN6F4
         PPKA==
X-Gm-Message-State: AB4q+uEo9axEdsXQ8rqPBfPmCqlDlZcwh5GG8X3sOPYHtN74OGPGKcRe
	5QZ0J8pHHnH8pYISUG5z33JcZwa+bmZVcB0bjCY37jWnlnhvSrN3kDfUXZPFp6VXyZEKGOtg4Gu
	iFF6B9b479qd2SjOWYSP9n52nYqRSplL/Eg4I
X-Gm-Gg: AZFdTZdtuHnkZMKFlfYlVYWl8u53+dAj+EPZWJDlUUO5qs0DLWU6JOjkkSaqYEtVGxd
	uEoDQWOFRkouNUigyFWsDCvcLDW+u2RCQKl4qWXHXmzPZH42kjIOViTzuVcz5rvCSWv82USWFnJ
	gSVQ615ZVWINQfckLkRe2tivxDBsZpnt8MYxP1O9/Eh11K9UsCiHclWZg6aIRdq4+4VzC+qKVs/
	LUUhu2t7DJcKtE4qD3AuAhFmtXA+dcgDDp+KSN94Btmtr7fPcBJ+gOnO7cpn121q0D3TI+XfqQe
	7N4V+cMbvX7i9RvcckhE4ys4yPrbZYSMLdsxJJMAmVehfBd5OzWzoqGjU+WDP/eggWEkPMEz+J7
	KgMEDwcqjN2CDa1i7atIOnGU/tNBUv62jHZTo+g==
X-Received: by 2002:a17:907:3f12:b0:c52:3394:f56f with SMTP id
 a640c23a62f3a-c564b1e3920mr123144366b.17.1797325148104; Tue, 15 Dec 2026
 00:59:08 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <xmqqv74v7ntm.fsf@gitster.g>
In-Reply-To: <xmqqv74v7ntm.fsf@gitster.g>
From: Harald Nordgren <haraldnordgren@gmail.com>
Date: Tue, 15 Dec 2026 09:58:30 +0100
X-Gm-Features: Aa3M54qSzBaWN4cnEDG2hePrt9j96e3PE2IJTf6e5kZbSazxj35YKb-ZPOvQ_1w
Message-ID: <CAHwyqnVSi1ujmuxyyi0yLuMDEGid=XHmpqj914cq7VdWSY9fYg@mail.gmail.com>
Subject: Re: What's cooking in git.git (Dec 2026, #03)
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> * hn/reflog-operations (2026-11-07) 2 commits
>  - pretty: add %gb to name the branch of each reflog entry
>  - reflog: name the strings that mark switches, renames and rebase steps
>
>  The 'git reflog' and 'git log -g' commands have learned the '%gb'
>  format placeholder, which decorates each reflog entry with the name of
>  the branch HEAD was on when the entry was recorded, parsing the
>  historical branch name even during a rebase.
>
>  Needs review.
>  source: <pull.2448.v5.git.git.1794052536.gitgitgadget@gmail.com>

Let's abandon this. I don't see myself actually using it in this format.

> * hn/status-compare-branches-default (2026-10-25) 1 commit
>  - status: compare against both upstream and push branch by default
>
>  The default behavior of 'git status' has been updated to compare
>  the current branch against both its upstream and push tracking
>  counterparts.  This makes it easier for users with triangular
>  workflows to see all relevant comparisons without needing to
>  configure 'status.compareBranches'.
>
>  Needs review.
>  cf. <CALnO6CBD2aGg_wDZZsT-mWJ99MXYUycx32JfsK8zJXfcmjTBDw@mail.gmail.com>
>  source: <pull.2458.v3.git.git.1792925493844.gitgitgadget@gmail.com>

Let's abandon this, there is no support except from me and Ben Knoble.

> * hn/branch-delete-merged-squash (2026-12-09) 8 commits
>  - branch: let --delete-merged remove the worktrees of merged branches
>  - branch: say which worktree keeps --delete-merged from deleting a branch
>  - branch: list the branches --delete-merged deletes in name order
>  - branch: let --delete-integrated find branches merged onto changed files
>  - branch: add --delete-integrated for rebased or squash-merged branches
>  - branch: let --dry-run preview -d and -D
>  - branch: let delete_branches() name where a branch landed
>  - branch: move the deleteMerged opt-out check into a helper
>
>  A new '--delete-integrated' option has been added to 'git branch' to
>  delete branches whose changes landed via squash or rebase merges, and
>  '--remove-worktrees' has been added to remove linked worktrees holding
>  deleted branches.  The '--dry-run' option also works with '-d' and
>  '-D'.
>
>  Needs review.
>  cf. <xmqqjylhmyie.fsf@gitster.g>
>  cf. <CAHwyqnVMBQrSocXSdHQ+=D7T3mX514rmZxDWt8JYBAmcfDK3hA@mail.gmail.com>
>  cf. <CAHwyqnVFzgXN3CBuWAg5DJ_+_JWOYxFU6hCYethubQ7hXwbRTQ@mail.gmail.com>
>  source: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>

Could I get some reviews here, please?


Harald
