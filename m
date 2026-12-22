Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797944329;
	b=KI1fcraNqXEKE7wY7sYTAO2UEqm9RZjTL5WvJ0sRUWFUF7umMwjQyzTc8mrbAyVRMcB1
	 fH4aaq7oRGq6upihcXZCNP+xDiw3jqf4CdxklOxGN4SGMvVSiP+Ec+at+f5F+kKNuwwzM
	 ytW2MrIPmLuJrfBHrw72Tt3AgQgYgRHJe0yJl6FbwgqxZP2HtuPr+9Bmlmv9QRHL3mHuX
	 8KGDOjG0OrzXmucQBN80d3rEDn3uvTIdT7ua9E2MTB0UbMuWSSoYg4PDmuObdsFDjuqQZ
	 q+d6GQvXVR2hW0YEhmmkSMNvQU58K6F/J9fWPdgAVn42IelnUiH41SnEI/c8Lg9XL+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797944329;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Content-Transfer-Encoding:From:Mime-Version:Subject:Date:
	 Message-Id:References:Cc:In-Reply-To:To:X-Mailer;
	bh=q8NopV/M3qhUKKBk90eIIs575cWquqpwk4JBkwPPmkI=;
	b=sstPYCLhth8asPshAKnDuTfASKaZO/qCxlcfTm0fIuq7ajg/gaGk8qPmiemVPp5ZI+do
	 GiOZMFtGctE6nOkEuMC7GS12jzotY8AYrLq4fNJl3Vp0H3VGmkn+lwT1sJGy6+e73Y4wI
	 lEP6itoNP2jbemuR83wnxyT+zJezZaB45RKbPF/a8eC983nNmZc+xtLQRDlsch1KqjWPY
	 XZPu9J0nwBahss+GhujZWnvbHI/KGtuBtQj+oPsjA/Sck+LhXw63lZFIz8ifyFOyEPFPH
	 x/SJNDS3aWhVwoU9rXkXeu8qmZrAt8r8eVj/tz9YhQUNDSZvvFV8xCI88HgmKnJMxwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ja1t/Oxw";
	arc=none smtp.remote-ip=74.125.224.41
Received: from mail-yx1-f41.google.com (mail-yx1-f41.google.com [74.125.224.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A018E606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 12:58:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A018E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ja1t/Oxw
Received: by mail-yx1-f41.google.com with SMTP id 956f58d0204a3-680c21f000eso877743d50.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 04:58:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797944328; x=1798549128; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q8NopV/M3qhUKKBk90eIIs575cWquqpwk4JBkwPPmkI=;
        b=ja1t/OxwDmvlPKC5SK9Nd1NT13ck197SL78YqcBnBPCzdUWoYIDwbT0WQt+Scj1tEI
         Mo3WatJL9Z2vCJEliQ3U0BpLd91cySwIXeuu5W7lgENTgtp2uKzMgVoUPpK0GEbDWol4
         T9qbNv9bgMsGJPgKMDbI7EMuV5rk5qk60BriCXxFHTVfFKpkR1n3mNqPNtvk/X45kDHm
         IDeF+eZ2CGs23b4vaWIVA9BKgrtRsUzUp3XM8JJ2i/TCy+e3zw71EL1Blk3i2SGjBkEp
         hmE9XrAEX8WLiZINzBlgdvj5wkVwEQpnhKuNBdVLSiphEbntMBOhMm0Ah2z3cZ6qGlrc
         lXnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797944328; x=1798549128;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q8NopV/M3qhUKKBk90eIIs575cWquqpwk4JBkwPPmkI=;
        b=PWB3xQ5gpGQm/QL9Y3ttoYf4RZ0xd7RkIa3jIAgVHaNaGyoQGB0Fyh8yXPLMbNfrIX
         SUAgo+9cZnj6yos1UHKlbQ6t9JLJ2xZ1AqmpDBZg75SYLUHaE6L/kwRJRR7fsNoKgdZC
         ugEqLSC1scKubQLaGqDPRvc+iPkfUwI01iEr9EeEgD/dLXzigPgY5MX5dbMLl0InpcUv
         RFJtPSnped9pgmOgdUzC/388jTJNyHzz/s8JIR5+kFMJfRWUAcmM8GmeY0mrO6UE6Ihn
         uRLfEprH/AoURzii+yBH3X22HT5bCkYbs9apu2khz50DUUDRdQqJ3LG8kifmltpptClN
         jmXw==
X-Forwarded-Encrypted: i=1; AL+hErEy5sl0G6QBsQqQZ3BAy8kqGCc5b6BkB2lltusHefUNMaKbxi/LsbBdWGAeIl33KbHH2t4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEXZLr0saDpkKG1yb4mnnX0bSdpgfBhkgJmuxDEx9Quo4qHt4iW
	OQkmsPM0Uui6qZGlvVaIZDDW7gPzIzIgMxGU6K5/Wf4u7KN+AN1kx8h+
X-Gm-Gg: AZFdTZf8IqQXkyheMRAZHGEM/fvPpWyhzfeQWMBap0br3ASwiKhMIW8Ws1bZXkP9Na4
	tUqhM5hHDL7XbhhVnKbEL/IFTBhWW/m8EPXTJSqjZ+Z27sfjXtVtpeQOWedUmbGpAFBeSxpmIRt
	Isj5XqiUJeoHjOFUXDjsLYLkAgT6x5ZCE8dgSmwJLq57bI4umSxWxKcj7SlL67AIaYek7nHzN8G
	aJJRLu7fekjlahomj60gMUFm+IhdQkTZoTlIcZea60+K2TDf4N+fMpXb9bvHCV4b+CjZyznKfll
	tqevjcvlYYiI3ZrUaxZdLHixOp3MPtebDiknBRYHoM+uHXipEF+0MyixnCDpUSNzzfCPwbo2zOx
	/LbTccU+eRkn6qPawUZaj0+IyqT2OB1EbBDLcecYkQiYzHD9GTeLIr22x9vCGG1XVxfSdLuBfUc
	9uoY3oOw6Hx4yxwn/aW1kiUDIw0Xokk42ThUzTJZbLtrPS+2BqoWP5qTNGmv6296zNjgJIHWSf2
	bJlO7Fuh+h4nIq+bvaWjgOnpzvGNavIrq688aPQtFLjr0sKoPvSGJz4a4hZPX/Hv+7vG1aomdUX
	iFwYJYbVgBNrFHEmErzFKSBpx5jcUDwdrRi96rdKU+PQ74rHllikiUi2Ibze48nO8JtKj4HgmzZ
	7DG3sNUfzSaNd91WloLf2j11S8ppeAiti5/8g9dQyo7z+kU94qbZ4obq+GAcb9mH3UtVh49lr3l
	g/ZrjF6RvR/L1+/kwVbPabMnE=
X-Received: by 2002:a05:690e:14c7:b0:680:c5ca:e6 with SMTP id 956f58d0204a3-6820ebd0df6mr789515d50.81.1797944327545;
        Tue, 22 Dec 2026 04:58:47 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:c05e:338a:92e9:d536])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94e6547sm3902852d50.23.2026.12.22.04.58.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 04:58:46 -0800 (PST)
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
Subject: Re: [PATCH v8] doc: add new detached HEAD state guide
Date: Tue, 22 Dec 2026 07:58:35 -0500
Message-Id: <EC21C0EC-1254-40A7-AC86-FD866EAC4B68@gmail.com>
References: <xmqq8q1i2d1n.fsf@gitster.g>
Cc: Julia Evans via GitGitGadget <gitgitgadget@gmail.com>,
 git@vger.kernel.org,
 Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
 Julia Evans <julia@jvns.ca>
In-Reply-To: <xmqq8q1i2d1n.fsf@gitster.g>
To: Junio C Hamano <gitster@pobox.com>
X-Mailer: iPhone Mail (23H131)



> Le 21 d=C3=A9c. 2026 =C3=A0 22:45, Junio C Hamano <gitster@pobox.com> a =C3=
=A9crit :
>=20
> =EF=BB=BF"Julia Evans via GitGitGadget" <gitgitgadget@gmail.com> writes:
>=20
>> Range-diff vs v7:
>>=20
>> 1:  020aac7cc4 ! 1:  8c48e1f606 doc: add new detached HEAD state guide
>>     @@ Documentation/detached-head.adoc (new)
>>      +
>>      +1. `git checkout COMMIT_ID` or `git switch --detach COMMIT_ID`,
>>      +   where `COMMIT_ID` is a commit ID.
>>     -+2. `git checkout v1.3`, where v1.3 is a tag name
>>     ++2. `git checkout v1.3`, where `v1.3` is a tag name
>>      +3. `git checkout origin/main`, where `origin/main` is
>>      +   a remote-tracking branch
>>      +
>>      +Checking out a tag puts you in detached HEAD state because `HEAD` c=
an
>>      +only be a branch or a commit, not a tag or any other reference.
>>     -+So `git checkout TAG` will set HEAD to the tagged commit.
>>     ++So `git checkout TAG` will set `HEAD` to the tagged commit.
>>      +
>>      +The easiest way to avoid accidentally ending up in detached HEAD st=
ate
>>      +is to use linkgit:git-switch[1] instead of linkgit:git-checkout[1] t=
o
>>     @@ Documentation/detached-head.adoc (new)
>>      +
>>      +If you switch branches after making commits in detached HEAD state,=
 Git
>>      +will warn you that you might be about to "lose" those commits and p=
rint
>>     -+out the commit ID. You can also always find those commits later usi=
ng
>>     -+linkgit:git-reflog[1].
>>     ++out the commit ID. If you want to keep that commit, you can use
>>     ++`git branch BRANCHNAME COMMIT_ID` to create a new branch at the com=
mit.
>>     ++You can also always find those commits later using linkgit:git-refl=
og[1]
>>     ++even if you don't have the commit ID.
>>      +
>>      +Here's what that warning looks like:
>>      +
>=20
> These do cover points Ben raised during the review on the previous
> round.  Looks good to me.

Ditto !=
