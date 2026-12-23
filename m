Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798016928;
	b=upFtiZp9ljl8hXxs5fySsX3iw/XcMlCvCKAd4YzuFLJHk0gKQu++dpIRgpAl1hhsaM/y
	 PKUKgIl24yBiZaxV7Sq4gWNq3D7UZy6y3diiLw6by8ihLtaPbgScpgbMdCmZ6mOn+4MT0
	 95yEwBNoyDR2Bt/lIdxY8GK2+ouByqUo+Vwuik8oiUIDTGfdYAOh5OtTeo2ecXPHqH9pf
	 DC4FxVFGTaSR59cKc6R1/HHvtHYpH1NqZmfxzQ0ASAFk50AdIXSPW/250OldjHLI7jDtO
	 OuWJYu6my8t+cx6wO96f/maqWqUTuxFelsNR7Jw3mjaH+BxUzLbSGfNmHwlgJhLnwjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798016928;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yRaD2ObMaN27kekxOhIKxfb7isKfni4hSRWNHVcrJis=;
	b=0A1BuPTitiZbvWMjBoJYMst/+wTHBadmRL+kIjAdwDLuhQ3gvME4OrV3o10wGFbQ00cs
	 Ze73Ig4TOeTLrx0vfS95wp7nJZANr7iPQnRAVufASlvzCA0LdwytLIRJ7q807cYevRMEj
	 emwnbHRkwbJU/QhVBcIYspIIvoadtQ3jACHKkv+apJHUdNrDlW2rQPs9E/KBlqdyr3vhr
	 TnzobWo+Z40b1ZaxA6HnX1y1gWf8KvlSNxrKqxZ1OA5ThHMAcXWgjj3wi0pB3GZbFU4V3
	 zQCpxbmME0vakdVu1jmKPWMn11/QxkBokD05NIvzzLg2Z9ep8gshp1F6Pe5jL8aWlSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbqLnCWP;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4E5D606A333
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 09:08:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4E5D606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TbqLnCWP
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1aefd1bf74aso1542202c88.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 01:08:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798016927; x=1798621727; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yRaD2ObMaN27kekxOhIKxfb7isKfni4hSRWNHVcrJis=;
        b=TbqLnCWPnsmFLuowf6nhddlp1tklXe/aGhyegGKmsvT6jmTixDl4kMoFH9/4MwweHG
         R4kRu+MeXv5OcBmwhQyGP189dSUV8qNuZIgFqvrxIxMrQyKwj9y2/6iuokRanI4To3Fs
         +cLOtRt4v2rVmp85jIYgLIOffBzarzQe11DqDx1g6lJ8SYS+H7vV0OmydNsQUot41ftS
         g4EMa1iH3K0hfx6CM3ffpmrmnvXz5LqZGn/yvy84jH1zZDbiqxhexH7VuB4QZQCdmT1H
         g1he3xT5wD3Vd5aCCYP8yfpHf7/28zAWQJxy4esONsRjWLr4aFgrD8ClQmEBBmE5mXDD
         ds1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798016927; x=1798621727;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yRaD2ObMaN27kekxOhIKxfb7isKfni4hSRWNHVcrJis=;
        b=bkKjzQ6/c8Lm/jeDFRZ8ItwPXBrvhEyXrIUQWoCZ/k724SPQsG9qrmCCjWplWsloOa
         b8DYHhjANd1QAfvnT4V2GoemC/tvY1yfENHA2og9nKgwXnqn4iDIk0w/45TxLXXRM8vS
         Dthxk+Vmfz/jNRkMQuIuBB5WS8p+pos9AK3tuNh6vYXCvDf3C2Ik0qomaEatMPgEjxVn
         EK9Vhq3Kpwpgq70eQft9KndcvgOwTGVx6Ks8WHpnxSSW7SEKWstvnN3+8hRILVf9lbyr
         qvp/xUplkrc+6V0fEF/hPeaPYsRqMk2T1usCUzkLyQ0/77ZP1YzO2cP0f14+SE1BNZxJ
         i7bA==
X-Gm-Message-State: AB4q+uFT/xJYXarmD9j16ddAUQg1hLML0r4xi6KCvEtcU1E/+ZSEk50P
	tsWdrbpUSoSdT/lMkfdNdKHxEtICUfE8AwdUN761VUAN6zZREv7WMDjh4l0UwhowZVE=
X-Gm-Gg: AZFdTZdLsvi0Mi0Iqlp+kVRSY9jnvuiTqfJpvvqYTe/eOqpKIpjGYI/pHWYXeJjaH0u
	Gk+jh5z08WYdsmWTpGElxLVyEq7oz+IaVF6CykQTIu+cHajVC29BIN2wKaC2yqt7Qwy0u3o65ni
	6ZbUCJjgqE2lBZxsZ8gtTC4BFP1K8ws8yOcMMCShI+iRbqsimOkpGPGtUuJg4ifK9ZBIWisxtc7
	/JhlJnKNMdR0+TGdDXKLwN4kY5DAvr4hAFFvd0TSBuwonEuPp/T8QUdWEa9k1QAMmv9m4J6+2Js
	UVI2FDUHSC6xYzW8peU63V+1U+jPW3V5nGc3mvui9i5bAydqDffUrMaPDaRuVcWqfSKsnryUXTv
	JXoBh5QumSpIf57UCkUcjIJR11aOQ77ECJK6Cp/MmoPIUdUB2Qoc0llC5e19U7GkWA2GwaVsvaY
	vj61q0gpjBqcWqZPsLzoENDM681es7sLK+ZVSiWrxC9KefPccazvlZnXLwcCFWHhoMSBBN64IOL
	vsiwkD8xxO6qhBygMdR1xnSL+Ll1M82K1oqeDxRGRHQzhBNM7NKPWwcZqTO1eXdkhAlv1bcrdlg
	EczqTUY7XL+jCTtoRDHHUFLjtGXLlDXBStStdGld1gMQ5bhO4e5E4fOvATarXQXvhM86D9aORhq
	7rOqyOXg4G1zDtvVrzl6PcB1ZGv8ab7h+6BriCSZ9jImENIuflCfaGd9jSKNMMhYByFV6NVrdSu
	2iuoFQ688r3U5PSVOeErSU2jMz
X-Received: by 2002:a05:701a:cbc1:20b0:1b7:81c7:6200 with SMTP id a92af1059eb24-1c8b6996d06mr5796512c88.10.1798016926348;
        Wed, 23 Dec 2026 01:08:46 -0800 (PST)
Received: from localhost.localdomain ([122.172.82.199])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c49572fea9sm29477260c88.4.2026.12.23.01.08.43
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 23 Dec 2026 01:08:46 -0800 (PST)
From: Manthan Gupta <manthangupta109@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	jltobler@gmail.com,
	lists@haller-berlin.de,
	peff@peff.net,
	newren@gmail.com,
	Manthan Gupta <manthangupta109@gmail.com>
Subject: [PATCH v2] object-file: recreate vanished fan-out directory and retry
Date: Wed, 23 Dec 2026 14:38:13 +0530
Message-ID: <20261223090839.12178-1-manthangupta109@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <ayP507UhZaldp6f-@pks.im>
References: <ayP507UhZaldp6f-@pks.im>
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

When many clients push at the same time, sometimes an empty objects/xx
directory is cleaned up by git prune-packed (run by auto-maintenance)
just before the objects are moved into it. The push is then rejected
with "unable to migrate objects to permanent storage".

Recreate the directory and retry, up to the existing retry limit.

Signed-off-by: Manthan Gupta <manthangupta109@gmail.com>
---
 object-file.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/object-file.c b/object-file.c
index 4c3e9d960e..f8afdaa06d 100644
--- a/object-file.c
+++ b/object-file.c
@@ -430,6 +430,10 @@ int finalize_object_file_flags(struct repository *repo,
 			ret = errno;
 	}
 	if (ret) {
+		/* a concurrent prune may have removed the empty directory */
+		if (ret == ENOENT && retries++ <= 5 &&
+		    !safe_create_leading_directories_const(repo, filename))
+			goto retry;
 		if (ret != EEXIST) {
 			int saved_errno = errno;
 			unlink_or_warn(tmpfile);
-- 
2.55.0

