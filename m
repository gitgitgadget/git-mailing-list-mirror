Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440198;
	b=E7VLoKPGp5sZxY/znlG0pf2F7JzD+uVWRIj/py4EP8F2vJBzjZr4+rcCGzTxiz+dQ920
	 FSLO2IPjaRQk4sFY/f1U6hAM4i0z2EE8OS5QszKc1cGTvlMElVKnAdFeBtJQMKHHb2xet
	 olxDNqWshbX1XfFCW9M+kJ1aSWnlPf7zN7FqmHxTooYmBI1VYtBhTM+5qJkJyl0T4jX1N
	 mXwOKud8fdaZ6OrfzrYPxHKrALXjl6rH6vPqhu5gr6qopheI/R0KB1d+JWrBBgEAOkxWi
	 n+qMNKvaETcpCq475r9aKRd13vzChIWstHOW9TS4OjDUA5ewm+vkKw6Az/wXdoweqqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440198;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=72sYb6zwpO+4SIcsD7xYsPkq/XEWpjB2mFexQN3HdIk=;
	b=Sd82QDo2MJCzlLZuoODRjKS9R/B1kvtiSm6q5ZUc5ydh5IiD/ZCMOCTBNejKjZmDjDDr
	 NGmha5ywy27fFEgQRNiHnntjgPFM5yqEfkn7t64vb5eaEJOI1aZqQzUGeSXW4fppIJa4O
	 m1zUtyWmrE61LIN7opx2Xh2qZqm4dZ8iacYPixm3Sv6vzKXTzlg5HBuCX806cMdOWFaxx
	 mF4vNCelgEQpwcRfvCWu20zoc9IWV+o62U7sV31mK9cPwTmJZsg16oqpQBJHWF8eCK5ej
	 KXU0/03JNO1BSi2w78wfFov2qLhcqVGl180FGJUXhCJiDgfzcsGGYuOZgMzUU84fIvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuDx6gvd;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB75860A2616
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 16:56:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EB75860A2616
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TuDx6gvd
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1b589050416so2938493c88.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 08:56:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440197; x=1798044997; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=72sYb6zwpO+4SIcsD7xYsPkq/XEWpjB2mFexQN3HdIk=;
        b=TuDx6gvdb2En/yhFOYpjV9DLRcycRcdO2i/A3TTCJq7SnIzV0QddoHMdIs/ToIyuNU
         6gfe1q0bRWwDuAR8mInrLjjgvz46Hs16abm69ELqGzcA5fwr4QFvkBKYsBuXhHHz9SAY
         gJUKcdla5+MR6Xnvh/K3KGjHAY/88ENAmTXtdPAW8xBZN2KrlUJGg7Z1wgZlQbDdi4xN
         nGFNJPi4NywtoR2/8VzTTSif60gsoF/3DA2CVGbCnM6XgZOFRlIAGQ/kx2cznobAtg4k
         WU9equCGxhzev6Pvi3dCOBbt1W7J3J8Fxo+ISoiTItQ+Gf5A82SD9iZ+wo9m5hqRyVXP
         EZtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440197; x=1798044997;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=72sYb6zwpO+4SIcsD7xYsPkq/XEWpjB2mFexQN3HdIk=;
        b=0eUjTfIUrs4drt7T+XyaISIVKXvvZcVEalJqweckw4XPgz+471YnYpkdo90NVQy0fk
         NS+KSL2LWZb/eIrA7LhCuVVozGUBifBuzs8wQPh9Yct6yc9yXO3hGRYgxOHAB8gvMHXv
         J1DOdh1hAexgvMIh/3tAXAcu6LtDEMfpDFDlX8EXf+VDpJHW6gjI9zk1g9fX41N2brXl
         MbJlXx6RlEuBJ/E7erEWC6v9L2B9b+HyWTSo+VCn3OL/gYm/lrubnQo5HUMJ6iXVLTXa
         fuQFR+aBrk9Bvu7tah1jL7/f6K0pKjF6y4J41dqBjXfwF1wxzs3u2nUFA6AqXeSFjStd
         z4sw==
X-Gm-Message-State: AB4q+uHU9hMcX3jpsdEqkkjfaIFMX1qKaWyv09KBcdlDm1+FtIkyFgrx
	JgqQoqKwj3i7GHSS9yZUGJE4lbJZpC4EIRiFLCWurS8SflzWRPW5cYafGlxKMg==
X-Gm-Gg: AZFdTZcMels2izXfR7+nXKPKcSKbtvY2t8t1rwtXrJTEXLNnYON89Ij9q0L3riWx3T0
	tlxKccvHwfOR+dRQKV/OdD3GXZZZ28Nf3lUcHk2brs9i1RXVQeMz/7+cVnlzyMNEkdf17kuWzSE
	TW6Ig9mMMDkIlXlhC4GsdpzWl1noQZMRT3W9TXw+/Z2Ko/VvtY+VOrozkBsOu8vG9hsfxui26Qp
	EQckRG4Y3iDTDcYnuK8CApwNEoZMbBeimrwJnJHhzeW9GGL2kmXuO9upCnPH1sgydEb1h1axdta
	C3GIPTRGsNepG06yO2KASsa3PNdHZ/3mY9Ch5pk0Y5MEr7IyzolFFaXTHcBjsA8TJyCd4mMxTQ7
	CUudETF2fWHr5wGwkqeTFVO5Zc/+6OXtlDOfpgXS/oI3qXnJTV6jloXQcNIkgm6ZZsvQgg01MFn
	YGUiCh/vkn2cCZ+m63+H1MugNFFhkNqGeHOwIs8gS74xOL2CTLa4kCH8DrhoxIFqt21I9/tHE21
	dtQHtyAN4yZshD4EE7PyiOblC34Ry9u7GJbM0VVV+zF6W83au3Vad5PT5kLFH5PqT4RS+eKJid7
	UHAEc3qm2K8CbRyEg6yyM1rfcgmomgCOtA4ae3Hr9umwuXR/5fR9AHZHbN2p07r9oHCu/9VvDwI
	=
X-Received: by 2002:a05:7022:b15c:20b0:1b7:7abc:76f9 with SMTP id a92af1059eb24-1b8eca8e66dmr2604382c88.12.1797440196915;
        Wed, 16 Dec 2026 08:56:36 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b7841a92e5sm11669331c88.8.2026.12.16.08.56.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:56:36 -0800 (PST)
Date: Wed, 16 Dec 2026 10:56:33 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Manthan Gupta <manthangupta109@gmail.com>
Cc: git@vger.kernel.org, Stefan Haller <lists@haller-berlin.de>, 
	Patrick Steinhardt <ps@pks.im>, Jeff King <peff@peff.net>, Elijah Newren <newren@gmail.com>
Subject: Re: [RESEND] [BUG] push rejected with "unable to migrate objects to
 permanent storage" when prune-packed races quarantine migration
Message-ID: <ayK-AT03u-AHzfsG@denethor>
References: <20261216074056.95818-1-manthangupta109@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216074056.95818-1-manthangupta109@gmail.com>

On 26/12/16 01:10PM, Manthan Gupta wrote:
> Hi all,
> 
> (Resending as plain text. My first copy was rejected by the list and
> the script in it got mangled, sorry for the noise.)
> 
> I ran into the push side of the race Stefan reported in August [1].
> Several clients push small commits to one bare repository, every push
> goes to its own new branch, and once in a while a push gets rejected:
> 
>     error: unable to write file ./objects/81/53a6ae...: No such file or directory
>     error: unable to migrate temporary objects
>      ! [remote rejected] ... (unable to migrate objects to permanent storage)
> 
> Nothing is corrupted and fsck stays clean. The client just has to push
> again.
> 
> Here's what happens. A push below receive.unpackLimit lands as loose
> objects in the quarantine directory. When receive-pack moves them over,
> migrate_one() in tmp-objdir.c does mkdir("objects/xx") (EEXIST is fine)
> and then calls finalize_object_file_flags() for each object in it. If
> prune-packed, run by the auto-maintenance that receive-pack kicked off
> after an earlier push, finds "objects/xx" empty in between, it removes
> it. link() and the rename() fallback then both fail with ENOENT.
> create_tmpfile() at least retries once. This path doesn't retry at all.

Ok, so between the "objects/xx" directory being created and the loose
object being moved into it, it is possible that prune-packed could see
an empty directory and consequently remove it. This prevents the loose
object from being moved and results in the push failing.

So the problem here isn't really only specific to pushes, but anything
that migrates loose objects through `tmp_objdir_migrate()`.

[snip]
> A workaround is receive.unpackLimit=1. Every push is then
> kept as a pack, so there are no loose objects to migrate.
> 
> I have a patch for this. It teaches finalize_object_file_flags() to
> handle ENOENT the same way d7fcbe2c56 handles a vanished destination
> file: if the source is still there, recreate the leading directory
> (with adjust_shared_perm()) and retry, within the existing retry limit.
> With it I saw no failures in 165,000 pushes on each of macOS and Linux,
> and the test suite passes. Happy to send it if that sounds like the
> right direction.

Some sort of retry logic for recreating the leading directories seems
like a reasonable approach to me. 

Thanks,
-Justin
