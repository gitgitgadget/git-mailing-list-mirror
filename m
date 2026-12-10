Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796876273;
	b=HR0P8Pd7JZxaSldOQgeQ9ul3HyX4qCyZ+GXfB/EVK6dgim03q8H6o6HVhyokoHDyszBr
	 R635qUiSERT1PGnXWkYnbDrP7Igk3n0O7o0cMhQ0kT8zdAYS94bQJreztXmWk+DzEEABO
	 bb/hdBuw6yPacaqP0kucmiUIikjGcxJOm7m8ccoNT+FcXiEZ5ihU9v5sIwyJymQ8kpvLL
	 ecljIUjiFT2yh8UCQzM1PUuD46NioTNdOrHI8ath9mMXReayhUChF/90Kgn0BhhmI/AX+
	 fiM23BMhhYu7zKeQoioL0PmgVySSnY4oBWL13j5s1BnpbPmbnkGF6B8EV3D1zDLjVgg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796876273;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=UW7Ct0WAiYIy2LKwRN3tjUBrOBvvb1itNr1ncOUXDJU=;
	b=2hPSKm9I6KQlLGJDSWA0nGX26dsb3YL6+trztIBQKgoA+Rfxk4cLBTAAl0XP4Smd+HJE
	 E9/DIA5QUoEQm7GBZQKihMheFftSjsGIkWMU4IgNbfeHNzklnLfaKDSD8IevG06CZyqk5
	 qivCu6zVsP+ZTN9G9yeBZFPzHfqOGZz10Hp3uM28oEVQzN2y7YGrTrPFW4Nl0ousxIHTP
	 wD495dWli0YnOjyxWrT9zAn2hi7hx/HDbSAbYzBCcLImDltdOsmPRYp6Syq6u5cbp0w69
	 BWLKi41lfoFIaMXtcNHVk5hp9cJx/kghyrEgLxd1AYe7APawSUY1rhwJ8NK5c4zOjqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AWbGeiZI;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AEB9606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AEB9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AWbGeiZI
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-cd69954c755so1192626a12.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 20:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796876272; x=1797481072; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=UW7Ct0WAiYIy2LKwRN3tjUBrOBvvb1itNr1ncOUXDJU=;
        b=AWbGeiZI0YLmLdXEcuz7dGRud3fiOuxxfBY//4IThu2t8wq/wKLIw107hCt3aYyfFr
         eXYopH8qJAWchC7lPbNGkohzVBzoJdRcWCHIriremiEii7CshmO5eZdWzfhPtanXV4OU
         B/9tdalAOCrkMjde+KQGWzad6JWh8hN9qi9QehBHaoxz433+mjhI88Z+FzPw8aGYL3qJ
         JQ3QJlTV+AqCifGBO+BAk8uDat6DuoWOZr9jzhjabP0VvQo8M8rfbtC2OGSTetrOmImY
         oiBD35GRecNBu1dxyaElX6RSWtAOnJDK1LLLcbuOAWKNGj0jOtFhgGwTKTeZ2swFRokq
         BcFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796876272; x=1797481072;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UW7Ct0WAiYIy2LKwRN3tjUBrOBvvb1itNr1ncOUXDJU=;
        b=MwsTIocMQucOn3fDm4zSazKPNua01ET86nt1yQZpvafUxGYxHF5GCO0ZEl4LkGpZwd
         DcOGeVIPI63d4cwYrQ++vi4MdtdfC/cTUhbvjQurkRZ7JBgqk8rx7uTIOaSKutu2LTJA
         K7hkxVqSOLloy7Msbeju4jgHfPvyBnXoR1anrD6sMXhnYDXbiSUKpSipOqIjLOa2DDBN
         JLS5Ijqlf1zqdlMUuDgGtn2QEoJeuERH1jbua4DGyoQiyeimneOL75ZVPWU2MsMXsrX7
         1IW2WT9yS479sb95j10jLu8jKOnONEftCpGuE9Rsm8oRw5M9cM8eMZQptew5e3atUl5e
         rq7A==
X-Gm-Message-State: APuU4Z+N91ltxyOWFrPKkZ9bxqDSeNPIUeHusDIl2dj5Cuv3oXAzlO88
	r6nDtFSkmlitqeKc1iMgD2hvgll3arhOAj39RnH4OlIMAcY62nqhRWKUBxW99w==
X-Gm-Gg: AZFdTZfnS9oLTMb8ZPb2748hGfQ9+JokDQgPFy51r2iEXfWmKb0Q1/v5mvb1fcUVGAV
	6q2sdGqUwIRKL82emsb264r716dUCjq/NuvSyNTb2ZKMLW0Zg+5U3Iq2zTyXO72DhwVstk79oC9
	/1weBT/v3fPLnpFC2fy7mOZwaq4UzFEfbyszT5BSdeVA3CPKb9qc6YMoShHWBEEd9h0SWY8hR0A
	Rj9BW8Fm64qYzMlucaO4QQ4KQgP80ybV8gqnuMnZuh8+kEHc4+j/YzfEp2jT29kXXGMvJxhqjLI
	swzLIcDM852GBF5SvmWHC6Fe+5bdv2lY/SLRVZ9ESysqFlkfTK6QD8WeX69+UOXaPN0ihde2Qub
	MC7TaTnUL6Q/MPPBW3FV1tEGixPgtpRejm7qLXoJIMrYrj25MZ1Xb4EYf8vFwKyTrRp/sbo4PTA
	r0tuqVnm4zeV4pqyLRFNvAA5a2CuSF9DSzzRc78/OXzqGL+WLK5bCnhHyQ2x9jKTGI7QvIPveL+
	aq+aa8u/NZZZ1md4BturPAdlvxp+x595pu5xQS7VDRk1Xp1tv8E4vvyj7T8yVRZwg3RdBcEAfcz
	JHwLrPjitxwnlcpByYfUBgj1uMUwwxLS
X-Received: by 2002:a05:6a20:431f:b0:41a:c775:b22 with SMTP id adf61e73a8af0-41c5b7e4a91mr5567696637.46.1796876272389;
        Wed, 09 Dec 2026 20:17:52 -0800 (PST)
Received: from [127.0.0.1] ([20.72.212.244])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1747951fasm2697804a12.7.2026.12.09.20.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 20:17:51 -0800 (PST)
Message-Id: <pull.2323.v3.git.1796876271262.gitgitgadget@gmail.com>
In-Reply-To: <pull.2323.git.1795246845186.gitgitgadget@gmail.com>
References: <pull.2323.git.1795246845186.gitgitgadget@gmail.com>
From: "Wonseok Oh via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 04:17:51 +0000
Subject: [PATCH v3] fast-import: die on EOF after an inline M command
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
    Wonseok Oh <wonseok_oh@korea.ac.kr>,
    Wonseok Oh <marinelay7@gmail.com>

From: Wonseok Oh <marinelay7@gmail.com>

After "M <mode> inline <path>", fast-import expects a "data" command
with the file contents. If the input ends before that, file_change_m()
exits its read loop without setting 'oid' and still adds the path to
the tree. The path then points to whatever 'oid' holds, such as stack
garbage or the blob of an earlier inline "M", and fast-import exits 0.

This started with 7ffde293f2 (fast-import: only allow cat-blob requests
where it makes sense, 2019-02-20), which turned the single read before
the "data" command into a loop so that "cat-blob" could come first.
Before that commit, fast-import called read_next_command() and then
parse_and_store_blob() without checking for EOF, and parse_data() died
on the missing "data" command.

Restore that behavior by not exiting the loop on EOF. Now that
strbuf_getwholeline() clears the buffer on EOF, command_buf is empty
after the input ends. An empty buffer does not match "cat-blob", so we
fall through to parse_data(), which dies with "expected 'data n'
command" as before. That is why the loop can ignore what
read_next_command() returns.

Signed-off-by: Wonseok Oh <marinelay7@gmail.com>
---
    fast-import: die on EOF after an inline M command
    
    This is based on jc/strbuf-getwholeline-eof.
    
    Changes since v2:
    
     * Rebased on jc/strbuf-getwholeline-eof, as Junio suggested. With that
       series, command_buf is empty after EOF, so the loop no longer needs
       its own EOF check, and the code is back to the v1 change. The
       unterminated "cat-blob" case from v2 no longer loops.
     * Reworded the commit message: it now names the commit that introduced
       the bug, and also covers the case where the path gets the blob of an
       earlier inline "M".

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2323%2Fmarinelay%2Ffast-import-inline-eof-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2323/marinelay/fast-import-inline-eof-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2323

Range-diff vs v2:

 1:  1736db5ae9 ! 1:  213eb7b865 fast-import: die on EOF after an inline M command
     @@ Metadata
       ## Commit message ##
          fast-import: die on EOF after an inline M command
      
     -    After "M <mode> inline <path>", fast-import expects a "data" command.
     -    If the input ends there, file_change_m() leaves its read loop without
     -    reading any data and writes an uninitialized object ID into the tree.
     -    fast-import then exits 0, and "git fsck" reports a missing blob.
     +    After "M <mode> inline <path>", fast-import expects a "data" command
     +    with the file contents. If the input ends before that, file_change_m()
     +    exits its read loop without setting 'oid' and still adds the path to
     +    the tree. The path then points to whatever 'oid' holds, such as stack
     +    garbage or the blob of an earlier inline "M", and fast-import exits 0.
      
     -    Die when read_next_command() returns EOF in that loop, just as
     -    parse_data() already dies on any command other than "data".
     +    This started with 7ffde293f2 (fast-import: only allow cat-blob requests
     +    where it makes sense, 2019-02-20), which turned the single read before
     +    the "data" command into a loop so that "cat-blob" could come first.
     +    Before that commit, fast-import called read_next_command() and then
     +    parse_and_store_blob() without checking for EOF, and parse_data() died
     +    on the missing "data" command.
     +
     +    Restore that behavior by not exiting the loop on EOF. Now that
     +    strbuf_getwholeline() clears the buffer on EOF, command_buf is empty
     +    after the input ends. An empty buffer does not match "cat-blob", so we
     +    fall through to parse_data(), which dies with "expected 'data n'
     +    command" as before. That is why the loop can ignore what
     +    read_next_command() returns.
      
          Signed-off-by: Wonseok Oh <marinelay7@gmail.com>
      
     @@ builtin/fast-import.c: static void file_change_m(struct fast_import_state *state
      -		while (read_next_command(state) != EOF) {
      +		for (;;) {
       			const char *v;
     -+			if (read_next_command(state) == EOF)
     -+				die(_("expected 'data n' command, found end of input"));
     ++			read_next_command(state);
       			if (skip_prefix(command_buf.buf, "cat-blob ", &v))
       				parse_cat_blob(state, v);
       			else {


 builtin/fast-import.c  |  3 ++-
 t/t9300-fast-import.sh | 34 ++++++++++++++++++++++++++++++++++
 2 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/builtin/fast-import.c b/builtin/fast-import.c
index ab5d2a2344..2b271222e1 100644
--- a/builtin/fast-import.c
+++ b/builtin/fast-import.c
@@ -2456,8 +2456,9 @@ static void file_change_m(struct fast_import_state *state,
 		if (S_ISDIR(mode))
 			die(_("directories cannot be specified 'inline': %s"),
 				command_buf.buf);
-		while (read_next_command(state) != EOF) {
+		for (;;) {
 			const char *v;
+			read_next_command(state);
 			if (skip_prefix(command_buf.buf, "cat-blob ", &v))
 				parse_cat_blob(state, v);
 			else {
diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 1fd3aeaef4..5f34ac6a81 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -745,6 +745,40 @@ test_expect_success 'D: verify file6' '
 	test_cmp expect actual
 '
 
+test_expect_success 'D: fail on inline data cut off at end of input' '
+	cat >input <<-INPUT_END &&
+	commit refs/heads/D-inline-eof
+	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+	data <<COMMIT
+	inline data cut off
+	COMMIT
+
+	M 644 inline file
+	INPUT_END
+
+	test_must_fail git fast-import <input 2>err &&
+	test_grep "expected ${SQ}data n${SQ} command" err &&
+	test_must_fail git rev-parse --verify -q refs/heads/D-inline-eof
+'
+
+test_expect_success 'D: fail on unterminated cat-blob after inline M at end of input' '
+	blob=$(echo hello | git hash-object -w --stdin) &&
+	cat >input <<-INPUT_END &&
+	commit refs/heads/D-inline-cat-blob-eof
+	committer $GIT_COMMITTER_NAME <$GIT_COMMITTER_EMAIL> $GIT_COMMITTER_DATE
+	data <<COMMIT
+	inline data cut off after cat-blob
+	COMMIT
+
+	M 644 inline file
+	INPUT_END
+	printf "cat-blob %s" "$blob" >>input &&
+
+	test_must_fail git fast-import <input >out 2>err &&
+	test_grep "expected ${SQ}data n${SQ} command" err &&
+	test_must_fail git rev-parse --verify -q refs/heads/D-inline-cat-blob-eof
+'
+
 ###
 ### series E
 ###

base-commit: 26fb6218861439044a5f556207aa923a19b1f059
-- 
gitgitgadget
