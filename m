Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796619812;
	b=OJ2XGUtgsWAe39xNUbpFSkrBlE6DcBV7u84dXz1DN0DV5CVCTINMODaFkEennwbLsH+7
	 rbIiDwsRKTcM1t2/8ixKs/JpefYftif7pWPbFaM6j4CKwiJaoF5zMiNS9a7+VEq1MbSQq
	 0WCldwdPf0QVJ7xaxyj4++AqlywRW5WlQDPfH/53mC3elIQuTqFJfa+Q4zwvx/yxfyOu5
	 4WBs8ylCimfOm/sWBsALuhjJbDQ7+vx0t17ASmBRKXUg5xvOV4CiNldRd9lh9rm752We7
	 F2WWkz18Zl6opuZuOk+v+G0816NLkWfXvQPVWQHnRCzXDO3UeM7e9wUVIIXMj5Ttdkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796619812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ULFU9BDsZjH3sWktvR/Zad0r4uoBJUWIf2gS5PpOeVk=;
	b=kHPzs6urnKFir2x8C4ZHmy+WUSMu1j8I5dx0h1F+MYYKYiTK3IsnZ2nrGDQBmR/9KKPc
	 Dlb3sVelpGAInS6ibXgDQvXI384oZtoFUdKZLMagiuMlDzQVUCKuYSpM+ou3eceUx3aT8
	 JY6/FOjeyv1jUXDH0al8e5PV16EFp+aQpkdzMp22jsDrvxufXkuGWuugmeE4KYgLOldSW
	 1z8DoSCnqoP8Wl3RWE803jIaFeZkJhumjPMm4G4EVoWxJA+dmlwXKYEtmIlqD2zKu7cHN
	 ggiN6koRYqSu3+VLAjY+rx7bPDq3CpRI0GdwaCiG9HzhRHnmU6PAfy6LhU6Ex3dKxYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elP68TeF;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD7A606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 05:03:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD7A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=elP68TeF
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1b5d5f9938cso3155781c88.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 21:03:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796619811; x=1797224611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ULFU9BDsZjH3sWktvR/Zad0r4uoBJUWIf2gS5PpOeVk=;
        b=elP68TeFt7W7e/3b6VKNURRtiqTUt6msrFwSs4aEaJw87Yo1ueSfoziuFRugDoi3eX
         DOY/OaDo2FoGQ/i7mCZr1lJ6KuvUpOy6T/TxIRFW0jzH5iCv+TpX0XjaAxo7V++KPnPH
         DraBH5Eht3gb1InmJArvnV5or/R6kVPNbjHYqmAqpn3q+ATeClmx8EsQNxhgFLEcON9/
         RA+IFaPtbDS/ICn1jlOB1lIp9qISHBbQVdpGM7ETSWJG/juureow96S5PD170vUiOmb3
         Lx4Q0FN3dUL3skf+zH9tiNz3hOCVfbt1OOVPRolijymYCGOMsCNNVXAzfgAhcWH+nZ4h
         X0qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796619811; x=1797224611;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ULFU9BDsZjH3sWktvR/Zad0r4uoBJUWIf2gS5PpOeVk=;
        b=UkdRG6srTVGQuj9mw0UIri+HZB5zaByBb+wMdJE4U3b/0TBXrvPd7avNzfTVuYOFQk
         kZ5J4BgUdwVMkxvtiyupffo5oe4lXFbWYllUFibzBIdwzTqrk3czzLlslMHg57OcvTfM
         Cotp3A4tqgQ82AiQaQkPv9Jl7X4MCs3kdngcqhRSIaP0ZGc5Q9FdpGvyt0869nvxWpLk
         RaNbA6FNGHnqXeuK8HvopMjPv+HOfIGc1qwFfdSwawQiCcObvnur+t0qKDrgatlWfdrm
         C0fHgkySzF6Qndovc/WWdemucG1vKnptTy9fnUQcNwLdIHJe1V7ShHiLxjhIEth9nTc9
         ObPA==
X-Gm-Message-State: APuU4Z8lsVboCOqkcXlCcN+zQTixLW+fIZ10wn7JEs5a1IwNHfN340nT
	aTZiqu1nX3lY6Qsf04Li872scZGHBrQyg4rwKzECFCexOJczjpWtByxLLpSs6jvn
X-Gm-Gg: AZFdTZeAumRfNCBC2SA4gy/gq3JY2RMfwJdKP6zPIMWwelcCOOxs9ZIP3FH1Q16jidL
	9b5+GNyPxNF8fP+Xg7FdoYX8VwEAC2tkU8ZNER0A+rpAKfHFjzMTb/thihClbOIqYFAEiQSgxht
	i/eIU5gZyQu8dqeLKbELyHFADgs0+JPhkd+jW52+Ba+tw4ImKOBseQj7cTbam/8yEPJlIp1jS5U
	wQXj154uVzQb36YScIyCzMX1jf3B6aGM+PRZDBZcpQ6JGxG0Fbye3teGDpq4Gd5KX7DESa5RTkM
	JByAIyKA2REXlvxhXTpFXS77utZnCsAIIeDvSj5e6/S7vmnTVbMZxuxJpVDNCfa2Fjy321sGTpD
	ATiW7L+oDX0CTZGgtlW6Vu0nA0itg3s1EOxNQC1Cos2FOUy6Jnd/omieEXjnBfahkM07/2H0vgZ
	gVGxCg8Zh9021pM7lkb2JUPE+u2ajCcB2r+OtctzaLX+UZH5qBckKL93eBVewSjOtEaiu1rc75k
	ipMxd0oNkhkkUpXZFk+wBILuDd0KjISGBcwQ8J8VTf5NRq3C3L1edw3norev7G88364UobWGsXO
	yNN1OVu6LuNNw5+guH1GQ5J2q6svI0742BnQJRw9XX8+snmvMWW8U5q87Ws1XnAJ4NYGgEc2qsM
	XIZlTNBoKLUGhU+zXY93cHxkbnRvuqDYigPfFeB/c2ijK
X-Received: by 2002:a05:701b:4594:20b0:1b5:23e7:3387 with SMTP id a92af1059eb24-1b5d711f9b0mr9234699c88.19.1796619810785;
        Sun, 06 Dec 2026 21:03:30 -0800 (PST)
Received: from localhost.localdomain ([2601:645:c100:ab8f:e5f7:6eee:f3d8:f368])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d63d0e64sm31034806c88.2.2026.12.06.21.03.29
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 21:03:30 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH v2 0/2] refs/files: sync symbolic refs to disk
Date: Sun,  6 Dec 2026 21:03:23 -0800
Message-Id: <20261207050325.23756-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <xmqqik16f1s3.fsf@gitster.g>
References: <xmqqik16f1s3.fsf@gitster.g>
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

With core.fsync=reference, symbolic refs like HEAD are never synced, so
a crash shortly after "git checkout" can leave HEAD empty. Patch 2 syncs
them in create_symref_lock().

Changes since v1:
 - New patch 1 makes write_ref_to_lockfile() pass the "fd" it already
   has to fsync_component(), instead of getting it from the lock again.
 - Patch 2 keeps the FILE pointer from fdopen_lock_file() in a local
   variable instead of calling get_lock_file_fp() again, and wraps the
   fsync_component() call.

Thanks for the review, Junio!

Aman Ganapathy (2):
  refs/files: use the fd we already have in write_ref_to_lockfile()
  refs/files: sync symbolic refs to disk

 refs/files-backend.c        | 11 ++++++++---
 t/t0600-reffiles-backend.sh | 29 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 3 deletions(-)

Range-diff against v1:
-:  ---------- > 1:  ec6de8d2c5 refs/files: use the fd we already have in write_ref_to_lockfile()
1:  0dd435d0d1 ! 2:  d7377c5496 refs/files: sync symbolic refs to disk
    @@ Commit message
         Fix this by flushing and syncing the lock file in create_symref_lock(),
         the same way the packed-refs file is synced.
     
    +    Helped-by: Junio C Hamano <gitster@pobox.com>
         Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
     
      ## refs/files-backend.c ##
    -@@ refs/files-backend.c: static int create_symref_lock(struct ref_lock *lock, const char *target,
    +@@ refs/files-backend.c: static int create_ref_symlink(struct ref_lock *lock, const char *target)
    + static int create_symref_lock(struct ref_lock *lock, const char *target,
    + 			      struct strbuf *err)
    + {
    +-	if (!fdopen_lock_file(&lock->lk, "w")) {
    ++	FILE *fp = fdopen_lock_file(&lock->lk, "w");
    ++
    ++	if (!fp) {
    + 		strbuf_addf(err, "unable to fdopen %s: %s",
    + 			     get_lock_file_path(&lock->lk), strerror(errno));
      		return -1;
      	}
      
     -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
    -+	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0 ||
    -+	    fflush(get_lock_file_fp(&lock->lk)) ||
    -+	    fsync_component(FSYNC_COMPONENT_REFERENCE, get_lock_file_fd(&lock->lk)) < 0) {
    ++	if (fprintf(fp, "ref: %s\n", target) < 0 ||
    ++	    fflush(fp) ||
    ++	    fsync_component(FSYNC_COMPONENT_REFERENCE,
    ++			    get_lock_file_fd(&lock->lk)) < 0) {
      		strbuf_addf(err, "unable to write to %s: %s",
      			     get_lock_file_path(&lock->lk), strerror(errno));
      		return -1;
-- 
2.39.5 (Apple Git-154)

