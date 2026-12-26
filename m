Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798264914;
	b=wmkwSj3Ocyhr1U4CGh/+Ml2lJaNw938IilxAc7FgjUqF69rRpt/0bTNJfXJHj5HXk/w7
	 2lumUyUhZ2Xfg/JVW1ytQb0kX7drVKI+aJJDS2TtjpM0kHpZ0T/OhLkYMw4rUcwQfpUVf
	 zV3whzJLvJBvTK4yIOg7xjr2+mvlMRw1xsWjjt64Nnc/MxR6FVglfbLJDBB/zZEKQoza8
	 aJOVSKPCS0HNE/xVIyF/QFNcFq5PzviPA8nHp2ub+BQY7+cylSMX5Ke0ry7rqH29GTMGk
	 b3EYEbxQrMp3HcrStzoj5VUq07coPBNEr4d0c7Mzwz/JPJkFPawtPoaXhkT1FhrVaPQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798264914;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=xiYIDE4YPBO2C50uUA4PQ8KxZMRp5KknUBJbUoNYba8=;
	b=JdS1U2TjheHZFDyB054Vtiv4uAGeLfAL6TblCTigsPlKZ38eaSiQGRGAe+b8pMovLT8I
	 ZdXazDPMbO+hsV0gFBtJdd+sPOMlIYQPodTxMPbzRwmtg2Msj9VRVxtzESo+DAwI6j4Mc
	 rFMIJIeW2K3VHTeNLL3VlkhgA1mEAiJyfwX7cgCT84LVR6fpViU9Ds/dfCcKWef73sYhY
	 1CNe5xM9GBBkzKrbiLN8s7U4CTZwPS6w2+XET/R+9W8uaZwzGODWaww2DEfW2zREjtKvu
	 fkoBbhBlzmhkTkejA/jkdL0zXGa01LeDUlc6SPNLXdPHpJ+bC61XWeFn25Hciw12vIA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzabqH2Y;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.224.54
Received: from mail-yx1-f54.google.com (mail-yx1-f54.google.com [74.125.224.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17372606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 06:01:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17372606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lzabqH2Y
Received: by mail-yx1-f54.google.com with SMTP id 956f58d0204a3-6821834b7a1so2986480d50.0
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 22:01:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798264913; cv=none;
        d=google.com; s=arc-20260327;
        b=JyyIbb6fW62OHbFqoE6HvbSuDZYPnS79eTg5Z5dxdBguqr+wbP/QzpXWYX4wa48yji
         Lm4wtSXwzykAiHX938FJwoQ0zHVSsbYwpH246gbsf9+xGwll0Z+g61iX/pDVQcp+d0cl
         YhFQvrtc/xIEPlVPe9JCrL5cGmkj+5JbSmsxEbnDyETqkDAlFdBZhWLnmqjOzivtb744
         uRYeCXG31aiDBSGVWf5djsrG0SHwrIUZDPSKD/xejtMDVkY+LQmz6Kwnlzt7/UQ+hRn0
         uS1hHO4Ow9PbMO7hy42+Dl0tteBFhfa8uHcuUGeM7F6qztG0TThj8N4gT0pWqGZqLgxj
         uBxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=xiYIDE4YPBO2C50uUA4PQ8KxZMRp5KknUBJbUoNYba8=;
        fh=mIdmLwrwjGEZAMiZE9zW+os89J0b+H7OZj+3uxYnaxA=;
        b=r+UOWO1u34Kbe7IBLxGK9CZC/pWMYHWJnXCjP9x2fS4QTLWU3ToaRCC8HYCznlQlCQ
         Ia2JUz82ioyuYmU3emdK1WjHS3oJkwHYe0TOC50LZZPaNNfv8eEcagTpCl5OaZp3Fl+b
         CYdF0SrAsd5/iwKhJivJE/qtc4n8XKyCZZu2tAO7bLz2YK1Zo5H+usAhcR/fbHiv9XY+
         h70Nd3nTCZMNzm+p/Wtw9JCiW64iMuuRWbbNISS1MU9AuNyYgMIAeXG0rSmt+RDirIQ9
         pb9SD9iL5obMtK4YTPThtxafkdYG5D66iGn/lxB0Ntv8l6xD52XsSTi8iUMTfS3cjnsT
         rmvQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798264913; x=1798869713; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xiYIDE4YPBO2C50uUA4PQ8KxZMRp5KknUBJbUoNYba8=;
        b=lzabqH2YPpjA2om8FmXtN407v/+E0KYj+2OHp8bzU3BH3Z4uSK9Deo0rXOqBKp/YOn
         jsKNCHQ8cpfjeFFXL2GU5P9egFgBxm/FzdYrMxdsfLqulhOrortskZxVEfXlPbpp+Pt7
         OsFK12In4mkFnYU5o8x2SkeLw6nJFx5VCM6LlFiUmhvx5WdFJ3l3n7cj/RL7Rs0SSXj3
         jBoZP1Zhc/v7R6966rxqgfSNKO2tra8fb9IZ/FQAXBhxsj25dn4ou1F33JF9PLyhgQbX
         hKxNrxCXi6/CeJ5yUZ90bZmz3ZGBIbMvj8/EQAu5BCAXxBm+jH4Td4YyRicXm4VI+PlB
         HC4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798264913; x=1798869713;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xiYIDE4YPBO2C50uUA4PQ8KxZMRp5KknUBJbUoNYba8=;
        b=iQWiFIHHedDVNfC79crYkOnq5QQS+1v/JUK2Vje00SJPztyG1NqXq/j4OTwEgGdklR
         T02qt4xDGCXDha15IWP34VCKu6dazLzkZI/1BCoMNcw7cda1RBiDppaLKgaHYBE97kV5
         qgWXCWkOCWA79vajtf1KN+IjXo/qsusX31KQLJ5ktctNEQqXww0t0bORoSgkbipsdL7E
         YNBxJq611CP4Ugx871mridlfPwrq/yEJ8rrhKukFPWTJQZQls4EvdVEUfvDyve7THjw2
         XFnssNYXalcQj/B40NcbVw91ojbjBUVt2hD5Vg1znDSCmrVXRe+DfCynTMmunm8fB4Nm
         5t5Q==
X-Forwarded-Encrypted: i=1; AL+hErEP/3KWrkeA6R/CXLV/1eeHWugt1CVMb0I1R/Ykt6Y8cFe+kwMjHP5fvzheLvrKnBxNmgI=@vger.kernel.org
X-Gm-Message-State: AB4q+uERuzHrzyGG4H62k3gKJ/PQxLrjEaVuDdCDsWA2IpkEIVS2nIT7
	PHYYoOAFFsyvJ/NiULNIawj9BcpTA6CqMqKj//Gq/hwVOwIzqYs6UCwMzA34hBGdlKA1qcM8H/y
	kAkjAxgfBPfNa4IC8ZgERwpkonWdDhAM=
X-Gm-Gg: AZFdTZdlT6C720O+VkZpK7wSUzHU+sn/OB+c0q8AmFbqndIfMNdubgNCfLA2Ncgusdk
	uijUlSh9SVnkPn1/WU1B+7Fwn20+SPlDtM+s1VDT8M8HTHECzdxmnF+20Tkpp7FhESD6fiuVj8F
	A3aHRXvo29unkKJJBVtbWSwYEiXjUewoYIefDiVWjV7BRDK9mmSL/RLBVtXF1u5hs1U9Pz0mzMq
	OhD5keHMQquj1xDRC6vavJxbhAl9YpIJs+V/8RR+pF9cCRUdVTkswQ/gOfdw7OpCdGNag80C44x
	iS0Ply4B6C1v6xrs0tNLtzcnVsVeENCD8np5/CChWqlnZSoNGwwb6NnG494QGoe84gTMT3sS2pT
	7AyJd06pswfrLeWssWkQBfKJsOE6uWXuquIg0Q9qplzkU/0UpF9HAL/j35b68zqbqI25LR1X2cg
	E5rLd/NQegHSgF7A1u
X-Received: by 2002:a05:690e:1914:b0:682:ecc:5476 with SMTP id
 956f58d0204a3-6820ecc564emr3057548d50.140.1798264913032; Fri, 25 Dec 2026
 22:01:53 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2394.git.1798023498629.gitgitgadget@gmail.com> <xmqqsdzm2cer.fsf@gitster.g>
In-Reply-To: <xmqqsdzm2cer.fsf@gitster.g>
From: Aaron Fareed <aaron.fareed@gmail.com>
Date: Sat, 26 Dec 2026 11:31:41 +0530
X-Gm-Features: Aa3M54qDuZf2J2tgWKYj2EGlHEdNxggyZIt8Kq4V2Xgw4LZhE-65nT1cAt61A64
Message-ID: <CADzKWVogzQSoedi=UkvKREHSyWirVa9tzZnnto6=spPYRdNcjg@mail.gmail.com>
Subject: Re: [PATCH] MyFirstContribution: fix tabs in `command-list.txt`
To: Junio C Hamano <gitster@pobox.com>
Cc: Aaron Fareed via GitGitGadget <gitgitgadget@gmail.com>, git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

> Please decribe where exactly the breakage happens.  I think it is in
> category_list function in tools/generate-cmdlist.sh that uses a rather
> inefficient pipeline to parse each line (which may want to be corrrected
> regardless, but that is a totally separate issue).

Yes, that is the exact spot - `category_list` uses `cut -d' '` to
strip the command name
and `tr` to split attributes, so a tab between `mainporcelain` and
`info` leaves them
unsplit as a single malformed category name.

> I have to wonder if a better and less error prone solution is to fix
> that parser instead, so that an input file, which looks perfectly good
> when printed on a piece of paper, should just work correctly as
> expected.

I completely agree. Fixing `tools/generate-cmdlist.sh` to handle
whitespace consistently
is the right long-term solution rather than requiring contributors to
avoid tabs in `command-list.txt`.
Since a fix for the parser is now being discussed on the list, I've
retracted this documentation patch
and closed the PR.

Thanks, Aaron
