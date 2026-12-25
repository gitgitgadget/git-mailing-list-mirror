Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798205590;
	b=VxYG0P+V2QLlEir3pZSRncgYbS4OKVFgWd4ELmBUrt1pX4626gHd18LSJk2X6AE1TsB8
	 gXKPVKwoi3T6YpbUkwsttbTOffLA5s5FRutoCgJDDPnCxDXbzqCEqrlxyJf0VBQ5PQj0g
	 EbcjsqDHs5tlmTcVKZ/IPMiTG0DZea2/FRqyK+t5iV9jqVqTmI2rOP4aUKjPKZRmM51Ya
	 +DJPgiFXMRJhwAEbgv/9hxoEBv4H5DOgqf9EsQKWS+H2DltLHkwrKG6jyi76hSFs4jNNV
	 3bv1vxIujL2up9Y/oWaY+kspQ8OjT9XzvhZy2hNgiyA823nOoKj5xnOXAQ2VeynxcJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798205590;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=+KbnJHlxQLQxAQctWy0RkcY1U4fiI9J0mTu3ERrgbOk=;
	b=GSSsJuSXuUfanbSiACl7gCUPouVunufW58kvHolMBD5xFx3dzAEhK82HuYSYufAPI2oU
	 zp28FwU1NCg1gjKLzVtZl+qmgjU23sSWGzec96D1Uy1MnY7xzju+MjfmaM4meju9RyC+Y
	 2euFXv+2TYW1Bi6Udxie0pyq1EfH6k9jTiVuMMrnpfgIk7B65iyE+T3RzCqD+lp4mMdL0
	 Ihu3Q/tZE79mZ1Y60CRgWGDyDiFFq70rjsQ4gpTOLFi/RDo+YWP+bT83O0UZa14Apnltg
	 rteiESQb8AeS24xploLJ+9UfGrfGAW/M+moA9xPrQekAoq1Z97WbjDR7LiTLMFBXhuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsBTdZOD;
	arc=none smtp.remote-ip=209.85.128.173
Received: from mail-yw1-f173.google.com (mail-yw1-f173.google.com [209.85.128.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 073EA606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 13:33:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 073EA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EsBTdZOD
Received: by mail-yw1-f173.google.com with SMTP id 00721157ae682-8b92a98d179so15569417b3.2
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 05:33:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798205589; x=1798810389; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+KbnJHlxQLQxAQctWy0RkcY1U4fiI9J0mTu3ERrgbOk=;
        b=EsBTdZODpPbVRkjnoGd9j+wptL1o6o+9gcxANWcXeiZHIeSEoePG1oDH66ALdqdwpK
         rckZ0VqLw968OzYAw4Q3ZfrHh7NUoNYq20pPt+O7YbqYrOgqaTi/5XgVQcjtbo61jf7o
         S76B6pM4vaaJVD+LT3HnRGAMfADv7AMTdy2IxkC+1WFF8jIdZHz8Qebagy5dpX/3BTNc
         pjBRzdo/HC6Oamc+QyK3qvssH3mH25JQnZZhdMnBdkjXBIoFVZC4ncDmBAM6u1O04D81
         wYXpPmDpCPfAy2Rdgf8BUkRHkUxguNWdl5AyxuHzvj9BfPu7dRHZtCTEj39oTyhNPAHG
         A9VA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798205589; x=1798810389;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+KbnJHlxQLQxAQctWy0RkcY1U4fiI9J0mTu3ERrgbOk=;
        b=ICN+M5abjAS/yqy2ls5TfuckJ+LZQGmtwNqftjaVuxjF2ItgFpOgL5VUMaEvF4oVYW
         zNR7GYwsuHf3BkDJjEV2lwNpL0ZEAr8+jH0GLIXsHD01WnQLVIBH8OS1895NfqdgIm/X
         b+Sngm/EYmgsQ7RWcJTXV//MMDBg1sNxcYRw3JI6KvCFJgdfl4rA+x6nT+4/cDe+bOs9
         uLRlUXVImgPIPZqX/0+9m3i+4ZkVcpu4vwsLrmFv+nhQSFvn/LPcodMXn3DWk+YtiP7k
         OiMD9ERLR0GLKw2Laub4wus9KaurDpDWfh7Ic/tSolAUXn1pqngdTQ+mVXxRHCTgEH1V
         dSSg==
X-Gm-Message-State: AB4q+uHYdr4UQRTd/CS9owXJfIwBbF7WEyystuCrZpeHSg0RJNH10hZn
	AD40yo7qwgxFrQua/0nwJ9XOroBu0Y8R9sXNj0ORXvpMgQQQmD2FLPOf
X-Gm-Gg: AZFdTZf/yrnlEWZcCi6TdvArMORmrpbok+Kd//YKLHJ6wlr9WQ7A/9hROFzYuVZIskb
	Umc+NXOjPCOVll7D7doqzVz657TYhyYWS51leb6nE6NIiz2ImmqMmqjAGpWca1UlS7FAu51WflH
	LNdpxubhNav0mWS9WO98ArOHNk91BIKNN08iNqqflJZXqPLYekQ/q6cj6vbLZKZ0s3W1yYS5jnx
	R24q5G0XbSJtaMycxdyDmX2Kgai45mpfUUKEqDb4z803ggwOLrYYruHN/LrKdPF2i/xPPWjvM9a
	ouoqP2uKDa2HIMNOE34PFvRN9xCx1Lc3D1grLThyKhY+BM7MJkm0HnG7yyA2XQd1codDnmbn3By
	kHJRo52WS3JzRkwjEqq+gnPqGt9qvEz18FqtlV8OGgpUs053HEXAUWQGzEl8yH+2oWKB9aIV9g3
	Szo5us+FeBKpvXOZhK+Pd+hKQ+9CbH1l3dXn1yCqQGejKjTkJ4OqVS6x+9qgx5+mabk7SBpo4sz
	rXSaFoGb+0bPaoz5d/CkDdGQPKa0qr7eVbqhuVpqQ5/XtwlT53UY8ikXmKwCa5zKKdIc4PGkT3L
	fwBU/uEAnukPN6DAgjgr3l3SsedrjCaqoONXDMzbQVSvEv7guV6qipqZR6HbQei87qze3tqgJ85
	tNqWs0fvQrQ83twcOfPbGa6Xc4drCrUid1HChHw0ZmrdGprIczxQWv0prQSFgqLJmBwpEH3Hdst
	cN8LsETxvKbvzEjizAM51q3quC63d4ciLQOh44W54fO9CL
X-Received: by 2002:a05:690c:34c9:b0:8b9:3adb:77f4 with SMTP id 00721157ae682-8b93adb8a14mr12296567b3.37.1798205588979;
        Fri, 25 Dec 2026 05:33:08 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:f0ad:97ef:fdf1:d4d3])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eeafb7sm88175657b3.33.2026.12.25.05.33.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 05:33:08 -0800 (PST)
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
From: Ben Knoble <ben.knoble@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v13 00/13] branch, worktree: delete integrated branches and their worktrees
Date: Fri, 25 Dec 2026 08:32:56 -0500
Message-Id: <2CF7F795-9209-45C2-B025-894BF1B6E0A5@gmail.com>
References: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,
 Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
 Phillip Wood <phillip.wood123@gmail.com>,
 Jasper Mayone <me@jaspermayone.com>, Tuomas Ahola <taahol@utu.fi>,
 Harald Nordgren <haraldnordgren@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
To: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 24 d=C3=A9c. 2026 =C3=A0 05:43, Harald Nordgren via GitGitGadget <gitgi=
tgadget@gmail.com> a =C3=A9crit :
>=20
> =EF=BB=BFgit branch --delete-merged leaves two kinds of merged branches be=
hind. This
> series takes care of both.
>=20
> A branch merged with "Squash and merge" or "Rebase and merge" is never
> deleted, because its tip is not reachable from the upstream. git branch
> --delete-integrated <pattern> deletes it when an upstream commit contains
> all of its changes, even if upstream changed the same files in the meantim=
e,
> and names that commit:
>=20
> $ git branch --delete-integrated origin
> Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).
>=20
>=20
> A branch checked out in a linked worktree is never deleted either, so with=

> one worktree per topic most merged branches stay, each with a full checkou=
t
> on disk. git worktree remove takes --delete-merged and --delete-integrated=

> and removes such a branch together with its worktree:
>=20
> $ git worktree remove --delete-integrated origin
> Removed worktree '/src/proj-topic'.
> Deleted branch topic (was 1a2b3c4, landed as 9f8e7d6).
>=20
>=20
> A worktree with modified or untracked files or with submodules is skipped,=

> and a "Skipping" line gives the reason. --force removes it too, and --forc=
e
> twice also a locked one.

> * New commits: --force also removes worktrees with modified or untracked
>   files or with submodules, and --force twice also locked ones. Junio
>   suggested --force.

Fwiw, I rather read Junio=E2=80=99s comments about force as wondering whethe=
r
it was the appropriate name here, since it might need to signal multiple
things.

The 2 styles I see most frequently are the one here (-f, -ff, etc., like
ripgrep=E2=80=99s -u option) and semantic names, like --allow-dirty or --all=
ow-locked
(I struggled with the verb: allow felt better than ignore, and remove felt
too repetitious=E2=80=A6).

The difficulty (I think) with the =C2=AB repeat for stronger meaning =C2=BB v=
ersion
is helping users learn the hierarchy of meaning. When there is
a natural progression in the command=E2=80=99s domain, it is easier to
internalize what each level of option means. In this case, I=E2=80=99m worri=
ed that=E2=80=99s
not so evident. With git-clean as prior art, I have to look at the manual
to know what=E2=80=99s what.

What do you think?=
