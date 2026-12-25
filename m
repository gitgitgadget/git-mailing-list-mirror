Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798190969;
	b=mk/8SBRQJtgH8MuUAED9rt2Fd+ODMcMAhIOvuvuqCG6Kc8SP74sc1HzSQM63F+MZxC0f
	 d/py/M90y5LPZ0LtOmYhBnCvc2Vj846OibH6JF1ZfuioQwZ2Op1pNvP4lJQyypi+z7Cr4
	 /ARSwUN7O6TnVzS85b0P8yadVriywzAyOBe3dfXXWEGpRyN9JEBTk8w7HjcZymnr91DIj
	 ByFjcoj1y/C/cqcyZddmehX3WDp9aEUnvxUR44la2UqA7puApL0uPdOUUsxGZJYSWY2+m
	 R+D/t8BO8k1XG9m9MlZz3AV9S6AK8qbVyFd4l6XH4/ZMLy+8Mq09WoHC2VimfEj4+Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190969;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=y9bqGQGwQJzwSW6Il7OmjXtehBaYYn6uApX/iEywh8Q=;
	b=NK3NuSN2JDgj4C/f3Ee27hD8YG/K2y/2MehFq89zM9+NFnhC2uNE6sm+Cu/5bDubRKnc
	 XwDNxbQFTO1xA3AwL1logtYLbti2x0xz5X9zDmKygtdd4v9dzp9U/mqKR8RC/clKf9X0Z
	 1aZ58t9cLBNT0bMFm4Wy+qBmRtNuC9kYDi2DWVaxF+jvRAWz23sMVEwUn8k0WynzqjBD0
	 mFGBn5WAD6gBQ580k9IFmBlzlCXozhhtDy7bUMnhBNT/Q+FzY6H4WZd+6QAgYh3RRvCFE
	 9+4aLJoSWfnd9W1SO0ajGNEa2s71MQE0uKqgkCgUIw0dYq+fQztJcJJVvTAjXGFw6Ew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzzMuzyU;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A79B6606A31A
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 09:29:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A79B6606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fzzMuzyU
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f775b08c86so20731425ad.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 01:29:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798190968; x=1798795768; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=y9bqGQGwQJzwSW6Il7OmjXtehBaYYn6uApX/iEywh8Q=;
        b=fzzMuzyUqwDVusDiZJwEo8Nyz+WCkfv7pKlEpTWNlbYKGx3V23QIjEnbmXik7LRYaR
         YEp6epaPup5EtJxla/5Khj0wpHAVUVVW3b4W9dd3DiEzqsOV5RaBuA83ok/ZW/FZD3kA
         pC/fR8Aa8VDICFDkzXNNXwOZDqLCGirgFxR9Hexyp12r0qP1x2Mo1qRCTCw4j8fyTWn9
         kK/AV9BHwcVOrXVCy2gza0lEXC6yOtedxogF6+6pW8b6Ti+cwaAP9w+Hk2rmhB+ypge+
         bGepH9Wgq5KClA5DxoewxsfE4gHgvm+v0mj6YLrbZFsl7bQ7tvviiAjw02/D4wo9JV22
         ZIUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798190968; x=1798795768;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=y9bqGQGwQJzwSW6Il7OmjXtehBaYYn6uApX/iEywh8Q=;
        b=VEOVCmlKG1Occ10EiyI7cIa0N0/aAQyuewtKu6p1fWKns6NYdbvqvV69HhDeM9X5WU
         hqngD0D0c0qKPT2AuEfnOtqqaAvDRlpkJQuPAHXgGBWUocBZ2uLWaqJYruuRHXVHf5T5
         73OMqvV1d9HRmzFQg+7vRO/a5UwW33/VJ0cRuvGLYa15DmMaplU4hHFx5ZSq0vpr8YDz
         qqXzzHaRgc27h1+UwrOhpKt77ZY5+5MGuuiW5HrBPZFBMT2T1dnJBxKizQLkZ5S45TaE
         ymNa1THeQDreD9EqETUKvdzkxx80yHfZC9VewJij6EMSIXEhBcAjxeJEZ+pp4b0hjuUk
         CKMA==
X-Gm-Message-State: AB4q+uE6XxW/gmxNEDhH1H08c+RoUw/DUGIjQSwwmOhwN1sC3GnupygS
	JwvTV8vEVBJYBpn/5crBnGnpEHGTVz3e7/NARrbPZSRCrkliXYBgtCTO
X-Gm-Gg: AZFdTZfs7IAZxc+NqV7SJYDNc9Tbfavy64atAGU7auAscenbnkrD1QBtwsvyMQqkYTJ
	q8hHhecRGxV5jhS+mH0BNCPBRbjo1w86dtMmAHgjEwnvFLOhmdG6tV8iHrPjGO/UjTIZml5VUnY
	THP/E99Nv4lKGDO2ypJTL0PaJ2bHvHkzl29z6Q1u1f/i7QH+05aifJ8jGjT5qp90dt4prrWFrFi
	+v4OmPnxucmoF4d8fvFf6nHljLotsloysk5we5WPy15AfHZSTsj+PFLIhqPlptCPKsQW7kvzViU
	XoSLpQizJ80UUzoy7YfDo3Tb93bH3PiHj2OcAChIdopLGIxe2iXAeaivL5qWlE+UMrTaDEsVMmo
	L90r7VDxYrn1Xjwy3Xpb/F5BIhHqdLXJkUIkvNVLkECQ7gPyCIEhbk0fARy4z9Ym6E5nNbEvO1Q
	N1vHBPJa4WawedwVdeM5n1JOPjSIA0WBONo3hcmiY3f0qRg/UU0W021QL5ivv7YZkWLKVG5+4dc
	ksFh6+lyAbBU0DwzVsDQfYid7IN+b6nSJlMTh11WDDjilF89Y+oK4SNcV3g+41Jsoklps/r7xpy
	ZVx8cmGgWzdHKtVgFM1o93EmEvMgOTG3Zbks0nIaJFCyTe1Xng==
X-Received: by 2002:a17:902:d4c4:b0:2f7:6ab3:1716 with SMTP id d9443c01a7336-2f7723d8448mr103800125ad.55.1798190967891;
        Fri, 25 Dec 2026 01:29:27 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246258b96sm14535423b3a.29.2026.12.25.01.29.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:29:27 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: Ju Liu <ju.liu@shopify.com>
Cc: git@vger.kernel.org,
	Ju Liu via GitGitGadget <gitgitgadget@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Paul Tarjan <github@paulisageek.com>,
	Johannes Schindelin <johannes.schindelin@gmx.de>
Subject: Re: [PATCH 2/2] fsmonitor: stop interning Linux watch paths with strintern()
Date: Fri, 25 Dec 2026 14:58:20 +0530
Message-ID: <20261225092820.80566-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <b5b43cbb62892e3fda2e26feb424a6e6812ffe0f.1797009244.git.gitgitgadget@gmail.com>
References: <pull.2358.git.1797009244.gitgitgadget@gmail.com> <b5b43cbb62892e3fda2e26feb424a6e6812ffe0f.1797009244.git.gitgitgadget@gmail.com>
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

Hi,

Just a heads-up: this one conflicts with my rename fixes for the same
file, aa/fsmonitor-linux-rename in 'seen' [1]. We both change
add_watch(), remove_watch() and rename_dir(). 1/2 merges fine.

One thing to watch out for when merging: my add_watch() still uses
strintern(), and your remove_watch() would then free that string.

I can rebase mine on top of yours if that helps.

[1] https://lore.kernel.org/git/20261222211040.159899-1-agab0323@gmail.com/

Thanks,
Abhishek
