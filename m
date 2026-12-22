Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.233.34.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942250;
	b=Ty/TBKeGYSxMVVW8FRbxv5Y/7h+0f3sTEbdeX5J7IpLYgBiEUhy1PXLqQOjLRF59SUjl
	 j+1CbU0z/oRkeKEyvvLCOLs9YnRLdLW7BbWoXbU9x/1/8Z9FXRsmkkhX7xeqKUPCosPEV
	 H9x3KXDa7J5Q1vdgNcDXj8PQHnjjrdZa7AE+VTCuMnYTaAOjCSlTi8PIxjsMsj04fx9t5
	 2hhKmOMLbGOzBdpeVmz74jK+OIJJKcNOXvnxRvPplIeprF8ZkvMKw6V4FKd839dgDV3q1
	 XqSGl9iHwFjLPn2IBx7fXy6Wdn3dNByZwP9tBUdsRAtGtraTvI6ST4wc72mRTpnVzJQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:X-CM-Envelope:
	 X-Soverin-Id:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Spampanel-Class;
	bh=46anDKlIF1haAuz7leSVoANc60EyRmyUxqftZTaVQss=;
	b=gFl+7P+Hac6kwj2XknNCALCS2YPm1UriqzAIYPgEgRQrfFkCQXQ4s2KJ7Uk0Q4/DOp2W
	 ABKpzd43+RatUkae2hiik4pFeeJTHAv/Q/m/RUHNfrOApVmSAHqihq0+hQvXaQ+V2fVgB
	 s6HerTIueuBzkT8JSCOF8QnlT6xYsRobXs+fagtihQ5mLuUckIbLQN07ViDq58K2fuHRS
	 JU//aYIxeXzJs9JbvH3MqgG2KyE9pirGF/gV3+e3TVNU14Tecqhejy3MEiT8xBP2ehMGh
	 NQXpGRKCBZhJkK+RzgrF/gFBkSXMX5rS2eGbzIzeNskxvG4xpPXv5jlocrR7ZQL4ccw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nayak.im;
	spf=pass smtp.mailfrom=nayak.im;
	dkim=pass header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=DPWRarSv;
	arc=none smtp.remote-ip=185.233.34.146
Received: from outbound.soverin.net (outbound.soverin.net [185.233.34.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A75B9606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 12:24:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A75B9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nayak.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=nayak.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=nayak.im header.i=@nayak.im header.a=rsa-sha256 header.s=soverin1 header.b=DPWRarSv
Received: from smtp.soverin.net (c02cst-smtp-sov01.int.sover.in [10.102.10.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519)
	(No client certificate requested)
	by outbound.soverin.net (Postfix) with ESMTPS id 4jtvSL03xbz1JPx
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 12:24:02 +0000 (UTC)
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 4jtvSK50wxz18x9;
	Tue, 22 Dec 2026 12:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nayak.im; s=soverin1;
	t=1797942241;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=46anDKlIF1haAuz7leSVoANc60EyRmyUxqftZTaVQss=;
	b=DPWRarSvE+k2uqYcydLQVpMfDPIaIzj/ZExxvExO6U/wzy+vQX8SyOOWr6tIyYFZWlAJDO
	+FvWn/Fksxfz+H9X5mFqLgyx50rRMhw2VgP+RoLG7VSyNkOdwEdSFctD+kVrFZIGWI3pJt
	BrPpZ/BqSH6smcr6Ck7xC6jvIgnaGdOhJybkoZclPOumhfiPVPq0iZ0nNtdv2xAEPDeJsf
	gMfm75gziMTlvwYz/5YQIQij5BSgrtOYhRMLH8lgjeq2p/gWDyQ6GtlsyARVZxrlQgfQQ0
	qUs4XzMP1kYjXFcyTfGd5r3JXYWb5Yw79IzMrFCN+UIV1NkmDW6mOEUqdDnpFg==
X-CM-Envelope: MS4xfJutWwapAcvnExJSNIoeX+RVhxqMs83pqh9FHKYOmL2LeTjaHFWUwGHt6Ei9DAYEei2L388zQpfUZqZeOZx+Ih68ioIA3L8A2HHXXbz5HMnA3CZs0B3p J0+E7MJSFbyGP3tXz2dSWD46g7qg4x8Og3Nbb1cvdS8ieBopDQYS5+yd9/thXBAIPMTUcJlZOOGgsBhUmQeTWYRROXb9rAwzYJkMW6o8vdAmoAkpTphSJP22 Fq+iYoxIn69MCpXj+eGLepWGV1xCeQuyGHh1+Ozi2e4=
X-Soverin-Id: 01a29db5-66e8-7f37-944e-d98b6cb6c58d
Received: from smtp.soverin.net (smtp.soverin.net [10.102.10.155]) by soverin.net (Postfix) with ESMTPSA id 145CD1800030;
	Tue, 22 Dec 2026 13:24:01 +0100 (CET)
From: Karthik Nayak <karthik@nayak.im>
To: Patrick Steinhardt <ps@pks.im>, git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>,
 Theodore Tso <tytso@mit.edu>
Subject: Re: [PATCH v2 1/2] SubmittingPatches: simplify guidance on
 recommended use of AI
In-Reply-To: <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
References: <20261221-pks-agents-file-v2-0-b8ad8c767ff9@pks.im>
 <20261221-pks-agents-file-v2-1-b8ad8c767ff9@pks.im>
Date: Tue, 22 Dec 2026 13:24:00 +0100
Message-ID: <87jyl1h5b3.fsf@nayak.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Spampanel-Class: ham

Patrick Steinhardt <ps@pks.im> writes:

> diff --git a/Documentation/SubmittingPatches b/Documentation/SubmittingPa=
tches
> index 3238a339320..f30a01dcde8 100644
> --- a/Documentation/SubmittingPatches
> +++ b/Documentation/SubmittingPatches
> @@ -600,10 +600,8 @@ We strongly recommend using AI tools carefully and r=
esponsibly.
>  Contributors would often benefit more from AI by using it to guide and
>  help them step by step towards producing a solution by themselves
>  rather than by asking for a full solution that they would then mostly
> -copy-paste. They can also use AI to help with debugging, or with
> -checking for obvious mistakes, things that can be improved, things
> -that don=E2=80=99t match our style, guidelines or our feedback, before s=
ending
> -it to us.
> +copy-paste. They can also use AI to help with debugging or reviewing
> +their own patch series before submitting them to the mailing list.
>=20=20

This reads much better. Thanks
