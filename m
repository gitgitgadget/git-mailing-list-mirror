Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796210850;
	b=X3M+1+EigckdG/WWcs23XDeU2ZVpw8Ua6YKXBf3CicitjS0KmM/+QP4yi/XIsl332jbl
	 3+4swwfvv5wFkHlywlLjHD/1Ykge+HUsnqGXYNKgT8oW8cnHzJehlWQSKEJ2lXk6Xe18t
	 Zw1DMsR0heKGkKy3jXRTCHSe44dJMuEPit3jBM5XZl3QLt4pOTZ9fKNO57jRWB8b3UDno
	 t9YDsawwiqAz4nzKHNC98katpZsS0DS+ur2VMGyq29UqII8wEwps0/Cqcod+RaLlTXvcM
	 441+W4HIO/GXTbaiqxUm1E0/ZoDxZqXPeyrJchOOeen9X1BZP/ZKuFBGb79TjbBcpIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796210850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Gu0V8d2hjxufrItcaSbUbDvbREPonA55l/Ow15GYbQc=;
	b=UFkUvhpRQsqi3Ou7jIUstBRW3EniZSxkcGXvOuGT5VjWdpDhAHskxILYY3R7lu2GzNSF
	 dDsUxO4G5nRa5Osfsp4TdOXCmTJbPh9qwNeoH81E1V+PLvfYFTZgiGnZ3Ujtq4T16ByAK
	 8mlPc8F+S+/j0BXnxGQIO1nM3oLLoWfkznOCSmYeZ5/GdeocoHXl4wCqSWFplmMdCMl+O
	 K2rSH8XVohqzqg405jAzoVY1rT36wLhqWBwLHE8bwoI5eKZn9G67f6SfMngmCbvW/jfwR
	 CAfVlM1TG4nIvVKrbArYJBnRRn5c1Mmn5Ejd1da84Z/CQCRiMl6vOoCcmmYXVI0meLg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfN44CQC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.43
Received: from mail-qv1-f43.google.com (mail-qv1-f43.google.com [209.85.219.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1839606A327
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 11:27:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1839606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XfN44CQC
Received: by mail-qv1-f43.google.com with SMTP id 6a1803df08f44-9213f004a14so166833626d6.3
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 03:27:29 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796210849; cv=none;
        d=google.com; s=arc-20260327;
        b=Oe6ETYqNKxUtiNMmc0Gk4N+7cdHV1OK4xb8fz9Hz9IxE/Eu3EPKP4dRBwn5w76CHCB
         3jAJgH6j7yk53l6WRFCAoFFTqpmicEDD7Y+oRWEOO6B2EvjodaROaj/zUqql8thv8/Y3
         nnxsrNNiLwkdJXagEN5OeiqTYoNuWg/Ne6kR8fYWQVSEqCmJ4T23/5JT/AKR/DuBYfAh
         01D8dwEK0uGAYjft15yG67k6fpYmy20ObbBmJr9B500XpTL7EQ6xrBJX4+WxOyxA8pZ/
         +RUMrtsvrZrTS3N0Ev2aivMXipf75spIUVwlvbhiRnzp81dDpQnCz0cZCqqoAxWZEMs2
         eA3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Gu0V8d2hjxufrItcaSbUbDvbREPonA55l/Ow15GYbQc=;
        fh=+te1B2YgmgWwsFbFl4g4ik+fScnlcKrk+VjiB4eUyiE=;
        b=lJHtFsUUXsvmw38TXEorE+HrYpSVzsD3ll1yQP8C9lR1BwWcltWpwVYP0qwMc1OTi9
         /2NfhOA7UCIpEsCNoGL7zk0P2/g7yAmxqK5194HVfGCGFQV/bzwGVo59vdu+rR94vw0O
         FCi31JMc0PB5u+tOsw7zsvIlHuW64v417LnbTCHkY5ZfExziRql5L0hNlM0xy46LsrVu
         Iii8he+ozIroS8RxGX7ub5O/dRIDKD/UUT4OKWZmgoMR2BLHubcrLWoIkDf+I1CsbpT2
         HNUgoyJ7/Ru5N8kH08zf0Aw6nCGwx3Vi62KWplrrUqcvCu9BUnxsFgS/hsj9tVp2E4FW
         LAYA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796210849; x=1796815649; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Gu0V8d2hjxufrItcaSbUbDvbREPonA55l/Ow15GYbQc=;
        b=XfN44CQC+cJf18GQ+/3c1msJUHKh47p1BAhRpddJNCbOP7wosNuoFa4byoMjOkOakH
         KpHISOq5I+L6+HWadnT6H//9TGbwlkwS4KdFh/j5k4XN6Mtk+g+22WoY3Evz+UoQYeR/
         EDHUt7xOnc2IKDhrCUiiP1ZlH5lpqzH4aYNSl9GqAOMHQpWhlhdIMacdke6H1pfddcTf
         2YGk6v9XrMS2Pg2Q5FGJ/LrZlqk5T8b5xv2s86kMhEbySiiHn56QeNCPdTVmrOuX51BF
         Py2IT6BuOT+kiN+0m+Kty8K1Ue9Y92NEc1NuOhDM8kZPrdMh/Aifja9HzG03DV5/TLYo
         kf6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796210849; x=1796815649;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gu0V8d2hjxufrItcaSbUbDvbREPonA55l/Ow15GYbQc=;
        b=WWOmgkfre/Jz7Tf1HygIQ9zltD5G291CQY6VHxJsXMlVC2HgVgLw3LEYv+1Xhe9h7/
         bXGYibXlj/zq/1QDwxrmCo+mazU/QDcXGxICvXpX4eWXIfboiS6t7MHS6u4Mge96OcRU
         yrpFQpxYCYxTKN0Ef3LbnOdESa+ZU+xmu/Qpp5lm8J6YLem8q7kEGOp3YqBhSeaMw+Sl
         CQV8gIzEU/KUrqZkBJTmqrdQQ7p9ITSPHaczvxVC2oILrGTNuCdKxO4MDM37nflbENKy
         EBCYJbgTxML+qNI9WpQbzHYtFtYPe0RgNeEOxkMXNIGF1qzhUBBiMDlGFuZoJ6NAi3yo
         /0GQ==
X-Forwarded-Encrypted: i=1; AL+hErFIxiH+KxojVG6j2X4as650hGpcIb/oGjquubSl8QD7tWtfJgNRLDxPmhiz+bnxMKmbeAo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+cnIyHqbHaktqXX1ozb+YY1U30tFmJWHrHAgiPZmACl3/ihkxt
	ajYI0hjw3Hnr8kJ5rKyfJhtb+UD4MYrCqpEJ3o4+9L8ISSvotq9C9KWGog6vg6WDOR4yPqTDUrU
	w+KFnsa6Qg89g+XdSbrTxv85pg9DDq/NKOzbb
X-Gm-Gg: AZFdTZffkAia04K310dpcGW86mT640Mcuvwr757bAGkHig2WqoQzCDPfyTkG7h0YVl9
	fzu4Yn1/lKDxKgbFgNG1eFJF5t6TBbiM7eBW2IU9KxvC6sCMyieB4tu1oZxiMTmsfwUxSc+6yAd
	IKpWqrbrNplGUPtcvzcRbpK/7AZvTXhrKMBkbpeSm/h4bGb6kiV3ft0kBWNqpS1RDM70Co8uPtB
	FAJ2Gy+BC1z/NPkCpgUuFUu3P+rmyZRZif8wQtewmtw47uWK/ZZ0GygAm/Wz5pxdrmX4OdeXLH7
	Pkd1z0NiaIwCD9SvdZo9PPqvzXGGWfPThbdGVqW+HcMemzcfqry4h7NiUNwk5ZRuMBBP3bPDt9l
	thNCfdXVFSIzuHI4OrtIwn6dmR5f7HqeJFzpKrdXS/mX83japMLbDxfHQ69ta/oIF1rqPrOplmD
	/jWVvFE34j+GWEZ6k5NwaTkKKScA==
X-Received: by 2002:a05:6214:1d01:b0:91e:a3a7:eabe with SMTP id
 6a1803df08f44-92134a7754dmr780888376d6.31.1796210848983; Wed, 02 Dec 2026
 03:27:28 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
 <pull.2306.v3.git.1795903557.gitgitgadget@gmail.com> <3e2c1612988ea1bc74b94a2cfc17e24dfd41ca3e.1795903557.git.gitgitgadget@gmail.com>
 <xmqqjylwnikn.fsf@gitster.g>
In-Reply-To: <xmqqjylwnikn.fsf@gitster.g>
From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Date: Wed, 2 Dec 2026 20:27:16 +0900
X-Gm-Features: Aa3M54rlZ0oyeKGbqzpIZI_XYKQk8WmcqFyhCDjO2X0Y-UPyn4a55295K3F_cYw
Message-ID: <CAF5D8-sbr7WmDxou7iNQ_D3CaO7-63JH71dUCSE3UpFkn12xYA@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] submodule init: copy submodule.<name>.gitdir to config.worktree
To: Junio C Hamano <gitster@pobox.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sun, Nov 29, 2026 at 5:32=E2=80=AFPM Junio C Hamano <gitster@pobox.com> =
wrote:
>
> "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:
>
> > +static bool submodule_git_dir_matches_current_worktree(const char *git=
dir)
> > +{
> > +     struct strbuf tmp =3D STRBUF_INIT;
> > +     struct strbuf submodule =3D STRBUF_INIT;
> > +     char *super;
> > +     bool matches;
> > +
> > +     if (is_absolute_path(gitdir))
> > +             strbuf_addstr(&submodule, gitdir);
> > +     else if (!repo_worktree_path_append(the_repository, &submodule,
> > +                                         "%s", gitdir))
> > +             return false;
> > +
> > +     if (strbuf_normalize_path(&submodule)) {
> > +             strbuf_release(&submodule);
> > +             return false;
> > +     }
> > +
> > +     super =3D real_pathdup(repo_get_git_dir(the_repository), 1);
> > +     matches =3D starts_with(relative_path(submodule.buf, super, &tmp)=
,
> > +                           "modules/");
>
> Isn't there still a symlink asymmetry here?
>
> While 'super' now resolves symlinks via real_pathdup(), 'submodule' only
> goes through strbuf_normalize_path(), which performs purely lexical
> normalization without calling lstat() or readlink().
>
> Suppose a repository 'repo' has a symlink 'repo-link' pointing to it,
> and an older Git (before [PATCH 2/4]) wrote an absolute path through the
> symlink into the repository config, such as
> "/path/to/repo-link/.git/modules/sub1_custom" (or a value containing a
> symlinked parent directory like /tmp or /var).
>
> When the user later enables extensions.worktreeConfig and runs "git
> submodule init" in 'repo':
>
> 1. strbuf_normalize_path() leaves the symlink component in 'submodule.buf=
'
>    unresolved, so it stays "/path/to/repo-link/.git/modules/sub1_custom".
>
> 2. real_pathdup() resolves 'super' to "/path/to/repo/.git".
>
> 3. relative_path() compares the two strings byte-by-byte, diverges at
>    'repo-link' vs 'repo', and returns "../../repo-link/.git/modules/sub1_=
custom"
>    instead of "modules/sub1_custom".
>
> 4. submodule_git_dir_matches_current_worktree() then returns false,
>    emitting the mismatch warning and overwriting the custom setting in
>    config.worktree with ".git/modules/sub1".
>
> The new test in t7425 uses "pwd -P", which may hide this case.
>
> Using strbuf_realpath_forgiving(&submodule, submodule.buf, 0) instead of
> (or before) strbuf_normalize_path(&submodule) keeps both sides
> canonicalized even when the final submodule gitdir directory does not
> exist yet, avoids collapsing "<symlink>/.." lexically before resolving
> the symlink, and lets invalid paths return false cleanly.

I understand that an issue remains if a path containing a symlink is
already stored in `submodule.<name>.gitdir`. I will add a test and
replace `strbuf_normalize_path(&submodule)` with
`strbuf_realpath_forgiving(&submodule, submodule.buf, 0)`.
It can convert submodule to an absolute path even if the submodule's
gitdir and its parent directory ("modules") have not created yet.

> > +static const char submodule_mismatch_warning[] =3D N_(
> > +"config '%s' exists but was not copied to the worktree config because =
"
> > +"it does not point to a gitdir for the current worktree. If you want "
> > +"to keep using this setting, copy it to the worktree config."
> > +);
>
> The sentence "If you want to..." feels a bit odd, doesn't it?  "git
> submodule init" just wrote a fallback setting into config.worktree and
> sharing another worktree's gitdir is usually not what you want to do.
> Saying "If you want to use this setting here, set it in the worktree
> config.' or dropping that sentence altogether may make the message less
> confusing.  I dunno.

I was assuming a case where the user has specified a custom path,
rather than another worktree's submodule. However, the final sentence would
be nonsensical if the value is for another worktree's submodule, and
it is unnecessary
even when a custom path is specified. I will remove that final sentence.

> > ...
> > +                     if (!matches ||
> > +                         validate_submodule_git_dir(tmp, submodule_nam=
e)) {
> > +                             if (!matches)
> > +                                     warning(submodule_mismatch_warnin=
g, key);
>
> You'd need _() around submodule_mismatch_warning don't you?

Yes. I'll put _().

Thanks,
--=20
Yoichi NAKAYAMA
