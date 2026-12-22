Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980322;
	b=Lm48qMm6elb5kXPSGUYheAWae8mzEa6IjauxAlOOBYa3Wb6U3tXbACgbGsLOI/nzxD2/
	 56EswREVTAIoPkMHeZWXRyUTAWBfDDOpuCqtbxngVgUGLzKkE6n83XPBnUAWeikUeCq/q
	 iMCO9S2U0FxlX9lvAFNNGBCHLdDtxkLJHwHTIx3/PpKonuHvynMd2GdYQiTL7jRyHSAP4
	 5UAwhgXougKcVjzAJTBoUInlppAN+6ubVfyG0ZtjGBu05b84sjh+bjoXoWp88JnVJ5KHD
	 kurOcRoUWNPiNKJU2bbikvmPqHca8g/SRapcKobPFdBY3RCaxXqq2sae0jRl0nvS6sA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980322;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=6HGKD727epzMPL9UCfR53qKF7lHmSpEKPo8ZOI72rh0=;
	b=DKn8h3d8MPaPtgWFc/kSvDiOyuZoOJO6cMMDELVWdbqO3aV+EiE/IgI3NZGjwKhorQpq
	 jGaK074K1EVGL8Xwf7506LeiyW/eJZud7uEzLGlcWwhKReHLF5qMEYJoDI7BPsup42FMU
	 AixSeC0uBj9CO1WtxR7l0nBLhf2UPIiSMsfmpP07wj8BTYtBTl/Lbpz5uStJ/+hrNNXxc
	 75UqL7peN0HT4/hOorJKZhro7ZrHhtaKEvIYFmLefTZwxaahIzmUfZhizg+K5qEXgfc/Z
	 Y/qADXR5kMk+oMnSsUcbwjtuqSIUKuFLzjnrp+uYAN1UjEyH8XtkdFqNM9jhduSe5zQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe8AtBA9;
	arc=none smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88F8E606A33D
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:58:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88F8E606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pe8AtBA9
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-56073bddeb9so17903851cf.0
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:58:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980321; x=1798585121; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6HGKD727epzMPL9UCfR53qKF7lHmSpEKPo8ZOI72rh0=;
        b=Pe8AtBA9hhTdTmNjEYkzb3lq3F5QBNgeMQpgvhf1gbv4PmXmKw1pqBjP4Z6LxETZqV
         Rxek1ivo/G2yoaDw/0capyoA6sOTBowXlhqUWSsdoCtgsSlYR8IbCJcAS64AXzKelK5I
         r7B3SHAIi82dnPdeNx06Tr4vSbiW6BgzrhjvzuBarVoclP6b9Dl+em1Us71Lt4wuXo1u
         4Moy0Q1S2kyv56jERU0CJCvFV6TXw3v86fK5wm/paOp1b/oN+wgZwFJYq8nxavahphkf
         vNBjIWLkQrLqbKq34eVUvRSH8Eg4FNfZABBt1z07ryo0w4m3Q4yPrymYf9Sk8bex6vR+
         Imqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980321; x=1798585121;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6HGKD727epzMPL9UCfR53qKF7lHmSpEKPo8ZOI72rh0=;
        b=qhPV5stQU4Z3udZvADQSpKzvmR9572+Jjehnx/v47NWsB0tEh/Rckv2JHUrrj+EraM
         SsIuOuW91zBGBE2MN6bYClECdMhKt6xoPYMXGtB2IGwuaMHSD/uEXWfknyRjtxmjs6I/
         drnM9UWONKEaeQ5O0nQvukgHgveDsHwYFvyroqzblr3qMLjWDrnxADqTRTBhl5KaZGSh
         UIWrJk/NXjdpaa3ToufDQ4uczFvrfAYvyuTRchnu+ltJAiY/SQFQ8UhsA8vzdvH2sfUe
         Ksr5yNhxP80/TM8BKrrRShlj6pYc691bqm0Ve/uxc0XjRYbJOObw/UVRcnlWhxuPIBqm
         Paxw==
X-Gm-Message-State: AB4q+uFkiQNIBKt7k1oxluAYDP/o3cXMtMMZ0YHyXyNVZpAhtqbOIbt/
	lYf1/b7moht1rzgd1GkD4ifPdc9tjr/zRmVPJYHmOIANwji6GgUjMWvhXYp6SQ==
X-Gm-Gg: AZFdTZcZgi1yF+J2MZmPuG6CXSDNDXs4vi8HhRi/YjzOzt0wl53zQkKTgEqVbawiXgK
	iNXjdGYE+ng3geHuamFk4H1Zfqw36M+SU+sRG3R/LNQHPw78Nn5SMAH5RztcDZiCazlW+xkynH9
	Tv41QfCLbr3zJhoFFcR9REaW7kS2J/Njp6PEwOzFVmR8Lp+r762D8FHPBWXae+iad39/PwAHkTy
	ZZDs/GbOmUxtjPvlCMXAqDES5Fn7VGihRUA3EXhjb7w2Q6HUwxIPYRFf+r4SaSdLzqRr2gGv0eQ
	qY1JdmlOw+5/goqF/4soUO5IajRieHr1XVg08B4tyZwydcJw3j9mirY9dnZyqRAIbk3yD/FVUn8
	XBFcirP8MTISErI0PUu7u0+c7Sl1Kz1V/pqZCKeXZOP5mzNBLIvOc3P221lsw35xI3/olYhATfy
	ZMmu/ZjGfPWmRr9NuhPDBZXJlDozkcQMUKXFuu5l2yXJQ/DnyN2skDk2vc8kefMs8Lx0GdhaUG4
	s/j6JCn9lr+KnxNmtPfG5VfWFQ0UmWg8OTazWpmYYbWFHgmxwE6fvMeCTf/y4dY2BHn98owxwZh
	ZQM4u0anrEEcWrQUmhLFBhbW6JTCFgTW3JYBpyIwmbLJ04APNKv8EA==
X-Received: by 2002:ac8:5e4a:0:b0:535:1cee:dc42 with SMTP id d75a77b69052e-5608f448a54mr58758581cf.7.1797980321236;
        Tue, 22 Dec 2026 14:58:41 -0800 (PST)
Received: from [127.0.0.1] ([9.234.149.188])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606e99ffffsm94839261cf.13.2026.12.22.14.58.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:58:40 -0800 (PST)
Message-Id: <8ebc1b2cbae1e61c59706ba08cffb7340353401e.1797980313.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:58:30 +0000
Subject: [PATCH v2 4/7] push: do not take a push of another branch for the
 current one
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

When "git push origin other:topic" is rejected as a non-fast-forward
while "topic" is checked out, the hint says that the tip of the current
branch is behind its remote counterpart. The current branch was not
pushed, and pulling into it does not help the push of "other".

Give the hint about the current branch only when the current branch is
what was pushed. A push of another branch to its name gets the hint
for other branches:

  hint: Updates were rejected because a pushed branch tip is behind its remote
  hint: counterpart. If you want to integrate the remote changes, use 'git pull'
  hint: before pushing again.
  hint: See the 'Note about fast-forwards' in 'git push --help' for details.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 t/t6040-tracking-info.sh | 24 ++++++++++++++++++++++++
 transport.c              |  9 ++++++++-
 2 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/t/t6040-tracking-info.sh b/t/t6040-tracking-info.sh
index 4074c6663a..e7dcc1dc4b 100755
--- a/t/t6040-tracking-info.sh
+++ b/t/t6040-tracking-info.sh
@@ -809,4 +809,28 @@ test_expect_success 'status.compareBranches after a clean rebase of the push bra
 	test_cmp expect actual
 '
 
+test_expect_success 'push of another branch to the name of the current branch' '
+	(
+		cd test &&
+		git checkout -b feature22 origin/main &&
+		advance work22 &&
+		git push origin feature22 &&
+		git checkout -b other22 origin/main &&
+		advance mine22 &&
+		git checkout feature22 &&
+		test_must_fail git push origin other22:feature22 2>../actual
+	) &&
+	url=$(git -C test config remote.origin.url) &&
+	cat >expect <<-EOF &&
+	To $url
+	 ! [rejected]        other22 -> feature22 (non-fast-forward)
+	error: failed to push some refs to ${SQ}$url${SQ}
+	hint: Updates were rejected because a pushed branch tip is behind its remote
+	hint: counterpart. If you want to integrate the remote changes, use ${SQ}git pull${SQ}
+	hint: before pushing again.
+	hint: See the ${SQ}Note about fast-forwards${SQ} in ${SQ}git push --help${SQ} for details.
+	EOF
+	test_cmp expect actual
+'
+
 test_done
diff --git a/transport.c b/transport.c
index 4491443b28..61dd52cf17 100644
--- a/transport.c
+++ b/transport.c
@@ -891,6 +891,12 @@ int transport_summary_width(const struct ref *refs)
 	return (2 * maxw + 3);
 }
 
+static bool is_push_of_head(const struct ref *ref, const char *head)
+{
+	return ref->peer_ref && (!strcmp(ref->peer_ref->name, "HEAD") ||
+				 !strcmp(ref->peer_ref->name, head));
+}
+
 void transport_print_push_status(const char *dest, struct ref *refs,
 				  int verbose, int porcelain, unsigned int *reject_reasons)
 {
@@ -925,7 +931,8 @@ void transport_print_push_status(const char *dest, struct ref *refs,
 			n += print_one_push_status(ref, dest, n,
 						   porcelain, summary_width);
 		if (ref->status == REF_STATUS_REJECT_NONFASTFORWARD) {
-			if (head != NULL && !strcmp(head, ref->name))
+			if (head != NULL && !strcmp(head, ref->name) &&
+			    is_push_of_head(ref, head))
 				*reject_reasons |= REJECT_NON_FF_HEAD;
 			else
 				*reject_reasons |= REJECT_NON_FF_OTHER;
-- 
gitgitgadget

