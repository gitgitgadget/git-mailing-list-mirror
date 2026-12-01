Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796143144;
	b=bsyzVwKa/Hj+oThl/MYZM6nBYGz4NeuRgUowy/jqlgItpaltq2CZyq2dwJDnQBCeTrbT
	 RoJUX5grZqGAZScphETegS0h5Nc8mudrcO3UyYfWhvHRUMtaCkjFM/OCpkoBOlTKHgYQs
	 6v2EAGSV//GD45fFfsMVDX0no1kIHRhNXhYBGSHUEzR5IIITCdLQY2RhHIhEVRj9nX9tz
	 909ze/qxaa3r7DmP5qqLLmyiUAILZVT2ynnyXepwrhrFEyeI19R88wCE0+bdcZtS8KCNo
	 Ph2OABTPpHpD+bqK6aeeKHgaz5HIyMb4Buako8hMrtwslrcBdXqbsylWkgJx166k3Jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796143144;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=lOXVTW0Hs4pUR+mYzIyVQ3pfSI84ssKQp7iZnvfddgc=;
	b=WlXOI+eiXF18QAkkpk8S4AurcaFw93XW+eLraLfw6GtDp09Spdz4sXSjbFUjfPIiKsjF
	 UB2n0OQWRgYW2+b6j5OdjS7sXOd4nmwjHKVwTRXAKshfulRwaaqsMWBuDLA0vKDVZQOU4
	 GZOTeHGol48kmsnR0YoEg5J0iQQj53Q5Ax5IuBbPOnXbJ3gbMyDGy4vkEYXR+vjnDc50X
	 Ju/EJFYJTN/gICDNt7OLrC/GCbY4eL7tMYBBl3iEwtB3N03GnC8rwxRpLEbkUqZlA0aET
	 gkoMM5XC06qtdsAAoIMh6v9gIBD/87m29f89dvPY/q11C+EH6Q+J8+B76OJBziNjfFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeKw0mUA;
	arc=none smtp.remote-ip=209.85.160.51
Received: from mail-oa1-f51.google.com (mail-oa1-f51.google.com [209.85.160.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294DC606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 16:39:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 294DC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yeKw0mUA
Received: by mail-oa1-f51.google.com with SMTP id 586e51a60fabf-4bd734cf350so6952037fac.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 08:39:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796143143; x=1796747943; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lOXVTW0Hs4pUR+mYzIyVQ3pfSI84ssKQp7iZnvfddgc=;
        b=yeKw0mUANAAic/kqLhmfDhZW6e5CwspQoJV/nfGswMNEbowCezMiKrzeRaS0um6KY9
         BmV0DRHTP5Ms/tKNT1iZJDpGO1QKZQX6Cg+mhX842AjlvlyDfNOEFNfAgw1p5mAKoEFF
         +NLqDDX64jw35eIWM8sXaxOH+COg8z8RDNDjmNHGKi3genL/ppJlGW02476lKWjSX8zR
         8r4lV6aG8L4kHsYpRrP93Vb0BmK0qwL6ndzMKGirCY5hkDNpNEAs9OaFpwYU4Y2N7RD3
         84Q5nI2CZlqGfRGJYCozXuNhBy51/zaU4AmnhxbpBQZRYIa4lk4ISGfLZY548pCV5gIO
         u9bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796143143; x=1796747943;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lOXVTW0Hs4pUR+mYzIyVQ3pfSI84ssKQp7iZnvfddgc=;
        b=CoEiJrfVr50wa1OQGvXI58YVDDpJRMpgyn8aINABsPMv7q18bVrkaSksFVWl/PeIvZ
         lMp8K/bsIgcSWmL/4QjHS4tfGOAAUG1SMeOM1hasiqlH+zaKhZe0Ilxzn68ueRW/bhAQ
         6TXn2cXVVNyr9Iaiazss5Qz7tZsa9TGiWF8QqucPZckJ7GNHHwQIvTdhH3ZVJ2RCBiag
         UDflkEiLIF7UreVtcKLI9+6uuZO2M69qgD22ALb5TLbqvzgqZLy+yjEN8G+x/AycTWgU
         2Wly/ml2qIVU3k4qMMe6LkDdDGC0AvAxd4u51nQxeJXEc7Bst62kl32BDKdCZPSuN6Y3
         0sYg==
X-Gm-Message-State: APuU4Z89nw1m84rSkzJfg80w9e0Xq8gYLKh+/u7Sdc0jx73dhUUYa7zI
	PXJy3OECDj8jvnqsHP+tCEwZCI9auRPtyS2ec5AYD2z8XvBsyKam8ZFr6xtGLQ==
X-Gm-Gg: AZFdTZe5OkMZhXPYPfuv7L+6T/hFirDUU7l2/6dqstiato9pJgfv9TBNOjNljVwviFN
	hS6bon9RgUBzU+LN2xo8rZgyNLK8ZbLBgpVWTSEw/tCXGNMItdF6v8elBgpLKQgraRU4c/MxjXf
	H51XPwVGScRWQL+HoTC5m1c/SJ9yStKv+NVg+emuQJ+8EkiU0u/PTMI+G6dy1ldqlKN0axpXc1v
	vyIDxnUStSBXd20sq38opHJF9Jy8ANTheQlpBx6QwpCrxzSwE2ZB1Tf5PATu/CKpnyppNHUxHRN
	hAmweRTnW0gXelmXbsv1wJdRdG4kuXecqD00OJ2JaUzbq5z7H+vPTFhlwgCQwZX7qZeGg5G8W4a
	gvwoWblR1iFgrJ2Ksp8nh2udGeo8alVmPsDjymYF30CTZDE6Te5wPdUflEqgAl7Sde070cfCcZb
	TIlKOtXWL7cufemjMfIaSKapfVPolgqBIjAPza8ZyZEwmfi6M33/0wxrqIxbdCt5DBKbAIM6szK
	cty+mu5jNKpaHFBntFM0+24JuYkN6Ghhl8d5spyz8Ig8/bPOF4WRKv5WPDCwemeBCoTgIZGdoJb
	LvmfgQ0FLy9TrUZzp1oRXWIWhcVPp0vElt0cKIntmxdfElta27tO
X-Received: by 2002:a05:6808:3193:b0:4dd:18c7:544d with SMTP id 5614622812f47-57a0ae276b6mr42463501b6e.31.1796143143076;
        Tue, 01 Dec 2026 08:39:03 -0800 (PST)
Received: from localhost ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc60891cf6sm35072124fac.13.2026.12.01.08.39.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 08:39:02 -0800 (PST)
Date: Tue, 1 Dec 2026 10:39:00 -0600
From: Justin Tobler <jltobler@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 1/5] builtin/multi-pack-index: resolve default object
 directory lazily
Message-ID: <aw73WMyW-Ri79rWU@denethor>
References: <cover.1796075503.git.jltobler@gmail.com>
 <c381afb0da593080ae8fc96a6187b579da829658.1796075503.git.jltobler@gmail.com>
 <aw6oO92LKQJM9TwS@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw6oO92LKQJM9TwS@pks.im>

On 26/12/01 11:58AM, Patrick Steinhardt wrote:
> On Mon, Nov 30, 2026 at 03:54:57PM -0600, Justin Tobler wrote:
> > diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> > index c48212290cf8..1a27d523c7ab 100644
> > --- a/builtin/multi-pack-index.c
> > +++ b/builtin/multi-pack-index.c
> > @@ -80,7 +80,7 @@ static int parse_object_dir(const struct option *opt, const char *arg,
> >  	char **value = opt->value;
> >  	free(*value);
> >  	if (unset)
> > -		*value = xstrdup(the_repository->objects->source->path);
> > +		*value = NULL;
> >  	else
> >  		*value = real_pathdup(arg, 1);
> >  	return 0;
> 
> Makes me wonder whether we could avoid allocating the value altogether
> and just assign the static string?

Ya, now that the option value is only set here, it should be fine to
stop allocating the string. Will update in the next version.

-Justin
