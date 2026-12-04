Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796391537;
	b=p1mky2EzSNwsWlpe1uFxGD6aEFZI9csxWx8+jRrIymDmi7VPBlm0LXoXKFJtNWtVu3xt
	 3RsdiyRcFWEq8ADpxP61F1KK9Y11PXSCKtE9ETa5neuju0eMyxQP0n+dsJWVQdNYS/L6e
	 wiAlmk4+8mP/MCW9fzD+SzAX6fJX7pKuwTRDTBs+0EW8vBEDWswx9iBKKCo7wOSMHLqWs
	 O2N25Jij2v9PRxIfT3XdvA/7EuaZ34oNgmEiGGom+7oA5VeGEP1oMfsLpt1UpNzv+7Z63
	 bUB3PUCxJGTqpk96atZsPg0oQqwqXGNu9Ja+vjv6l4xSNybcClBmRB7rPrptMLqlg2Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796391537;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=f/h2URguVY4tAGlW5tyctZNYvp4FG0F6hB3hDS/Jcds=;
	b=Ec+BBm2f+hDH6QdqKc8g1ehYu/MBmdoH2iG96vPtKbPjghdeDxMvCdiS+BkzBwZG+rOW
	 nIsam0EEgpSX4l7imBctNodlyR7Mm7m3ZU7cin3m+6ZfcnIpWWe9r4C7NDb3zd7Nbr/ag
	 jUbVmGArOwThZgjA4g9AsWmtZDNDK7qvtrr+n+ZeabcRwjDWz6csomJ8Tc5dFbGBqQ0ci
	 L7VfzgLuAn98n1oL5VABohQl16Encj+MsJZgy115KWSR4YTl7D3vKCz0mGjGNtYwL4XRG
	 4sNoieaJJFIwS0PsOESV+Hbl30G9W7PdI1XaSLLUow8bRqkDNiw9CaA3uXO17ibei7A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BI3M36wZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E8E4606A32C
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 13:38:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E8E4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BI3M36wZ
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-86210f31496so623466a34.2
        for <git@vger.kernel.org>; Fri, 04 Dec 2026 05:38:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796391536; cv=none;
        d=google.com; s=arc-20260327;
        b=CMl75qxvq3M0hPFYT3XCFZbnZj8jDruibpnNAuHE2WqXcKfHSaDoSCSmMZGmApunJu
         731R5lGpejI2ToG1eVRc1gNpCLrUEmKLoSMrsnpL0ssVjpojbbFSUify99PXsdvWXC09
         8IYzoE5gV86TJvlzm0Yz1KE2pDGumd64A8tuIz1sHtOJU+uemQzDJ4acmCErSVDufD0D
         fYBo1Fpxp+DBvJMXi2z7Y5XrOmqrw2iH82MDh1v7GvZWaSIH6/B2J8PDwhenmIclWf7a
         Au2dWMoauFzLEgGRxJPUnMAtwrVzWNVleWc8oiz0zgQQp/owpR5JGWHYsTjpKnzjAnnd
         zJAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=f/h2URguVY4tAGlW5tyctZNYvp4FG0F6hB3hDS/Jcds=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=HF1CzjY96ZP+aZpnwMBS6k688sH6crKKYPcjDfKuFfTQh+3igjPtEUaPd1j+l1cxow
         2xNxXX4wCn5IiNUEf5F21+n1uKNotdVIbvWt3uJZgbfD7tgISN+5atx27lsqkUk/7vvF
         w2NIOlu42K8FuwJI7TZIU4h+Tcp30J49HMsES2+vxL+b2ySOEbomOS/mdUJsSDnIGzyC
         iWF/gy9qKyQrx8cPyigMG6oQ3tZtbK4HngqwhUwUl2PfdH+c2g2dLLbp/aYNdppaP4lX
         eePXFvt4Aoif4/IUlQkfCm+0yjiqqCHxyOi6xS8dbf9phH7TMoKG7RGdX3h0M0BeGD62
         lrVg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796391536; x=1796996336; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=f/h2URguVY4tAGlW5tyctZNYvp4FG0F6hB3hDS/Jcds=;
        b=BI3M36wZ24z8g52968/wsdKK/ZZ6ooJ3xkIVr7nJlMKkRhUPve1vNHdUesnbjs18JQ
         CZJub2sewkDJDGzduKPL6s8ywCiffA4Hl+Ysafzi1Zi04EYVItU1knkBrEdP6FSA7vf+
         QJ2zNvC3/EdQVsehNOvdq9/0ZNveCJQvfL3vgqOYfnS8svj1LKQ34iH9TZ51zpyUIWGn
         ChtXCHWOFXom5xBromo5D51eL/2v/CEykSfbzBPDpEWGXe3UlEA2VSbHKWjmG7GjW86z
         bg0eeaBrYYHLiiqWBBqStg9pAt22NkkGma5UcX0YlTnZRQnQjdOxfGuh5hKDfxTA5fzj
         sOTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796391536; x=1796996336;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=f/h2URguVY4tAGlW5tyctZNYvp4FG0F6hB3hDS/Jcds=;
        b=hX5JSZi3CnCVl35O/SzoMPIYN4njj2EiZKk3wIA/AlNwO+T+Dnaeb0mCqUQW4kuiW5
         ag9i8g5lQdMo29nV3X4C3gJ32lRiaDcAHKpTGmEMiNHOBNQeMTp8mOmdGeteLDKS1CzN
         oS1zvUsuQ4Tu7Zp6bUNxjStJH/UQRYlMc7mj1SrJadFOy1Do7MG0SBaXJeFpUiZRWzGl
         tC9ihqyZeUcPhkAeMn+Fph2UOoDnzpkFxi0ZMKTXsDk3K9OjEkrIsSNiAsThYMB3oEbx
         L66fXAIlGzQt1UsH5OcLGnSYXnLmUUDkLeeL5xh652ODUrz4ww6f2v20R1B/AcFZz9hW
         MyWA==
X-Gm-Message-State: APuU4Z/lYoBR2+T6IB8aaF4ufRU9yZfBw5M8aBar/cwos0Rayu3ExTF9
	Zaq5KhbuDXGtXydSd9X3UM9/OYpN/nzsA73aBnhYUJtR+a2y17PB2N6/F9DBI3GcVnxYtj6QCdj
	bXekM1AcaZ8GnBqhRpBKm3mu4K94REmzH9cKr
X-Gm-Gg: AZFdTZeY77y20XIayJxol8cAR1yZY2Tle8xAxx8oSXOdbBL9r+tJ9wlfDGjnVvGKJOa
	j37fDZ4c/68CJf8KA65eZvxXIoMLpi/CZCIk0AOcLwDseUHBilHa6+RZOlFXORw0ZVl6zKkhTC4
	nIDZqXQN6u1FLCg43JHSV/97ng5jYLNgD3tNiOeGJfrA8jtQWqnLQl7bkf827nDd3U4ArlcNVGf
	GwKCtnFRCISDnXm5lKt4xN10V1Zb42it24x3076udGCqr5ifh+DIF5nWaldkHoDdnL3uTdC2+8/
	zKdVX6mViOnWKRYhn+EuyE/SfJfmLek1xeBoaJYg+FlXJS3ksAHFhrZbZGAcKyf+5EnY7WW77ip
	NktikJ8c2QOWZW1+7J2qCE8NYrwi/df+/Oy1MIjsSiovHYHsfz78XFM5WwY3xfKfsW1nKnupTOl
	mwtBpacG5ud9t7ag==
X-Received: by 2002:a05:6830:6688:b0:81f:b957:abba with SMTP id
 46e09a7af769-863f89d084cmr2001565a34.23.1796391535658; Fri, 04 Dec 2026
 05:38:55 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 4 Dec 2026 05:38:55 -0800
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Fri, 4 Dec 2026 05:38:55 -0800
X-Gm-Features: Aa3M54pxstF9y5D4_-Y8ovPDi33LZA7UN4pQnz7XtIAHwuH9fG5CSjo6GnBIxQA
Message-ID: <CAFsHQ-aM9X1nABZMn2RqN+Ae-iCvHG5z7J1jqtJrPuokmbNTZQ@mail.gmail.com>
Subject: [PATCH] rev-parse: accept a separate pattern for --glob
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

With a branch named topic/one, "git rev-parse --glob=heads/topic"
prints its object ID. Passing "heads/topic" as a separate argument
instead makes rev-parse echo "--glob" and try to resolve "heads/topic"
on its own. rev-list already accepts both forms.

Consume the next argument as the pattern, even if it looks like an
option. As in rev-list, a bare "--" still separates revisions from
paths, so report a missing pattern if it immediately follows --glob.

Turn the two corresponding known failures in t6018 into expected
successes and exercise the missing-pattern diagnostic.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
---
 Documentation/git-rev-parse.adoc |  1 +
 builtin/rev-parse.c              |  7 ++++++-
 t/t6018-rev-list-glob.sh         | 11 +++++++++--
 3 files changed, 16 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-rev-parse.adoc b/Documentation/git-rev-parse.adoc
index 9103d54d53..1181ce3b08 100644
--- a/Documentation/git-rev-parse.adoc
+++ b/Documentation/git-rev-parse.adoc
@@ -201,6 +201,7 @@ shown.  If the pattern does not contain a globbing
character (`?`,
 `*`, or `[`), it is turned into a prefix match by appending `/*`.

 --glob=<pattern>::
+--glob <pattern>::
 	Show all refs matching the shell glob pattern `pattern`. If
 	the pattern does not start with `refs/`, this is automatically
 	prepended.  If the pattern does not contain a globbing
diff --git a/builtin/rev-parse.c b/builtin/rev-parse.c
index 25a1e05714..56cc49c0f3 100644
--- a/builtin/rev-parse.c
+++ b/builtin/rev-parse.c
@@ -969,7 +969,12 @@ int cmd_rev_parse(int argc,
 				handle_ref_opt(arg, "refs/tags/");
 				continue;
 			}
-			if (skip_prefix(arg, "--glob=", &arg)) {
+			if (opt_with_value(arg, "--glob", &arg)) {
+				if (!arg) {
+					arg = argv[++i];
+					if (!arg || !strcmp(arg, "--"))
+						die(_("--glob requires an argument"));
+				}
 				handle_ref_opt(arg, NULL);
 				continue;
 			}
diff --git a/t/t6018-rev-list-glob.sh b/t/t6018-rev-list-glob.sh
index bb55c7e3c3..e9022554e2 100755
--- a/t/t6018-rev-list-glob.sh
+++ b/t/t6018-rev-list-glob.sh
@@ -78,18 +78,25 @@ test_expect_success 'rev-parse --glob=heads/subspace' '

 '

-test_expect_failure 'rev-parse accepts --glob as detached option' '
+test_expect_success 'rev-parse accepts --glob as detached option' '

 	compare rev-parse "subspace/one subspace/two" "--glob heads/subspace"

 '

-test_expect_failure 'rev-parse is not confused by option-like glob' '
+test_expect_success 'rev-parse is not confused by option-like glob' '

 	compare rev-parse "main" "--glob --symbolic main"

 '

+test_expect_success 'rev-parse --glob requires a pattern' '
+	test_must_fail git rev-parse --glob 2>err &&
+	test_grep "glob requires an argument" err &&
+	test_must_fail git rev-parse --glob -- foo 2>err &&
+	test_grep "glob requires an argument" err
+'
+
 test_expect_success 'rev-parse --branches=subspace/*' '

 	compare rev-parse "subspace/one subspace/two" "--branches=subspace/*"

base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
-- 
2.53.0
