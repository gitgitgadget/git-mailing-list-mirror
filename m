Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798093137;
	b=Kk9jNYU6iDiSFDaZmtNzTCnuO+GAwpW+Netnu3F6gujHJjHJVnCCNDxLnsDHndkLbuHQ
	 kSZRlm70KBqbojmCBrTb3LCpeeuWRVIHgHzT9MGziyQDKuypNJqOTdR/2Arb3dZwoGnI0
	 pXFNyIUBoYfj600nRUwZ36umM8zfmZ3eZijH6sCSIso7OKJkIpwvxXBlPzMEJ7JFbnmic
	 OUhPzTNhXJuVmRyv/uXQ2tjSMPihyjbDED1umFNSyXkQfhxewchUVKlxwCnrC2dJbUv+Z
	 oZ+y88rSY4FIuj6IovheSAjEIPRcffqvHkeR0yKFHUWXZxY8vsgI+W+Qi58EXETxAbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798093137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=+hNB/NGIUpNP+YdittdewNHZL/prgFDvWJV5iQs9Dlw=;
	b=Gc78ZJrALXzHsWTrhdVJdxSx6xyWUvRLlnM1l4I/O1xDKaaQWbq7DDf9Hwl+6ZGj0Mw/
	 rUjp84vRvg+8njzyAGLFX/Av/KTvhdIFkyXoXixP6BoaGcu1SpB8gXPUOQgd3pTEsKPym
	 QtDKFxLI/M2fSkTUELHPxTlWHw1O5I1B0vTJdHaturSr4oIuDpOa4aDLx6V97jqN3p4Jb
	 p58o221BxLQ2sg0gYyjF3j5PJUE+EIma67L+SVX7AEx046ltHwHElFAe1Ota6dGh04YzM
	 m/1aCKSRyKvhhXrXetp/UPxnAgANhdUKoTXylDQw4WP+wpBWYGsLEkiKT3hoWKLsQOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDdMvmKX;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51D0D606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 06:18:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51D0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uDdMvmKX
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d5f5a5adso2654558c88.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 22:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798093136; x=1798697936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=+hNB/NGIUpNP+YdittdewNHZL/prgFDvWJV5iQs9Dlw=;
        b=uDdMvmKXC7TOa3BaHlUgAa6lig912IMHtwPp/ChBO1EKHlMLqqqY6NMx72hwGXM6if
         T9seUh19h27il4EiseuVVJGk5ZEwJQVFc/5TJsJBemXfOF+k6aYPVyFVxyZQqvpKRiJx
         uDPx4yoTRuq8qTti+OdshpyDLQw4RIJzR4PCR0fn43MKK0j+ISl5io/1AYQbtcaejK1u
         fwrwDpr/LY+r98FDS2lPyJNXbb5d7R/iEx5iAS632YBgGTg4rASyvXUKU953xu51iBEm
         QmAHww7EeuVzDC/DsCvrIPhe7//cwpJ4/wGHI0c+xbS8SHvBcJ2CXBGiYtHoJOqbXNpr
         P+vA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798093136; x=1798697936;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=+hNB/NGIUpNP+YdittdewNHZL/prgFDvWJV5iQs9Dlw=;
        b=tj4YdD3Lw/mTlwAZZtuzWmnYJ+qSEu61PzQSTFSSxpE05Da3geR/uHVR7ERNJGg5ik
         gpDJmBFoehVF9zk0I8UBm2H3wpoCrMsCGFt305yIwZia4BSF0DQ1MBD5vgb2znXyTyqq
         2ZdbJw8unhU0ZeYholyED8KJnkNtmf4YW/LxxHv7Ym1CLg+DmcXDboMrhlduH4vX2wxB
         gGYcHe3SmNXR2CRbGzMFGcYqJaypTM5lY0v9L6BpG1z5XnkdOhBn2eV+jE6NQ3AZywN+
         sU6Fhdvof/I9KSBXUBPVFTown8WQHITBeek7xWP48oGrT9XRyQXfXxyKYkWWJbhp8IQM
         SNbQ==
X-Gm-Message-State: AB4q+uHDEGG+WWu64oSS6Q9K0Ibb6R63P7I4EJ8UK1qPfzMm60s2PXjY
	XU1DYr57afD/LHR5tuELemZ5CrY/W5URqnlBDHzR6QdvDLEOeiTE8WcG
X-Gm-Gg: AZFdTZdhbnZvDTDcmZjhjkqdp428mM33DAyg1fvQ9sUHqF9X29EWvfcPfcO008Z3NFH
	yo1WEWgFPg06rK9fzlKHAN87NJxoOkiJIbMlK3N1OrVmcGYsQ6mrk5wzRdtxxh6RHVetwhgoY4T
	O9UhLxzEwVoiKrk3xCVMJUTozAJiGB1UbhWxiFWcb6R3C5ktU7qU5stsdxR+qqUW9vTR+14k8gv
	H8snpcGE79sEr/PQOgrZ49NtvDfEeyiUTjRajM4hDHGtD7A3jRoHThfMisPknJb1KvJmn042yOp
	NzvUoirkAurmfSR81qfNgBCI726QkVkU2B/SvZhGNCFy7wgtZRie1nVWJClDbIbzTvv2Hw3fewQ
	EFB8S/daEsA6ve9yO11rGJsLHhdCOaFiWXbN1QaEJNIeudLKMifE0t0yLTjVc6xl6BLKjbHo1Od
	YYyviC8JaUdGXGan1TNJFptd84x+hDjVeq11KLBbJr4L9kxQ8+f5dSt9sff66Nx3PfbLB8si7dI
	DH7Bn7J0q4IB5jMqfpU26+eDOqCah+R8jykJBqOm9DdEf3TuBAQW5k06fCFMGMoOslz4hNysv7b
	zjtiH11F+DefWT8b92+r+/ouC5XeZzqymlKYfzmWSqaIVTX3Dy7izHwVGJvibMR9cuwTQJJpwvE
	o4g+Xy4X9vHjoPwXmFtmgUS+S2g==
X-Received: by 2002:a05:701a:69a1:10b0:1c4:a5a9:e3c4 with SMTP id a92af1059eb24-1c9b669b77fmr7119278c88.11.1798093136178;
        Wed, 23 Dec 2026 22:18:56 -0800 (PST)
Received: from localhost ([14.99.126.172])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm46573737c88.14.2026.12.23.22.18.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 22:18:55 -0800 (PST)
From: Senthilnathan <ssenthil1490@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org,
	Senthilnathan <ssenthil1490@gmail.com>
Subject: Re: [PATCH] rev-parse: accept --glob as a separate argument
Date: Thu, 24 Dec 2026 11:48:49 +0530
Message-Id: <20261224061849.521532-1-ssenthil1490@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <xmqqcxqr5jt8.fsf@gitster.g>
References: <20261222065551.238819-1-ssenthil1490@gmail.com> <xmqqcxqr5jt8.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resending as plain text; the list rejected my earlier HTML message.

Junio C Hamano <gitster@pobox.com> writes:

> Is "--glob" the only surviving one that does not take both forms?
> From a cursory look, in the past 16 years or so, we seem to have
> acquired more options like "--prefix" that take only the detached
> form like "--default".  Don't you want to extend them all, or do some
> of them have good reasons not to allow taking the other form?

I checked the remaining value-taking options, and I think the useful
distinction is whether the argument is required or optional.

For options such as --short, --abbrev-ref, --branches, --tags,
--remotes, and --show-object-format, accepting detached values would be
ambiguous. For example, in

    git rev-parse --short HEAD

HEAD is a revision rather than an option value.

> --short and --abbrev-ref took both "--opt=val" and "--opt val"
> forms

One small historical detail I found while checking d08bae7e22 is that
--short and --abbrev-ref recognized the bare and "--opt=<value>" forms,
but neither consumed the following argument. Thus this optional-argument
distinction already applied at the time.

For the required-argument options, I could not find a compelling reason
to retain the restriction to either form. The main compatibility concern
is that an undocumented spelling which is currently treated as an
unrecognized/pass-through option may become recognized. I think it
would be better to keep those changes in logically separate patches so
that this effect is explicit and independently reviewable.

> There is the opt_with_value() helper that is _almost_ there to allow
> us to unify these two if statements

I plan to use opt_with_value() as suggested, without changing its
semantics, and extend the required-argument options to accept both forms.
The optional-argument options would remain unchanged. I will include
tests for attached, detached, missing, empty, and option-looking values.

Does that direction sound reasonable?

Thanks.
