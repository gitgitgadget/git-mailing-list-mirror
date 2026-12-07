Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619827;
	b=oEUPp6u0/y1qOquqbRe5WMYkWmKwSL8LoOvRhiUh8GEEo8YfrByZn/PcRPa1h6tjqxKG
	 T56I0CunTWz9YZHwiG8VxNLv9sYzImH1G74UfrUvXBN6e9C1+MjwKAXU90w5HVoL/N6MH
	 URlkDUVvsdTkHxZYlb5N7nXOWl98aGC2vb/qnZXonJd38eYBNymf4aRg98ThSTJC2Lx3v
	 MrtWR7UmglnUwDI1f/RwX2nTaWhAuhUbWUcRgPn0Mr/6WTPWme1rm1EiMoF9Cr2SDXRGo
	 geKkewUYB0XlzGEuG/REB2TFhFz0G6tHsvx1PEPu88D7n9eDHHBUxMPih3Ty1QkGnmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619827;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
	b=07s4irR04loUXcOW2hvkAgRj8noj+NyT08zHL26OjpsBD5yydks4YfV7RfnY30LmtFlV
	 BUtgZvRfFwv63gAbSdjvp8hXW6ut35yVMJa3RbMfR+1FCz/VxeLiAva2OOiscd8Fh+Be+
	 OdMz9Uh+xjCSdBGM2e4VW804OcDD8/6LUK7HB3YRepllad6QNVwXN//WKKaIRHpapybqN
	 5ltP6g2cYdFQpaMMO6DCWe/yZXSvAfUCBHPpp3C0ilpj3SbrvFmw5wjZJGa3eQToOwif2
	 NC40PFEtzbfZzLTdsJXL4JbXWzwKjfl8NH5/Ap26QdWt176AkFBWOB4FuKy9CHAG0jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqZNEhBj;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C04C606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:03:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C04C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kqZNEhBj
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-18818daa3e7so2397550c88.0
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 21:03:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619826; x=1797224626; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
        b=kqZNEhBj0rBAn3ZLfsK0Kp+DoW4Q1ZeHzBjUFZqn0uXN5z7Z07yzDPrnZ4FxfLWCkL
         ML5dV87gjx+U44FDCSFWDhatNPt3IRzz43rSTzXuJmU4oT4ZBJcsvHzPIEiitHeiLPwZ
         IbCJGj4tZm5khfd7kMIjdTsZCBCTmrEMZpnCOLUVqqRvixCwvtvuiGOT9Sh0hIBcLdSn
         DkwA7l6pul721uTQEStcvG47f4PjmcNeEPISykPJsHPdSsLux47NJlnoYmBkuCabBzAK
         D7N5lJykemw1S7wFGqZf9n9G8Fq2Ig4iYWp66bqvw+yndjYID92abgH7dkzLEVW52nf+
         s82g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619826; x=1797224626;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=22tzmq4TA7FU4B3DrTUMvxjZB8/KHmrWGS5fzLpAO9c=;
        b=CnjXEOI/0vb1OCQLs52OQDGUN/hZ402xDpErzbFB7LJVQ1+jXlN+OMx6S+xs9a7/qE
         bIhPMGmHiCg1VnMMAvbGAD/7i0iio/CpdktYYaVXCFiiSNbX6etHJksfCy5ncsxfYvPR
         eJozb0H6YrP32k64ZHGktI333qqD+HuIoTWurRxVI4gfmSiSJ2sB9R0VQ/jBzOmGxURI
         Ezj3X6vEdmr1MAfifAuuh/hw58q94yq3DzgiKx/Eq4g4++wOPcOYA5Ws+/owV4ahEIJM
         QRyPXAyC3aD+mFdXuwE2g/9l+cQoEMPtULzLgMQvvkDNEmYqqYKE0YLsMvvyfjS+rNGR
         jAdw==
X-Gm-Message-State: APuU4Z9tT+dQtzVHN8U3C8jLoBEo/hGoFAPpglmZkC4Yc+UaIa37v3y1
	LmkRm0EA8risfvI50PPnY3iRXXpwED03bb6Or2j9TbA2ZRoZZdZNIC7hAzhk2jqI
X-Gm-Gg: AZFdTZcdBV7S3Cm4JQNB7ATn25SKV+BE8xRNhKHZZiPFw39xFCmfvckmonwMd18TZiL
	wki2tuNQpSjxTsNosp74Q7EE8zuUtpY6NPM3WRjI3r8m/K5f72yQpOmcTz9P5TPmd7xzX0mE+58
	5IECih9AiVR2F6KENZtqwl/7DNjFCkE0xUmMIE144mtD0+AcUTlKzGL0vN85/2cItzXyjo/9B25
	5mJZbqLrhPbr+YuxoiMeWp7RrxVyu6mKJZ/65ujr+c62Kzb2rJ8tSZe2T375KWT9ABTQLwlXb/J
	2NuSXN5etSJL+XMOc8VQIXLcW8dLvRKh8ISmZEnl9L3tOATH8ceyz5W+ejltwhVifN2Rx9N9RS7
	Qu7mpqcLdrGmNtHb1QtXtgkK341eA0Metmt6bxd4BUXHIwGl4P11/o1yhnSaI4rLfj5vxXxYWVk
	X92+sd1BWvxN7AcQOwW9TWgKl9kTj/rn0QYs+sVw8RG6/V99KJ3cmHUULE0L0C1pe8YxYoKfbGC
	4GewLV5LWwC1TbkKQj1fx0NlOURLERnbFR/NI2uMHhEMVer9OUbey2AQCh1qcKZnDzFoiinaE+j
	UQ/Dyk5vm/zEb4PSjOuyzY9yZiAz5dyTgt2jHubDgaUJtv69XEcBCzqaf/SID6nojEw8Jg5pm3q
	wp4khdzJxWdBPpOL6GzRQql0=
X-Received: by 2002:a05:7022:e1f:b0:1b5:64c0:d2be with SMTP id a92af1059eb24-1b5d710d43amr14753358c88.19.1796619826253;
        Sun, 06 Dec 2026 21:03:46 -0800 (PST)
Received: from localhost.localdomain ([2601:645:c100:ab8f:e5f7:6eee:f3d8:f368])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm31034806c88.2.2026.12.06.21.03.45
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:03:45 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v2 1/2] refs/files: use the fd we already have in write_ref_to_lockfile()
Date: Sun,  6 Dec 2026 21:03:24 -0800
Message-Id: <20261207050325.23756-2-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261207050325.23756-1-amanganapathy@gmail.com>
References: <xmqqik16f1s3.fsf@gitster.g>
 <20261207050325.23756-1-amanganapathy@gmail.com>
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

write_ref_to_lockfile() stores the lock file's descriptor in "fd" and
writes the ref through it, but then asks the lock for the descriptor
again when syncing it. Use "fd" there as well.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 refs/files-backend.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/refs/files-backend.c b/refs/files-backend.c
index 1bdb16c0e7..ae12d61471 100644
--- a/refs/files-backend.c
+++ b/refs/files-backend.c
@@ -2087,7 +2087,7 @@ static enum ref_transaction_error write_ref_to_lockfile(struct files_ref_store *
 	fd = get_lock_file_fd(&lock->lk);
 	if (write_in_full(fd, oid_to_hex(oid), refs->base.repo->hash_algo->hexsz) < 0 ||
 	    write_in_full(fd, &term, 1) < 0 ||
-	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0 ||
+	    fsync_component(FSYNC_COMPONENT_REFERENCE, fd) < 0 ||
 	    close_ref_gently(lock) < 0) {
 		strbuf_addf(err,
 			    "couldn't write '%s'", get_lock_file_path(&lock->lk));
-- 
2.39.5 (Apple Git-154)

