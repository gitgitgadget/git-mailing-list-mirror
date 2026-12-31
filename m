Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798734648;
	b=rcY07D3l5PaUVBTrQ6s2+GkE/hZTypvrUerc/lfthz8Qu4ISQbILHmTYT3JRpTAD1b6E
	 jBUSIgcviKqeK9PpgpAT8qjrJZ+n2K45sH82NI/MR0E2/5TvjbLCj/ZjcquZ7T+NnJcGo
	 9/2n7ROzsHHuKzXTv8KUypgrih7WFOrW5mjJwLw61SdUxRft3MZCynOakxIGW0bLSqZZx
	 xePUHScPR+SZbXWqPkKxg9H8xgd7gZTKagoIfed1O/xP/K3+PCKLIozkz9vkvyJz+Lk1/
	 3FDiE31B2wV0jNaELFMmUaSqBAFZUF/3fHCl1Rc2cp+4hT/acI9wfK0kIIG2gENXChA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798734648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=O/AbWZpx06eykCja+7dH2YEfIzNWtzl2/Bd17RQdm0I=;
	b=o7JsmMg6hv73e4H0RR+Su1dkcP7rj7glgjk3PiNmujOmEgH8+AbXGT22p0BlTiqQLdkv
	 4H0HBCwbiVQNfbK2qsolvCeccKMjO5ycTfl/h2DcuurARbU8+BnFabmSNtMWRlM8jjrSd
	 uOtvHN+JtFOa1bue6mAf60EVZfyPRdAvjz/7go67MVxqf0D5zJOoVKkkr6jk5b3d7y2QY
	 LlZRWw4oDlvz6V7DCfr2V0CWX4PotItbkTjwGxX+v9canhIgDl3vIYvtoY3H92k7MgtUx
	 4314jBid4WNTEUN85bdyDRH0mwW+w0mc0TWJWqiEXTC26NRckLe2W/4fQgqDXCd3fzg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiaIIE21;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2760606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 16:30:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F2760606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LiaIIE21
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38af265f23cso18089940eec.1
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 08:30:47 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798734647; cv=none;
        d=google.com; s=arc-20260327;
        b=naPuZrH/GwviYnbV5yfnuGhRZh7CIehr6Y4deg0fIesDWdlyFMTkaqKQvz19zenQCN
         VFwyr6j/sCnf3Pj5ltAMENMBWn8keLoPUMZbleIDNSn0Q9bnmaIqCDP9nFxXwqMQv0HU
         pHPXRr4DvT9EhiDYrH+vtbBVusWikXfbALmn5IyPovEbKrv3MIEU85kHiKHZYGUiAqjU
         SXWi3VgR4Q649e5JFK753zZQCo5Xp9DqtwAnQLS+Gadli8ZT19sanUP+gCrxJlu0zfOY
         5YZBMTXyRZHJtcGL3z26+zM9XaVjZ5qCXH5aLjloqdQS+1oc2lK9MOzgMDAIpE2JILQG
         1lWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=O/AbWZpx06eykCja+7dH2YEfIzNWtzl2/Bd17RQdm0I=;
        fh=5mKQkWeooUmUUpKygxJDz6b5PyxBt8s7YV1fxT3ldPM=;
        b=ZKCTHFvQh6OmoKCarX3GuSPSN/CH7lCd0VWllX573clF4sFVUEDmE8E3N6AZ473cqm
         W4hXwuZLD/9xot3hv1l6QgltKcAvMWRGBJNgtbNGlVVzfWdERalY8EukOX2OrApZSwi+
         /Y1oqaPt7hMAkiMzMkYlE7vyc8C1+hBa2oBej2kL10EwLXnQcV01qXfcK0UCxJbr1/bR
         /VAbLZD+VND+uI2RJdlCHhy1LY/OnM83/y6v/gTXs7Xo1dnlMuR3fRw4l2DPTB42Q+NL
         wSx2pwT0iODwu6IVTHt6jFPSEkvKIoUp3vLn8JB1E8ngcw3dBzLJFoqBVtVYOu1SFxfA
         KLUw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798734647; x=1799339447; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O/AbWZpx06eykCja+7dH2YEfIzNWtzl2/Bd17RQdm0I=;
        b=LiaIIE218GFApFDnEQHIZDhHC1wA26qwojsnIdjk/5o1WKc6ADjLX4ialBuJHI3jQu
         7TzLXSJa3o9APm8HjNR42TOrHmJRn+dNZLo0yq5/IjNbLKLtije2C4lFSSJK6ctrklWf
         aGAoOV4fTunHZtGsogSNO/GK2IhVFNPx5ykPys/x2OlbLDoGTiX8A2tB/evz+bbWSjoU
         0bFCYtcjlUYTxKAsWDYLGOCiuqZhTOdRN3KFbUrCDw4LQKTeKejYb+5JZP/qNzRuNj0m
         AvsmUDGYAa3wS2d6o+3jPZsogHoqtOM/5tYbBviL0N0tGfcDqHpZ/5l5vLmmMY0r18MH
         nUQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798734647; x=1799339447;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O/AbWZpx06eykCja+7dH2YEfIzNWtzl2/Bd17RQdm0I=;
        b=EIg40AVoNB8kcDiR5KTBK0VEwQwkr/xaER965InSto+7KFO3DV4Cde3LAU+t4NJQA8
         V28z3nQzALVeN922khQKjU7IA7Zi+zEQFlnaIFH+LonjDpXb4zIWA1QC+kqJIWFYUISW
         YSNADSFnf/x45N/Ni33/U5EqBYauxefL+CW9kRDKKfksAAafjUJRAhbHwdzucJIbmhrw
         neBwTHF9IWEl8QM7AWZEHSAAEBLXGEJ/VKreyuVTrAN1UlPx/K8tLNeWdBwfpVylLa6Y
         +gvxqhmIK3a9EQxw/JmcDZTlIdQVePxU/eCkk0UL2N5THf3ZaB1+MhEXV8NzTQPdPeXM
         w+Vw==
X-Forwarded-Encrypted: i=1; AL+hErH7+vze2IqK6zHtxfFDqKzTBgX6ZakOjb1ZoKzeXQCbhtnLQ05U1F0CN4QnSW0eu/mmkNQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uE54pujLnw/mwMxU24QzQ4R67Vsqy0GJciezlck9jkTe6+KNHV/
	r2q/KJq8XAkeBfBgYogdlz79ycm3JjwHPpBlypThEpRi7QQoxukEVv7tVTnswTvp05FWw1z8rja
	tT3ZvdVY5qNr3lu/JvdgPRK9KcyJgIzs=
X-Gm-Gg: AZFdTZfw7f5Dh2TIQp2Fc7IljYVi3YRV9kOgeURtNsEG2alrkepOgbfJdrgrtu6W7x1
	OIO3k2xJ7K22IJJ8fY6lqHI+Ej1hpwmIVsH3M8aVvNFb2jzFb+u+U3qVc2TGaSBHAz/6bPfDVlR
	SAee0hZsNZNmDQj8iHbFWmh8U7dOiG/CtIqcbgtglEVY6KstDfVh0DEuFvLDRZZuyL2lA7fVnWy
	SZggJq6smUoeLl3vv+FESksN1tCqqVBNwnGmBeouMP9vP1qlSmOimh7bRwlsg7FvmRS9lVSaryd
	I2i9qEg/ORmha9JjBk/KRwvmH0TpiyLdwUrlc0K1eWO6NpPmSfR5kU7xzdK+ZzIkotjfZ6CKEJ2
	mS1cWV19MRUtyafOIw4CmIgc8FFEqadasPQKuriNUuwTZyiorHUtMnfI3V0j0IhNHo/Yhw1xXyB
	SUepYjeYXVsa1ZcmuFhPEt8DuHlqQrqx8D5sZxx+AIKMHT18i/e3lylJr/dlZ797KZUC6K7qEc5
	ErfB2+m2/2lqDYce+uYdBjZc9BnhNsESg==
X-Received: by 2002:a05:7300:6d23:b0:38d:19f9:e12f with SMTP id
 5a478bee46e88-38d19f9e351mr32799860eec.23.1798734646787; Thu, 31 Dec 2026
 08:30:46 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2397.git.1798255681328.gitgitgadget@gmail.com>
 <E4BA6859-4617-4446-8FBA-06F8286FB0F2@gmail.com> <CACTEQEmrW35=fUAunMymh8mjvr711Y3y8KRXvO93sPOC3E5GLQ@mail.gmail.com>
 <CALnO6CATTOVqDqgspExSC7HttSGYKXgw3-ZTKpkfcQAqp6Ef+A@mail.gmail.com>
 <CACTEQEmcpAEnhXZ3c74R6vPtsnCWsd73n20EiFC69-866JGW=g@mail.gmail.com> <CALnO6CCq0GLWT3t2peKC0zS0bLY_Rw-1SxR4WH0QOdFFaLy6wg@mail.gmail.com>
In-Reply-To: <CALnO6CCq0GLWT3t2peKC0zS0bLY_Rw-1SxR4WH0QOdFFaLy6wg@mail.gmail.com>
From: Sumit Kumar <sumitkanpur2005@gmail.com>
Date: Thu, 31 Dec 2026 22:00:34 +0530
X-Gm-Features: Aa3M54qz1qNakF2KlrDuhl2mJ-89oBC84t59LNKEAri58U0wlLNeVJZWwDIySi4
Message-ID: <CACTEQEmCeRPrcMW27yTSk9DaqfVer6cPfjErKjBo1_xcVX8PYQ@mail.gmail.com>
Subject: Re: [PATCH] rm: avoid rereading trees for every path
To: "D. Ben Knoble" <ben.knoble@gmail.com>
Cc: Sumit Kumar via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Ben,

> (a) the current sequence is all reads + all deletes, so (b) this
> series just removes some duplicate reads. I wonder if we can make that
> clearer in the log message?

Yes, that's exactly it. I'll say so in v2.

> you should try to spell things out ahead of time from front to back :)

Sorry for making it as a guess.

> I don't think you should necessarily drop it

Okay. I'll keep it, and explain the merge case and why I went
with the other approach.

> Since the blob is from the index and unmerged, I would have expected
> 0{40} in my example, I *think*.

I think the blob there is from HEAD, and it just happens to be the same
as our side in the index. I tried the same kind of conflict in a repo
where HEAD~2 has an older version of the file that is not in the index
at all, and "git diff-index --cached HEAD~2" shows that older blob. But
the "unmerged" example line does make it look like both sides are always
null.

Thanks,
Sumit

On Wed, Dec 30, 2026 at 10:29=E2=80=AFPM D. Ben Knoble <ben.knoble@gmail.co=
m> wrote:
>
> On Mon, Dec 28, 2026 at 4:32=E2=80=AFAM Sumit Kumar <sumitkanpur2005@gmai=
l.com> wrote:
> >
> > Hi Ben,
> >
> > Congratulations on the newborn!
> >
> > > we repeat those reads for each of the 100 files?
> >
> > Yes. Under strace, "git rm 'a/b/*'" reads each of those three
> > trees 100 times before the patch, and once after it. I'll use your
> > example in v2.
> >
> > > But I may not have understood the original sequence?
> >
> > It already checks all the files first and then deletes them all, so
> > there is no read/delete/read/delete today either.
> >
> > > In that case, wouldn't the gap between reading the "c" tree and the
> > > last "c" file be even longer?
> >
> > It can be, but a tree object never changes, and HEAD is only looked up
> > once, so that gap is harmless.
>
> Well, I don't think we were talking about HEAD ;)
>
> > What can change is the file on disk, and
> > that check still happens at the same point as before.
>
> Great, sounds like (a) the current sequence is all reads + all
> deletes, so (b) this series just removes some duplicate reads. I
> wonder if we can make that clearer in the log message?
>
> > > So perhaps the concern is that "git rm conflicted" must work in this
> > > case, but the diff-index check would say we can't throw away the
> > > changes?
> >
> > Yes, that's what I meant. If both sides of a merge changed "f",
> > "git rm f" works today, but diff-index lists "f" as "U", so we would
> > have to handle that case specially. And you're right that our side
> > normally matches HEAD there, my wording was confusing.
>
> Well the wording was confusing because there was no mention of a
> merge! Sudden changes in topicality are hard for humans to follow,
> ahem.
>
> Rather than make me play 20 questions and put on my "guess what you
> mean" hat, you should try to spell things out ahead of time from front
> to back :)
>
> > I'll change the commit message in v2 to drop the diff-index part. The
> > code stays the same.
>
> I don't think you should necessarily drop it; it sounds like you
> considered the previously-suggested fix and rejected it for such and
> such reasons. Since the same idea may occur to others, it is a good
> idea to explain that, as I said, you considered such and such idea,
> but it has such and such flaws, and so you went with this other
> approach.
>
> > About the manual: the text below that example says the null side is the
> > one from the index, and here the left side comes from HEAD.
>
> I was referring to (from git-diff-index(1)):
>
>      An output line is formatted this way:
>
>          in-place edit  :100644 100644 bcd1234 0123456 M file0
>          copy-edit      :100644 100644 abcd123 1234567 C68 file1 file2
>          rename-edit    :100644 100644 abcd123 1234567 R86 file1 file3
>          create         :000000 100644 0000000 1234567 A file4
>          delete         :100644 000000 1234567 0000000 D file5
>          unmerged       :000000 000000 0000000 0000000 U file6
>
> and:
>
>        6. sha1  for "src"; 0{40} if creation, or if "src" is from the ind=
ex and
>          is unmerged.
>
>     =E2=80=A6
>
>       8. sha1 for "dst"; 0{40} if deletion, if "dst" is from the index  a=
nd  is
>          unmerged,  or  if  "dst" is from the work tree and is out of syn=
c with
>          the index.
>
> . Since the blob is from the index and unmerged, I would have expected
> 0{40} in my example, I *think*.
>
>
> --
> D. Ben Knoble
