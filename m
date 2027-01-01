Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798803015;
	b=PWbQdL+/Zj2S2cujrcOE55Dl5FwUfcUrGe0QKF8KuZiyXExEayE6yRWl7muFONGPDWCk
	 PG5JIo57KY8atvYfFRC0R6avNvMwrvMGP8OPHfcHnoGtedCPX8zqo0bUJ70m0hYUOlHMP
	 36hMe4beP0EjvnxQIXx9tutvLhfOWH2BEuicmu3qTcN+OV4Do5Kr4JvcxBBM99UAptYxm
	 FMC0AZJApsMbznrSrSgvm1/ikxrzl010BE/GoT45Uot+KFU5tfPcFf2F9whj1+PJsClEC
	 cxetNDjW7LzpLRTUjDPO0DZt1kNYHgu1HKq3zQCNkFlnp/Jle87zbVzeWR7+TP0PbGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798803015;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=jawQvfP6shCFLxYAf8fpNUuaogGIl0UnnvaXcrkHZI4=;
	b=PbF8wZKSNIih/Q4BHi2voEZiWEotUFm5Mxh8TZ/lhDRZGe2QNigEwvTTplHC7NfaB0Zr
	 Zy2YiAc6ydeITbmU/ARJhuLgIri2SPwv7KLhOESAYsD1b5IdTxhz5vCOSLAenPzRRgL8u
	 cdcLw8OO95bQrdaAzd01PajrjWJkeUmE0EOgpBrlHZmY97AXsU1NPe4QdhMp54VhvkDg5
	 CShhgFXlOw41nmpJ/oFBNQRbN1OJrLdc9xKaLXU2847di9EPPROId5a1t4iinrkdOczQy
	 JHJlAnOVbopenc9y250n3aE4u+eClH19TufY/kd2r8HOpoV6uNdhTQWP9N72dULX5cw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye6blWiz;
	arc=none smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CAB1606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 11:30:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CAB1606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye6blWiz
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-3282db206d3so10332eec.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 03:30:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798803014; x=1799407814; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jawQvfP6shCFLxYAf8fpNUuaogGIl0UnnvaXcrkHZI4=;
        b=Ye6blWizRzTnd5KrF5sohaNpuTNsUuRwP6AV67epvFaZp088sVY9TN7wOgsdsYJD8e
         +pRO1egryNEChshN25PpIZX0GhlaYqBVw3fiNhjarCFuySAZLNW4nWv+jYSnYz1hfqwE
         o2ozPjN80NULEduYKAlmWMzXbWywj7mmq7Ic0YSfi/TjY/FW5ryE807DGTTlduTamhHG
         RAdkb+r51HVY4YC+cyBU9bLqzT9PicW9JLJrrsH4KCl/yhL+fY0y2TEdxGDmXjL1hiQa
         wvGVIDTBNC2dpaWtf7/leP/I1KRk4zPuM/TKN0qV+CvJokfdF1e784hOCmebu6W/CPLu
         9OQw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798803014; x=1799407814;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jawQvfP6shCFLxYAf8fpNUuaogGIl0UnnvaXcrkHZI4=;
        b=YFio+Z6/uC3Wq2QVYv5sITKCCqfo1Ek3Gt7326NcL1Gr4SD6tI8XI9Ry/lCShfzEqH
         npjL75lKz2SCvmxu+vRr6cx9ivX0onTrhOJxS+DpvAKRJML2j+0SqDCGKziqpK0Lcd93
         yUW/gWL0x6s1HYzl6XVGxRfN+vs5CHeJQ9fkur7TT9kuW8bdynpJy1P1rU5FuhU5Xpj/
         e/gajDXSXJ7ldskBIsZKMndZdA1OrinPYYpqPr9LpoJFB1h9+WC5y/+3Smezd55eGyQD
         E1UL/LKbm5Ia+8II54UWiM4kItPT/wP9XTecRWG+aWQVlN8UWtMREblrhVHq/ivSxU5q
         1X7Q==
X-Forwarded-Encrypted: i=1; AL+hErE/12W30LxO6m8/bbNiTYGv4Rg+S+VlTbVfuiGwM6UvdpMr6TdWHwllx9Jm79to8RJYaaE=@vger.kernel.org
X-Gm-Message-State: AB4q+uFe5OA44Y20THXpPKM4de8ARMYOVUr+Qhr7++yaZmEBLUZn7b3l
	OAYBUdc7ouIodVWOw4A9NGvYGg7jn14+NcIlSZ2YZGWj1Q/55PUZXv7J
X-Gm-Gg: AZFdTZeEIrhHyG+yibk7WwaoWhDCTp/TKmwtVbG6aPKQPe7tIUXoRaCpjPgHEdClkZZ
	hih5N6eppEALyF0QqD/hpOVv4lzeIsfNfCSmHuWlsIo0C1+COARwBM1P9pWQdsVkKylFLR4gEvO
	mG8d85PZam2Mjv4KTNeMqnLmtIIuUzBvKEnDed8jsWIEJV33Dc+hs0motm86V/x4TS64N8/bFGZ
	XxeGYCfWbEqS9SCOLKg9fzPNOMHn5J735aoy79pZvqKT1smg81MJ6Ws5AuYleYBCoYw7wrDUd/Y
	EdG114cveN+aWn1tszHz+dVFdRDwPybPNBjnmoT3PR+sjkWAujfryJ1QVmz0/lmEYuOBnhH8hbb
	kuSbkC1nWlpDlnLtQUWFY4e9sh5tsfD3fG5jV7DQafuUi9XXjcpsLlsLFAwUzrTwp6ni/DWA2Cg
	9RNv7i2UlDeq5CCnD0e5OL0+04+oj2Gmjd5WM1kYjgYRh5zNXanR9ACu6SVIhwhrcmKLmzsesYu
	Bhfwz1vmkYn9z/i8BA/1m4oawNhMDgo6Md2N5EptvwT7vkWlT5PiQC1cZNGc3NaGWacXlhBLwEY
	QFyWgp3AjiJuUer3Xu5JEtTCNKEcl8z0XosEBeuTkzFLp2jBYoum9609pqZBOC9iUJT48eAy0bf
	fHVRvwD3BhD9XfKbrHrPf
X-Received: by 2002:a05:7300:fb85:b0:38a:c08d:78ea with SMTP id 5a478bee46e88-38b27b00436mr49425149eec.32.1798803014478;
        Fri, 01 Jan 2027 03:30:14 -0800 (PST)
Received: from [192.168.0.11] ([106.51.27.147])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15eb451f9sm114907249c88.7.2027.01.01.03.30.12
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 01 Jan 2027 03:30:14 -0800 (PST)
Message-ID: <75841f68-06ec-4c4a-b04d-f1234be0e455@gmail.com>
Date: Fri, 1 Jan 2027 17:00:11 +0530
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Outreachy PATCH v2] doc: update stale cmd_*() signature examples
To: Cynthia Uche <herroyalpriestess@gmail.com>
Cc: christian.couder@gmail.com, git@vger.kernel.org,
 siddharthasthana31@gmail.com
References: <20261222101909.696-1-herroyalpriestess@gmail.com>
 <20261227235635.3310-1-herroyalpriestess@gmail.com>
Content-Language: en-US
From: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
In-Reply-To: <20261227235635.3310-1-herroyalpriestess@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/28/26 05:26, Cynthia Uche wrote:
> 2ac93bfcbc (builtin.h: update documentation, 2026-01-09) added the
> `struct repository *repo` parameter to the cmd_*() prototype in
> builtin.h, but several places still show the old signature:

Nit: I think that commit only touched the documentation. So, something 
like this may read better, no?

   2ac93bfcbc (builtin.h: update documentation, 2026-01-09) added the
   `struct repository *repo` parameter to the documented cmd_*()
   prototype in builtin.h, but several places still show the old
   signature:

> api-parse-options.adoc, MyFirstObjectWalk.adoc, api-trace2.adoc and
> a paragraph in builtin.h itself.
> 
> Update them to match. In api-trace2.adoc, the example is
> hypothetical and keeps using the_repository, so only the signature
> changes.
> 
> Also describe the `repo` parameter in builtin.h: when it is NULL,
> and that a `RUN_SETUP` command invoked with only `-h` or `--help-all`
> outside a repository gets a NULL `repo` instead of dying, so it
> must not dereference `repo` before handling those options.
> 

Nit: I wonder if we could rephrase the above as follows to keep it more 
easily readable and a bit more concise:

   Also document `repo` in builtin.h. Notably, even a `RUN_SETUP`
   command gets a NULL `repo` when run with only `-h` or `--help-all`
   outside a repository.

> Helped-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
> Mentored-by: Christian Couder <christian.couder@gmail.com>
> Mentored-by: Siddharth Asthana <siddharthasthana31@gmail.com>
> Signed-off-by: Cynthia Uche <herroyalpriestess@gmail.com>
> ---
> Changes since v1:
> 
> * Also fix the cmd_checkout() example in api-trace2.adoc, as
>    Kaartic suggested. The example is hypothetical and keeps using
>    the_repository, so only the signature changes.
> * Reword the paragraph about `repo` in builtin.h, to cover the case
>    where RUN_SETUP is demoted to RUN_SETUP_GENTLY for -h and
>    --help-all.
> 

Other than the couple of nits in the commit message, the change in this 
version looks good to me!

Thanks.

-- 
Sivaraam

