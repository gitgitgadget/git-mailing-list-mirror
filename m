Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797471673;
	b=1FwAOlEloGTr8CZUGyTEiC+yJLOahHzV6qCG/WOW7aJSdiDU8kxXjZvtsr5fFhG/ah9D
	 qmDFEVN8N24sCq2d40DmLoKzPmIxhMCRPUzRr9kix+RY43NRdoVK8LW1f3wtTLjshJKf0
	 U6OHmXvc6NK8cGAlm+fwBtI11c8/ODbjBjZCC98VOx2ofNadyIlVcgLJlZNyfVfXrd9Na
	 uNBXocCwQL7/pTioCPTOIUiXG3TL1qEeJYnIV5f55bnvlqtWnqLj08zbXawlpo8zM67bV
	 ZAnXLfKyRP1nAmTRWEjeN7UrS2JoENElpE/sZhFonywW6LAnkBdE6vL8mse4AyuMM6w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797471673;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:
	 Content-Transfer-Encoding:From:Mime-Version:Subject:Date:Message-Id:
	 References:Cc:In-Reply-To:To:X-Mailer;
	bh=9x4ltdbNWeLE3lGY3MdL7nA8LMejT/XlHHmDuhxf12I=;
	b=b6x28xHWixJGrM4i8hNUqQOxjkGvuYoAPOH0nVbWiFc+h1yI00xuRmmcAgrM/rmHen8c
	 BTJ4sYoZExZLVuDL5fq2J/qxoTT4WYgwNJXM4sELC+wfQNhr5K2CGZ0G5GkHsR6oHbjZM
	 4Tv2kg1t/RNbvviTuOEQdlmZU5y45hJkxQuAgv4LiQtZHWSn8eCP4bR7haFu4UYx56MDJ
	 7AqvyR779i6FELbYJbX0uHMDIV2y4NfYNZo8W68FUziYJb984J3aAM1PLaMJMcwUmgSgH
	 KTSmZOvLQbAXgTb3N7T9LcUh/jxgNWWVKsWp16OvHTgWvUzcdOs4/4d3I9JPdXA0bvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZvk6MLc;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9145606A320
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 01:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9145606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fZvk6MLc
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4dd5cb4f6so1589697b3.2
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 17:41:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797471672; x=1798076472; darn=vger.kernel.org;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9x4ltdbNWeLE3lGY3MdL7nA8LMejT/XlHHmDuhxf12I=;
        b=fZvk6MLcslJf5pjbPyzCi6qoWe3yEFDCO6adeLOstDM6/tSyExu5r+Uy8c7nuV3KR7
         eDo7dCJ7plvc2s/5EJ3xoniSwC9YpJwDv77Hh3JD4c6IeXpWn3qRvS1weLzzcZLMDWs7
         nynRy5PVjA9bcponwbFtZ0GTkpZhBguKKtaHbl0DyIuvQEalH7Z7+drYT1jd2nKsn10C
         Y9AOYclhXR5+WkAsu9hNrBTAmB9Aad/kd0TRqBhBii1MPJ0QeI6WIvKW0DLA8YawS4F7
         /a1vlppjV+vlLcvq99veM+bafZes5Yov75M/tJvK2f9cGWEUmftVeWOoawVZ8s/5ouIF
         gzSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797471672; x=1798076472;
        h=to:in-reply-to:cc:references:message-id:date:subject:mime-version
         :from:content-transfer-encoding:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=9x4ltdbNWeLE3lGY3MdL7nA8LMejT/XlHHmDuhxf12I=;
        b=icjGdHiCBvi2GX60mLrKEA39Us9Y3rUArbhxdEkxWwnW+fP0rWozKE/LFQNqqfRCVK
         qr3sF2/Od02MGBMOW05unNPGg/HACezE9w39iAzZ+AN0PhUFNc92hc5gMxXyxYwTAAHl
         vX6Y3RFLWxqVn9loCOZdKJA0Zp+y1ihQ3ff0GzdqKWU5L9N/JxDNtLEWswqxBjoQnYHh
         58UZwJteagqynxzhMNQJ8yxRgnZRTEyIgq9Wa+7r45OPzSRVcn/3mLpcVzXNNwm3W9HM
         B15sS5pEVqKIP+4GbX4XbNyYOYlxX9PVputU2n5RGnz59Me0wUiqpMfE+oLjInJv3Hcz
         MTTg==
X-Gm-Message-State: AB4q+uHQDhkQiHVKQDMV5lGYydCcnCaGwAzA7W0QS1NOBLtPXEffnFjT
	QZ1P/e6i4Ommtp/LkxoGE8coDjcEjxC/DxH5rYTwx7Lh7R783Mtihejy
X-Gm-Gg: AZFdTZcnGXEQTS3jfCiVnoGb7W16EcSrz+LlXvPNa0LFyUtlMM2NrvO7YRRbwY2ASsc
	ZhhV3K3fQQMK+zVbubrSlnhZtZEgKHQnFYP7pbN+Qef1UoM9AtcusdHZcWywHaxWUuws+XZWC6p
	wEvjR31TpoyG4a4hPut8ZlQdYHa3LAbIu7Nxe/3SGJ2gFtZ/ezU6bd1ZiZcJBIcM8zlgzKPQfli
	CDqRCW9Fv4bMAvQVqzzz17/ESsz5/hdFmFWOxZmvzA58qW30lvRUl7mYCQ837zpYFjI5K5gUp2G
	I/omiHlDYG/AOb2LLB9bbvRA7VaKIlgu72rXpkEPcLpGnSadT9jc1FIpnGJL92+Xfq1IOUsBoxC
	EK693afM9prAsS6rRUkH3MEcn5+eJ2GgsAjCbICYdxERgpYo9SZg5gyS7UVLJNTDWzAymH2Ykxz
	3DohMTY4jROanxkyd6DQCCUscAZSINYiDB1D0mzpJU4uc8BixDkMQTzcbt+A2lM2+jVfKpTZsZV
	Ncey/O4u7PhaCU3sjTW0WKc5RziB8g3zejcg+PQ8vxqu5WEgtKGLlY7gESRhPqixxW3jgxNBiCB
	Mtb4kaadPlbbBuK6trC99zSMeD0v5Bq7L2JZBaUW7RIesRSbIRAhWXwB9jzIZtcz8eM/MIW+RwA
	HbKqzTqOQPlqo0Q+gFkMJO5r/lGQNp8Ai0cz5MGxDkonDypqseH4giZZtszn3p0G4WpHBlnNq3l
	mgihpsT4XQGzQ6WUD58jm5eXg=
X-Received: by 2002:a05:690c:e144:b0:8b4:dba5:f12c with SMTP id 00721157ae682-8b7d89d2cddmr217467b3.28.1797471671757;
        Wed, 16 Dec 2026 17:41:11 -0800 (PST)
Received: from smtpclient.apple ([2605:a601:9d46:600:6489:4275:e41d:89c2])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b7a8356042sm32883897b3.5.2026.12.16.17.41.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 17:41:11 -0800 (PST)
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
Subject: Re: [PATCH] ident: add persistent identity mapping from remote URLs
Date: Wed, 16 Dec 2026 20:41:00 -0500
Message-Id: <4908B5D2-9394-473A-917A-42310CE0A7FF@gmail.com>
References: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
Cc: git@vger.kernel.org, Attilio Alessio <aattilio@ik.me>
In-Reply-To: <20261216-config-identity-mapping-v1-1-344f08425aff@ik.me>
To: Attilio Alessio <aattilio@ik.me>
X-Mailer: iPhone Mail (23H131)


> Le 16 d=C3=A9c. 2026 =C3=A0 11:20, Alessio Attilio <aattilio@ik.me> a =C3=A9=
crit :
>=20
> =EF=BB=BFDevelopers who contribute to projects with different identities
> (work, university, open source) currently have to configure
> user.email in every clone, because a single global setting cannot
> distinguish between contexts. Forgetting to do so before an initial
> commit silently attributes work to the wrong address, and keeping
> dozens of per-repository settings in sync is tedious.
>=20
> includeIf (gitdir:, hasconfig:remote.*.url:) can already select a
> user.email per repository, but only by shelling out to separate
> include files, and none of the existing conditions express "this
> repository belongs to project X" directly as an identity rule.
>=20
> Introduce an [identity "<url-pattern>"] section whose name and email
> variables provide a fallback identity for repositories with a
> matching remote URL:
>=20
>    [identity "git@github.com:uniparthenope/*"]
>        name =3D Alessio Attilio
>        email =3D alessio.attilio001@studenti.uniparthenope.it
>=20
> The pattern is matched against every remote.<name>.url with the same
> wildmatch globbing as includeIf.hasconfig:remote.*.url:. Rules match if
> at least one remote URL matches, so the outcome depends only on the
> order of the rules, never on the order in which remotes are configured;
> when several rules match, the last one wins per variable.

I=E2=80=99m not judging the overall idea either way, but up to here it seems=
 like
we could generalize away from just identities and make this an=20
includeIf criterion? There=E2=80=99s some precedent; could the remote URL
criterion be widened to accept patterns, or given a pattern-based
variant?

> The mapping is consulted
> only when no user.name/user.email (or author.*/committer.* form) is
> set at any configuration level, and only before Git would otherwise
> guess an identity from the username and hostname, so existing
> configurations keep their exact precedence: explicit config at any
> level beats the mapping, and environment variables still override
> everything. A matching rule counts as a configured identity, so it
> satisfies user.useConfigOnly without weakening it: repositories
> whose remotes match no rule keep failing exactly as before. The
> feature is free when unused: ident resolution checks one flag, and
> the repository's remotes are scanned at most once, only after at
> least one identity rule has been seen.

I think this would become moot in such a world ?

Regardless, I think this description is a bit bloated ;) we do not
expect new features to break old ones, especially when we are not
changing a default (=C2=AB existing configurations =C2=BB would be unaffecte=
d
by not using this at all=E2=80=A6). And nothing is free.=
