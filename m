Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798844443;
	b=AoU/gT2Vi+9okexTwXVxGKRm8L6SbuhlfeZLnlEHnBV8+ijz0QEOMMoh9jj3jxLK04wn
	 sb63kVq5amUrsyiQID4gygO4Up851AqeAiAz08JqWqyLDz0YPzvQPQKuEVWKKsbZqs/Ty
	 2yzXDmhSH18BYmJmbRXwOwz//sZblqnKpnd7V33H5IfuYXJ1AK47D/J8ZdjR+hAbZGMN+
	 JqDL32n1GKoMpHnSvNOQBw58RaiPjI9iWyM+izbPfZ6hTvWs3UTVKJ1VCvSCtx34lwxYH
	 UAiVN0FCRRwD1YK0hCmT1sRY4mNm1XoBkKszJKnnUHemJYkGll7Woinuaq2V1b88cfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798844443;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Aynd4O0wqtDhNVccBjJPg3GpvCpwQUAtrqS8zdSbJy8=;
	b=toQG4jCoI7PR+IAcc0wnN4i2kkfwksGeIjNxIAk6NA8If25ynJ7AuRsI++1FSL0doOAZ
	 tHBzpMU/fMV2T3pNI0VVPgeMH4eUKrG2MilLhF3PCpWa8n+VQ84IZ4FvJhmmLXFavYmvE
	 gQnBVmzygbh2OXYBSQ6cRGFNjov+uM09L9rSkleKHB36HlOmZ3aWO7lv6z1O6lBvoXyfh
	 1MUoK+OCXsIC8+VDJnVZRGk2pJIRhIdE5MyykNsu+cdIvwc+lvzaORf+EfeciQfN7jrqw
	 LZY3/R3UY95H2Q4DAdVEVfTsAv5BNZ5Oo08Dhfva2vrAPk8JspWFcUjcEgswjXHR2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="S/MZW1Ew";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBE6E606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 23:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBE6E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=S/MZW1Ew
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f7607efdb3so79590955ad.3
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 15:00:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798844442; x=1799449242; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Aynd4O0wqtDhNVccBjJPg3GpvCpwQUAtrqS8zdSbJy8=;
        b=S/MZW1EwO94IYBQzHFaOWwAHzDDWkyeMM7MsLabJe8Ynlxe2ZOsIvUvgN4Io5DlTju
         3OMf5eIuu4BVow8lXOcxoA2DZKcNRrlaVLFJYkRtnEYTLQrfViSjQBZEpIsrjXkE9t43
         gesE1scQ9CeP8L0+TDYUyoHh1+zQ7r3oforTUD8mRrUvMKs8E6pg+mKAXobRVah+t7gA
         0yGrk0FG0Cu+Tkmc85Qrg51mRIbkmYVcbxj2zjdES2eSWY8EwyoKl/1oGna44xT5mBkk
         0z66v2Q7X+C7NcOQyp0nTVUrCs+ICzw9+ceMpyPoGiP7IuHG5DfPasdVzE66OVF5iXW6
         yHBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798844442; x=1799449242;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Aynd4O0wqtDhNVccBjJPg3GpvCpwQUAtrqS8zdSbJy8=;
        b=y2GfkAvywFLgFSPtjg4q4NFN+KpPK/pWFGke2veeTa5ZR/5H21nQFq7kmEs4iBNFJp
         9OU8idaMOFiw05pNnyNgTRyQYZv49jRae6cSMjS27r4EkCoiPObm3m38KSPOMO3OoHPp
         foU3EUX6dZp/UNmS3JvtSfPXcT6UjIxw5WB8u/69hdyaYvc8h6efVVx7rvJflJv2fjPT
         YnMetLzQjVNlPHH9fjAywJH10MCYVL+nBY5A/I9C9w1is8E8QKQ6a8cN+vOKX/gFp0Qv
         2knAjgT7qfxuzoGYPWdjBEpZOni7MReV3RYwsfUhLVxSwAhNL3fp+DdUrkbU0Te/gUSI
         fpHg==
X-Forwarded-Encrypted: i=1; AL+hErEYGNfiwDD8EIOd/ysWHBaCvjhuZXBKqYrG63bEGc/I9/qEAlclA/J2k3uBtw2uxTEeEgY=@vger.kernel.org
X-Gm-Message-State: AB4q+uGmVWOL2KSgxrLZ/ya0ogN2hcM+IIkO7kvgIPoBfvrasTvmWbov
	LDrU/FXi6O4bt34JHPmq1nZ6qEDFkAozY4H1ojZCcVoeSrT79rSLxyJ8
X-Gm-Gg: AZFdTZenY6umzTI5/C5PEUXleZgj6FOS4JGwWqB7oSGUG2mQYMcTVJLVi2va6HmWdFt
	V3jpdqPp73TOyZzbh7h1HnEjxkf5ypT5Yb9kIpupqoIlxL1qxSELwTob9cExEsa+uJ8TDRXjx9L
	Oddzw0+yLS1UmU7lDagJQYXdn+oeJggh9UR5g3bqulEh6uYPRUuwmMf11ET4oKys7OwjOJyJW1d
	Dr+Tn5HAAOXjWk3UmHej5dN1OJYHAd4aMpfKlshb9MRjgZgVnJXg78DKIz6a7syJlVPF6ebkWxL
	kUAJ+e+bO+SzVkpzgz6Qp2b+t8AIuectesytn04h3qNbe4VfceCCAmxppN/71P4mhR9kP2wxJFe
	qRG0paai0eP+V6X4lj5+aLx94hJPXSmn8O5vMu3N9XlrGR49cQPKl2QsDfONXJAFJun62/d01jY
	R/Q+xnkbZ1H/1WaJoXm+VOHPh+/h+smbrqlvRYn4hK5saO2uEqb5ypUYhACSwnVfUWCxIB8UGg4
	JVPfZvuYh7W3VgpBMg1yi6tVprCgnqmzTnjmASDxb6Axv0+/MTxcqaSjIHTeM+EcFZpk49ZPPFN
	VnHzGQkhIqxKdGfAD7QkhwRVw1jukMZU1jlR+9qP/+Dz4fXFSuPrAM/OowTWvEp9o/kMtXbm/LX
	6Pj77cy5Qr15BpuoTzB3fIMdRYlb1jErmPk/WzJnbwPLtQSU=
X-Received: by 2002:a17:90b:4fd2:b0:3bb:bd87:d2d7 with SMTP id 98e67ed59e1d1-3bbbd87d42fmr23597166a91.44.1798844439432;
        Fri, 01 Jan 2027 15:00:39 -0800 (PST)
Received: from google.com (233.131.125.34.bc.googleusercontent.com. [34.125.131.233])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bba839b713sm35376691a91.4.2027.01.01.15.00.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 15:00:38 -0800 (PST)
Date: Sat, 2 Jan 2027 00:00:35 +0100
From: Jonathan Nieder <jrnieder@gmail.com>
To: Ian Jackson <ijackson@chiark.greenend.org.uk>
Cc: Nicolas Sigounis <nicolas.sigounis@gmail.com>, git@vger.kernel.org,
	Paul Gevers <elbrus@debian.org>, Jeff King <peff@peff.net>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: [PATCH 3/3] verify-commit: stop ignoring SIGPIPE globally
Message-ID: <azgwEwND5aTzt592@google.com>
References: <27294.41562.886194.838010@chiark.greenend.org.uk>
 <CAGaRcztnmmkuZ7_caz98vfGVVVyDUcOsEpELJyqPQu4sBVoeeQ@mail.gmail.com>
 <azfiZKc1uG1DfxMu@google.com>
 <27447.60048.603336.835346@chiark.greenend.org.uk>
 <azguoXE0xfcm2UAs@google.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azguoXE0xfcm2UAs@google.com>

Similarly to the GPGME library, verify-commit sets signal(SIGPIPE,
SIG_IGN) for the entire process to avoid dying when writing commit
payloads to gpg --verify.  Because this bypasses sigchain, the ignored
disposition bleeds into the rest of the process (breaking the usual
Unix exit-when-no-one-is-listening behavior) and into child processes
such as gpg.program.

Meanwhile, since d281b45d754 (builtin/verify-tag.c: ignore SIGPIPE in
gpg-interface, 2016-04-05), gpg-interface.c already does its own
SIGPIPE ignoring surrounding pipe_command() calls. The only exception
is the ssh-keygen -Y check-novalidate call in
verify_ssh_signed_buffer().

Wrap that check-novalidate pipe_command() call with
sigchain_push_ignore(SIGPIPE) / sigchain_pop_ignore(SIGPIPE) to match
its neighbors, and remove the global signal(SIGPIPE, SIG_IGN) - this
way, child processes do not have to be affected by git's SIGPIPE
handling preferences.

Signed-off-by: Jonathan Nieder <jrnieder@gmail.com>
---
That's the end of the series.  Thanks for reading.

 builtin/verify-commit.c  |  3 ---
 gpg-interface.c          |  2 ++
 t/t7510-signed-commit.sh | 37 +++++++++++++++++++++++++++++++++++++
 3 files changed, 39 insertions(+), 3 deletions(-)

diff --git a/builtin/verify-commit.c b/builtin/verify-commit.c
index 62398acd721..f3aabf9f32a 100644
--- a/builtin/verify-commit.c
+++ b/builtin/verify-commit.c
@@ -74,9 +74,6 @@ int cmd_verify_commit(int argc,
 	if (verbose)
 		flags |= GPG_VERIFY_VERBOSE;
 
-	/* sometimes the program was terminated because this signal
-	 * was received in the process of writing the gpg input: */
-	signal(SIGPIPE, SIG_IGN);
 	while (i < argc)
 		if (verify_commit(repo, argv[i++], flags))
 			had_error = 1;
diff --git a/gpg-interface.c b/gpg-interface.c
index 8b3967e9c70..2e6c0a49879 100644
--- a/gpg-interface.c
+++ b/gpg-interface.c
@@ -525,8 +525,10 @@ static int verify_ssh_signed_buffer(struct signature_check *sigc,
 			     "-s", buffer_file->filename.buf,
 			     verify_time.buf,
 			     NULL);
+		sigchain_push_ignore(SIGPIPE);
 		pipe_command(&ssh_keygen, sigc->payload, sigc->payload_len,
 				   &ssh_keygen_out, 0, &ssh_keygen_err, 0);
+		sigchain_pop_ignore(SIGPIPE);
 
 		/*
 		 * Fail on unknown keys
diff --git a/t/t7510-signed-commit.sh b/t/t7510-signed-commit.sh
index 0c9a26d1d32..acf7cc9b264 100755
--- a/t/t7510-signed-commit.sh
+++ b/t/t7510-signed-commit.sh
@@ -472,4 +472,41 @@ test_expect_success GPG 'commit verifies with non-UTF-8 commit message' '
 	test_line_count = 1 lines
 '
 
+test_expect_success PERL,!MINGW \
+		'verify-commit invokes gpg.program with default SIGPIPE' '
+	test_when_finished "rm -f sigpipe-gpg sigpipe-gpg.out" &&
+	write_script sigpipe-gpg <<-\EOF &&
+	while
+		case "$1" in
+		--status-fd=*|--keyid-format=*) ;;
+		*) break ;;
+		esac
+	do
+		shift
+	done
+	case "$1" in
+	-bsau)
+		cat >/dev/null
+		echo "[GNUPG:] SIG_CREATED " >&2
+		echo "-----BEGIN PGP MESSAGE-----"
+		echo "fake"
+		echo "-----END PGP MESSAGE-----"
+		;;
+	--verify)
+		perl -e "
+			print qq(SIGPIPE=) .
+				(\$SIG{PIPE} || qq(DEFAULT)) .
+				qq(\n)
+		" >sigpipe-gpg.out
+		printf "\n[GNUPG:] GOODSIG 0000000000000000 Test\n"
+		exit 0
+		;;
+	esac
+	EOF
+	test_config gpg.program "$(pwd)/sigpipe-gpg" &&
+	git commit -S --allow-empty -m verify-sigpipe &&
+	git verify-commit HEAD &&
+	test_grep "^SIGPIPE=DEFAULT$" sigpipe-gpg.out
+'
+
 test_done
-- 
2.98.0.rc2.309.g53c45e8dc2

