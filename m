Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798580227;
	b=3fjv/D1PMlQspUt8Pr/DoLXa3NcOrUSao9CTgWPO2qxTHremws5EhqCo/9vPdC7oOLBm
	 UH5hnrcVYSFMSGwDhebfiOL3mexd8z2tRtj0cwD/tn6t2zQFRH3/oD3Tz90kPtq+NNEV6
	 X6t9vUX4tAfWhPo813NEH0xT7yuqV8nNVkaEXBOgsf7U75t1ScKJGCxkmBvDpF2PTWI5E
	 5gze7wLBEktcYqOlUEA64Zc8A1YQg2ppxy2JB2ljFXogYTWmf8yaE9PWHHZCRGjAmMAFP
	 RuBzufn9vaBQ768Wf5IoMZOeWEMGryCLeS+pTfEgkOOGuh3zjfQg2yL4KUHOOPxIrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798580227;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=KbYxn979QxFagUm57hGe+M8JNNw9DG++aZjvywQAR8Y=;
	b=GRu3hi0DStxXHeli2hPGdZkyG3+ihEZCPkQ1odvMWOxQYuNwCjHLeFZrR5W2D65prKfI
	 zFJOH5Q/b9LoloEH/6okd8brWlq2HS7aVNUTC8VrkYgBiqH8BdjWqGr8ul2qAPNDbRYhm
	 EoJvLYhb08odtQPzJvrHrpXRM68SPsWBFVDbJzFdyz2S2vTu+dkqLRPOWsCqq7YsD85Dy
	 Z2ZuZO1beeJqlNCim8pfC5KtWmN/gspVEtcYEcJk9sfAqjpa42Am+STBi4qRSoUc/IHUv
	 zOQqzhsjV9XZarJV87EuoRhZNcUpHNDyqqxW1rEFmXLUa+igzwfDS8toAqNP5rgmMag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDL+jsRj;
	arc=none smtp.remote-ip=209.85.221.42
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com [209.85.221.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9EF6606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 21:37:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9EF6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDL+jsRj
Received: by mail-wr1-f42.google.com with SMTP id ffacd0b85a97d-4efb90d8790so4252950f8f.0
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 13:37:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798580225; x=1799185025; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KbYxn979QxFagUm57hGe+M8JNNw9DG++aZjvywQAR8Y=;
        b=KDL+jsRjwugbnEfqw1FBDwK1ia5mVizqlN+fT1qF6a0Agd/ZnLVHXMFkvX7yueL8Gz
         lxb0Vobqsa4v6fHK24NOYPVGbc7c/exMSQrXsoB6y/X4fXxMeAcxfgFUlBeNzMUpxAMI
         MoSkcJv8tTmLD1+Ko4qnICDDEGmT77U6Iul1sRC1cennB32OBu6VDSTtHG2fY3l0LhpJ
         8hrw6KIpupcparUXKSBMe90Zni1pwerbbLGB78lPL2M3PPysVW5ZKRhIMivDdaAn20xZ
         ibF0nEcrpzQcw2AuND90+po4/F+nRhzfvhdwQ7e9CWR91QUuqvmw97pwI3gizOc5BW08
         /F7w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798580225; x=1799185025;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=KbYxn979QxFagUm57hGe+M8JNNw9DG++aZjvywQAR8Y=;
        b=DmolLXxcPv0G27CPy1qYstvpqu0GQQOQnOfjFMnl4yzsRoGudeUABrQZnpcaf/8amX
         Z/C7z2xcBTtzCM7Bt/Mv2XAzzwyWEMgitnI4h8aFj9oKsZTkSKkaKK6hlEBLuoZcNsgF
         kF9hJUCCrTdlpNDMzp15y8y2j3iJmCtXhErGjWSXHqYbtnA6Ct6FgnF4+r6nudZ5KozA
         gtCiMNjOYLhSM3g4vuvs4i2jkD74sBjp4EXlpU5UkSWq1RZL4kRngc8yGIvFIaAd5MWI
         UkEoR3FoNUcph5tH6U2CypequKNi+KNkawvOWf2DfzwSWj76te1RAyKbiSa073M8tnOr
         nH1Q==
X-Gm-Message-State: AB4q+uFwkd2kuItkyvPpNbt2zYqsKYa+ixzHgZb5AmefiDCS7AqW50e8
	GsMm+toZr6h4lRC75HjMO5YQAz7pfNZM13qB7gPYS04O+aqTeDjtv2m3mK+4kuk3WEA=
X-Gm-Gg: AZFdTZd79UhKhbzGh4FngRtLOLZdZXwkeofM+ZqcxgxCNFck+j/rxxfMrYffCf6Eb+y
	oMv1fuNizmaPWdXsfFiFgoJ/xOnlmxBQBhoukkhDB/DUg/VyL9pXXvDtrN37sWYrdF02SIJVcgy
	VzdV7SwY8942+aPFIl1KaMPsA4bhytXOWs+a22Hx+xisOG4GACkqRIPwBrOlMeivmuSrN4f3rLr
	Pk4lA3tTZ+HNAxqPMJM9QBRpVSWlQRIKJDoeaoKAL6v30dKkxZAy4iUw8vad1RxJqrlm6gD4kNQ
	4bhhQ+XCmgDA4ROAVjGYzbK3tC7ELQJybuHzsRF54tg0W2nXV23fARmr8tpisX/RQmTUP/mUjjp
	7685Lk3beei6QWx7OR3hFWPchEF9Yilwjdjgr6toomudCZnadB2mLwEgoKGlmMhTtWSSDq/Tj6s
	bIxLYMnazvhRf7qjWDfzBcKju3ZppH0zIm/J+6+eeJ9VnPDyahFbqRyuNIluqnaXJtZx7uaD9Ma
	6YQ19DxGhLufWKjdxy7jg250vM51F/DAXB/9ddkR/rDip/fcJv/63pQK9yvIJ8ebMQC1nd8+Rv2
	6r162Xu5o3Rrs/h9C2VNNhi+EmtXiHOB8l261QaBGJj7p5OROugXl0CR/SqmrHg0nPt5Wbo2gS8
	TZFAA7v7kSmpZhpabjIWO5FoVcnb0PJb629eVcxPeDCo=
X-Received: by 2002:a05:600c:524d:b0:4bd:83e3:2db4 with SMTP id 5b1f17b1804b1-4bdcf8cbf4bmr415032505e9.18.1798580224874;
        Tue, 29 Dec 2026 13:37:04 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13f133095sm33525343f8f.14.2026.12.29.13.37.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 13:37:03 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: =?UTF-8?q?Ren=C3=A9=20Scharfe?= <l.s.r@web.de>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Tanga Joris <tangajoris@gmail.com>
Subject: [PATCH v3] pretty: fix lost indent after newline in %w()
Date: Tue, 29 Dec 2026 21:36:56 +0000
Message-ID: <18a0041432e4b7aae2c1445f86389c0f36c28681.1798579735.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <20261017081150.2295695-1-andy.koppe@gmail.com>
References: <20261017081150.2295695-1-andy.koppe@gmail.com>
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

When strbuf_add_wrapped_text() meets a newline followed by a
non-alphanumeric character, it treats it as a hard line break and jumps
to the new_line label. That code was written for the case where a line
gets too long. It moves past the space where the line was broken by
setting the next line's start to 'space + isspace(*space)'.

After a hard line break, 'space' already points to the first character
of the next line. If that character is whitespace, it was wrongly
skipped, so the line lost one column of indentation. This affected
things like code examples or multi-line list items starting with "- "
and continuing with two spaces of indentation.

Fix this by skipping the space only in the line-too-long case. In the
double-newline case, skip the second newline explicitly, because that
case relied on the old skipping.

Add tests for this, and update the expected output of the "magical
wrapping directives" test in t4205. There, %+d emits a newline followed
by " (tag: ...)", and that leading space is no longer lost. With a wrap
width of 1, the space now causes an extra line break.

Document the %w placeholder properly, removing the reference to `git
shortlog -w`, which has different defaults and isn't concerned with
paragraph reflowing.

Helped-by: Tanga Joris <tangajoris@gmail.com>
Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
Changes since v2:
- Add a test for keeping paragraph breaks, suggested by Tanga.
- Clarify that newlines are only replaced if the width is non-zero.

 Documentation/pretty-formats.adoc |  9 +++++++--
 t/t4202-log.sh                    | 12 ++++++++++++
 t/t4205-log-pretty-formats.sh     |  2 +-
 utf8.c                            |  4 +++-
 4 files changed, 23 insertions(+), 4 deletions(-)

diff --git a/Documentation/pretty-formats.adoc b/Documentation/pretty-formats.adoc
index 2ae0eb11a9..924c406948 100644
--- a/Documentation/pretty-formats.adoc
+++ b/Documentation/pretty-formats.adoc
@@ -169,8 +169,13 @@ The placeholders are:
 	    on the next placeholders until the color is switched
 	    again.
 ++%m++:: left (`<`), right (`>`) or boundary (`-`) mark
-++%w(++`[<w>[,<i1>[,<i2>]]]`++)++:: switch line wrapping, like the `-w` option of
-			    linkgit:git-shortlog[1].
+++%w(++`[<w>[,<i1>[,<i2>]]]`++)++:: set line wrapping and indentation.
+	    Output is word-wrapped at _<w>_ columns, with the first line
+	    indented by _<i1>_ spaces and subsequent lines indented by
+	    _<i2>_ spaces. A width of 0 disables wrapping. Omitted values
+	    default to 0, so ++%w()++ turns off both wrapping and indentation.
+	    When wrapping, newlines before an ASCII letter or digit are replaced
+	    by spaces to reflow paragraphs. Existing indentation is kept.
 ++%<(++`<n>[,(trunc|ltrunc|mtrunc)]`++)++:: make the next placeholder take at
 				  least N column widths, padding spaces on
 				  the right if necessary.  Optionally
diff --git a/t/t4202-log.sh b/t/t4202-log.sh
index 06552a6271..9765c3b0ed 100755
--- a/t/t4202-log.sh
+++ b/t/t4202-log.sh
@@ -94,6 +94,18 @@ test_expect_success 'format %w(,1,2)' '
 	test_cmp expect actual
 '
 
+test_expect_success 'format %w(11)' '
+
+	git log -2 --format="%w(11) This is%n  the %s%n  commit." > actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'format %w keeps a paragraph break' '
+	printf "aa\n\nbb\n" >expect &&
+	git log -1 --format="%w(20)aa%n%nbb" >actual &&
+	test_cmp expect actual
+'
+
 cat > expect << EOF
 $(git rev-parse --short :/sixth  ) sixth
 $(git rev-parse --short :/fifth  ) fifth
diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 4be5c51489..0733f22d58 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -1139,7 +1139,7 @@ test_expect_success 'log --pretty with invalid padding format' '
 test_expect_success 'log --pretty with magical wrapping directives' '
 	commit_id=$(git commit-tree HEAD^{tree} -m "describe me") &&
 	git tag describe-me $commit_id &&
-	printf "\n(tag:\ndescribe-me)%%+w(2)" >expect &&
+	printf "\n\n(tag:\ndescribe-me)%%+w(2)" >expect &&
 	git log -1 --pretty="format:%w(1)%+d%+w(2)" $commit_id >actual &&
 	test_cmp expect actual
 '
diff --git a/utf8.c b/utf8.c
index 96460cc414..bb55bf357f 100644
--- a/utf8.c
+++ b/utf8.c
@@ -322,6 +322,7 @@ void strbuf_add_wrapped_text(struct strbuf *buf,
 					space++;
 					if (*space == '\n') {
 						strbuf_addch(buf, '\n');
+						space++;
 						goto new_line;
 					}
 					else if (!isalnum(*space))
@@ -333,9 +334,10 @@ void strbuf_add_wrapped_text(struct strbuf *buf,
 				text++;
 			}
 			else {
+				space += isspace(*space);
 new_line:
 				strbuf_addch(buf, '\n');
-				text = bol = space + isspace(*space);
+				text = bol = space;
 				space = NULL;
 				w = indent = indent2;
 			}

Range-diff against v2:
1:  1eaefc0bcb ! 1:  18a0041432 pretty: fix lost indent after newline in %w()
    @@ Commit message
         double-newline case, skip the second newline explicitly, because that
         case relied on the old skipping.
     
    -    Add a test for this, and update the expected output of the "magical
    +    Add tests for this, and update the expected output of the "magical
         wrapping directives" test in t4205. There, %+d emits a newline followed
         by " (tag: ...)", and that leading space is no longer lost. With a wrap
         width of 1, the space now causes an extra line break.
    @@ Commit message
         shortlog -w`, which has different defaults and isn't concerned with
         paragraph reflowing.
     
    +    Helped-by: Tanga Joris <tangajoris@gmail.com>
         Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
     
      ## Documentation/pretty-formats.adoc ##
    @@ Documentation/pretty-formats.adoc: The placeholders are:
     +	    indented by _<i1>_ spaces and subsequent lines indented by
     +	    _<i2>_ spaces. A width of 0 disables wrapping. Omitted values
     +	    default to 0, so ++%w()++ turns off both wrapping and indentation.
    -+	    Newlines that are followed by an ASCII letter or digit are replaced
    ++	    When wrapping, newlines before an ASCII letter or digit are replaced
     +	    by spaces to reflow paragraphs. Existing indentation is kept.
      ++%<(++`<n>[,(trunc|ltrunc|mtrunc)]`++)++:: make the next placeholder take at
      				  least N column widths, padding spaces on
    @@ t/t4202-log.sh: test_expect_success 'format %w(,1,2)' '
     +	git log -2 --format="%w(11) This is%n  the %s%n  commit." > actual &&
     +	test_cmp expect actual
     +'
    ++
    ++test_expect_success 'format %w keeps a paragraph break' '
    ++	printf "aa\n\nbb\n" >expect &&
    ++	git log -1 --format="%w(20)aa%n%nbb" >actual &&
    ++	test_cmp expect actual
    ++'
     +
      cat > expect << EOF
      $(git rev-parse --short :/sixth  ) sixth
-- 
2.98.GIT

