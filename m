Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728655;
	b=ykHS1FGS/rS31UgQOBiWvWfno15d6lFfZMXAUliJWFQsZCFxvBxnqOEY9zUh8Nqc97YU
	 RF4I4FGaUeHh5AiTwhP8E/SMr5uEXISGabat/1+qscGKXXa0oVxd7WE4I1XiaXs+432l5
	 n6lNM9PdYMDa0dsX+XjdrYbIMWkhH4giJJPokATUv/Hy82legxURkdpn7DQgdi5P7DGsz
	 DvygIc7oi1eRtu2mFKCWdtacBPIwJ6T3l5ZmoXzrDBqYPyaU3+XUzO+Ahw9FawhMoMNu+
	 QCM4FinmdPqpwDsjCMJyX3BIPv891cSq3VDsZ5iksofRqd8CWOxmLL10iG/d0Lej+Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728655;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lxRusyWENfEc7CIxvSLKkmOvOvVlI3buv1ICM+l2w/U=;
	b=jcR3kwchEHuusKt3di83t+VJJlqXB2A/eqxf4ujTDHbH4ouZR0EgKJUVQtdiXISkakdg
	 ytgE4FO0Vx7qW37ojy4GKr5rE+zWKTQbsTS9R5EtVfSNEPCC44oS6ufdH1GKOe5LVu2gM
	 XcH9Qe+9jAZFJ8/mhD7rvodL52CvVnHTOq25HtZHdNux5rcQ2QlL4ffX2Dcbf+ipi4MEw
	 AJSIaLZOMtLZlxqK23IOhtnSYG1avb1hizSniHsQtD6sqkC61YU6kmmq5YsBLLICy/gZt
	 OtHABNOA2TpaNSK8k+dW/OaTqTMvGh46tqHxbaMz6byU8QIdCT8AvWpnH7VyAyqV1EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5LNFaD7;
	arc=none smtp.remote-ip=209.85.128.48
Received: from mail-wm1-f48.google.com (mail-wm1-f48.google.com [209.85.128.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EDE1606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 14:50:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EDE1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l5LNFaD7
Received: by mail-wm1-f48.google.com with SMTP id 5b1f17b1804b1-4bcb9d0f8c0so58502875e9.0
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 06:50:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798728653; x=1799333453; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lxRusyWENfEc7CIxvSLKkmOvOvVlI3buv1ICM+l2w/U=;
        b=l5LNFaD7R4nhV+mvs4kJJnB5ZgJWiWeK8jqidypr8bHzRIw5G0DtUzCQz4y0kKpLoj
         9hT1VwBqGSiCZzNv73nlE2NDiHiQPD1lUde07RwqX0vr2Rc77ZpxT3Sp3VhPhdm6SHx8
         Xdvjf2xZvVYdiH4h3OxXwpOKolCn3+EJQ8t8HRQmrSw756wCojKZpkGNRqecwqJ0sAf3
         13WzDIjiBp48Ss6QdXtZh4J8WGQiBVYbWSL/cXgD0gPSvDhhqfpNZ5p5ggItPYmtM4eH
         7hj6Q8qvaBxZ3pvzFy9GtS9mwFzRzkWjvgVhYSOM7O2QUzoybzj2bMRN7DJaDE0oO4Up
         J4NA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728653; x=1799333453;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lxRusyWENfEc7CIxvSLKkmOvOvVlI3buv1ICM+l2w/U=;
        b=s55dHTr7Q3+6XZWH+fzkp5XOAqvjRPP4BllusFNqn5IwLHAihwZX1jUQNdF4TseFq/
         8wJkcf1KSqEhwP9/6QJigJzqCRCzsW9ystZWxuIAos5aqYFLCCSIV8c+tS8o4IwiHBh4
         bF9J69gZQvzmcRHFCENtDYlYppWZ9vMwOL8XBz53bgBxRjOPqE75OL6NeY/2w0Y/Zp0V
         Vc+C98h/c62x4vP3Q9/bZqAZIRo7w8iGofQ1OOl+2DmgS6ldR4KdLoc/hVHBfOLq8ykx
         h5cv/kaOvJwF8eD2jJ2TbxRBWZLyaC1aIopZIusuhzwbFp1nmsVRxMFbMB6J5WRexk80
         M+vw==
X-Gm-Message-State: AB4q+uH8Ivb/xJcMkONy1grPiozuQGYxZ/Nm7OHZRwz2cLAEhnyAe64G
	angdji1x1G4+dDcTaZH4jN70KghWFPCnNvM087sD6jPzl+moJ4LFYjsO
X-Gm-Gg: AZFdTZfmXMTyM31mKCemK7++6lla6zxm91JBUjn91HigcSTVuaZ1tZwnymABCZFlPAv
	ZsukfAIBo2vtN2RTs3Yj4sqJGEBzmA7IWJMVvxvLItBLJTKV/3LGAli0r3zhpHloZSyajAtD418
	+1yXhlBdKTrL+7oHs9NCt/4XN8ucQd7T7Wx9h+2IvotnR6cbu2bB6ldUHxAiKaouc2AHXW0vBa4
	R7k+hoa5p8llfNQrSBKmwfynl+tpj9BzZaM1laUsRt/19JHYY6dNZKrMHe/h5EgkGQqiw/kzogs
	uRcRE0hXxQIK+Hq6XbsVAzeBp2QbiECb1B8qSy5AgAcPQD0vfGpzCxiL+PiYS2ajm1Zp+9Tfj2X
	cf2Gs+IDiLsNfaL5qiPrwu/i7zIEam6P+gUuOWwORJ3cqLblZiK3HzM8R3O+KswZtapsQyqdo/1
	AjrDeF6CmooFYr+kVxRi4N82LYhGuMCTaPkcAAD4I10y3SFsYe07Hn21Eg+Tr5PD0dtbTYPcNXH
	q+YaPjlffrm7v04WkNKEBNWo8jG0GKW3jxmlEf5tekWD6if7jv2jI9siFyiRduE+xD49AM7TGmO
	8BzZrxdHvsMa5W+Ip4quCeD266r4EsjMh8NXCpRslOM0a6LdGHS8n1iAP1kqTVoxCQWgYWKHAk/
	TlMmtiisFZiEJOZhXt+yg+BMgYxT3qcFSzhuqBR3nlDmkMY6Clkm2GJM=
X-Received: by 2002:a05:600c:348c:b0:4bc:1be9:99bc with SMTP id 5b1f17b1804b1-4bdcf8aaeb5mr510414775e9.12.1798728653403;
        Thu, 31 Dec 2026 06:50:53 -0800 (PST)
Received: from HP ([102.0.122.255])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102b098sm783806615e9.7.2026.12.31.06.50.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:50:53 -0800 (PST)
From: Tanga Joris <tangajoris@gmail.com>
To: quark.zju@gmail.com
Cc: git@vger.kernel.org,
	gitster@pobox.com,
	peff@peff.net,
	ps@pks.im,
	quark@meta.com,
	mcosma@gmail.com
Subject: Re: [PATCH v2 1/4] repository: add repo_try_hold_locked_index()
Date: Thu, 31 Dec 2026 17:50:04 +0300
Message-ID: <20261231145004.1254587-1-tangajoris@gmail.com>
X-Mailer: git-send-email 2.56.0.388.g09a996e1ff
In-Reply-To: <20261017073231.3357477-2-quark.zju@gmail.com>
References: <20261017073231.3357477-2-quark.zju@gmail.com>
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

Hi Jun,

> 	if (use_optional_locks())
> -		fd = repo_hold_locked_index(the_repository, &index_lock, 0);
> +		fd = repo_try_hold_locked_index(the_repository, &index_lock, 0);

I think this call is no longer on master, since a644ad5f34 (status:
lock the index only to write it, 2026-10-22). "git status" now takes
the lock in repo_lock_and_update_index_if_able(), which calls
repo_hold_locked_index(). In 'seen', status still doesn't wait, but
only because it reads the index first. Maybe that helper should use
repo_try_hold_locked_index() when you rebase? What do you think?

Also, the series conflicts with b800499bf5 (diff: honor
--no-optional-locks when refreshing the index, 2026-12-08) in
builtin/diff.c.

Thanks,
Tanga
