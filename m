Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918497;
	b=kgXkuJJ57tbRYFGWRJjAoOPCj2qaBlI6SMtUAMHsdefUgqwfPjl/53n5SZKOkIvNRMN0
	 3RHBGbzZmMXr18i3Ap8g//I0gvfSsDWfpPtEz/BHt+EmhIDFjylB0tjVDbWrULTwDNL6L
	 Flvdxo64cqVGxCQkT+iXTbSbV2zMHOaLNk27I4jbbQ/A5EZhcuQDngdPQmqVaodLvR9qj
	 /wzlKB+2dJr1nDD5UT93RMPHW/MeNaBqOgttOGK3BXGzvOK3wbGLbC9iK5yOT7IG0zh3D
	 t3jUWntVGlksXTlysfM7qQX6glGDV2GsiboWsARJ0uV+rN+DWuuEfjudUbe0P1K8cdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=cJA3y0+DIW4m9aVMKx5J16vsfydsTiEatV/sJ70Tooc=;
	b=djxreixo1gQfHaod3FQY9UTI9exkrrP12TFVwXc6FoErrJ5EzqCBUrbuQTKzA5Nt4O9X
	 Uy6csHrwGvsrtwcM+ejfi4eX+DKxO+ZRXPaTEK0e3pXdFLuc7v36qWI2BofoxkNhrt4KT
	 X1NermloVj6q4fDo5f6U67dqg88XAe3l0WIeSvgtbs+CRM9NmcAwTb3xR5vVlnrbM1HDg
	 vYFiNxI/75TBQ8c5SSQw+EmC5sBZ/+UjW6r4NFgntuhF7VD+pBTJrck+/mjE0IZ/IC6jj
	 6KlIhKZj9Aytg8AX+ossPBltrWiv8aUvIdq+2YB4aicv1EMlQejzKZNdFk4MtvDCLAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5Oi+8z3;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9B44606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:48:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9B44606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O5Oi+8z3
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-1b5d5f9938cso238863c88.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:48:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797918496; x=1798523296; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cJA3y0+DIW4m9aVMKx5J16vsfydsTiEatV/sJ70Tooc=;
        b=O5Oi+8z31MSaurBG+59hpZuDr3cYW47obuj0oAba9y/bUEjE6PTrbDQvzMeoLjIMOA
         tpuTYBqaI3MiZ4AhWla+2gUURzY5w1L5qCp1cwJiAe1aJN1k9lQOeV0JcbRMzOGhFaha
         ekUGjvd2VQiNgb8+OL6EUXJoiRmdLLp47fGG5q2zdRsGmiG6z7EwJ2Ol0wfskIHcWDXA
         0PuFenzNU7d7nxMEDUFxgnmBhCr3XJnmUBhd69kVwK04ZYdIYDcc4E982OlD3ddzvtNC
         mMaiDzgVW2p25IelvKA+v9Ao+rnyK4rffwMHIk08DWQaZMqHHPwa+JAc6QhFdR0CVbyZ
         6vaA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918496; x=1798523296;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cJA3y0+DIW4m9aVMKx5J16vsfydsTiEatV/sJ70Tooc=;
        b=sa+HaD06QUBrs/qh5nC0rJuFqoo0ZHfAEJ2OxNbJGM3ycyRwhYz+CobTnOPt7O4YVQ
         BTTG04nHMV1Z+CT06eT32u4sYpGvyPvS+U5OoF2+ztwq3qMwtT+A1xv8Ixpl2nbLv+yL
         8p/Kek+nQJrWs3xs+7Y1LZPybx9dH1r/L1IfK9l4KgDD3XapgNCGxOfhkZ1LenIjvtdD
         FNdETCRkLZZPxGe12Qx1mi+5FTOPEWwZi3CMScesyWKV6RTUi8oDyG+bfFT7lD9Ozdv3
         6lWQpoga3JXZKnt8c4QfELaqkxh7qPKbJwRfuS7xYc50MLY4i2BRbebksWk3fcXbRTyK
         4HcQ==
X-Gm-Message-State: AB4q+uFx6kOX9DpoVlTe6Z4HHFyqZs2tBdJEOf709LUpTN9Th+w8nlFa
	gZIucPDntyTIkijH3ec/q5tmEsQaQQTTr9f+/VfhXUJyrRLU/gX4SJoprTo3bYOe
X-Gm-Gg: AZFdTZfJAKqzZ4VRGTeBEt0Z25sOm2qaVATd0OeiqfSNsUXgP8gRknBK5of3fyx7cPl
	0O1ihGClZX2NP29FjUUJeQrKEJJ6NQMdQ0il/YRN1IYUN+9M/850t/dnhy0qS6a5we02zSL/TR/
	57bWGKpUQnyQImN5/Kl3000W3Nvkb1QtgC09IgXWEYA0NJ0HBP8dswejhDVPi+LfrKO6VSn2I5b
	akLDGCBKKzu1RhZ7VQRaBFarCc4wAAH5fqOj4GfsaU+5kHyOo2xFbwlGuDLN2C9zLes0XwZTj/D
	xVeTWpmMSc4iHPzQrZh/qz2xz5Hf+Fy9Mmt+HpuBd4VvBsYZkFZO6ElBQN5BPeh13tp+AnNixlb
	4jamg6H8g4hsfisZ6i8mFme8nxPG6nZwF5YJf7wemmK83hzjtFe0elztk51Ydf2ntli92eqIEwl
	nT5kI2BEVCYDQFF/Ga2oCWjluoQ6zpkNFkua7/3fmFHaGmMll18f7K6Snpaq2gfmL0cO8BRd4n5
	3Wz8XLmlqLwkGdxsU6KIGouPtnVir0x26eUaDhnilhCaL5fE2GNrD71OWPzkqAk4De/Il6D6GQG
	2bHDKlt6n5QDQ+BgG46SBvsxA8T6/Mx6HE1ey5p4o90/2rCGZQ==
X-Received: by 2002:a05:701a:cb9c:10b0:1b7:7a07:a1e5 with SMTP id a92af1059eb24-1c9b5de3aaamr904531c88.7.1797918495583;
        Mon, 21 Dec 2026 21:48:15 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm35329527c88.11.2026.12.21.21.48.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:48:15 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Nicolas Riebesel <nicolas@adamatec.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>,
	Dirk Gouders <dirk@gouders.net>
Subject: Re: [PATCH v2 0/5] fsmonitor: fix rename handling in the Linux listener
Date: Tue, 22 Dec 2026 11:15:38 +0530
Message-ID: <20261222054538.294566-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215051942.9122-1-agab0323@gmail.com>
References: <20261206070045.12607-1-agab0323@gmail.com> <20261210145455.1460923-1-agab0323@gmail.com> <295e342d-f7e1-4555-abc0-32d5f6a2494c@adamatec.com> <20261215051942.9122-1-agab0323@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Hi Nicolas,

Do you still plan to send the test for 4/5? The latest "What's cooking"
has this series as "Expecting a reroll", so I'd like to send a v3 with a
test in it.

I have one ready, based on your idea. It starts the daemon under
"unshare -Ur" and then sets max_inotify_watches to 0. The watches it
already has keep working and every new one fails, so there is no need to
count them. There are two tests, one for a directory renamed within the
worktree and one for a directory moved in from outside, and each fails
without its part of 4/5.

Oh, and the limits per user namespace are older than 5.11. From what I
can see in the kernel source, they came with 4.11.

If you'd rather send yours, that's fine with me, and I'll use it. If I
don't hear from you by December 25, I'll send v3 with mine and credit
you for the idea. And if you are away over the holidays, no problem, we
can still improve the test later.

Thanks,
Abhishek
