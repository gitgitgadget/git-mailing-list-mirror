Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798650565;
	b=LQOGJ8LsCDtnhHRKD4amTWbbwq30X/UXEjcoGnRO4hpraJKZIvuswAU7lflHFUVISnJC
	 qlbc+DDz8ypz/KN8Y06YlkmiyN+bhK1IuHA7YTyvDqi1+0Ybe7u9ZO8HpKW3HordeLVy5
	 XMSMvLiiWbZIY+N3VNX8H9IcjuZ+mwahR673ZfPLQQItnkEFACdRyr69u3cAdLscFy/VK
	 5AgpiG4p5a6gepwgDpYQ8bwTKC3dSmfFhj5VQE4G/lsisiOcNx1tpMyynnXjI62A2DQG0
	 VHpNhvfPum103+g+HL7jlB48YtA7ysL2UeJlMgIfE9D7ji2WdFuBtCTkISrCwjmHacA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650565;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=VlY7vo4g+i1PIZeLFJUbPz1PJnX1KTaWbOSfLMSR/0A=;
	b=lTG2jEGXr+XXO/gXvRGUmqZ3ALE0MT42Z783EfBT+kWPMaAxyy1DXMD3ctlUiHm0lrtL
	 71OnaqVdvkJpQuftu1etZtufIUL919dO8TqVlRJjw42zo27rpRpTRu9ewgY8jjMRi5olK
	 O/i6/oe0v79H5MZQWQZ5FMSz+Y3T0w+D8sV/94o08PBSOK+OUOipku3p4Y+ImwPlIoRCQ
	 7heEylhB5avMVgta5hN7dBwklt3ETsgbP44K/YmLzh2EhvvG0LjPDkGWUICS5eePfykZb
	 P5PdrDG9iQllqoRf8gyHf8kPi9sNQz4Y6Tyecns5B2i7sIbgcITd1hrPXy/xMRJZoIg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaNh0tUg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.181
Received: from mail-pl1-f181.google.com (mail-pl1-f181.google.com [209.85.214.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 413AE606A31F
	for <git@vger.kernel.org>; Wed, 30 Dec 2026 17:09:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 413AE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BaNh0tUg
Received: by mail-pl1-f181.google.com with SMTP id d9443c01a7336-2f596345d15so37576965ad.1
        for <git@vger.kernel.org>; Wed, 30 Dec 2026 09:09:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798650564; cv=none;
        d=google.com; s=arc-20260327;
        b=KUZFpPEMlPK68C69qkjWkOTdPbmtQyKKjgFJd1C8ofUjZetFSyztr02gzjYvIwbL7Y
         Vo7SIz2kd7ssq8tAQJ1ResOU+nPwKT+4nGgkvoX3oq0/wZfiv5DYCYumoVaj0Z6XvAfY
         1aipVcA1kY8GhoQm4b28Ssw84CDnZSZ3LMlqFz+DZntQUDnB4ll4eqZszYryCTiClJ5U
         6zXUrr3Fqhkn5djgE6BUEBvxQ3TzbZWrh5Nfb5wR4QflAWG2LOoBU7rjBu1fZXTzS/lm
         YjwQLX1VQZhoOUTRnYgOd51r/PpgjGvgxYXv5g/STTpNuynynGX2FdrphVJg2HBB9N9l
         vKhw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VlY7vo4g+i1PIZeLFJUbPz1PJnX1KTaWbOSfLMSR/0A=;
        fh=SepMEJkl/ihiXL+36BTLrcOoFUlTZobDUQB281871f8=;
        b=SxzYUrgM9m/TkHfbmcByTpMeDw6TEytKp7/uVnetCfsDqQGQ87Od7Y1wkAtZltx16i
         tGWWXLW1ygw4W5c+rutvwwUi5c4UhKc+1B8fkiMfUNq56z2YycFgMCMTsJIaE6HKp5n1
         WE+QNn8oVFxQbvO7aPeub3mf8ZPl5eZex53e/YxHfjSbIC4W6xqs09FFdVt0/ekVNlvb
         cyhuo9fpaRqBwDdP5h/g7d2XVRzxxz+dG2gcrttVzYAsk3H9XvWuUmmSBIq02FTbCGnX
         I403NugYMjAaMhBj1tRjB0d3svXRiixfL430u4arlCpWEorECvYXxyGTM8xAlGeckv96
         a5KA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650564; x=1799255364; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VlY7vo4g+i1PIZeLFJUbPz1PJnX1KTaWbOSfLMSR/0A=;
        b=BaNh0tUg/iNw9XaL0vUp3pgRkrW1i0HctdOI0qjH/j0/s1EHd+qqB8IEDxx3XsvMwX
         uHBwz5G8SolXffOqOZ4iGXCSC6ZC1jCwTaELL0CyQggVeQ8YMyk8Qpj0hsbSD6cfWt1m
         kZ4UKjoPCD2yh4BAeg6qk6EM+rGebQGz5MbS4b/Q3JMOu0ywXAwZR3nNb5W9ympVPeha
         laLlQC7CHwE/NSF3u0xGqL6fvUkwz1Ss0R5Hv+NUbTdCWtuFHFJnsga+4uUEc1DKocGX
         BKMC88WyurPxdsKXo9goErSYvTQl6cmpFOZFdTn8de2KjiCdTP70DlI+sF1udHnXrst1
         lEVA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650564; x=1799255364;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VlY7vo4g+i1PIZeLFJUbPz1PJnX1KTaWbOSfLMSR/0A=;
        b=JyscPb9nwVjId4lNHTf6LEE/zzYaqIIm84sq6kW5qtGBWAJdsNxRbetR6CXy/ovYXq
         n7JGO+HnFPcKPjtdEEepC7nhKQpAGbCxgEUKdqgmx82a0sTMNAu7AE3BYOF7kj6OiGxe
         ZkG4zesFPbrz2RIBo7CeW0iyabe//OtMAOlEJt6CdS/WMOFcezv0gzkmTeFcU9YKt+l1
         paM8HRyPvaxq/cXW1ec+NU5a+c4jwhV1USY0h4uknPq0T4CgeCb/x2ynfAeeyoZQLWHu
         s+LNC4I5hUwlY4HBHUX1ZupItm3BLmbAYqtxv1PT7mPx0MqG5JGUs6fnTcxDtJ7WiRh4
         GtYg==
X-Gm-Message-State: AB4q+uGF9P4CfZ7IRstXH/tmRU7hkyGqpg21TIh7q/rNAa0IEZyAW5/Y
	ivLdTu82jMM5CfW3uhzaezLJRJOjeqHQy5BZYrXT7ojVSrJshGwxDflhDpRgAEzZ7LT1mcAQZSg
	70zVAt5BiR/oZrRgnnvTlLFrpNhEe214aXz8C
X-Gm-Gg: AZFdTZfA8FrurZJ6QNp1JCZgd9RPRqu5nbpf6z0a++T5NHpSvaq246Y7Q+UqFnxfTry
	7brhRJnFzVTa2E2Eq3/4rK8cWpu/beVCNMXM2v5CnYaaS5XyesrW2HFo143+sPMF7jSEuhpJmOC
	nWCIhZGp6sacUdomF2uQ7pzVHb0l3oxlPqMYGkSOCfm4tWtXo4CHdzjsZPCiVldoULH1dIwxuGf
	1BfDNz91vDQpzGI7YSjQgKXobkcdn29fVqm07qN8JTEpNz7iScrTpLcfaje6CvkcvGVuwLVKeBl
	i/CSWD76f6fVbzZyZqfFyq0ufbmxKkZGuQOUPSAz8b8VGQB1e3xkhsenxDfuGC3I9Zk6l/nw7Jq
	ymg/LADQJWpfcuDzAk1P8uRyVFevR7clHABnk/GnOleVj3A3gf0MCzuInBCRvO85AapIvbPP5P4
	PEc5q31EBry6DeMK1GYMn96hcxGBcGLLk9l7WrsmJ4Cpi2JhMm+oxABW+psuG51UR9ZvLyzNUcm
	82/iKhv4RhiRg==
X-Received: by 2002:a17:902:e5cf:b0:2f7:5b57:b340 with SMTP id
 d9443c01a7336-2f77237252amr213457425ad.55.1798650564441; Wed, 30 Dec 2026
 09:09:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <VI0P192MB299249D54C49223FAA502636F325A@VI0P192MB2992.EURP192.PROD.OUTLOOK.COM>
In-Reply-To: <VI0P192MB299249D54C49223FAA502636F325A@VI0P192MB2992.EURP192.PROD.OUTLOOK.COM>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Wed, 30 Dec 2026 12:09:13 -0500
X-Gm-Features: Aa3M54onAa6sST8E62IY5osW6c0yEavnTfj6LAMjOw8uuAwKulmtO38Y_mK2AiY
Message-ID: <CALnO6CAPgZehTek1Fxx+kiaJXhHzyEnjKrx=TejRp==Ne_me1g@mail.gmail.com>
Subject: Re: Working with 300+ repositories: for-each-repo and submodule
 status run serially
To: Ilian Nilsson <ilian.nilsson@live.se>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Dec 24, 2026 at 11:08=E2=80=AFPM Ilian Nilsson <ilian.nilsson@live.=
se> wrote:

> 2. git status with many submodules
>
> run_diff_files() starts "git status --porcelain=3D2" in one submodule at =
a time. With 300 small submodules, git status took about 0.75 s. An experim=
ent that ran 2 at a time took about 0.41 s with the same output.
>
> I know Calvin Wan proposed a series for this in 2022. Is there still inte=
rest, or was there a reason to leave it?

Some prior art:

=E2=80=A2 https://lore.kernel.org/git/CALnO6CCoXOZTsfag6yN_Ffn+H7KE-KTzm+P-=
GqLKnDMg8j_Qmg@mail.gmail.com/
(I also suggested using parallelism there, but I never got around to
following up on Junio or Peff's suggestions).
=E2=80=A2 https://lore.kernel.org/git/20240305012112.1598053-2-atneya@googl=
e.com/
(a patch series which probably implements a useful parallelization
idea; it seems to have died on the vine, and my testing in
https://lore.kernel.org/git/D0DB711F-8D07-42EE-BB5C-69662EFE8B13@gmail.com/
never showed any real gain).

> A small documentation issue as well: the "SUBPROCESS BEHAVIOR" section of=
 git-for-each-repo says that a failure stops the run, but does not mention =
that --keep-going changes this.

     --keep-going
         Continue  with  the  remaining repositories if the command failed =
on a
         repository. The exit code will still indicate that the overall  op=
era=E2=80=90
         tion was not successful.

The manual is short enough that I'd expect folks to find that if they neede=
d it=E2=80=A6
