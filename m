Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796244381;
	b=sDLZpSb0f1Ei656+lHmuK5aaLn3mG0eYNfv1T84QuzkoSIAJt3MyJqxSdtTOQWV+1ld9
	 0aVHY21pA3582d4LjLI0ItYr594RBtjsrndbzv+A2j6t05DzwqfCvU3lDlVGIs+5zCAJG
	 NchYqKgTvHla5snu+Qaa//cYjM62mbfOgCHeHfU9t7ONfOxjZE+kLkpJ9HPi51qpnVXAD
	 4JhOUMTUuxIixv4mNFhoF+j8HsN7ejBLk5bblEQk4vsKRWeeC2EoAqqsWdNfzAM5PNU2t
	 VOycivyvwrhTKkLE8vtW7ow84SFL0DBX0moaTiI66dtaiL6jHV5rioHrbDMQ6pIAeAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796244381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
	b=PGZjVTIO16RekuelMAS/2Q4f7bvtDk1Jg7q3GgB60NFeajwfIennPRUeBPiI8b6tXdRP
	 Urta36zvTcLYAmXGOjnd+0znQHfgyKEZQ0lUUUOuBmZg3jJMvufamlCOM+IA5LRfCxNd1
	 xiVkD/6xuV+QOfVZAEWzS7iNd3dnUJP9H8a11+EtLQ7dpsuoxkjh8Iz8HVIcfXGYOpBX4
	 LJBIzBCFkUc0+I8DX6fhIAAVbwFL7u5vYJHNtuMdrMRlKyVWfjWZVdkDR8ymk9ctOQCpW
	 QZfeLrlhRUfqyY1UmV1LM5u440b6Gv6Fu66ZET1r8APkjTsYSZ9bursFmkvv3OOP1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jindh4df;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A60606A32C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 20:46:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A60606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jindh4df
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-385c497bf94so3101106eec.1
        for <git@vger.kernel.org>; Wed, 02 Dec 2026 12:46:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796244380; x=1796849180; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
        b=jindh4dfKNeERY2epiFNCH0qx+bZ1BebPlmJxOFvZxCSmYxI2LeXBVXQiXT9uXIpMh
         luMGh6bfrOuOTQreB8zNFwByPL0hDfHjZxiFWSw8sJICbwIuzhsS3T5XBkYU5B+mCcnr
         C4pDNcxv+WQ9FGoVhy5IJY7LQzHvIYjhyganXo+UH/VH0/YBa/Kssqsjnl40OhWQuFE7
         3qYL4vu+SZT7gGDU3t4eJOK4+jKG1AZKCMkmI0WEbbfqN8ZIALSyA+RsX9UoFsRBlgzV
         E9kyRLVZqnfoxz2SCG/0F/73FMmeR8rh30g/DkuZuH5e7T3E3jHrIIOPpVa6TqkY8wyT
         9ujw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796244380; x=1796849180;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=uL3hkZoND+sXWMMe1nbA2pvpSGU/ObvvjhiBJdMJoXs=;
        b=vZ0yPkJyutDr0I09kRjRHvq5qOm/8lCMCrcEBXg9jTw7uBIwsjO/rb+6WrkL9k5Pto
         TQFtH+RBY0S92NTvj8qffZuj+Gn8Fk6gx0j7zA/aIBuXOFv2HNI1a+ahslG0wagrrwhc
         B4NXS9JTb8wnQEsuRuuT8cCJShwhgh5dWY2UcJkpBVOEtFb60aIvC7HnLwnl1DIJ5E/e
         ELahDr6VcTe4lQnC2IZ1sVGuYb3plpufmPLb1apbEWfPZTClM3iyIOLOPUBTQKH9mxHN
         TrLKttss6/ucFCI8/C8m2oKU2aFmCg/c67eLs3BuhzdFi8s8VnCYLpiGD3pYy7pLsW4+
         h4Aw==
X-Gm-Message-State: APuU4Z+nUgcAYNKFoqh5KHa0qJXviKhnLJ4hnisTaXiO8kXGG8eslaJQ
	PUnc235tWhoc6rP/D0OAycEYWUq8kSVD+30XLzoEihv0Uh4VoFSuQyyOUDbDFMr9
X-Gm-Gg: AZFdTZeedz97embbodI0kq3KOBuPNWutsQZSt9fSgku81dk9v5TZUx99QbKXaOMzzfk
	AubWlMeAWxefQwduuRYgMWYCV9uKgz3AVDDg2vpKxndILZNEwS/JOJq7GdrXML/zAmFWK4HWDzU
	+Q8vbcSnbxtcrOc+S8oOWuxEKAhQxzcP9dKgaN50LHUL9zzuurZUXhU+8esbbjSUE98lesvOjKI
	3zFuHnMcf8Jxl7yjlk8G/t0MLWZ7u1lmcOckckKtXyfB8IYA1FboJpOuQ2Hb0GaUx6JdLKtE8IA
	cf49p1+78QTVryt9tdSm5Wb0swqPm97+fLldR/bPbfLiQTeIchzSjLX6AvmRm0OnOhPh2EC/hIa
	Y/6BoiEOeeMnkPAB6jysd0PQewK0AgANUXpyQwIOJ4KL0PPpHVkEw8pAUOKkkpsq+94N7t52x+5
	ENsGQSPnh7zdor4UDDcQu7Djkw3/3BFt581EKuh5oBV9+zitf4/XeOWQJ4X1hOaC+n0qRhmQw2B
	m3zRUSR9YrFpIsgka0m+Uql2HFX/mx3tGd+ZzhR+701ypf7rr7AsVdP3sNoGNZ1mzzfz3N3RjlK
	fEjg7S2S1OXs2i0YPNFxbvKqSlI6tIpqg8ZPi54Mz0hrquv2h64h2VhnZ8OEKDYbO4n9x8T6SlQ
	QiFbjfQ1W+qnJ9ZsX
X-Received: by 2002:a05:693c:61cc:b0:386:98bf:c6c1 with SMTP id 5a478bee46e88-38698bfddfemr40047717eec.26.1796244379646;
        Wed, 02 Dec 2026 12:46:19 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f6651e2asm47188152eec.27.2026.12.02.12.46.17
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 02 Dec 2026 12:46:19 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v6 2/3] remote: name the original URL when relative_url() fails
Date: Thu,  3 Dec 2026 02:16:07 +0530
Message-ID: <20261202204608.97770-3-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261202204608.97770-1-aniketgupta3001@gmail.com>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261202204608.97770-1-aniketgupta3001@gmail.com>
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

