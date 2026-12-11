Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797002305;
	b=m0uOuvusORIsHiCdshPL5PbdRNTfrOwEJctpFSQF87KI+hccdG/L17l1k6btoxyn/FMr
	 9i9dbPrWPpwgsr7bqDxnMyBrlZ8bTsHkVDnXI/vcvEbhYE+5Qn5TpMeN7NY44Tv1mKlje
	 dDmYL/IBe84MUzlDY6Tckt0GIodBn0aAhYOOSvY5BV75m/eWIE14T7ZB/3iL7j7pLA6kR
	 RTDZzsxe3UWa2IGbk85LkomXXOtcelTZs32C8OMiOaP0FahKwrhXqLScUabgBuZyq3pfL
	 MjVgyOR6kkZkc3TEr2TN3IR+eNQwJa5IHOll8s92dzwreat366E/1E0uh87lhcuPh1A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797002305;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=zPyzKyB9yNu8+M/v6OJ8qHMZaDo/l58Fi75jo3YIX60=;
	b=N9+CTJ/le6yKRzJHJe8/cQ7SaCXbmAKjNQISw0N0ijjqqw0oklsypRzkvqywPmaWQNfa
	 hd5NmN5TroipxX0IrUMbAr8pnPgwFpinX55XYT6vOUY9X8UInIRvYTN+4kHJca+ZHBYu4
	 BPN680n/2ARFwhaMLuvQkR4NP7FRWeAUXinZw1ZtwxDqScvfd9dmE8n5o9gstOJLuP2eM
	 MVcJ8F3r+Ttef3cC5ghd3fw0V2+a5n/mwQ76ykHdINt3AY+mmvTzMlwzbwLJf4H3dAXMB
	 emBOKSdPwSdAk+hOKds1LsPxcRlB3YTpAoMRIX1Sp795R3+uDlrrvQVEx2KbEWlGqUg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxe0ecui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ECF606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 15:18:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21ECF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Xxe0ecui
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5d5fdefe2so1601185c88.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:18:24 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797002304; cv=none;
        d=google.com; s=arc-20260327;
        b=s7sdKh338AOa7Pox/tPagX+YI5aQC+5JvyZ8u4waryTjgjYKxyjiKrESzMiZI05rOg
         bXV6Eoplnb5A249d7fc09Grh0Lx0QvkXr4tKkQ2qA6Uurom72XCXp9PWA5Ysz4KfLTE0
         RoHTQuibJ3TqIQPHJCyjBb09i7OH6krocdvxFvNI7SeJVQvn3DXM0OMO+7CUGjhjQSRl
         YoYGMxk41iU3+K+GxqXmZ+bLeR5AFbotPPuJY9AV4RV4yPD4XExPVP6r2/Q/z/tO9F1e
         T9VIrSTZ3zZH5v/u2eZd+ngT0mExEkksL34ffrt6oQKN+qb8Msl1iV6RYmp3Y5riNd4P
         xhxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=zPyzKyB9yNu8+M/v6OJ8qHMZaDo/l58Fi75jo3YIX60=;
        fh=33Fr157fyZj2ClTLerGSapdtkNHKjdshSc63aSbQCQg=;
        b=g57frMU+C0SIF3LqzHa9tUphpwabB8iSsUXrYs5PqNoWypei1pIsrmmFaZkNnKSOE1
         AVF5k6UmCYnQcFpqC2/u3wYyVGm9IJAVknmIvYdUi464owg+rVZ1w6WIDNIVtpJyg6T4
         9l5/3FO/1Wh2zpnJaEuRBZC3ixgTjEw7qpWE2boW4dtscTPs2TX5df0kcX8JmlFkR2yr
         MFJtdI8KuhoimhSFXlKWc6zxNAD4YqcncYhiS9pDuVs/KnUg4pKT6VjCVkWu1UfPe1n7
         EDR4G1gMbzfxuHmLlbupwxoA1Ge3M0yi4LnMPg5dOqXGPXh6j4lLenZIKBz/JC6/bU8V
         WzfQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797002304; x=1797607104; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=zPyzKyB9yNu8+M/v6OJ8qHMZaDo/l58Fi75jo3YIX60=;
        b=Xxe0ecuiISTrlZ8mJYOBg7NueLGiSfoQ7h8Gpyz0aSN1bPcrrGfVFJFMH7y/wA5JcS
         mj3zJV7qPQI5tuqbIFBoyjTIvs+61dVMWd3uuQ+tThQ0TS3Y1pUaf9sv6fgNQ/nTwK1k
         T/YIsS5WAby8BkuADRl5Q4lAkyiiwczfBSzJ2tWLlzB47qY3RY+7kg47jj9FpcXCaiT+
         QjqghqFz9XXZah2TDD6RXi1z5YclWUx/w1ZBF9Ku5oz6Du4XUSGIQzL5wfVVuY7YM/Gb
         Pxuvgx/iv5QunnWK6Z/eE/OrXLm59FjvaFkkjIMseFILoiCWaWst3pg9DsJQlX4TBwPD
         YPbg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797002304; x=1797607104;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zPyzKyB9yNu8+M/v6OJ8qHMZaDo/l58Fi75jo3YIX60=;
        b=shoLVU991CQwjIfwj0BZplYCIWUCbupzCtRU1LjnygogknUSwjCC9vqn1GAmu8tTSl
         GJFmeb36vqF9sfr+YxRmqOQKkW0PaItIKlCILtKC2crDZtHrK+aS1ieg5n5rxiXql53C
         W9h58zvP8mdQbSbtsv7+EdSTeG/BCvy7sBeJL2ckSVpGUjEP3s8htkuIhQ8JeD+QIDra
         nun72wpYE3UOE1C+7lBzh8KfaHumA278EFZ5ZZRn/JhXnClnbR/6wybriBHSnV2Z3wER
         yzS16AnJJ1NZTIXP+9LWLkKL0Xfo50uQpIPIO64fLsuFIEnyIiuAnY4nwN6H+hlxVp9w
         b0EQ==
X-Gm-Message-State: APuU4Z/wR/3EK4piA0Juxomdo0AaHNiPSueHyilXFZNxweF0WbYwDxh7
	HR9UXWRzSO382fEhSuLnSF/HTGAoaHDc5ixDN1Y4dYoxRdMRbrRLj4IXAxmg8mxaOxOHfFCO4Jl
	c4mr/AZTzSpMXxgpR7dbtE/LhVg9F+X6txf0D
X-Gm-Gg: AZFdTZc0I8NVPJEj3JSgpS1NjfUqHTZ2u3RPoDm4JpyI5nq7nCpMlW7dm7B9SOmQwo9
	5wBHaAa2skuuFT2uMBIPfFxQtur+o0CQQsxiBGEVSRwjbfj7q+3SkZ0GdJ/EyD3bw/hGZEuIEZH
	AGaSa1TkvE2Krqr1QRJvSQ9gBjqZQh2EomyZ8/jg1YaWRCvE+Xpa+fgfLaKEpviiRRU/0gXLISm
	iNIzgdtHGq4dO1eXPEdKmItnnBLIBxpfFs7nwYICuyXQQfa2q6pWT/QzizHeZdxhyg2G8A/VDjp
	P5HVVA1AAQpNtDszfTMh0wk/KturCYqP1K4aRGzisHKT1y/+CfwzfMtkUIyyCOmoi1KgnB+Vc5m
	bigVD7QGti0nSQsU3n/xRDMjm0topJ5T6UutK6aXil0h4I8kAqubPCpcVeuySI+TvNjNiLK4wqt
	9aoJdu5WnGTNnpUQZ5XF1bkw2sIKaB9zMUL+sNap4i4NVbhE0ZWKaLW9BLQjh4zOIRhP5FyMboH
	t+OlRtm5lfMVUPtP9D6rmhL
X-Received: by 2002:a05:701a:6990:20b0:1b6:1efc:9832 with SMTP id
 a92af1059eb24-1b61efca615mr18394c88.12.1797002304128; Fri, 11 Dec 2026
 07:18:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023072559.3204273-1-christian.couder@gmail.com>
 <20261023072559.3204273-2-christian.couder@gmail.com> <axasnsbI4VTr2iGc@pks.im>
In-Reply-To: <axasnsbI4VTr2iGc@pks.im>
From: Christian Couder <christian.couder@gmail.com>
Date: Fri, 11 Dec 2026 16:18:12 +0100
X-Gm-Features: Aa3M54qF2o7HSlGL36k4kZmFgVHVu4g9tEPXIdlBPgqecpJrvrwYQM8IG5zrBlg
Message-ID: <CAP8UFD1btjxGoc2+Eb7WEXhTDqkxuATVNYKgD_nWQ5APMLM+jg@mail.gmail.com>
Subject: Re: [PATCH v2 01/13] loose: allow looking up in object map with source
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Elijah Newren <newren@gmail.com>, 
	Jeff King <peff@peff.net>, Johannes Schindelin <Johannes.Schindelin@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:55=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:

> I feel like this subsystem here is quite weird overall, in that it is a
> weird mixture of stuff reaching into the backend and stuff that operates
> on the map directly. I wonder though whether it'd make sense to have it
> become more of a standalone thing, where we rather expose functions that
> work on a `struct loose_object_map` rather than requiring a loose source
> as input?
>
> So instead of making the first parameter a `struct odb_source_loose`,
> shouldn't we instead make it a `struct loose_object_map`? That feels
> like a much better direction to go into for proper encapsulation.

At the end of the v3 I just sent, `struct odb_source_loose` has been
completely removed from "loose.{c,h}", and "object-file.h", "odb.h"
and "odb/source-files.h" are not included anymore from "loose.c".

Thanks for your review.
