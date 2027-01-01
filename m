Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798827142;
	b=Gf3Au7+sCGqBiNoWcrQfmdyxzwmhjw0BEiG/UMdpAhqBCUqVTjUah+fcnNcMtHE/OYb9
	 hng8pWeE0dBLFO2gKztzpohZvoi7Sb714mBy1XOSaHDJJOHsQ2g/DDGRea0GOX0shCGHg
	 1jnWM4Tqmsu86L8jZS/jm+mrGvGtaifYr6RZDbFvzj6TMsd61GARzujThc1Ym7w9cCeVM
	 Y5/6Ojm63i8/QlUkn8NjjfRqLxfQPb7OeIgTXZQoILY6YcqwqSTgbo/7rSMOc24ZZiGTX
	 BNeMqz0qdWmjppzCwdptquD/R2RtdaAKV3AeQORut5ISIEKrKqMwAHl8Do+9EwAvt6g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798827142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=FtKJUXanHvIHboSn1wjKPhu6NxiLxJ3NPe/7N5csGxg=;
	b=ZPXZTCfHNi5bBPs0p3pW1U/JnC/Z+Dq9ZLTsaSz5dTEnl2qC3apbMZedkdU49Vk6vusg
	 u5BJXQfUk33RpiDPKfcxVIroP8SpSHTjHHSZTvaQKJrmTeyVi3/cTfIfuwT4h7uIPKK8X
	 6H6YUMfw7kWvBL5wEqUba5nbFSJbD8f+bKQCNh0Pr4wznbX+8kjZDWuEee25PZIeXN/Q7
	 ezqEgD27YdgwVxjvid+Sn25i8E4dFh5kSLop4Is7oUTqjLCV56mSx09EQV1EDlShx8wc1
	 8GBQYLOkhVrdvPeAP+wbUBhv4GaD3Oe9doB08wGYAVeKoFnErbw4kZhg+KQzskWY9Aw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVmzHWuF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.51
Received: from mail-dl1-f51.google.com (mail-dl1-f51.google.com [74.125.82.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8631F606A684
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:12:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8631F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=OVmzHWuF
Received: by mail-dl1-f51.google.com with SMTP id a92af1059eb24-1d46385cc95so6449267c88.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 10:12:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798827142; cv=none;
        d=google.com; s=arc-20260327;
        b=okYlrlg1sEMaY7aCvFjdZIkRI3KRo1MD9d4ir3D5mc2sUEp5n3JfmY33B4/m9hcB47
         rJSZuafdWBEzcEh8681ezu24VPzqZxflwWMZ0mnTwPzeiUJ+Q2aQP6UWqxoaDzR/6W4x
         Pv9tSgLjqFgavrsDmvql18iw7a2pAyUdY6YeT1eCS4f/2nRU7bCKHYFTRcNuNqEZIZt7
         fN00keVVL4zWS0cDbG2GIskt+iJnX6niiw8wZ/8+b6sD99QP5WqEr6BLfIYc3HwC2uFy
         Ry13Rz2w1EF4gvoCGCPt4PKTK3FPE4uCuH+Ct4OvJkhc+zI/Lvs8CGVHge/+juuBeIJ1
         xQpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=FtKJUXanHvIHboSn1wjKPhu6NxiLxJ3NPe/7N5csGxg=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=Kc06cWStgORhToyojC43Qmti+3PXzrIVtfDYk629rQVJrtlJ9ufknuaN9UnQqHgOEm
         n/xweF8yHpy0kEc9w1Jy6ILavltuHYI89AM6dIMrEDNaLbUebZFeBuCZdha8zogyWdel
         T24sMjnAT0dwE5l6GGFRiJZJfWql7SWWgI9KneNOVU8dvKHGyzLDMsiDResta5LdnqNw
         Ytzo5jZWF8iRJAcoIucEOoC2AYDDui9Jjx+zHRE7tyfJKl3v4R49xfUn2NtTBSF5B+RS
         0JrxbsxRvgxG2VqtFikXMl+0Mv/I+V6tWuAN/0Q4L4sFh26ekTbHMzJqA3MDT0BSxMGl
         L9WQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798827142; x=1799431942; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=FtKJUXanHvIHboSn1wjKPhu6NxiLxJ3NPe/7N5csGxg=;
        b=OVmzHWuFjfqpzY/p79eIADE6QFtNS/tqA8X+czjqQqo1iXShlenB62+onkWv19vmi0
         zCpXUjX788FFWClasB4rOFjoKtUV8/AWM/XqjtMqEDp6PalFE4o+fqLqOnH2LyBGfMte
         3pK3fEsY3keC45hor+CweDwte2FD9OmaTtaK3b7ZmLndVWHoltEO+h1y8S38FlmnjYtS
         83y09Ofrk9inGV8CH5AxpV9ENuo3GiKT8XLnFR2wlW7qUy6Es85c5j2l22y+sdZzAmaT
         2dIcxcHn0ctjhNodpZz3ZwZpK0RDXYEaxSDMZ0r4TSQ9Fi8pAXDX9wQkE5JOVMuw7Lor
         Ve2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798827142; x=1799431942;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FtKJUXanHvIHboSn1wjKPhu6NxiLxJ3NPe/7N5csGxg=;
        b=ERd4eM2eeUEo0hgAl7zZZ9D9V6dM3Eg+qzkhQ9YFnoaO4Q7NtMmd1P0qDbH5hOxZ2f
         lWqS3NrIOaPOs+ABS6Teg+K3LljZ8Mt9oNOwMUygFT5LNeScpXsYnhLIy/WIHl5F2nhk
         PxvJk2UdYXEGFFGdvHVl/e9IF/xdfLKkgCKuEdUWRlTE9B3SB4OW14xU43xuDlXl1HUx
         tsIu19IR3Ws0ckkmXTY1xIIbJ8xEArog29nQJ9Nb5LAA2twV1jM8zyv+0Xk4d5XbRHjb
         bZRQwvQf+1JwP7Mk3TmwgUnZfxeUv0Gvjy9kOafFEMKVJGVl3KfB03MPTvnGNGP+EJHY
         Ar9g==
X-Gm-Message-State: AB4q+uEHGexNWOkpK6GK8sWMcJKyAXJnL1iZG+oaDPpfSP+NMiadtB00
	DxnadMJkHGLJfAxm2YvvhfuGxwPzVVmyWSsgmfp3o/aG2bCpki2JZvLKarMSY9ljFyZvAIimpGZ
	sl7yWblYkDuI/cFRSW+e9Gb7LGoYgmFObVBWoUek=
X-Gm-Gg: AZFdTZcRWebcWvWW/soR4+05NUQc4URlgwFZSBEQe+yyhiPoX0qQ1PrwrxzD/AWqP4b
	CO8kfUMel2sKYycbMIPArOSPf/dCCf/QcqTGEpqPFzIa+g8kwJl6zkfY3Pk6cf6++cesagMfoJ0
	W7EO4Ur1wqwx3vKh+qhjvk5jaC4VZ/kA7FanQ6gnhhWKXekrVnkKOK013eGgj05qisObeZHh4u2
	yHoJV0zybYJvPFjbkU7vhh1PZ8zj0ID85tSQ9Rwpedvumf2x1zzi/mJTVU6Yltve18+UBF1EQQ/
	VBM3vHr+lYMZjVV+KsN4d4HACherOGlKR7uYKwmfSsJUSBf30dJMRZIeW8uz+oSnCM1aYO/9FP+
	HPNGHnYStCsrcFxSQ2n8hh42T9bJVNxHZD+26j6Cl8xVqDBF4iuqVfHi1rg==
X-Received: by 2002:a05:701b:451a:20b0:1bb:163b:d71a with SMTP id
 a92af1059eb24-1c9b76f9574mr28549973c88.6.1798827141476; Fri, 01 Jan 2027
 10:12:21 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Rex_ Leo <sarkerranjan4@gmail.com>
Date: Fri, 1 Jan 2027 23:42:09 +0530
X-Gm-Features: Aa3M54pYgl56fBiS3WIBgsNvfX9u912iPCi0Colgjhatui3jjQ1RwOxbA966kwY
Message-ID: <CAJhLtypOcpW0NZvWZCfM4LiV86DRR7+tzOE9WN+Yh=6ShvjORw@mail.gmail.com>
Subject: [GSoC] Is anyone working on t7606-merge-custom.sh?
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

My name is Dibyanishant Sharma Sarker. I am currently in first year in
the college and also new to open source. I would like to apply for
GSoC 2027 with Git.

For my microproject, I want to work on t/t7606-merge-custom.sh. This
file still uses "test -f" and "! test -e" in five places. In this
project I will be replacing them with test_path_is_file and
test_path_is_missing, with these two checkers we will get to know
where is the failure.

I have built Git on my computer and this test passes before my change.

Lastly, is anyone working on this file?

Thanks,
Dibyanishant
