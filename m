Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796150716;
	b=NVLKRqND/Nlkeu5Zfjtz0gKk3lG3BMlXNgf92bz9KdEYxbqsobwm//owh8zl3IVspRFK
	 MOterIkq34kSQqkks6lMSbzEKeQzW6jHExyFkoP5My00u/ANkw3PqLmPNU5O4mWP8zuWH
	 daml/dyL6mpM5hjEYZASmE2pqTryvK5wnOumlc3AHb4hx9zYH7pYPDp5RP8HryCuDBBQ3
	 DqjsYPLcGkKMZAM/TcG/NFvC0EJYWZNdCd6n1lUDIsiGQDNv1Hi2lmMio/wyJ8pLAPd6k
	 oWdi9anJYIVZWrjrCubGMeGaQpwpXWUuFDEhwWRtQmzlBhfNi8x0gMi6QIwDxw6Mh3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150716;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:MIME-Version:References:In-Reply-To:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=BqKHNu8wTOGcwbddYrtWbV2cvYxVwMgyL+DbUony4U8=;
	b=EVVerRFpPiYgl7oRSIiTwI6fvnwj7mkhtcdA+e8JQNcXUW7dLSWUgznwmsx6okE5Mim4
	 In8fmImAZ78FgX010a3zZwjiRkh9WavvPm4bHCd5MEUVDIMTmmnIgrKFBtGra8LNgD0Sv
	 eaZneAXvzKjkI1S00kejCiiIRT6NaTciM+oHptJM8mF52Z7Uqj2mhFxDxjcdP+N6bc5aY
	 vG7k/wYdmTWheaCtI/Z8pTq+k7VVv1+e5UpaDvXJuqO4753EpkQgTIpPAdho+6gi7pXHs
	 Hty3DHDvRFSUNPHGUi0L+9TvN/4EE4mMprS5/nxSc947HBYBalyPhQW21numaDZDlnw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 282DB606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:45:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 282DB606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bba5e17cbeso61257895e9.1
        for <git@vger.kernel.org>; Tue, 01 Dec 2026 10:45:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796150714; cv=none;
        d=google.com; s=arc-20260327;
        b=hSvgIvp1x8zQWH8Xm2crrPnAZ+nv2laugyQvQvaXcUXiWiJXwtHRkvELboU8s6ZJpO
         ZZKI2ybqW4YVEjziyLdeIhnRngX48QMGaMtN8dG/9nefQpHI28twFGu3SGdWPpf9sy5A
         S3+QTHNO38lFA3Ip/oyNXcNmKHyoCLznB8RuoE77f8X5DWAtthK5of+yVgnKprtmbi1b
         cQGT/fdBgfLhsRmpyyrJ8rnW4yCciDR/VOVnN98ljnyW/BXUdb05Uq/pr5ruHviu8zsn
         xUauOwQu7yMZhN50y+S9eMFZB3YO2zzTX9bCBC5IHCZfNMKc5r4o5rTJb6+4yp10PRIJ
         l2kA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version;
        bh=BqKHNu8wTOGcwbddYrtWbV2cvYxVwMgyL+DbUony4U8=;
        fh=4iJ0Iykm+PpiV7mfAoqnkCL9b+1tDEjvbbmHQfDLe0U=;
        b=g6lACEkHQLhp0fCaMUJqIY3LQTqbU7OnfUqkjAWrna7elPKoOAXiTtmn1UWzcRkFZu
         B/tVWthMM8m3cPfnmOd5tD+Uecu0u8zdxmu2FNAxguh+7nrq8sC00TGax35d2JOg48Lb
         naQIZDE66ZistgBDiewCef7FPJGE77pm/0Q2aiWnMl5xfCqNHgaLXQIyNsbjuFSfW3AU
         tv8qSmNRg6WkBKJm3e/h46crw2UXZ4HU/MtVgNoNSWaF58GibkKEdaoIbeSRJ5ZQ10YX
         u9AuT29u6RkzfNxoBgVJfgqZO+tQNPIL65Gs58QsUx2VtMF3kVPnUy+g3CvHw+K0sPXR
         DCKw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796150714; x=1796755514;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=BqKHNu8wTOGcwbddYrtWbV2cvYxVwMgyL+DbUony4U8=;
        b=GjP/0OI1eZr3gUzdEJCAon/MDnrxWe7J2RQ4dIpU1UuSoD63r3ETjMuJZ5YfUnPQ4O
         xZ7nhyfKou0H+VVEGbaoJLbs15UuSkZLg5AaClFfnN3meQXYyJNvBmo3F9cb1rniXc7O
         o5LK+YT4nqcUvxCZFLxa2Y7Sosw8Dt85VMWwEEy0dUjdMIOMMzr7ZwyAHzOGY7AocD4Y
         Ec5LT5r4IG6CVKT0yR1+A7wo2FO91aUfwpCbLKBoqUyGmWv8YWxLs4PiR0bPfej50BEx
         23cpQsJfD0wau407li7rJN/upCopbj5YARtFB1oNgE/8UuwqMZODvLt4JrP/HFXvxA1l
         uR3g==
X-Gm-Message-State: APuU4Z8kCU6tskwAxkHDrWy6lH+sf8ULmUrVTY7UeAnNAXZR+DrzpWtM
	tngCyMaWCS90tnAenoR03vC00DSMr5xUlwa8RoHnrZWc+A4X2kvoEJS8lLAi3rXnTvN6d3yXTRh
	zz/c3lGckc18pgGQFUXY54niyJMVmAM0=
X-Gm-Gg: AZFdTZcQrRPQ+pstdpKGPX9q5klvUZySGKuI+U7VL+zQqTCJHDUYFex/IWs8Gp+TvuO
	4Unuv42ZWBsYZMxz+h1ePo7fT7qFKmQKqPs1LVDLcjkf0V7WJxirgjVfjFIBP/fYJ8GyDh6X3jw
	5amWjWUtB/gZHtYXH5ZA7VbwSx4Am2XXQpNUa0aWTZFBw80fApTBxJHVwrO2aU75cpOajWuY6ue
	Tvm5YsJ/yVt1WJG0/uea9U9tdqZrdkjVHBUR9jhH9J5Do9ZxeKGT777Q7laVDrcdmWrpm43q4Lp
	HzQO1BMqIQXAavVPl7qh/kCuA3P7HIHPykBFDk7jcyXHDcEm0jBvmf0GGa2HsHohiUNPHjL/7lK
	oBkLrEW1l4NqTB5rMi4ycrSB2qmWIEfZqXghP6dI0GJo0cZZWTKG6DTFVBWTKmcbdnx8vsoz0Tg
	x+Hk84cfnhnoyHOAdJe/buAw+gDMRG2p7XWvS8pb5+xAohIMeeZvsbddY1khyFYpFT651g7QR9B
	IBiJ9fLfRMVtBYS
X-Received: by 2002:a05:600c:1548:b0:4a3:59c9:a756 with SMTP id
 5b1f17b1804b1-4bb88800013mr805197405e9.6.1796150714042; Tue, 01 Dec 2026
 10:45:14 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <as4z1SskiPyrSKIa@vader> <833d94b8-f313-4717-8e48-48bd35a6ab4f@adamatec.com>
In-Reply-To: <833d94b8-f313-4717-8e48-48bd35a6ab4f@adamatec.com>
From: Erik Cervin Edin <erik@cervined.in>
Date: Tue, 1 Dec 2026 19:44:37 +0100
X-Gm-Features: Aa3M54p6mUA7ydS5YITAm6ocEVnCSHw2YcuzDiM979_BNtA4um3b9qmotUfbhM0
Message-ID: <CA+JQ7M8pE-NrNWRfVB37dQjyWd8W4ZSbZTGRc3fRsYduRusuTA@mail.gmail.com>
Subject: Re: fsmonitor (Linux): edits in subdirectories of a renamed directory
 are missed
To: Nicolas Riebesel <nicolas@adamatec.com>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>, 
	Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

On 01/12/26 13:55, Nicolas Riebesel wrote:
> Until this is fixed, setting core.fsmonitor=false in affected
> repositories is the only workaround I am aware of; restarting the
> daemon helps only until the next directory rename.

FWIW, I've found core.fsmonitor=false a sane default and only turn it on
when it's needed.

git-update-index(1) specifies:

> FILE SYSTEM MONITOR
>        This feature is intended to speed up git operations for repos
>        that have large working directories.

I suspect "large" varies by your OS. I can only guess that "large" here
means large monolithic style repos, or things like the kernel.

When the fsmonitor hook was introduced, Ben Peart wrote [1]:

> Due to the overhead of calling out to Watchman, on very small repos
> (<10K files) the overhead exceeds the savings.  Once repos hit 10K files
> the savings kick in and for repos beyond that, the savings are dramatic.

[1]: https://lore.kernel.org/git/20170915192043.4516-1-benpeart@microsoft.com/
