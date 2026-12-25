Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798227220;
	b=C447dv6Vv9A09CGGWaHfpvGh89yt73Y4CdSpfRIVr+o9IhP/+zqHJuPGp6eIqwBE2hnP
	 8IngYf/a2mdxvSac8vny5n1gzI05yNm48rQmV7JryBtnfC58n7DOpjeQwJkTeVLpJRqlN
	 B5V4uOM90xuMyONOtksCmAetM9UnffexSvQjdLoNWjD8MqHfa/FvB1nsID452UzEO4GGM
	 DAI8oIUi0wpukP493bV/6FuQIDyIoLVEOOuASoDOHWCEFFiS7ohJc4MelXuNOFcFXZ/lN
	 b7d0ZfRf7uAJ1skem6FYJNgiSutxsURGIc7I4I4cfwee/gE7STHmKDdyHG0qh10sklw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798227220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=zvQPGVumBLUYy56jSfMmfIQlT4ub4C3ivnN6ghSlbtg=;
	b=tgZMUq2VIHPedLZZ2en68jIw7XALkgxs7lT1hPMt/wDMJvrzoFJDxAMWPva8E69/6Ftw
	 Vp9XYtFkcRSSIBg+VYsq18RnwFfL7+B9I5edoMfIMGv5xnj0DaeAtURL871vTWYWbZlzr
	 FH/KiwMHpGaUmmgaeBHpU4uhtGXvlKBQ0eci6V9Ibo/J0wCfK+0sDwXl6XdNq3Q0/0RSU
	 1SoQuGnRY+dHqQVMImE/90ZE+8icf5bJAu40DXk2Wok2WKSoOqzaR+3LuWuQh/3s/58yD
	 VolGk01NWbNNr4nCuUnoyn0xEx3PBIee0wt7R7cfy0WuGF9at6Z5F2PUGP3/wDx3Tfw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lro9Fi03;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5183A606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 19:33:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5183A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Lro9Fi03
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b903d98bf6so35551997b3.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 11:33:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798227219; x=1798832019; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zvQPGVumBLUYy56jSfMmfIQlT4ub4C3ivnN6ghSlbtg=;
        b=Lro9Fi03YAJtWTlaoJtVOcb+CGuQJpZp0AEFw1Hqco15Ml+QnFDdgOp5al1AG0QiXK
         iDPUl6i7aulBJlW0odEyzu5R0WUtnJGmzShxkI51IEWNN3gVD2j04dsnEPoArixg9yre
         V3RZ7y2Gg0IZdu8Ua4rckvCYl29SrN+XcUY3Lu/c83voiPAMFRLZXhsz2kJpyP1ixIT+
         dDNnpCJxTvoqisLuGKdibrd77b/tow85BfnTR/XFygJNv3e5O6G9uKTG8sFDMNnuClGF
         xEwfs6stFyzSpJHr94wq/446rgdvu9PN4K+p5vBLKM7F/kDLXV/JErWH6vHixC8ahFej
         pBOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798227219; x=1798832019;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zvQPGVumBLUYy56jSfMmfIQlT4ub4C3ivnN6ghSlbtg=;
        b=Bly+N+/KMeC5yZM61OjqfIVst+7HOMci7zQx7i2+lVydaa0ClJdQ0Axvgl/rBEgC80
         Pd3FRJGyoUu1sibGLKjFZgLS9KelxXvnu2OnjirnVfhRZBSKLI6qVU+9gz5XTekZS2m1
         +Fe0tMWi7WNk5Zm6IgS4WO/I4fnNsmvl0F+Vj0wGgmNIY0YIptAtFYSiF32JONHk8eXw
         xcXCEeG+FhHyig2JKhSCn/OEA5ezjmYqA3POJwWRhD/oHpGp1jNCcTPotg3MXLv53J0Q
         e3pM4gOf+oSdC07hCqLBxzTiEMqBpV+VNpeiE2f3RygbLeE3ONS5FPKjO1JpcrfhapBc
         rpAg==
X-Gm-Message-State: AB4q+uGGLXtG4xLqYT8vGlmviRleqxmqKpH72/qYYFc8bWVsuauoAHcn
	3lcAXCeAj9ehD5/qO6V4nlCrwWlHIhax7q/vqqXN3yWX3/20ru0xxmY5
X-Gm-Gg: AZFdTZeeScuMWiFXEHd7f55cIooRu9Aqxh8nnhyY4HDWCrGb4MWzxaozAies3CA02hC
	5CMVbX5jLn8dSmzOK99l+tEIRyuyHhl5Ds/Vs/z3guShk0Axj+aAIf+W0Q0UJv2RQ5qRpXVynbn
	xi2jb03KW7Wa9/iBiLErb5qU9kaJGPBjV1v9E9lWpGcwgDoUqyNAOkHQJRVc2OO4z2JFp3glbM9
	i4FQKWh4kMVToIhbidF4sOQJHpBAJ8tgR/VqVG6Sb2l5nYo+sGdt2M6tzJgUsoq2mMy3C6RqB0S
	a3AqFAuCY7VNePGBOyipACSFZz5BRPk2LBHIPWn6J8PM/nSp0Ys0Zjam/7+8Tt+EufdY+SUwOD9
	m6mzVJmutzJI8GcNcql2jr4Wk1F6o+f0kr8ORyIFOwE5YuYAixqWlKAj6zkCgxcnjiSzbEWm3Kf
	RcsgTitGdSwRh/r8UHxDvZ+s+byEuDTYGKLd8dXEyPQtCNmeEKbaNQZ/Daaw0W3Gh+cNHcYm4y6
	ZOv4hJgFT9SB1FioKZ1xg9FunUnaiSa2Vsbptv1f5I1in9taBkS+8FlH+Qy+LJPLcjgZ/Wrsy7T
	TKPBcFTtfnl2KvG0siIKrGHVjHxqJ4HRtwb0QUX0CUL7WgPFOUGMlML0b9PrnqhrO25J5sK2f/R
	jsplMyXtbb7eRRrQW+K4sov1ihdz74auteQnuGZGVOrk63mpHiMeYlgFlJUIurzjhYIM23RPPEb
	D+zmoAFUx3dm4MNxFUdaqPXsQ=
X-Received: by 2002:a05:690c:c6c9:b0:8b8:ec8a:16f4 with SMTP id 00721157ae682-8b91924e07dmr23614587b3.53.1798227219317;
        Fri, 25 Dec 2026 11:33:39 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6078:1386:9913:d9f3])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94d680dsm8681109d50.15.2026.12.25.11.33.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:33:38 -0800 (PST)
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
Date: Fri, 25 Dec 2026 14:33:27 -0500
Message-Id: <2B68DD07-F06D-42E0-A2DE-C9D2BE5F59A6@gmail.com>
References: <20261225144653.45258-1-haraldnordgren@gmail.com>
Cc: git@vger.kernel.org,
 Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
 Phillip Wood <phillip.wood123@gmail.com>,
 Jasper Mayone <me@jaspermayone.com>, Tuomas Ahola <taahol@utu.fi>
In-Reply-To: <20261225144653.45258-1-haraldnordgren@gmail.com>
To: Harald Nordgren <haraldnordgren@gmail.com>
X-Mailer: iPhone Mail (23H131)


> Le 25 d=C3=A9c. 2026 =C3=A0 09:46, Harald Nordgren <haraldnordgren@gmail.c=
om> a =C3=A9crit :
>=20
> =EF=BB=BFBen Knoble <ben.knoble@gmail.com> writes:
>=20
>> Fwiw, I rather read Junio=E2=80=99s comments about force as wondering whe=
ther
>> it was the appropriate name here, since it might need to signal multiple
>> things.
>=20
> Thanks for the comments. The two things there were the branch and the
> worktree, where one --force for both would be too coarse. In this series
> --force only says something about the worktree. The pattern options
> never pick a branch that has not landed, and with --delete-branch an
> unmerged branch is kept even with --force.

Ah right. Keeping it all straight is not easy :)

>> The 2 styles I see most frequently are the one here (-f, -ff, etc., like
>> ripgrep=E2=80=99s -u option) and semantic names, like --allow-dirty or --=
allow-locked
>> (I struggled with the verb: allow felt better than ignore, and remove fel=
t
>> too repetitious=E2=80=A6).
>>=20
>> The difficulty (I think) with the =C2=AB repeat for stronger meaning =C2=BB=
 version
>> is helping users learn the hierarchy of meaning. When there is
>> a natural progression in the command=E2=80=99s domain, it is easier to
>> internalize what each level of option means. In this case, I=E2=80=99m wo=
rried that=E2=80=99s
>> not so evident. With git-clean as prior art, I have to look at the manual=

>> to know what=E2=80=99s what.
>>=20
>> What do you think?
>=20
> The two levels are the ones "git worktree remove <path>" already has.
> --force removes a worktree with modified or untracked files, and --force
> twice also a locked one. "add" and "move" take --force twice for a
> locked worktree as well. The pattern options do the same removal for
> each worktree they find, so --force means for each of them what it means
> for one path.

If there=E2=80=99s already a uniformity, let=E2=80=99s stick with that! Migh=
t be worth calling
out in future iterations ;)=
