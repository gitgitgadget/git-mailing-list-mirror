Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587255;
	b=m1yk1bMig03g53Aq+loZUMwtkUoN7ypTgmAlBwq5c8g2SGi6HDxnt4S6hXq49kLtwxXq
	 LB3tbZfsmfEwOj3FHHngrrIU3KjoPn4/kx5HxN1sZGMRwQN0I6sQzZq+iEqvYPpcreQSC
	 VD5zq+F75kFrKE5iuFafkbgyQaOptbjAinjMQSzpDCEA5P4e2yhp79JFUbcwT56vAZ7w5
	 HzoJfj+Q6YkwdWBmwNxTAY/uy4eEnURLdKQudzXEdrZ+xkmFVsAqelHthD6EvscuWTC2K
	 byp1orYsFO4/Kq40qI88Y7MFsLmOGd89PkWsvrCmyppcFbQh0+fcmPpDKZESxLZ3noA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
	b=U3/tqjdjrnAx3bIYjBzMEoe0RiZUYmCfAyqsD9J6/qq6TY3ddHn0uZTUS1Ys4Te2RgAw
	 kxzADdhzqcuoc0o8cVxYUTXy2F2eySG/p+WnvTpp+KZvJRlBc9Y9WObzQ4KVjPvK8wcWz
	 NZ/uM0offcu2Ig5njrmr1iYVzkGauM7erlxCoe4UZarBQ7882vFwtfz0fMHOWGbjf/m0i
	 7dmRm/O85M87dvl+lkH1UW8aA6LlInkaOOgZi0VP9yLVsWH3lr6+GAkVwGxlTPm+9h1C4
	 +JlRHmK3tSTUtampjJmap3xXn9KOlFHkjiS2nXT2zfnzLx43wbr9URk6T04a2GO8dVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Zt6gyZ;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 901F9606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:00:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 901F9606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B+Zt6gyZ
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-38431138772so3768680eec.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:00:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796587255; x=1797192055; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
        b=B+Zt6gyZKVpbzh+TPq/LiRwtU9IzUaNI/8hNCjz3R4Y23rSbQRdRQ76OUNn8Ny2eAM
         BT/aefuCZlek1EQVi+xnbfPfAf4InfW/nRMKqD+MUeTvhBPRoGyWWG3K6GFD3O4JoNEZ
         IzWV+yhXzZ/9yhBHVl52HHVWkSO23VlKZ1ufV4IgWr/MHaom263dp51T32nFqdPuiilC
         Q9u/CbLoqMtzUHnJDz5hOVv5oUjZk3GuEEMyCYzDIxw8Q4u6GSyv2+xw4M1LqiarvNlK
         JUjfK8aODoEGDOJ+vjiDl+TUF1PgzCiYaFzlhMVbmAnom94Y+yXouIHcY46c0B0qcmm/
         60NQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587255; x=1797192055;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
        b=fhwXo8E2mu0s/gY22v24u5IUxF7sKc5jjigy1RTwuL3cFg2//WQ+Mog2FIU8NQ8WPR
         Jv8YXQd+KtGe+4PfTN+JQiSpJZP0sJ3+4P3dCDiYmkw2SGip4yl9cjuLD/JdnJG7uKEP
         UR8r9+aqO7/T0wjwTjhubCdejJQFisWJVKX6zIfGojAfohYR6iclHxK/5nM0Aq68h0ED
         jd+jov17EU77HH91diqIjNxqYaR4anp4dMR7267A5stF/fNKJ5q6tBnmuxPkIH7kC2Ji
         WUy7VdPCuy9XWAm29vPBbTHMEX8NSJqQKLEqHibpDJs4PLUHveb7dr/FKMI5i77AUqrh
         xjFw==
X-Gm-Message-State: AB4q+uHxvDK6Wy+vH6jpt+RbuendmmNeL+a5RO6FgUCjFmD8JLzwzMtj
	nrpicNrvVUNusv+d94KktN+9MDakn/m5W9FWRYb6Xlg9ZxXSQVSiLN2vGYIU0Q==
X-Gm-Gg: AZFdTZcs5fWUcY94XE/EVv6S0dMpfsrDp4gPL2g4vK0nHW1A742pxplBvIQvTsQYGLu
	6HNOup4QWu/YqFo7WSqhBZey89NYZIyAHEzh/PKt5KvF0Cvp8dqP6rcUAwwwgPao6kwYkGtqo1L
	jHvazmgfWFZyq6y+haunhk1Q1c7h8bsy/yLiCDO9XexpTUC4XKoIw9cmTweuTmrLNZadSnBKhNA
	oq/T4pWZq9lirqhQwGuuMFdfP1uwMVSu9Rs2iy6XT9wgbRH0RXxVWE89I56ReVozY8ofWeWdvOD
	rzGABSTHuO6/4VQVD3TFGPxCwMhVJEryJsaqnDpIPwaQc28NZZRvT6XyfNHDG3RPwNCjlgYD77D
	UpWGfxNR+Ot0hky2yrNvc5Xfz785mBiwJrYLZDjfgui7MFnu/owbePyx0bsi/VDA7rcPQqmhXIh
	/PgxZgitorntVXSl1IG+ITt74l29M+rRvKHTKvG4ga0plHOwcOjnxKYMU+QOZFJI/xz/bDCij4h
	Zq0eXPzHinaaWLyohM31kxChgXh+f1MeiOEODKrNuYB1Zk4K0QJ5j86adGTt5uAz0yZZNLnwMjs
	2UlNSRuXW6hbtpJ/3cYWStwL5M8IgCvdLpEj1u5PZxJG7iHD4KXHVpo3iNFwyaGaXFh2Gk+FTZf
	2e41I7NDPcyPvYRgp2F8hClE=
X-Received: by 2002:a05:7301:fc8a:b0:375:7be3:1bbd with SMTP id 5a478bee46e88-387521b3c56mr8635416eec.23.1796587254607;
        Sun, 06 Dec 2026 12:00:54 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm34858078eec.13.2026.12.06.12.00.52
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:00:54 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v7 2/3] remote: name the original URL when relative_url() fails
Date: Mon,  7 Dec 2026 01:30:43 +0530
Message-ID: <20261206200044.98397-3-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206200044.98397-1-aniketgupta3001@gmail.com>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <20261202204608.97770-1-aniketgupta3001@gmail.com>
 <20261206200044.98397-1-aniketgupta3001@gmail.com>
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

When relative_url() cannot resolve a URL, its error message does not
name the URL it was given but what is left of it after some "../"
components have already been stripped off. With a base URL of "./a/b"
and too many "../", it says:

    cannot strip one component off url '.'

which does not help a user to tell what is wrong with the URL.

Name the URL that was passed in instead.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 remote.c              | 2 +-
 t/t0060-path-utils.sh | 9 +++++++++
 2 files changed, 10 insertions(+), 1 deletion(-)

diff --git a/remote.c b/remote.c
index 3bca10364e..25e607abf2 100644
--- a/remote.c
+++ b/remote.c
@@ -3183,7 +3183,7 @@ char *relative_url_gently(const char *remote_url, const char *url,
 			if (chopped < 0) {
 				strbuf_addf(err,
 					    _("cannot strip one component off url '%s'"),
-					    remoteurl);
+					    remote_url);
 				free(remoteurl);
 				strbuf_release(&sb);
 				return NULL;
diff --git a/t/t0060-path-utils.sh b/t/t0060-path-utils.sh
index 56faf5fe73..0d16b2c884 100755
--- a/t/t0060-path-utils.sh
+++ b/t/t0060-path-utils.sh
@@ -394,6 +394,15 @@ test_submodule_relative_url "../" "$(pwd)/addtest" "../repo" "$(pwd)/repo"
 test_submodule_relative_url "../" "foo/bar" "../submodule" "../foo/submodule"
 test_submodule_relative_url "../" "foo" "../submodule" "../submodule"
 
+test_expect_success 'relative_url() names the URL it was given when it fails' '
+	cat >expect <<-\EOF &&
+	fatal: cannot strip one component off url '\''https://host.example/a'\''
+	EOF
+	test_must_fail test-tool submodule resolve-relative-url "" \
+		"https://host.example/a" ../../../../../../x 2>actual &&
+	test_cmp expect actual
+'
+
 test_submodule_relative_url "(null)" "../foo/bar" "../sub/a/b/c" "../foo/sub/a/b/c"
 test_submodule_relative_url "(null)" "../foo/bar" "../sub/a/b/c/" "../foo/sub/a/b/c"
 test_submodule_relative_url "(null)" "../foo/bar/" "../sub/a/b/c" "../foo/sub/a/b/c"
-- 
2.54.0 (Apple Git-157)

