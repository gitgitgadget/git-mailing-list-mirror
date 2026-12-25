Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798232110;
	b=PVtf5/f6+bL9Ybkyzunm+MFJlW5nKdu9w0U5FrY40wa9YUY/ZkNDvkH+b5PbnJfTF17g
	 nc4R+Sy4v99u4HI2hEhqmc6cJvkUZqAnVZX0AqVgnP7oJH5rw7rAh1SEKVE4auhX/RIUi
	 ReHKe84dz2cP8/ND6mEF4w6/qcOOJGt+CXtBHk2RLXDRzaz8Gupa4g8h4pHdQB3pydBsf
	 w74X76GJRW/uE83xx7wOZ0rXlOhYqEFQ4FfOxVBvNZQxl94PzjxGFcFR5e9o4pELfwT+D
	 rKMmTtfLqeiWFt98EE7zd4cN3bZp14cfsIZNSWu9jdMBMaoMSZWoU78Y70dV6GNhv2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798232110;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=sYdTequVkT2nT7l6MtJFpeQvlvv5KUVpgzi7JhBO1g0=;
	b=G+U4jEkmw8OfMT/bpGLqZQa0Ng1r903nzuO15SqLPcPBxXEbHHC51tVUtV3U0xOsab95
	 /bv9qwASAYbB0R7kXwfnpTNhOQhe332t9yde/kFtb3qDgWeGuMtz6Jtj2RNVT7cjvQEAG
	 kVHoZ69nqYcQ+BCjEhGogHQU4a+G40fkSn7OFpRgNuvl/VjAwVLqzu/iAzsAW37QiaObC
	 T5BxMsu2b/8Teqpy+s2XNgdTi05jl1VAsaGJ43Uk2+xBgjwnWr8N2EtHPdmctGRjD7NqJ
	 uFK+IZi7sBr44wwTVDDxZtOj+Cng692b+sPaZf1mVOYtAfSYxOxMaX2ZBS+cYthTNhg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcDqjDZd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7048606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 20:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C7048606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UcDqjDZd
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55fc7e8596fso42771341cf.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 12:55:09 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798232109; cv=none;
        d=google.com; s=arc-20260327;
        b=XM9uF5lub66wj/tE9kTxYNnnNaF3ADGyMLvS41MCr4rtJQ5mWhW2dpaUEcX9wlX5RR
         R/Ee6UmFAoDllMCul1BVcMjfVLzG/TuIV6slJkuJisRlD6ZGhdhCCdayH+wuFAFZzWmO
         cJ0HHUaZI8FE9SmdjVjz9H+HVWYZq57jSPDB36oOk+XBtfZpjvctflTj2K7Bsz5K3tq+
         /wBln9L6OtstNFeN8vwO1dUzPGvLe5Obp75ofaTmPVjisa20OC3RDM90Eijf7eyabz8d
         ku0WMx00E3VCl83fk6BMorrq/VB6FN5M+5uFkfz5AcmIKX1DF0Ioye3CYgcu+FHsvO7w
         cFhQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=sYdTequVkT2nT7l6MtJFpeQvlvv5KUVpgzi7JhBO1g0=;
        fh=hWcyH16V89kBLnriZDSlcdGXVOh6l07dT8dfUKTJmUA=;
        b=gspNltrbxpDccTQh5lWwI1Iq75cNiaWcVMe8f+FHtWA6mfUXwCXWrRRYNsWoJzmoTd
         5BbzV5XDTXXM2hdjSJ6nw8opQjKzMUo/JW/RzKJ1pkL29c9RO1nraMB7zo1swKhH6m0p
         YyB93DzRhfNghc7ZH32bkPo1kXx0br6HKuHX+vCEFS/k7UAQFNdw+SFisVKCyw9pKi+Z
         MkyxA0AGN93G20tTMLfsD2Y+QxC6NJNaN3VmjuatLvWwO3ANnXq6CcxZAPt4o73MCBl+
         cLBVGAb1aW2zv2fe2LHbkAKXshmk+IjoJzmS9BbAE58rE3iEVRXme9N8akFpeJ/jvFoX
         2sKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798232109; x=1798836909; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=sYdTequVkT2nT7l6MtJFpeQvlvv5KUVpgzi7JhBO1g0=;
        b=UcDqjDZdO6ByqD/Xoqy+CVo1CS3bTuTG3PoCJDdhtZu007RDh6qzADxnwC3o7iQRcS
         f9Rfn9UZ+U5O5vREu3nzJJNdzP6M7YA2c2uhZ9AhY+ewi7OQv2Q/jw0wNMz1JY2EGN2x
         gB7/7OdkAdEA9Z+W6PPnL7ax4UoFMuXrswLM5+lkBd6MlpwN1h1E7UeNsCier7OSgYaW
         DZqJESTNTOpJKgY9f+h7Gpcamx9A+yrc2y2J9Tn+03TTpE1pvJLNYfaEn8r/SN0/2rIv
         cuCMT4UySqfYS7223M7k4WSPdqSkP/SJBbcTJsdhs1gN8PhjcqkkrGIR8riZhXvprPa5
         OBKg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798232109; x=1798836909;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sYdTequVkT2nT7l6MtJFpeQvlvv5KUVpgzi7JhBO1g0=;
        b=lODse5/AI9YTwyx479sLHzycoExbnt4SBr5xs6sjYZNouJH2+2pDpOn3wCslB2qS+e
         T5c0x+7Y1QrRYifRyeP5duBGcqZtM81EQqP7d41gcXUE+RgUloZf+gd/Z1G7IcHfmTJF
         OqDcjTIdcbQ1cghXWmTotVnFFMPBb9YcYP0m7wCHn03YS6xSEWc1rRu1Y9Mj7PZj/jkj
         DH8oKSea3zxMltm2xAHgpiK1WwnxW00d2GSgYOWcY0X+iEgTRudistNpPz7VzoWwkXkp
         aVefVBuErvzvMRYJn1XVWqjCMd2uZ/9RLNC3ryfzv31nVba2WbvDgxPeN1pYpv9BMXIJ
         YuYw==
X-Forwarded-Encrypted: i=1; AL+hErEh89MBKUZm/fmuYWUdRkQcvM2wLqiM/8Bg66g98+e5J2xW/e7B4wpOXKUmCplAOuco29A=@vger.kernel.org
X-Gm-Message-State: AB4q+uG+Ymgp8or7ca+ccBHpXeC7ttuc59o5H9Y66x9D02NzjoIpiH8c
	IrmsddWaFUDUb2Blycg9t7yxu70dulQojV9RnSqB246eVRhIW7HEHWyBVDQIkkOcFf+0HKZFkvV
	xzpzpuKQ2cGSTGymmvGCnPhgPA+JnPhg=
X-Gm-Gg: AZFdTZdWx92oxzkeWnV01FXqjRrc1O5kNhWhTc9eb4xbGtgfvaF3/D7fPmmyuhfb5fk
	xOf5oJJi8w1AVXJnUN6n8nhGE1klCfGqtqzS9gaiEQZYAjnWFaTeymXprG1pF0ig8iK5xrKglgj
	0wivdJ7WNISbN2z06vPhe9oOcCHz917cF7xqN6TzWT2YV/YRzyrmVCrtG/CNJ/YudLr5t5FqaO6
	sFawyPjo9/Nw0oOKPwqKAbmGyU++smXrC3/LVOVsIZtKBI2Px4LQPEDDEqzEF+xevA+RfTBOKGZ
	iKpjQsAI5lDAQrNfSrxvWYMwqGdSYthZsMEK3KoqcZRi34J8Xp/vfmZO12dWsSOwxMBE0pJ5k3j
	LkgtOzYwkJJ3nCVFBLiIUXQtqit+4lDwoAWbNpNLIu0CBltLnxNhg76m507x0l+6WW3CSsUAL7s
	bN5kLiN3qxueZfWcw=
X-Received: by 2002:ac8:5e11:0:b0:560:28d7:fef9 with SMTP id
 d75a77b69052e-5608f4eace3mr223222941cf.46.1798232108774; Fri, 25 Dec 2026
 12:55:08 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
 <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com> <39b747bd8163e43e56f3a45352d976ea195e8c6a.1797521669.git.gitgitgadget@gmail.com>
 <xmqqy09nrw5g.fsf@gitster.g>
In-Reply-To: <xmqqy09nrw5g.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Sat, 26 Dec 2026 05:54:57 +0900
X-Gm-Features: Aa3M54qTts0P-eWoLOdckP0reXhsF03m5tjTIQpRKOlSyrtl2uNK21j_3DQMml4
Message-ID: <CAF5D8-uK0VoNS3F3fMwvqb0D+9PQmXzDY6Njp074YDKDPK45Lg@mail.gmail.com>
Subject: Re: [PATCH v4 5/5] worktree repair: avoid breaking unrelated .git
 file and gitdir
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org, 
	Eric Sunshine <sunshine@sunshineco.com>, Caleb White <cdwhite3@pm.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 18, 2026 at 2:32=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
> >
> > Currently, `repair_gitfile()` does not verify whether the worktree ID
> > recorded in the .git file matches the worktree being repaired, which
> > can result in an unrelated .git file being corrupted. For instance,
> > if two worktree directories are swapped without using 'git worktree
> > move', running 'git worktree repair' in the main worktree accidentally
> > swaps the links between their .git files and gitdirs.
>
> We make observations of the current codebase (status quo) in the present
> tense, so "Currently" is redundant.
>
> The situation you describe above does seem to lead to breakage, and as
> long as we still have clear indication that uniquely identifies what
> happened (e.g., "worktrees A and B are swapped" and "there is no other
> possibility like worktrees A and B were independently removed and
> recreated".  Ensuring the latter is more important for automated work),
> we may want to attempt automatically.  But we should draw a line at some
> point, and I find "swapping directories A and B" a bit beyond that line.
> "The user did 'mv A X; mv B A; mv X B'" sounds more like they are
> shooting themselves in the foot.
>
> > `repair_worktree_at_path()` proceeds even if it fails to infer the
> > gitdir path. This can result in the corruption of an unrelated
> > gitdir. For instance, if we copied a linked worktree to a new location
> > X, running 'git worktree repair X' in a working tree which does not
> > belong to the original repository can accidentally overwrite the
> > gitdir in the original repository (the scope of impact should be
> > limited to the repository where the command was executed).
>
> I find this proposed log message a bit redundant yet still
> uninformative.  For example, after spending 7 lines, it is still not
> clear what makes us fail to infer where the gitdir is.  Was it the act
> of copying, or was it because of some particular attribute of the
> location where the ".git" gitlink points at?
>
> This patch also changes how repair_gitfile() behaves when a worktree's
> .git file points to an arbitrary path (such as "gitdir: /nowhere") or
> another repository's main .git directory rather than
> ".../worktrees/<wt->id>", no?
>
> Before the patch, it repaired both as ".git file broken" or ".git file
> incorrect", whereas with the patch, it rejects them as "unrelated .git
> file", and pointing at a nonexistent ".../worktrees/<wt->id>" reports
> ".git file incorrect" instead of ".git file broken".
>
> That is why two existing tests in t/t2406-worktree-repair.sh had to be
> rewritten, so explaining why non-worktree targets cannot safely be
> distinguished from unrelated .git files would help future readers.

Thanks for the feedback. After reconsidering the problem, I realized
that my v4 patch series did not adequately explain the problem I
wanted to solve, and that the implementation imposed more restrictions
than necessary.

The problem I want to address is that running `git worktree repair`
without specifying a worktree path can inadvertently damage an
unrelated worktree located at the same path as a previously removed
worktree. For example, the path may now contain an independent
worktree created using `git init --separate-git-dir=3Dgitdir wt`.

There is also another, somewhat contrived, scenario that illustrates
the risk. Suppose another linked worktree is moved to the path of a
removed worktree. If running `git worktree repair` without specifying
a path updates the `.git` file of the moved worktree based on stale
administrative data, a subsequent `git worktree repair <path>` may no
longer be able to repair it.

The underlying issue is that running `git worktree repair` without
specifying a worktree path does not necessarily mean that the user
intends to repair the links of every worktree. For example, they may
only want to apply a change to `worktree.useRelativePaths`. In such
cases, making changes to `.git` files based on assumptions about the
user's intent can be destructive.

My current approach is to allow link repair in the presence of a
worktree ID mismatch only in `repair_worktree_at_path()`, which is
called for the worktree path explicitly specified by the user or for
the current directory.

In contrast, when `repair_gitfile()` is called from
`repair_worktrees()`, it should skip link repair if it cannot extract
a worktree ID from the `.git` file or if the extracted ID does not
match the worktree being examined. If the IDs match, it retains the
existing repair behavior.

I also realized that my v4 implementation was too restrictive.
When the worktree path is explicitly specified, the user's intent is
clear, so some repairs that v4 prevented should remain possible.

I've reworked the implementation based on this approach, and my local
tests indicate that it behaves as intended. I will also look into the
other points you raised, including the handling of `.` and `..` as
worktree IDs, before sending an updated version.

Thanks,
--=20
Yoichi NAKAYAMA
