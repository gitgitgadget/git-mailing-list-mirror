Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797489229;
	b=zYdx0hYSmCD5ugUeLulq6LxdjkuCMuyFWdOL7q5qPF0e5tDXYWC2YF9h/9484ikl9RHi
	 kYsB5VdXP4EqfmVBKTufOPdZLyQkuuHcTqoEuQjIT5lOiiafWv55bP8UHcpfKXZyJIAdV
	 Pe/bBAGJfJ6W75Ee8uN8rwxtLs1+i7TLy9h5e3ixWwBsaLAgDBefqTdYft8H676sGOOtc
	 O9s6wBOGuYXQS8+zIBKDIaBbshx6GO2JpDSrafgJDixHKYFGajO9RkfjFiWVfdrUhPDTP
	 /FPxTm+NdQOJDRfoON0gK8/+ZrxjRROGxW9AeScDacc5lazqjWKBjbXZ+sbziue46Ow==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797489229;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:
	 In-Reply-To:References:From:Date:X-Gm-Features:Message-ID:Subject:To:
	 Cc:Content-Type;
	bh=uUUnOgCS62TqDzlYOxGxynRF55t+dAivROyFpSIH3EY=;
	b=qru4RKk345C1x/NzhUk90x8pLtm1zvy/8hGHDn0rd5ByIjZmeLAM5SVusTcx2fW8ImeN
	 /VvBGmoT2mImxR3eM3G3M6mI7CYQHvjHnVUceH7sJ6j2ty/2xRG3Bd2xk9oqIjMD5IhJD
	 XreaFK0RM9OOQESikyzjGExIuvGTgEGpzkthj5XEW6gpLiV7KkestiMbvWskLqHaDfzOT
	 9leWzFsUaskuUaLEAnSHzmWK14WUy/bkoVSWiEdm81OnLlUpAQ8DxAOAl73rXijaj2Q/K
	 70RLqN8CV3f8R6nYSb6fvn7aKyI3A4yAzBtp/SztxOXUeSt+IlLULrHR0jRboVO7SyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mVVBC6I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.47
Received: from mail-oa1-f47.google.com (mail-oa1-f47.google.com [209.85.160.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDA33606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 06:33:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BDA33606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0mVVBC6I
Received: by mail-oa1-f47.google.com with SMTP id 586e51a60fabf-4a77761ff8aso233015fac.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 22:33:48 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797489227; cv=none;
        d=google.com; s=arc-20260327;
        b=NclMFWZYjG8pRehDSTswPAx7iMKxNcg1caO5B6P5fdCRJG0qHjaAr0OlNavchvVLxk
         UnkuPEUpaj6g1/n2DNdYHOMdiBfAI8NSpr1CUa4z3q2VrCannTAuTUzkUSNCTiDzDRXq
         H0FuqTRQGnqHYTJGd5Z3SjTBlSOqQh04mfxrEGJkXT8T7G0Mr0HaUiV7TR7LexIJR6mi
         JlHZNq7rm+oj55YB1WFnakyUgWVhMI2kFxX81OnGqZNQ7sO6A/FynABzH+2G0lyxX34j
         6rc2mw+WkI3f1xQlY+pYuhg24Ein+AzgFSde/7Dy9Ta7qmydhE8g7VJFPkhx3ihAfNeX
         86Dg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=uUUnOgCS62TqDzlYOxGxynRF55t+dAivROyFpSIH3EY=;
        fh=dUeMhDTbqA8Ujxubgh45qItkV8MpgMWAzBjd204Rg/A=;
        b=GvYANxEibTVTG4IV3DYVgz2DO2kIkhGsk+CnGKpCt3a9VLhg32GpiycaWOOycztAZ0
         w1THMrFw5ZskfyO1yFz26W7aJRVnrbuJlrLb6Xq9fBn4nVtqMdJ0XEZB5Lfh7tgImhzX
         cfYZcpr2FwPT+/abnv0TILsuT071vtLOhoEc4GHczegQC3OyuewRhie7qHy71sgedJ0B
         FCsefCTHOAmeW2HjVY1kFNAdCWqwPKAQrT+VDpj4++OSyEw1PJiiRGrXocxwVcbb7OXO
         yC7tEwF2k6y1l7B+l/IICyQC8e9UQ/YRCW/UiD1OGcQ6UbvWl0fnD/Ngs0WyKDbqcB9i
         S8iA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797489227; x=1798094027; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=uUUnOgCS62TqDzlYOxGxynRF55t+dAivROyFpSIH3EY=;
        b=0mVVBC6IYDsvlte8TQPaqFwHyS23pXMuTpJBISfn1OI/ZxPmAjRT/wX5QCNEaXJv3A
         kcBKNiFoh2D+hOeicQiAr6czjv8FHfGWaM5i2afGPXhCw+y2ALcsrKqScINVCFHji9V/
         k/CUwiTc9CA1DLxfrCAxry5bD6JJrmYhFjHa6ITSV8n0ctm0BbTIvHEcMxxGWycTsBd+
         H3YTo6UkW6S3EiPQaZ23FfP6HztamfmajdDcQeFLHNOzoj1Od9XKsksuXCpavl79xSFN
         3feTqIh1QTBLZEhM52uVeKnCQD1tjJMbb90shlhWDoSNcHRbZ/Wt9sYpXHi6CXgDsw5J
         IZHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797489227; x=1798094027;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=uUUnOgCS62TqDzlYOxGxynRF55t+dAivROyFpSIH3EY=;
        b=CFCbaQ31qLgEu+KdjIkygA9tAQh+igkUkHxJ5ZUHhVrHyvuQ7FlvA4sbThtBFSPpeh
         DMZOaw0TbY4bdfS5orJHlWuU++X4JcW/v3tJ4d6l6qnUO+7IUy7zwRtSXATK2V3cR6+s
         jCRHRPimhUV0r0kSSH6quaA3d+xrVcifb7RdSyADWdsTh13L4z0yz+RMK1mrL/mL5QAw
         M07U9Zsqi8zXIR7khE50VRY4fSINxKKGH1sQ/PpAKrujkthPrTuSPV5MTlsiaY8TSnMg
         x57p/sZ9gBkZ2diq62AwDosTFGLGIJZBqkDA4/MpJZUk7ououjOG2JRltRNcxXl27I9l
         9b6g==
X-Gm-Message-State: AB4q+uFCtxJP8c8j07JmXmxQUIJ3B55zKit8zv3i8LUGsUEqhGuZcHvI
	kOI9S+XOF3fi7NB9MXv6bhwJnYA3C6fnc8ObI7PGCVYMmYiZnZxe/KyaRfYmj5Ydz2NgZnI/xRc
	j9Ni6Ghh24irR45wwEGZcY8Pcbp7E4jbyXtWR
X-Gm-Gg: AZFdTZdbDSk0aD4bNtNj/Q9FJCkCFFDyaW/ksKBCU/kldG83avugDSPrJ2oqRTE9uiB
	MeZFwbZhOrUOZqsVL+RaurcTyDFb9KoXe/i9W/o4isNcVC4PTGQcPhLNTdKnKutJ3RDuSy6j3VC
	RoNwwPH7gYxfyYV7i+pZWtqAxls2goJsXEa1MwbZqOhT4n/J8vudM72Z6ng5ZBF4OAXMMPnX8ro
	4GzD3ah4PatQiaoRhTmb4THPljwnFJE9F1Vm6YUdhoFz31I/2kdDU2xnxm6bsYZBZxPQyevZhED
	N0xpvM9eXqHy7f3Tx8TdG9Pl5z4rBVSZrCEle3ZOf8oJmRyHE9iMHBkfD7eeqZSv990E/a1ranq
	vyzVlxT1nLJ+nGKgXKrnh4c+N92AlgHNz5TwAesBJ5njGx7akXkbpXlfj4wE1rsdSp8RzP6x0d6
	bZRajgF7NyP6lFfA==
X-Received: by 2002:a05:6870:a10a:b0:50a:7149:3ae5 with SMTP id
 586e51a60fabf-50c8cc8541amr474324fac.23.1797489227478; Wed, 16 Dec 2026
 22:33:47 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Wed, 16 Dec 2026 22:33:46 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <xmqq7bh8yen0.fsf@gitster.g>
References: <CAFsHQ-bb3Z9rGXTRK6-BhZEd22UmurGnfcX3jdbdzP=a=D0i0Q@mail.gmail.com>
 <xmqq7bh8yen0.fsf@gitster.g>
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 22:33:46 -0800
X-Gm-Features: Aa3M54okSQxcEam24GM2p-uOlm8hb1WWbWadL-zM3vEekDkQBX7FAm7F4pmlLQY
Message-ID: <CAFsHQ-a379_h0B5JbuwK=kEO8BxzPiWX=jpcouZOiBbGxHSE3w@mail.gmail.com>
Subject: Re: [PATCH 1/2] ls-files: limit the 'git add' hint to index lookups
To: gitster@pobox.com
Cc: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Junio. I missed that a tracked file can trigger the "known to
git" error with --others even when advice is off.

In v2, that case reports that the pathspec didn't match any untracked
files and suggests --cached to list tracked files. For --modified,
the hint suggests checking the spelling and looking for unstaged
changes. Both use advice_enabled() and advise().

I'm using the requested listing to choose the wording. A single
pathspec can cover several files, and trying to diagnose why each
one was left out would mean looking beyond the paths we list.

Christian

On Thu, 17 Dec 2026 08:44:35 +0900, Junio C Hamano <gitster@pobox.com> wrote:
> Christian Sagstetter <christian.sagstetter@gmail.com> writes:
>
> > A clean tracked file fails to match with "ls-files --modified
> > --error-unmatch". Suggesting "git add" in that case is misleading.
> > With --others, adding a file even takes it out of the set of paths
> > we are looking for.
>
> The problem description is probably good, but the quality of the
> solution is dubious, I am afraid.
>
> Stepping back a bit, if you bring up --others, don't you need to
> adjust the message given by report_path_error() in the first place?  The
> error reports that a pathspec element did not match anything known to
> git, but the reason why --others did not notice any hit is because the
> pathspec element did match, right?
>
> > Give the hint when listing cached or staged entries, unless the
> > listing is limited to unmerged or ignored entries or already includes
> > untracked paths. Keep reporting each unmatched argument as before.
>
> So this is not necessarily the right thing to do.  Rather, we should
> give a piece of advice that is appropriate for the situation.  If we are
> asking for 'modified', and a pathspec element does not match any path
> that is dirty, it may be (1) did you misspell this element in your
> pathspec?  (2) do you still have the changes to some paths that match
> this pathspec element unsaved in your editor and forgot to save?  (3)
> did you want to show paths that are tracked, not necessarily modified?
> The safest would be (1), and if this were an advice (which this is
> *NOT*, as it is not governed by any advice.[ch] API helper functions),
> it is perfectly fine to give a "hint" that may not be absolutely
> accurate, so giving (1) is fine in such a case.  We should make a
> similar analysis for the case where the user asked for 'others' and pick
> an appropriate message.
>
> And it may not be a bad idea to make this a proper advice, either given
> with advice_if_enabled() or something like
>
> 	if (advice_enabled(...)) {
> 		if (modified requested)
> 			advise("did you misspell?");
> 		else if (others)
> 			advise("did you add --others by mistake?");
> 		else
> 			advise("did you forgot to add?");
> 	}
>
> Of course, if you are ambitious, you can aim to make the message even
> more specific to the situation by inspecting the pathspec element that
> did not match, the contents of the index, and the list of the working
> tree files.  That would allow you to distinguish among the 3 cases
> (there may be more, though) I enumerated for the 'modified' case and
> make the message a more helpful one.
>
> Thanks.
