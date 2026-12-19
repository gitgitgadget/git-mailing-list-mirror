Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797703581;
	b=5SS8l9PgkK3DapR/YoOWbUndzyGLkqC7URKv48xaxd1XGyH43Nu1a11P+WbXpAT/pMiN
	 lSgowICiU/Io5DhSvbc6rjxcC+ix4b/25yE+tvYbJTtgyp6NHdG3l2VTLw8J+NRz46jiR
	 WgmyDUEHXZBJ4a2cLcwgCFAY4AOwTAsod5vGH593vHH7CNS6fYW9MbVK/Zz4iXGXm0BbC
	 +Lv/GzRV+IDlPuV4y1svuG43i6s2XWT9DIcxRpY0v26W1mQfS2GtObJYOSteByQUxWbHE
	 u98J1FHw0dFlJw8NbPxAZiJkk5xoPEr2U2PAuG7dIbKDotSFzgB55L5x/AWnxHAK/Kw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797703581;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=NbFAcwCrw13voHjJH6RJP7d29yppuaTK3feBD5152Ns=;
	b=C2oLVBKtzMF62Pyn///ysKfineA56O7lkypNijqZW985ZsFcd5NJXmIUKdrAATYmndzR
	 2jvJqWBLe0ol2d9rUEQ9e6F6YAyWhYEdzm7ITXkjlUKIeN1zYk+Y6zUzp1DEVVcp/pl9B
	 6A4rMRLpuJt2X4Sc0Hsnr1vl3OZpAiAmklLPkb1+AxV12uZZXMrgEPBxmELTA8z+QDrBG
	 ZfXZ90i1hGnR0CShIO2D2Z4NEZEf9xrAy/YF7aE9jZOzVcJuBuk6tuJBD+vkm7ATRFNlB
	 IYsXBLqXyIFZIXenG0SVrxJCGN/rhUWNWOq9jkIGokB1XxyZ/1o0ZUJkAAYwFoOPpGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYByoA+H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.221.182
Received: from mail-vk1-f182.google.com (mail-vk1-f182.google.com [209.85.221.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03404606A32F
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 18:06:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03404606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kYByoA+H
Received: by mail-vk1-f182.google.com with SMTP id 71dfb90a1353d-5f1ccf9eb00so459079e0c.2
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 10:06:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797703580; cv=none;
        d=google.com; s=arc-20260327;
        b=ZWONGmqGvrji1/As24wQ3z9hocs7WK8sch1wPGBbmTSaAbarlzKfQ+wuBmlIbdxQE9
         Ss3JccmKr0oCKGcQDVe7Dfwo0p1WnwB05UdmM21ooLUr3Ir0J3zYyMOKWH8h6Akxsz2d
         z3ZpfTZ6B29+QJmj7N9mWNyK3/R5s3dGlTMDK6qxsqnvCd7KWqSUiEcfo2vMa6i2I+K/
         W0ZRDcJsgEXnJkcAmCDOG4Zcyr/JvUSQCzbDGL5aSjDIZiNC6kv6kiCB9I/wJo9phHpx
         fl/0BzgfASPeVhkflrDs+ERHOGHLuWsCAY5osu0dYSlHnhUp3vCo0iqVDrpa5vABwXdB
         EUHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=NbFAcwCrw13voHjJH6RJP7d29yppuaTK3feBD5152Ns=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=nje1AaS3u8ddS5mRNPjjq8EgbXaU+T9bnlBQBSNdVMoS7wbrnTZ+M1ceAtilRhOCej
         wEtyzlVlY25hDFbfuEzqYiNz/aQn8yNHEyYIFYufuCNHnlMarpL9C5rSu5XLi0eN5EDK
         XC4UVjr2pfOqh7AbUSOkFytoc76wP2LTK0iEhaUcFIwlcprd1MMpXQZnqBq44TINXqwT
         fC9Jzx0zhOoNCraPMBx0E+Xw4vSUOftDkNQ7BB2E7zIrC4kPLo1PmjswzYc3Lkq4EB3/
         Xl3GTcv/X/kZ9/MkGYfxbg2oosMNqoeu7rtVJsfHcF2+ypaouZnmlHaw4UdW1Kkudaes
         /Ijw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797703580; x=1798308380; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=NbFAcwCrw13voHjJH6RJP7d29yppuaTK3feBD5152Ns=;
        b=kYByoA+HE56rjAhSefh8Wf8WJpK0S6Jjz1FpeSkY9K++LZextMARRuNxNTSxmPsZ/2
         JsuQ0UmBY9hzph/R0d3wAxSrNculrCG/Uctlj70ylFYddk6ydlK5hkXB8V6OJECMHVnr
         9ZOAoOU6Cw3ryEBA8kYM8wiheanGCD1Ri9tDrTOZl/SAPZ0WyE0s+NTVmtvWYCf00dG6
         tjpvfWKQpBrs1nwGjMiHC3cG9AKvqrKrrwttf9TJRLsMKS4LlGb6Y0R07i8PCemL1buj
         d0Cx3SDKgfOPOfegVyiVgbU0CjQfKtmGNzOvRevN3MEsWB25VsLbiipeCkCb4sFuOjN0
         HiyA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797703580; x=1798308380;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NbFAcwCrw13voHjJH6RJP7d29yppuaTK3feBD5152Ns=;
        b=fjzS/67w6FR1muhPe9nFJjzRRSo0HSmXPnVXJTywJQQc3MgJv1yEQ9z+y8hdChVsnj
         Aq3xUUnktCD/7DfM4jyENlL8uop5f0Bw5wjhMCDB0FigVbXBmJRd21p1nflqDHIEuOcN
         cZKZnu+cd7LZW94t39QkO2gNDvfZzLJHXEctDEqLIJ3vjgTx6iGfdjPrmJPPpNd1PpR5
         JmnRueZs44o3ivKn5mCB/SIWxtKSOD2F23Zxa2qU+OXgRilt5ER3XSh3X55PxErqW0Q+
         J4zE9Nw3/oqx/C4itptDOYn6Q3jwx15bCt3RSYuNs4v522X4msCr/VbdKhmbPKPWDQjG
         dgPQ==
X-Gm-Message-State: AB4q+uHvtvA898TSJcKcEbohdZqE42pOUw855M1kzutKXcVcwNyDt0wH
	0QCKKLM675fS+k54MP0gxxK+gZ5u8DlwS4/8C5QSgBaJ7sJSxaU7OJTvfpC1gGosXrcfkb5BK13
	IwFu4d5W0M+xM3fcPIp86zC1s+jencsFz1bQueCxHKj1Y
X-Gm-Gg: AZFdTZc/HP2jSBza+60tOOP0MpXN9nwnoTTGMLZxrmPwcviChEMWEm+2IYk6H5W+Qo/
	7pgN0Kys3DluHbXWfO9l0dGvj0Za2g4+4s11onATOJ8MA/BmBOHMVUMLo4SRj4IuVUU/PdL+0LV
	vC64KvjUPwDzO4VrDMmBwQ/oOaAURAf7L27a45RPefPW5yBQm9iP2Ao9JD8LpgZNqsE6txhP7bf
	cOvViCVC8a2QXm+Uu7HgkqTxFtTN9BQlRf76KNPOJloewK1MCIObV90HdNm6badriIlkSS9myI7
	gNM3VGnttd3K9/prYaMdWyF8sQX0MIUCLsc5O7oN3NQ6JQuYykRK7HLu8a4qQpsMLd8m3Yq31Ba
	Hj6nlDku4ec8G1smoVCmQAV9+4V9C+xWyRDZ0bJxozYK+SpxrG1rUXU6F
X-Received: by 2002:a05:6122:1351:b0:5ea:c330:77c9 with SMTP id
 71dfb90a1353d-5f1d887965emr821246e0c.1.1797703579914; Sat, 19 Dec 2026
 10:06:19 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Arya Fardmanesh <aryafardmanesh.1383@gmail.com>
Date: Sat, 19 Dec 2026 21:36:07 +0330
X-Gm-Features: Aa3M54pCoIdbIOpYM7i7deqCPs-9xAeydWWcSanayTzMnJRWlZ_cUOql149n-d4
Message-ID: <CALYV4wBg7Z23n8r_SSTXC-LUpUo_y0snMvF-3mnP2YaKw4q4bA@mail.gmail.com>
Subject: [PATCH] imap-send: use ASN1_STRING_get_length() on OpenSSL 4.1+
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

From b42b71dfc3213bc34a2c7e3df1e11d4cc29f1182 Mon Sep 17 00:00:00 2001
From: Arya Fardmanesh <AryaFardmanesh.1383@gmail.com>
Date: Sat, 19 Dec 2026 21:11:46 +0330
Subject: [PATCH] imap-send: use ASN1_STRING_get_length() on OpenSSL 4.1+

ASN1_STRING_length() is deprecated since OpenSSL 4.1, which causes
DEVELOPER=1 builds to fail with -Werror=deprecated-declarations.

Introduce a small compatibility wrapper that selects
ASN1_STRING_get_length() when OpenSSL >= 4.1 and falls back to
ASN1_STRING_length() on older versions. This keeps the build
working on both old and new OpenSSL without breaking existing
distributions.

Tested with:
- make DEVELOPER=1 -j$(nproc) on OpenSSL 4.1+
- t/t1300-config.sh (220 passed, 1 known breakage as expected)

Signed-off-by: Arya Fardmanesh <AryaFardmanesh.1383@gmail.com>
---
 imap-send.c | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/imap-send.c b/imap-send.c
index 392c6516d1..9f302a4be1 100644
--- a/imap-send.c
+++ b/imap-send.c
@@ -223,12 +223,18 @@ static int ssl_socket_connect(struct imap_socket
*sock UNUSED,

 #else

+#if OPENSSL_VERSION_NUMBER >= 0x40100000L
+#define GIT_ASN1_STRING_LENGTH(x) ASN1_STRING_get_length(x)
+#else
+#define GIT_ASN1_STRING_LENGTH(x) ASN1_STRING_length(x)
+#endif
+
 static int host_matches(const char *host, const ASN1_STRING *asn1_str)
 {
        const char *pattern = (const char *)ASN1_STRING_get0_data(asn1_str);

        /* embedded NUL characters may open a security hole */
-       if (memchr(pattern, '\0', ASN1_STRING_length(asn1_str)))
+       if (memchr(pattern, '\0', GIT_ASN1_STRING_LENGTH(asn1_str)))
            return 0;

        if (pattern[0] == '*' && pattern[1] == '.') {
-- 
2.56.1
