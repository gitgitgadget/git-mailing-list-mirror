Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797484263;
	b=5aLvE0vs7ALr/TjJRrgUxoFLkqOTqsAwIuLXaX6oM9PKfN/ZCOEmKfGW4HpQr59LhmxL
	 uZsfWWR5Mtx2lwwPmFlQamZQuRpMtbWkN99bhBWBBWQY6kb/WFNOtHfAyxZFBXZcRlJAf
	 yel7yKcEuJUofCdwwJrqXN3MQwm996LY/1ZlauqZPpb2x4RF+Y04hnjkr5rBkJj+rVWUJ
	 YFN+pqcE47jzrSuE7iEXFwv7x1DLLHL9gqpH7FDR7HcULh7dsaAvur8cb5qQxWu8oI51j
	 +z57MsJHX0aTwbKdoYf8oOmVvqu2NjEbsL1Im21LMZtpGC7lza/hliSUHUhHuiRbCZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797484263;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=161cTl+I13zoI+CPdzUMUJVgNxQPJiOMWGf/UpoOB/E=;
	b=rRecY2SwS7OsEUiduF4215kcBie6te7DqQGpBAMeyVnnHr1MiaoB2jnz2wITJd5N6YoI
	 D+uP7HsXk7KlMDvpNj/jYy0oMa/syp5KHx7s2f+qHrKgF+V7Vm6t7y8h2s6C3PmfquO6V
	 xU6X7bPVmN8uQCxxHK3VLs336g07m1ahBTXxz18rsKBEMFOyrmhE7Kh7/hxe2xsBZc/J2
	 qS4GQGHrDYhU0f9qdv6wfW9xnztrrxJRXv7PJXcG1ecLni7yJOLLPPPUu5JFdaeHDogiy
	 57s6uY0+yL1svF/84B3Li8k7dFEV1PG/oJ16cmkHa7i4cTmy30YIP33KKoKQ57KUDXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="ZfC/N8b7";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48BB6606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 05:11:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48BB6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZfC/N8b7
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387486ad5abso542846eec.0
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 21:11:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797484262; x=1798089062; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=161cTl+I13zoI+CPdzUMUJVgNxQPJiOMWGf/UpoOB/E=;
        b=ZfC/N8b75PY/H2Ak2eZjBsl5et1b3HfU5CTPjjHhLD7E3xF7jnCsH2AILO/0RnxjgI
         Nw8JG5NiaC5z2VFokJBHbR0Pg0cNKPI9/6OplIhjeh2unNfRsVC76YBQa64Plecxrgzb
         nIdEH8mdPciCVmfNlCytK7tzQdoFeWXRmfreG8oosRQwrGiVS9yxTcXwQ79lkgW5OJHI
         p7Zuilb13Eu4L+8x3yF6J85AnmiqImGR5UT6nBxjTUK93ODaNr8AwiAeDtRBphV19EVx
         lkqWCoTX8SqS9yET4DkepVSF2QwtTCZyz1Ra5q462Y6HYRm/Dr4hhfonMrmToKeC49aS
         DhTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797484262; x=1798089062;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=161cTl+I13zoI+CPdzUMUJVgNxQPJiOMWGf/UpoOB/E=;
        b=ZNvh8cvdyRikWzgux6rxZg6dUnSSNU9Vll0VF1kvZn7eXn2dVvzLHDEHb2jZMOFNQf
         OIt6fd7p4OHoua6nSGurOBqbGR9qxpL/4QDbPQzmSzHxiQXANNKq9mfcGXG2Vr8MLXNT
         DHAy9gkIVGrMgmmjRR7rHYa8gF3mze2TYEsNVyXmQqS748PRtwaev1jspDAo2IrAkzDx
         0wESrOXIJkRx4q1HP60t5VrRpBsqU82dnzjlqhbGqGmbIq0hH46cb+ta0XKdx4CTTqp3
         mPguXhXRw6fF1N8YkGB1sp/x0oxEheWODQF9jLpg8pRe+lUr92CdM9wYA0c5ufXvwz1H
         dYmA==
X-Gm-Message-State: AB4q+uF6AkRyDIoHp0qDoExqyTukhasBJfmhdLIQzC/xi4DRNJbmkeEC
	02m+YL3NksICi0rtih2tnSwqwNgrikiKr1YgtzatN/AmWQRCY3yhTfhTMmg9Q/0v
X-Gm-Gg: AZFdTZcT9Ko4bT/Ckcrhb9/mkoTwLChmkXnAMOsZnzc1rus69+NI64IOyNGwvCReW2B
	MHM3LwSuD4HTg9PcwY65dzNIISEspWFAK8pwlTD5xab+n0ME+PO5Ar1HZco32j2TGFwffRz3qo4
	bnJikAueFXtyUUbkEUOL6k1xvwt5fH7+ZO08hRz7kihtIFpp3iQ07RhN2cBExbCLVZJ9MBCEa8i
	yaV3osniCXH+nU9I2Ig6DdthjqyVF3LzkO/t15z2thZvLbHGxLhX58XFm95FgwsZx2IkfvAd4ep
	ujD1CXPsJ83kq5FJW4pv3vvMru/NbF2Rvyi/aeSSymflr/j+wBOhaBo9POF3yVwaGtTjijjRGSO
	eDwJkMWSa0IHphVbOqcco1od1I0eDj/Q5k3lf9bqJRWvOKSgsgpkh8R09+/BLswKlXt6iia/Nqv
	CPxyj+F5VOgmrgrmfnEQcap02e6iRV6kcEM9FlC5zNbZcOIPTjrOsXl/tTcAgFLxtpfsNR8gQzx
	0ubdN3wHABrOKpc3H8/0rJSvM/c66F2/m9LMNApIN8Cae3SqW0YkkGb2m6AYoXHAksy4UZ/G3Ex
	R3Kre1HNIFwKVnWLKhwKuJouCgYC4+7unBdqokjswAjwwNu38chzD8eLigcy4LNZfG/P2xzDlXJ
	Mq4+EpeleMIHDFjexKaNw1fa1pFjgsW8t9lbXSF3CrBkxbIIRBoeG5xzJc9P5KhVPIxnEePQ2al
	lmv9bJI7WEfWm6UWLibViglxpqLCsbqQ+8SQ==
X-Received: by 2002:a05:7300:cb85:b0:385:4c54:3c8c with SMTP id 5a478bee46e88-38a7220b2f7mr879312eec.1.1797484262227;
        Wed, 16 Dec 2026 21:11:02 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a41a003basm16515166eec.14.2026.12.16.21.11.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 21:11:01 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Git List <git@vger.kernel.org>,
	=?UTF-8?q?St=C3=A9fan=20Driaan=20Turvey?= <stefanturvey1912@gmail.com>,
	Alexander Shopov <ash@kambanaria.org>,
	Mikel Forcada <mikel.forcada@gmail.com>,
	Ralf Thielow <ralf.thielow@gmail.com>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>,
	=?UTF-8?q?Aindri=C3=BA=20Mac=20Giolla=20Eoin?= <aindriu80@gmail.com>,
	Bagas Sanjaya <bagasdotme@gmail.com>,
	Daniel Pereira <danielmaraboo@gmail.com>,
	Dimitriy Ryazantcev <DJm00n@mail.ru>,
	Peter Krefting <peter@softwolves.pp.se>,
	Emir SARI <bitigchi@me.com>,
	Arkadii Yakovets <ark@cho.red>,
	=?UTF-8?q?V=C5=A9=20Ti=E1=BA=BFn=20H=C6=B0ng?= <newcomerminecraft@gmail.com>,
	=?UTF-8?q?=E4=BE=9D=E4=BA=91?= <lilydjwg@gmail.com>,
	Yi-Jyun Pan <pan93412@gmail.com>,
	Coline Vitto <mnccrew@hotmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>,
	Abraham <abrahamadekunle50@gmail.com>
Subject: Re: [L10N] Kickoff for Git 2.98.0 translations
Date: Thu, 17 Dec 2026 13:10:48 +0800
Message-ID: <20261217051057.153990-1-worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <20261201020936.111304-1-worldhello.net@gmail.com>
References: <20261201020936.111304-1-worldhello.net@gmail.com>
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

Hi everyone,

One more thing to check before the Git 2.98.0 translation window
closes on December 19, even if you've already submitted your update.

Please search your PO file for "HUNKS SUMMARY". In the corresponding
msgstr, keep those two words in English at the start of the last line.
Git currently looks for that exact heading to print the hunk counts.

Leave the English msgid unchanged. Its last line reads:

    "HUNKS SUMMARY - Hunks: %d, USE: %d, SKIP: %d\n"

Change only the heading on the last line of msgstr, as shown below.

Brazilian Portuguese (pt_BR.po)

    -"RESUMO DE PEDAÇOS - Pedaços: %d, USAR: %d, PULAR: %d\n"
    +"HUNKS SUMMARY - Pedaços: %d, USAR: %d, PULAR: %d\n"

Simplified Chinese (zh_CN.po)

    -"补丁块摘要 - 块：%d，采用：%d，跳过：%d\n"
    +"HUNKS SUMMARY - 块：%d，采用：%d，跳过：%d\n"

Turkish (tr.po)

    -"PARÇALAR ÖZETİ - Parçalar: %d, KULLAN: %d, ATLA: %d\n"
    +"HUNKS SUMMARY - Parçalar: %d, KULLAN: %d, ATLA: %d\n"

Keep the heading uppercase, with one ASCII space between the words
and no leading whitespace. You can translate the rest of the line.
Please keep all three format specifiers and the final \n.

The AI review [1] of the Brazilian Portuguese translation [2] caught
this. I reproduced it in three languages. The problem is in Git's
handling of translated help text.

Abraham introduced the --no-auto-advance option in 417b181f99
(add-patch: allow interfile navigation when selecting hunks, 2026-02-14).
It lets you move between files while selecting hunks. The same
commit added the "HUNKS SUMMARY" line to the "?" help so you can
review your choices after deciding on all hunks in the current file.

To see it, run "git add -p --no-auto-advance" on a file with three
hunks. Answer "y", "n", then "y". Git returns to the first hunk.
Type "?" and look at the end of the help, just before the next prompt.

In English, Git shows the expected counts:

    P - print the current hunk using the pager
    ? - print help
    HUNKS SUMMARY - Hunks: 3, USE: 2, SKIP: 1

    (1/3) Stage this hunk (was: y) [y,n,q,a,d,K,J,g,/,e,p,P,?]?

In Brazilian Portuguese, the summary disappears:

    P - exibir o pedaço atual usando o paginador
    ? - imprimir ajuda
    (1/3) Preparar este pedaço (era: y) [y,n,q,a,d,K,J,g,/,e,p,P,?]?

The same happens in Simplified Chinese:

    P - 使用分页器打印当前块
    ? - 打印帮助
    (1/3) 暂存该块（原为：y） [y,n,q,a,d,K,J,g,/,e,p,P,?]?

In Turkish, the summary appears with literal %d placeholders:

    P - geçerli parçayı sayfalayıcıyı kullanarak yazdır
    ? - yardımı yazdır
    PARÇALAR ÖZETİ - Parçalar: %d, KULLAN: %d, ATLA: %d
    (1/3) Bu parça hazırlansın mı (eskisi: y) [y,n,q,a,d,K,J,g,/,e,p,P,?]?

Here's why. In add-patch.c [3], the summary and the command list
share a single gettext message. Git translates the whole message
before walking through it one line at a time [4]:

    const char *p = _(help_patch_remainder), *eol = p;

It only formats the counts if the translated line passes this test:

    if (all_decided && !strncmp(p, "HUNKS SUMMARY", 13)) {

All three translated headings fail that test. Git then filters the
line as if it were ordinary command help:

    if (*p != '?' && !strchr(s->buf.buf, *p))
            continue;

This drops the Portuguese and Chinese lines. The Turkish heading
starts with "P", which happens to be the command to print the hunk
using the pager. So Git prints the line as plain text, without
substituting the counts.

Keeping the heading in English is a temporary workaround for 2.98.0.
For the next release, I suggest moving the summary into a separate
gettext message and printing it after the command list. That would
let us translate the entire line without affecting the counts.

Thanks for checking your translations!

[1] https://github.com/git-l10n/git-l10n-ai-review/blob/main/2.98.0/ai-review-pt_BR-v1.md
[2] https://github.com/git-l10n/git-po/pull/979#issuecomment-7792270773
[3] https://github.com/git/git/blob/v2.98.0-rc2/add-patch.c#L1534-L1548
[4] https://github.com/git/git/blob/v2.98.0-rc2/add-patch.c#L1960-L1993

--
Jiang Xin
