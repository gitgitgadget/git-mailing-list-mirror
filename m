Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908405;
	b=s6NHR3F5viCzNXPCpORO9evuxjg7cwXY0unZFIoEu+nfvqCg4cTFuAH9u4uYIN5UkaAt
	 ya+NN//Jv21JExQ7dWPJhkYyrMg1YmHltRaNEeFCGVj1c7EX2xqmItgjYgHTrys3vlodp
	 aMCCHTcXYRQJvhmlk9oLsEAYmYAfmTeCcK7cugoMMFNcDiGzw9Eu9Ov+cGiEBIkxBkAv6
	 LNwtCfYHokaWvfuDxakEZwwF980/+lZcYCae1DYzNXYNP7/0ij996Tya6xjr7HPRQREzP
	 GVPw8V5652WmIgakKk0w60Y19OEo0BshkRuuficV7H68IoTCCoYHuEVvTF//D5lsCYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908405;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lqv0W2GkQxEWnxNwZ6kGND9GnTlv84JEEOLOAZIHs6Y=;
	b=4koIKdjGPJ42KCaQVWhKgG0Ew7ZjpOXN51DrTHrseSr+RL3AQpLYAJxCkCSz1/IM21Jk
	 +XTM5WKmBV4ZdMo8FcfNcJPMe7Frc0qHu3vGiPvvtUNYje5MGu8Zwyd3XirDFL2sTLDJl
	 xvRYst8jlndajIAAX+39aCuGpjHx6Tbg+q31TQpZI1PGa9pAmmsT2uKoZfLzU6+l3ia5x
	 ldH/OjJplcP8DxsaXNl90ubHcVEeAn+kd7OV5YhLl75VNKusxwssEuRIHnBfpv72U3laB
	 mc1jYXr0604ZzCLsKns7ZHMSoUrrQ7n6ekSZejjV9htkUPM4ii1/3PGi9uN4bJOGNkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apJZl45X;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EACE7606A6BE
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:13:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EACE7606A6BE
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=apJZl45X
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-3869f03af6aso1055655eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 05:13:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908404; x=1797513204; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lqv0W2GkQxEWnxNwZ6kGND9GnTlv84JEEOLOAZIHs6Y=;
        b=apJZl45X1IgwFOyEwl2G7lonvydRdfJ8c2JV4zUG9nT4F1HOhRUwzFVqoxPhO2lyzp
         932L+GyXxFMbqHSoFPWe+jgItCCnTTGXzxzZnz2hKn8d/tNANiH+GuUEl2oO08V9x1SG
         efTVVNsBYFZmlkAsd4O1SygsWPfjITrderzSkrluPXQnp52/PkhfQj8Muk0BbeGF23OY
         mWVZH7in8CKbUVbJYZNUbHDywZmV3Ac58bLwoiEmXKwKDyJBLRym20DE85XwyBTF4A9S
         VT89v04o0+YfOPTk4eDWcTghZdAgxtyoP6fcbkHITuUESRRjO7Okm1X+ufZN/mnhSk9U
         48sw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908404; x=1797513204;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lqv0W2GkQxEWnxNwZ6kGND9GnTlv84JEEOLOAZIHs6Y=;
        b=eAWl3SavmQ4xVNHT4wK5eU+jBqdmuBEPkOCxS89Uxi9NgQOjSuYsbKbHJo9+QxAZh6
         sWjkinXMiMrhR7zUvsjX/1lqnS0kaGbHlfSr+zmNXivKdkb388VVxHbxSmUAuHc2cDLi
         V+KSJdMLn8RYGDUylNpHThVRA3n129BnyQ8uOwvT7RtJWwzUGkbz+5uwyjO8ycweTLCT
         amzWH6fQPiND3L1iXNPG5clapi+2Nnx6QwkICuDEyCxiHzv31y6eiT91JJ8cji+p5Psj
         VnreYqcPtvBqaiRH8UqcFZsTPKebvgD5M10FC8x0JjtomVKRKqJ8SFgoI1NQbXYhtNsy
         qslA==
X-Forwarded-Encrypted: i=1; AL+hErHHIDALRgzoeDvHJh5hNNU9jJGHH75LDafgtwtx6LfQ6P4iVojc/vNWPPl2Nfcd3pcXlUk=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKG93ZLshgxTjnxiBb7WgrLGWhX1Sa72pgVqS5HvcNFPjF5NZE
	OicPa1/XXUbhirs9Dgspsu6O6gr3NcqQZNwFZFLOhkIsIUpyoyhlDcAC8yadWQgv
X-Gm-Gg: AZFdTZer0dbGpruWNRlKMAFhcNR3QjW5dQ4AFfE7dATGvqjVFInW9Odmu9X36dN6HKI
	yu6HbhrXA/dIy0ECHdTpJih1f/zSAIqcfj9GueawdhHzNDFBokf3m1LpAJZDK6pteMpQ8lgVxkY
	OdLthNNMf6XFR5r8pqu+EMkq/qGRlWj4Xav7tP4S/DJ5lDEnvF3x86qgOPbWrL9R/GFSdYdWKPZ
	84XZRWeRuides69b3KKezyh3CZxkquRKQGDMr7zDdDH8QKOf5Sl9P5Ibwbqs2MLboR8njP7WVCM
	W44W6VIVp81i5TKwyYlU2oUqUZ07a1LIq+o1loDI+JByhJoR92yQmeC9DeYdeVWKYCig1aTP58A
	6zLf8MH0Uv9s6ZaDWYjJiRMIsmpjUFUj84L2p/mCWOV9rUMk5HwazMdkXB4c2tgXeKlhe2u7ZpG
	mwtjdHv+o/oLMGXedy1fu32KFxJ81x1ftdK9qwoMKm7ogsVOFonFh7W3YFJ1IB4WoSKG4GcTn6h
	J936J/0sHpml1qiKEgQJr5R8h8OQCk9MYN8a2oNOHJh92Hz9ARk+Ma7T6RrQfI7m3BGkJXpwS1S
	RNRWVZMXmALFBsvnUbPWeqJI9KkiiWhagqYyssWd0lAZWT0+kr6lkFQnrzNmiHRXLfZZwCXzW6w
	50MWbhfGNR5WxkdZ8KV+3SukrUqjsPf7C8cP0GwqQ2PCBglL9+l3FiSmKbora/7JOYWlf6exbUb
	4VLhC5xbpazB5E
X-Received: by 2002:a05:693c:87cf:10b0:386:6c8e:b4f7 with SMTP id 5a478bee46e88-389ccb28aa9mr2592310eec.12.1796908404015;
        Thu, 10 Dec 2026 05:13:24 -0800 (PST)
Received: from jiangxin-bandwagon-2.localdomain (172.96.255.155.16clouds.com. [172.96.255.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389bef24ca3sm17409281eec.8.2026.12.10.05.13.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:13:23 -0800 (PST)
From: Jiang Xin <worldhello.net@gmail.com>
To: Junio C Hamano <gitster@pobox.com>,
	Git List <git@vger.kernel.org>,
	Yi-Jyun Pan <pan93412@gmail.com>
Cc: Jiang Xin <worldhello.net@gmail.com>
Subject: [PATCH 7/8] ci: limit l10n job runtimes
Date: Thu, 10 Dec 2026 21:13:09 +0800
Message-ID: <71aad9bfe68d903f88f18e8e4dbc3154d47ea57d.1796908142.git.worldhello.net@gmail.com>
X-Mailer: git-send-email 2.51.0.rc2
In-Reply-To: <cover.1796908142.git.worldhello.net@gmail.com>
References: <cover.1796908142.git.worldhello.net@gmail.com>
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

Dependency setup and report publishing can stall while waiting on
external services. Give the checker and comment publisher separate
time limits so each job has a bounded runner lifetime.

Signed-off-by: Jiang Xin <worldhello.net@gmail.com>
---
 .github/workflows/l10n.yml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/.github/workflows/l10n.yml b/.github/workflows/l10n.yml
index 61561cd278..6ae7879d4e 100644
--- a/.github/workflows/l10n.yml
+++ b/.github/workflows/l10n.yml
@@ -31,6 +31,7 @@ jobs:
        contains(github.head_ref, 'l10n') ||
        contains(github.ref, 'l10n'))
     runs-on: ubuntu-latest
+    timeout-minutes: 30
     outputs:
       report-artifact-id: ${{ steps.upload-report.outputs.artifact-id }}
       report-artifact-name: ${{ steps.check-commits.outputs.report-artifact-name }}
@@ -170,6 +171,7 @@ jobs:
       github.event_name == 'pull_request_target' &&
       needs.git-po-helper.outputs.report-artifact-id != ''
     runs-on: ubuntu-latest
+    timeout-minutes: 10
     permissions:
       pull-requests: write # Publish the report on the pull request.
     steps:
-- 
2.98.0.rc1.341.g74b56ebf34

