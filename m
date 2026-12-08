Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796716304;
	b=rpQrZpyPRUIwtWgzow0LffYyKSopXHMHOVo8ceZbrPyQoHM0BggDHBvj2bERCHWfEfQ8
	 rNjcqUM4DlgFaGVzrsX9VArINpQIxk56JmVypR8Kh68PzrJF+7/gR2chquC4XYhMMIBZY
	 Nr9aEKYoU7ZfyTMO0OXMVQVqCqjeZWyaNWMDpwoJEcfKNrVKfi88LIXzZRHfDJNPoOrZA
	 AvzXE3VtScKHfNArXSLIxYbPLER6Fz1nppPD2vtNfMfmP/jB0zE8+jWLTgcOZ5kyXMwb1
	 N4vF9QbicLotcnCJUMQoujAsnaFpY/Dm5A/VwTJGZ8wW2FfvqHC9I2UTG4dNbc8dDrw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796716304;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=qz/lYyqEJexkrG/KWLwbzUrL7c+F6lAgVOdpXDOlesg=;
	b=u6Z/+fqns/hSWkvzKuynrlxnw6lrk4CZYD3YyaSF3FaMA6DMhaD4FN38AK3poo7x04ip
	 ZEVGwg8Hro1Fb9Vl1l6e1xG/qcDxReovkZrs8ECh7qyKGU4/hNjFhakBDY1rEhlr923S+
	 O+GWsD4740Fh9jLYpCxh/7SFiR2/aMY4DCFsSGfw9hGZe+l14mzpFEPhAiAdsomPaQ8Z9
	 rGmfg7Zd4x9EveQy75rdqBtrEpDDkkqfcbTPI9ytPtqxslSbyXLUMjU2YWD8vrxaUIh53
	 3sGBpXi3hZLAEOHJM1U6hUl2oejo4I+NxQS9GKaaF429i/JBV/sl15iqYVh5hje1CvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9K+P7Ui;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C74606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 07:51:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8C74606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=M9K+P7Ui
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1b59dfe466bso4867869c88.1
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 23:51:43 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796716303; cv=none;
        d=google.com; s=arc-20260327;
        b=ZN7Z6uag8LoRjx7LIT+oSKArIoowRB2u00cPi6enHXcr3JoACUSDKMQS0S1Nuc7JNd
         bSTL+kudKJui/eDSxtULxZP0520xcF3x1GkZaicIwE7QgDj5M32qr8qrtU7MNPHP2qkR
         SVZXdUoIFtEksIrLaCiKl+apRLLUEbo5h+NK29+RANhxIytPSFk9SBHktn0GVTwkAeJr
         GwvTbfZqhyCWMz+d/h7qtIuPrVUt1uEV0Ef7a5LHKYW3w5sj0SAab5Kem4hTMB017LTR
         KuuVgiZUfDiFRPTsbXw20IlxKLGno2++6S2zeF23v9kzwg0OW1HTd3dUZcHSFUQfxQbN
         uAOA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=qz/lYyqEJexkrG/KWLwbzUrL7c+F6lAgVOdpXDOlesg=;
        fh=+Qw8K0JO32Dtg+mwna6IekA0aOodnh0TOS+5Gig88rY=;
        b=JCxNZTE286kdA2xKIN3K7p9rLA5tGmiV1OREhyBZQjq49tBfYmFggm+M0QYr/kl+Pv
         itZounLUdHRfmPAb/ELiZsL9OK3oHBfuTdnpxD9DcJxKhT3H+e7r98O6CdRReQs7G/2E
         j17RADx8FutxDGLFuPxMM/AAAKqEtTCXnfhq4r05erZoHZIxCZl/2ApZWqltH5S+zg5L
         znyVlars7Q/g6hutbGa8XcCrU4Piok/12rrfaypatI6lecCl21rBAA7tiw/z3M0FAybZ
         CEOxuOf644Ro2U6tIX4DJsg6iYa99iZs6ZVLlZ+2+xL//dcBafucTi29v99+1ck8GIrh
         Sj4Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796716303; x=1797321103; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=qz/lYyqEJexkrG/KWLwbzUrL7c+F6lAgVOdpXDOlesg=;
        b=M9K+P7UipnZBYS/GQG29fKqujLYY9da+GorqUGvqPvLlzYGIgD24385bPsiQTkvvkI
         JzC03cDP4259Pqr35mjXj9ycFOCMZFlk4cLXeuH0ttJY6q2NGJSSHXinaFKocSTm7KKk
         Px7OtdO2IrCv2korQomSb4hLcwfF4f88pD+x5HyyZTgo/fp7nAYzrKpA1ES/KHyNbh2V
         KLtPuko3x2C8GGapglCPJLdkVICs5gc5l/PJEKqThxpnNsPHGoXRxX+NbUQoqaZR2AtC
         APgO8P1j98jSrRS9lJQWZ/V/6ImfK1bqzEhRg2dvQcGkTphU9kIIAty7d6XQR8bQ4Sxz
         lxJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796716303; x=1797321103;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qz/lYyqEJexkrG/KWLwbzUrL7c+F6lAgVOdpXDOlesg=;
        b=StMo1h4Ce3c/yxIEsKzl1AwtvGLgiQWi/1yrs/nrdAGX+XUoee6onqFBA0qag8zC+g
         5nmDkkVDCZ57eDFTfzgdJ5oUdHL/9RU5vdkJ/MBkdON6aCckbe2d9WnCMFsfpDyA5lsQ
         9mejmENynTKjcz/QUdkroSpP8TSQUZHrhkvNRl7O92R93Inmp6qq8xt/4FHgGlklM3Vp
         FUkKo4nj7iobx1u3e4bndmwBPJeNsVyOGAQZE3lJXdykuzt3nr5g9y6wQVVDL2feLUYu
         Xhhl78UNmZkke03m9DQKJjh8KhBizCnIK5G/GSHqLulhJrLfMsP0DPfdD2JaXqI4fCnA
         XaaQ==
X-Gm-Message-State: APuU4Z+7XD78/v8A2D5M/LeOldEEGjU5QxbcpRzVQN7sUH7IHv6rlGoM
	+evwoxpaz0ho6MoTf+XX6zf+CfeJZyLtDoOJCTcIxeX4mtgX+t586Ne97zAilkiXGMLpakfRijT
	wp/gUAmhQQeL6CI5sk3Z9Y1npuzQWdOI=
X-Gm-Gg: AZFdTZdxD6skKhf2JuQtLIvbp54pg6FszjZ7YM+9paoP7iQohfx1mZFKfGiG04q6RzY
	2VB2DoW9TZ/JxYFGI7ib8kZe1SPOpT/FRi23MLXMWeiQU3VtMSJImtTo8DyD2Hd90dCYPAVvpIg
	wegXBBntmShbZ9C9q0ECo6ihynD7lbdvIE2apq269xqRPdAvQknWA50iL2R1XEWt70RY5u90ZJY
	3IxBmzriqtB3zsWlqCaVoTt/kHh4WN9tL1j8hewPp6xOKSXhW2GCsx5V3uAFJ+Hka7vI3Hi2fkS
	tkZ4vGvn5gNYlXdxuCtGea+nRmc1uFjT7zsIxfEXNHJdh7wF26jeVDeo2KKeGbacPEXsBHh0gAz
	ZVxe1DfQnNhDA/B1Qtqz0DZ3QUtGxkpMAamKI82QY/i720YhhVM4iHQKsisqAQ1SIQRTzRFLneY
	LTnTtV5vT18XOVisPLMTpyac2zHJHp7aMkMGFflAzoMIDIGm+w6RW3XMTVo01uIOQbZcjbgO2ik
	lJx1gNINidPf/veu9AnOaQI8fwIZKfVx3lUWz+OPCCm7w==
X-Received: by 2002:a05:701b:2313:b0:1b5:2988:eba7 with SMTP id
 a92af1059eb24-1b5d7125d78mr12514150c88.41.1796716302723; Mon, 07 Dec 2026
 23:51:42 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261023072559.3204273-1-christian.couder@gmail.com> <axatAdGryUS7attp@pks.im>
In-Reply-To: <axatAdGryUS7attp@pks.im>
From: Christian Couder <christian.couder@gmail.com>
Date: Tue, 8 Dec 2026 08:51:30 +0100
X-Gm-Features: Aa3M54rJf72ALEg8ceciTMp2klBlywrDTzBBzPq_TuiZhQkNdrHdUjU4qYlX8d0
Message-ID: <CAP8UFD264=XAq4ev9T152HO7UBnshdAzvT_GZynfc=AEUCHvYw@mail.gmail.com>
Subject: Re: [PATCH v2 00/13] SHA-1/SHA-256 interoperability, part 3: pack
 index v3
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>, 
	"brian m . carlson" <sandals@crustytoothpaste.net>, Elijah Newren <newren@gmail.com>, 
	Jeff King <peff@peff.net>, Johannes Schindelin <Johannes.Schindelin@gmx.de>, 
	"D. Ben Knoble" <ben.knoble@gmail.com>, Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:56=E2=80=AFPM Patrick Steinhardt <ps@pks.im> wrote=
:

> One suggestion from my side: this patch series is rather large and adds
> a lot of intricate logic. Would it maybe make sense to split it up into
> two parts:
>
>   - The first part would essentially wire up all the logic to allow
>     reading mapped object hashes on the ODB layer. It would only
>     refactor and wire up the loose object map and skip the logic to read
>     and write the new packfile index format.
>
>   - The second part would then wire up the new packfile index format.
>
> That might facilitate more review feedback, as it now becomes a lot
> easier to review this patch series.

Thanks all for the reviews. I have started preparing a v3 according to them=
.

I agree to split the series in two parts as suggested. I will also
make functions take a `struct loose_object_map` instead of a `struct
odb_source_loose` where it makes sense.
