Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797784780;
	b=FOtIw63jrW+GKtK+x8g8HogEc2VuUS+6sVvvAycQnuiiByN+DLlCAOTrg8a7xJcxHL4D
	 uEWajrDntzyz8Ol4C0P1MJjpZnF1XsZkpeXM4HJxQriGfpNGxGC2Uf/IJ+PTpr2DoePkq
	 SGwEAHsFkjL36khS6cPwULwArCjEc8V8lMByxSKW8wyDZopPKGJJHi2o9Ve6zGFottBBo
	 LthoJoulHrc0eJIMgGYANKdMrZwZuIB8m5dpNnQ0me9HOqRu7+Mye0TZavsQD22LQHQWZ
	 4VyeBpsXKvpvtl14ZXPlB66XYEYIVEgnmDBGKskLMrmrGcBg3gqxqiZ/beiyxqhs79g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797784780;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=rqH59PC1Sp9zh67MeTQoGg+q0IfSGg119vlc30Q/dgk=;
	b=H/pPZ2xTxibdIyGM/1x7oLmUGg1GteK26geVjlUzDjJrhwmB0nKaUgKCetSnkPJQLjIl
	 vMpGTrdyYBPWoApwDqFUJflHQJqq+6CaRCH/kHee4FcwC07jh6VVO06R1bkOnHaB0r3/E
	 +10IpfCMi1PI9JYtJbtvxrnvf4+o6JbGlKk9uiNCFCVIBA1wBOjsVFlu1nriulWvbjwKS
	 qNnpL7TGGVGVDkrKNZB0k2wV8lPXVM2zI6OZGih3g06vZLtcZznzJnCHTaaa+J0d8RVcm
	 x1RVXnNMlphFpPZZuDnXuzuuM8MF83lvcJEz48tNEutLsuaAihbIzBpyk0AK/dlUwAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLkpLJvT;
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7A8606A333
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:39:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF7A8606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZLkpLJvT
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-38aa699ce1cso1548441eec.1
        for <git@vger.kernel.org>; Sun, 20 Dec 2026 08:39:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797784779; x=1798389579; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=rqH59PC1Sp9zh67MeTQoGg+q0IfSGg119vlc30Q/dgk=;
        b=ZLkpLJvTNUy5SSBnWUW22vLuStTA3vbeOJoWr757Aknsoe1AFGde/j7CGjlNuV3dfe
         wQt9SvyzVVjM2dzfCQwgn0kd+tHEFl1H3JyTPFHJa+MeGe5D2viRA832xPhLheq6C14u
         6aMhD+fu3ci29InuPTNWoM/kHjMqc+RRGm7S518sNxWDowZ0m3s4WYyyKULPcNlB333o
         qfVvb+JM+D8FN8lmSJtgS3vbZqW3lZvhTIe/uFqfXCdG5qkhEJF6FeqPt149RueWYaDK
         ExLjoXCrWzz9bmKyi3jryqUMKPyRU/uK/hxUlHTgHp2rUlzSnF76b3u4JrquR79UGBzo
         bB9g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797784779; x=1798389579;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=rqH59PC1Sp9zh67MeTQoGg+q0IfSGg119vlc30Q/dgk=;
        b=gLXSYW3uxYMNnuLWDlrQSWH4Svu5TkYNTNqVdy8SkNV70fLt9zHmBbqkDD+wi/tTV7
         rp6P/OyyG0PDEfoMzZvfQ8xwj1NVk/qPRttUrYwCMBQtywaXsFtxilfcD5vGvm5EpYRE
         6vVblD6Ika00gCxlwyvrD/nZoVBbAstvAjbT16ZQaA2P++IVPxUxwiyMSsVEgad0IqT8
         NslZZHXzU3jztxAA6glsDlqEmJHp6FGjYdDWYi1BGaw8Ojtgbiz+x9Vw/S/3YkD68Gwy
         OFOkQ63RgS2lGaxmSFz+J22dH/V/RLnfSCtpSBHa1nd/OpYLcqeGGRlVU83JXyhOugnx
         5lFw==
X-Gm-Message-State: AB4q+uFdKWwLrZfnOvzHmYAdElh9MLvzfp8wV+ezNPV6psMkJxFlMibX
	e+gjhLv0se3VTv7oLntcUFsVDa2GqDKrIkLxiAo0QImrbFjvcOZIEKbv1JYAVQ==
X-Gm-Gg: AZFdTZcrhKe5Js2csXjDWaBzSvwKyFNqwAqdeZ89pxLht0VonVvMh0hz5JLCUPMtjFV
	mvR3JGER1TDNTPEtBa9McflY+IWZ3V7UzqimPISlxQCzJSdHV3uyVPl9Y0D8d4P/3hNoLAAMcvr
	2WT4ciKNeFgzCkMFQsNQeWXfPkUj/l7jlMS6SHBR2/mwxYPEEOXEqkRzRcRXjsQmsBUrXAYoWJl
	hmHAj3GAqMlomJ70UJsS0Vwlix+hiGKcPgPs14pZL7YOZHcUhKI4uDDf1CG7b3QolDWIX2gd7Hk
	sSfUhrPdc5GsBHbqW2vPWjvSwxLJv1j1w9+4lF1FYZ9feVUsrBx4ipD8kVggv3mQLkQG9zBYTuv
	Uakzje+EDaulGc5p5+EoDm6cjU/NZMcRc82LY8qzPhs3+G89wHZGDtEvmGmC7PgJmaIJEJDoDVr
	sRh4RvhLd2da08gQGz+uduVVm6EBwTCA6wMDGbvvYRhDwqbG00d1aTl0pq8Gnvtu36nCnJd/8Ls
	TxLuXETIxy1by7EWRh6WvSwadvp55CHkbfTavxCa9TKTjaOmiXxsMFwZ9+/dOQfHuGYlTuduRXR
	sw+MIO473qLIiPV/YLHkoVG47qNU5Tx/HySJtIPRFhy9N3S/N6ZuccyCHoifZZwQZlPbM/AnnGq
	v1uivvpG2zEV3BUsRFkp8oQFYaQ==
X-Received: by 2002:a05:7300:f692:b0:384:3123:a0cb with SMTP id 5a478bee46e88-38a9a362dc8mr7347032eec.27.1797784778949;
        Sun, 20 Dec 2026 08:39:38 -0800 (PST)
Received: from Lucifer.localdomain ([49.207.193.118])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a99fea2bcsm16340721eec.3.2026.12.20.08.39.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 08:39:38 -0800 (PST)
From: Vansham Bhatia <vanshambhatia66@gmail.com>
To: git@vger.kernel.org
Cc: Jeff King <peff@peff.net>
Subject: [PATCH 1/2] apply: refuse --no-directory and --no-whitespace
Date: Sun, 20 Dec 2026 16:39:29 +0000
Message-ID: <20261220163930.666956-2-vanshambhatia66@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261220163930.666956-1-vanshambhatia66@gmail.com>
References: <20261220163930.666956-1-vanshambhatia66@gmail.com>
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

"git apply --no-directory" and "git apply --no-whitespace" crash with
"BUG: option callback does not expect negation". The code behind these
options cannot handle the "--no-" form, and it has a check for that
since 517fe807d6 (assert NOARG/NONEG behavior of parse-options
callbacks, 2018-11-05). But the options are not marked with
PARSE_OPT_NONEG, so Git still accepts the "--no-" form. Mark them, so
that the user gets a normal error instead of a crash.

"git am" and "git rebase --no-whitespace" hit the same crash, because
they pass these options on to the same code. They now show the normal
error, too.

Signed-off-by: Vansham Bhatia <vanshambhatia66@gmail.com>
---
 apply.c                  | 8 ++++----
 t/t4124-apply-ws-rule.sh | 5 +++++
 t/t4128-apply-root.sh    | 5 +++++
 3 files changed, 14 insertions(+), 4 deletions(-)

diff --git a/apply.c b/apply.c
index 0de910e04a..926f152ec9 100644
--- a/apply.c
+++ b/apply.c
@@ -5275,9 +5275,9 @@ int apply_parse_options(int argc, const char **argv,
 			N_("paths are separated with NUL character"), '\0'),
 		OPT_UNSIGNED('C', NULL, &state->p_context,
 			     N_("ensure at least <n> lines of context match")),
-		OPT_CALLBACK(0, "whitespace", state, N_("action"),
+		OPT_CALLBACK_F(0, "whitespace", state, N_("action"),
 			N_("detect new or modified lines that have whitespace errors"),
-			apply_option_parse_whitespace),
+			PARSE_OPT_NONEG, apply_option_parse_whitespace),
 		OPT_CALLBACK_F(0, "ignore-space-change", state, NULL,
 			N_("ignore changes in whitespace when finding context"),
 			PARSE_OPT_NOARG, apply_option_parse_space_change),
@@ -5299,9 +5299,9 @@ int apply_parse_options(int argc, const char **argv,
 		OPT_BIT(0, "recount", options,
 			N_("do not trust the line counts in the hunk headers"),
 			APPLY_OPT_RECOUNT),
-		OPT_CALLBACK(0, "directory", state, N_("root"),
+		OPT_CALLBACK_F(0, "directory", state, N_("root"),
 			N_("prepend <root> to all filenames"),
-			apply_option_parse_directory),
+			PARSE_OPT_NONEG, apply_option_parse_directory),
 		OPT_BOOL(0, "allow-empty", &state->allow_empty,
 			N_("don't return error for empty patches")),
 		OPT_END()
diff --git a/t/t4124-apply-ws-rule.sh b/t/t4124-apply-ws-rule.sh
index 4c487fb576..6585d14beb 100755
--- a/t/t4124-apply-ws-rule.sh
+++ b/t/t4124-apply-ws-rule.sh
@@ -117,6 +117,11 @@ test_expect_success 'whitespace=error-all, default rule' '
 
 '
 
+test_expect_success 'apply --no-whitespace is rejected' '
+	test_must_fail git apply --no-whitespace patch 2>err &&
+	test_grep "unknown option .no-whitespace." err
+'
+
 test_expect_success 'whitespace=error-all, no rule' '
 
 	git config core.whitespace -trailing,-space-before,-indent &&
diff --git a/t/t4128-apply-root.sh b/t/t4128-apply-root.sh
index c772faea62..ed89f68c9c 100755
--- a/t/t4128-apply-root.sh
+++ b/t/t4128-apply-root.sh
@@ -84,6 +84,11 @@ test_expect_success 'apply --directory rejects leading ../' '
 	test_grep "unable to normalize directory" err
 '
 
+test_expect_success 'apply --no-directory is rejected' '
+	test_must_fail git apply --no-directory -p3 patch 2>err &&
+	test_grep "unknown option .no-directory." err
+'
+
 cat > patch << EOF
 diff --git a/newfile b/newfile
 new file mode 100644
-- 
2.53.0

