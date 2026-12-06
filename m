Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594415;
	b=tJBa7dY8Ku/ue8bHIAPkVGMHhvUTbGFo0/s5rEtY3peB2gto6/oQin8MmyRWgTnMFy6r
	 AD1nmIN87SjXB2MPXjFh8eq88cdy6koD3r7H41rMZipao07bTGp04F6LlSKSQBHAGYD7c
	 mViKoDRmZVjK+hO+U0zWPDMKZ5efsZ+b7z67k99/NzteT1ygu0hXn1LMVaksrI3R8lnc3
	 /BUNdJtpH3Pl2cEd/8yS6AVX5J07ysefvY2vRv8idTzrsTsiUDk6jfjdoLcA1DDNzDVGN
	 xgmv8PLyJAABT1YEK4a9MsUmjczybHAd0SAhMYIQYv2x99pY9e+3nyZxB0rpFev7x8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Sender:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TkEg4pkI0/2PQlL/evlQM45ZXxdhgS1xOmLIMBeL11A=;
	b=phtRh6BSvL9ciid3T8CszVMrqDCEz1IjfSOjjlj1vRoPWXmDaVh6Qmh7mJ2y3dmBOYKI
	 S0QG9uZ6BdXxqZFL1HP/O8egvWubg0/3RvRsM/EihOJWYQZXACpMkr94ZAYri0SfFMEq8
	 zAtk7z64dk9+OJsFLIoFvfyi9l3aw0swYCsSe8uHYGd6cuw9tOE9/khvTBmn0uvd2VzIi
	 JCSdDkDNTdsgNF/z6Y1X0pbDpHkzv2tqf8RWXz4nT7tARUTVtzQg2LR2+AK82dVyp1o3s
	 aa5Q9Lnn880pGfz32M7TsxsMWhSE5QesRBLuhTaEo3vjFIq905J7hpkFlI9bxNNJPJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=cervined.in;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI1Stqzd;
	arc=none smtp.remote-ip=209.85.167.43
Received: from mail-lf1-f43.google.com (mail-lf1-f43.google.com [209.85.167.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC84606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 22:00:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BC84606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=cervined.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fI1Stqzd
Received: by mail-lf1-f43.google.com with SMTP id 2adb3069b0e04-5c3959a7dd4so385972e87.2
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 14:00:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594413; x=1797199213; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TkEg4pkI0/2PQlL/evlQM45ZXxdhgS1xOmLIMBeL11A=;
        b=fI1Stqzd5UB+GAQdYUk851wUCnzV+vBJIKg8wavF1/G7U+4KrQLuv/u0snOYhXhbyl
         rRp03EYhQarb0lUEHRGK/XT9Z0j09c8CcLcmMJ6MthgHTlcFgdFgPRhXd4OoaqGtbP+B
         DNYFSMN9bsJ8idcfv3CXU3KQwhbPORi5mgP2XFKqmzlILVoVa9BCqwatO2c+6pS5fcjU
         17vOYCjk5NkPyFcjKePhL07etaBj+YWV/Ql76B5c1k/i+chbVC+HlZnuTJLlmBvSQlph
         Vd7H8QhYggQqyxOPV6gEVMPM5s1er7BN06QFORS8IkzYLhhiuAjoCHHRV53VZ3Guxysa
         md0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594413; x=1797199213;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:sender:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TkEg4pkI0/2PQlL/evlQM45ZXxdhgS1xOmLIMBeL11A=;
        b=1atzc+bvizGzjRogMKLEAQaFAJhzq14ZB5wg5Uy1MGOYvel+hlbEObViGIjzZFM3Aa
         WnanRSPV9/V0a6vj2E2DNca9l8VGWCy+QpXSwWjAIaEsTLsHyVqgx58rxIPKOu0WWTqX
         IPsDnm93qvKLnT55kc81zj7AMX8z+jtPnbO6317QNXwy/qL/+gG+ATnvHCSA0IvJchzm
         fwpuVu5Hk4rSTj4PPZp8Xks3BlwsdKxir+q4JuVnDJaXBOdmtM/uwnGIn0eOsDnXqZIz
         AqnxqL67rRkt94Jg+LaRjS8N65+HKFtHfmmHvJfpYgHYK+0w191LN67/JK1Og1h8FhAP
         la8Q==
X-Gm-Message-State: AB4q+uEgioT8Lcx57lVL1IBxQAP8nxNI+ENnmUjBwe7MNbxhP1T9S2yr
	0xOt9KYRI+dl9Q7xTiu6JxlQtzW1O+hmqsuhRt8uwNoIkDlzhWMsCs4S1CcKWg==
X-Gm-Gg: AZFdTZevdKBOJcOPqWL2x3aLeQ1hA9cJneIDYFIXn4wJw4nbxXjPJVYpBkUq9YotGdc
	1XkK8t6iOOkxl9bDybohKgh6+GQVa95rgPYYvjvshtP+lejO1obs+yGT02rfTXr26LafDxwHDFl
	g5JNxMfbMlr3kPheq1X0fC+27XYyIrQTeE3319mRCiQWj1tuH1g5iyttlR3IAVzZOUc7nAL9F08
	gC5EvugyR5vhWu3k4igfutZ7u9nMLJ7l1+0WLfnsTPMKND7Dq9N5WUfhtctdUKiqsp/KNLyXh3W
	WJqn430P2SBVpkt5DGMlU7T0wUZiqh4gOsxrNZiHRnMc5JYNNlwZL9TJLByxaBe4aVNgSkUzN9S
	hCkt84fKzGncn7oHjMS99Ef/umxEn3Bli2Ys4N1lfxwPz9OTT9NP8H1hFcvqaaTpR0peOXcFpgA
	KLc5f1jcE3gv71VIEk3KhVCQMtq74YxOdSe9983ixwcOiHdn8lQc5wEHHoCUL912RldEaCwHl3T
	MLxVxdDbX/mWDNMOd/dOZQUULMQnU0IVtYrdb5clBMRUnmyao0inLVgU01zr54EN+ePdlKYvVjU
	D1ri+AGL1trfDWNyOhoq6UcnDTAtpEL6TLlZSYTSgWTMzhs1/nxty/mpNKdDX2i+Ldy76KZg5ei
	UNdmJbJKFf+pBt4C7uu57NGAoXlfhUI3dSKVGBJ7qLWyRVQ==
X-Received: by 2002:a05:6512:12d1:b0:5c1:528e:1a9c with SMTP id 2adb3069b0e04-5c3861b9881mr1946407e87.52.1796594413106;
        Sun, 06 Dec 2026 14:00:13 -0800 (PST)
Received: from localhost ([2001:2043:be0a:d700:bd32:e7e3:cfbd:5b51])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a4e24bsm2553466e87.20.2026.12.06.14.00.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 14:00:12 -0800 (PST)
Sender: Erik <erik88@gmail.com>
From: Erik Cervin-Edin <erik@cervined.in>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	phillip.wood123@gmail.com,
	Erik Cervin-Edin <erik@cervined.in>
Subject: [PATCH v6 0/3] commit: allow -m/-F/-c/-C for all --fixup variants
Date: Sun,  6 Dec 2026 22:59:42 +0100
Message-ID: <cover.1796594372.git.erik@cervined.in>
X-Mailer: git-send-email 2.56.1.978.gcc9bcf3eaa
In-Reply-To: <cover.1795867565.git.erik@cervined.in>
References: <cover.1795867565.git.erik@cervined.in>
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

Changes since v5:

  * 2/3: drop the setup of the now-unused "log" file in the 'invalid
    message options when using --fixup' test.

  * 3/3: add a comment explaining why plain --fixup turns the editor
    off only when -c is not given.

  * 3/3: test --fixup -c, which also checks that the editor opens,
    instead of --fixup -C.  That plain --fixup keeps the editor closed
    is already covered by an existing test.

Background
----------

Today only -m works with plain --fixup, and neither -m nor -F works
with --fixup=amend: or --fixup=reword:, which makes those modes
awkward to drive non-interactively.

  * 1/3 is a preparatory refactor that writes the --fixup subject before
    choosing the message source, like --squash does.

  * 2/3 lets -m and -F supply the message for all --fixup variants.

  * 3/3 does the same for -c/-C, so that all four message sources behave
    consistently across the plain, amend, and reword forms.

As in v3 to v5, -c/-C go through prepare_amend_commit(), so if
the source commit is itself an "amend!" commit, its subject line is
dropped and only the body is copied.  This is what a no-source
--fixup=amend:<commit> already does.  The helper only knows about
"amend!" and not "fixup!" or "squash!"; that is pre-existing and I have
left it alone here.

The earlier rounds are described in the v2 [1], v3 [2], v4 [3] and
v5 [4] cover letters.

[1] https://lore.kernel.org/git/cover.1779792311.git.erik@cervined.in/
[2] https://lore.kernel.org/git/cover.1790082176.git.erik@cervined.in/
[3] https://lore.kernel.org/git/cover.1795562078.git.erik@cervined.in/
[4] https://lore.kernel.org/git/cover.1795867565.git.erik@cervined.in/

Erik Cervin-Edin (3):
  commit: write the --fixup subject the way --squash does
  commit: allow -m/-F for all --fixup variants
  commit: allow -c/-C for all --fixup variants

 Documentation/git-commit.adoc             |  22 ++--
 builtin/commit.c                          |  68 ++++++-------
 t/t7500-commit-template-squash-signoff.sh | 117 ++++++++++++++++++----
 3 files changed, 146 insertions(+), 61 deletions(-)

Range-diff against v5:
1:  ebae1fbe05 = 1:  c509c6f12f commit: write the --fixup subject the way --squash does
2:  051b659965 ! 2:  70100e5c42 commit: allow -m/-F for all --fixup variants
    @@ t/t7500-commit-template-squash-signoff.sh: test_expect_success '--fixup=reword:
      '
      
      test_expect_success 'commit --squash works with -F' '
    -@@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'invalid message options when using --fixup' '
    +@@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'commit --squash works with editor' '
    + 
    + test_expect_success 'invalid message options when using --fixup' '
    + 	echo changes >>foo &&
    +-	echo "message" >log &&
      	git add foo &&
      	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
      	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
3:  9ab3665cfc ! 3:  63ea058280 commit: allow -c/-C for all --fixup variants
    @@ Commit message
         entirely, as -C and -c are already rejected together by the check that
         groups them with -m and -F.
     
    -    Helped-by: Junio C Hamano <gitster@pobox.com>
    +    Helped-by: Phillip Wood <phillip.wood123@gmail.com>
         Signed-off-by: Erik Cervin-Edin <erik@cervined.in>
     
      ## Documentation/git-commit.adoc ##
    @@ builtin/commit.c: static int parse_and_validate_options(int argc, const char *ar
      			fixup_commit = fixup_message;
      			fixup_prefix = "fixup";
     -			use_editor = 0;
    ++			/*
    ++			 * The fixup! message needs no edit, except with -c,
    ++			 * which explicitly asks to edit it.
    ++			 */
     +			if (!edit_message)
     +				use_editor = 0;
      		}
    @@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'commit --fixup w
      	EOF
      '
      
    -+test_expect_success 'commit --fixup works with -C' '
    ++test_expect_success 'commit --fixup works with -c' '
     +	commit_for_rebase_autosquash_setup &&
    -+	GIT_EDITOR=false git commit --fixup HEAD~ -C HEAD &&
    ++	GIT_EDITOR="echo edited >>" git commit --fixup HEAD~ -c HEAD &&
     +	test_commit_message HEAD <<-EOF
     +	fixup! $(git log -1 --format=%s HEAD~2)
     +
     +	$(get_commit_msg HEAD~)
    ++
    ++	edited
     +	EOF
     +'
     +
    @@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'commit --fixup w
      test_expect_success 'commit --fixup=reword: works with -F' '
      	commit_for_rebase_autosquash_setup &&
      	echo "message from file" >msgfile &&
    -@@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'invalid message options when using --fixup' '
    +@@ t/t7500-commit-template-squash-signoff.sh: test_expect_success 'commit --squash works with editor' '
    + test_expect_success 'invalid message options when using --fixup' '
      	echo changes >>foo &&
    - 	echo "message" >log &&
      	git add foo &&
     -	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
     -	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
-- 
2.56.1.978.gcc9bcf3eaa

