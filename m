Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798883781;
	b=MVTexa5m7DNOSA4aTA4fCMsAmwMURhjg3BQCaN9fP4/mlfsH0oEpAH7d+2osCch2qEtK
	 bHMQsSrSE5ranMc3IvswF51rupRmkra3U9Wpsn56kbTW1EJd1Zsii5oycBjkCaT0E7Xs/
	 OhoTONJ68DLLEiX74qaf24jfr3j0HZt8BdmBMSaD6iOotfAssmQyerY+9QMRC3NHZ6B+X
	 uCSIgjn/i03mHrANUzhaiXZcra9DQEQAMmRZT6TbjAKz6ZkFKxGvX9fQ5hbcfBV8rAgOO
	 RikFsJGPi2vOU6H/gsdUC1YNhofSwper/olgsczXkC15zrWeml6Ef+Lo7OaDYTUZBEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798883781;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 X-Unsent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=ZdUnfqOX2UESLE3Gc5Fq8/0uKCVrpIi7wHCyu3Qi/zE=;
	b=U3XTQy8FS4ZYJ5QkEIanKy0rtDN64BUPLcKlfUks0VauQc1g74D5k2w8AmytPy0JxwZM
	 sRg2nkzXyLI0hZCR706vAAq7B2PJa+QXUVih4oFyTSIqgoBT1IqyYGXtN/8sT3/P6HDLF
	 qnBtfxroWbWZ1Ygv2cBZV/RaOD3jtNfOeIzQYaiAYVAeiujVPLrXw2StZMZBbFl6LT/7O
	 k9SHHfF8EKj8xBQn1w3j/rSdK1rhH1XZuNg20NtwWfHCpTZG0lx1jlfDEPD4yfiTXI7dd
	 iTJV1Gu/CbZFW4kn2Gg0Pxn+i/xhIk5/On/WYW9XGpltC66okD6U2ycf00ngWh9a7qA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFnjeDe7;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7DEA606A684
	for <git@vger.kernel.org>; Sat,  2 Jan 2027 09:56:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D7DEA606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rFnjeDe7
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bba60271d7so82903895e9.2
        for <git@vger.kernel.org>; Sat, 02 Jan 2027 01:56:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798883779; x=1799488579; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ZdUnfqOX2UESLE3Gc5Fq8/0uKCVrpIi7wHCyu3Qi/zE=;
        b=rFnjeDe76iizM7g0DWAUNCIjF5V+xuhJQu4DT/pJtTLsqp8GmoOL+QYNPQs/UuG3Ck
         8tJQyBwrQUcRGM3QVb+DI9yF/gCubCVs8E8JREW/FImEzqKkwi9yOZvmz5tWED0nuKi/
         L3/mhknXORpO4JzTic6KlwZoTs0o0NlSYm8drSgWR5z28KF93/rljp0/zRRFeZoIgoMD
         rwFMG8vDqgHsJOZhPvvXj+wggVbHnQ8xSExeDQRaFi5ajAoZy1SMPl0N522z76x7aZX+
         UaTJ8FC3gcS1QSvqYc2mk1mXzjFp7Wy8kFI1E28q1v5QZNAfKYot1iYMBJc0nz89rIXR
         aPJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798883779; x=1799488579;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZdUnfqOX2UESLE3Gc5Fq8/0uKCVrpIi7wHCyu3Qi/zE=;
        b=ldVF6+5BVp0qht4YONlSy/H3O516bhxjdygmyAVBycS0+lP3PBvJokFZPfP4sd9naf
         IeosM/0awRkyH7w1YY4ewG+FxjKYKHv+/24OEG8IqKTNvBFuhDVkLcTRqMviN6qtaGWr
         rrMj53tlsbd146Qvh1XajNsM0HD2Gl+0Q5O0cuDHSmP3anC3kHdsz5R677KYE51osqJc
         qvSJmPSsVS0ne7JSLaAfy1I4DQ+qT4RsJZ6s9LKTPe+1SaJfv+qdlkIWZfNa13VJWx40
         YV7aPL9bZWc+G10pODBxJPV7BfoT9GETUD8sMwP6/7734P1m3pWEukzobwbdVhSAiuNE
         ubTA==
X-Forwarded-Encrypted: i=1; AL+hErEuh7KZezeGLYNz7NP8tdfCWPAY7LrNWlxInD/CNT9hr28RqdJkzxcoVkyQilzx72HoUQ0=@vger.kernel.org
X-Gm-Message-State: AB4q+uH0dApq4rapZ/T8e25B+VaUJSoU7coSlb7hbNg7xUvNPZce39g+
	7gq1o+CyNx3YamTbmyjpztcrJhafs9SvRwtbzx+kk4N4iaSVHRctIh2W
X-Gm-Gg: AZFdTZcB2GfT9iZ/dZVtpMdj8ME5SjjRW4uwvwh0Dwcqu5Phy507UDd130+j9oMxS/8
	OF7fQ0MF65rNL/MD6aTThz1y/hDdSyaW+YpDIeebJo3aulV8pbrz2oWbxYKmFDoqGgBTWIW5MSh
	1fQYno0Tv49mi9SIqcgzMrbPjJkC2+B5he+mXhUmO/HAnO4du0vwD2F1CCnBQDAhmuD8rq1qLVv
	bLn2jqXoP7y6bPYoYdK6dnaXHPxy1PBgRrjs2pAFiRCjprHQ2vbz3mHB01Q9WhZfl+OZpGyGTPP
	pv7eQC/ylla5Cvt7n/73vqdWAXdQ+l5ArX23ur6IIrYPmjaLcCGCoZIReImdhA3vV/U4i6R7co5
	H5CXrZWFMFIx1kwb4UHgjnf6EGyeOGqxkGuSNr0oe7PXAh9Io+JzytdhOyMaTh1gQ3zPkX16Zhg
	iZU43H2j97kf5IgyE4B0b99ZTHxlaReJuEAORMBdqOA/4OAdmwFRT6pQTJ7YFR1uqIHouSfFZKq
	Auk2nBl2+VIVve5xvKthE+z/qBuUkZJ8yBNL1LPz1QepeqBrJLSCQdKx7PTsM7UwEmN/x8Xwbkv
	YOoVij5uVCg9pCgs97/LwwK21zGGOG9m0C/l7qu/Latjh1vimcuW4wmgKcc9+kXJpvL3a3bR5sO
	zoZ6DLm3Y2oCemvQjXMPyciEwZ7PLvwD+G64HvoT+Ae5f
X-Received: by 2002:a05:600c:e554:b0:4bd:b2e4:9896 with SMTP id 5b1f17b1804b1-4bdcf85eba8mr472487605e9.3.1798883778975;
        Sat, 02 Jan 2027 01:56:18 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2e934bsm1054632405e9.3.2027.01.02.01.56.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 01:56:17 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Erik Cervin-Edin <erik@cervined.in>,
	git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com
Subject: Re: [PATCH v6 0/3] commit: allow -m/-F/-c/-C for all --fixup variants
Date: Sat,  2 Jan 2027 09:56:07 +0000
Message-ID: <20270102095607.2868617-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <cover.1796594372.git.erik@cervined.in>
References: <cover.1795867565.git.erik@cervined.in> <cover.1796594372.git.erik@cervined.in>
X-Unsent: 1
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

Erik Cervin-Edin wrote:
> Today only -m works with plain --fixup, and neither -m nor -F works
> with --fixup=amend: or --fixup=reword:, which makes those modes
> awkward to drive non-interactively.
>
>   * 1/3 is a preparatory refactor that writes the --fixup subject before
>     choosing the message source, like --squash does.
>
>   * 2/3 lets -m and -F supply the message for all --fixup variants.
>
>   * 3/3 does the same for -c/-C, so that all four message sources behave
>     consistently across the plain, amend, and reword forms.

Thank you for tackling this! I'd like to see it go in. The patches look
good to me, and trying the new combinations with --edit, --signoff,
empty messages and an actual autosquash turned up no problems.

One nit: the synopsis still shows -c/-C and --fixup as mutually
exclusive:

  git commit ...
    [(-c | -C | --squash) <commit> | --fixup [(amend|reword):]<commit>]
    [-F <file> | -m <msg>] ...

That was already wrong for --squash, and it incorrectly implies that
-c/-C can be combined with -F or -m. Regrouping would fix all of that:

  git commit ...
    [--squash <commit> | --fixup [(amend|reword):]<commit>]
    [(-c | -C) <commit> | -F <file> | -m <msg>] ...

That would also be a chance to rewrap the synopsis to fit 80 columns in
the man page.

builtin_commit_usage would need the same changes, as t0450 checks that
the two match.

Regards,
Andy
