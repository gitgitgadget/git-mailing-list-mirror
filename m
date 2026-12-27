Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798381955;
	b=I+6jQW6q4oBk/OrYzKdABJg6XzwriS7sjbvIQXP3i+S0qydH90pFTcd9Mzkn3pccjg+D
	 DT4J3cpFQcSewJ0OP110eVGHJERPf7bykwRoECSIDDytXSMr/hn36sM20mNeZi6ccqSrl
	 rnZA0u04qt4HwlOnUKmphRJeo0Fg6bFEtw4MO0PPJvyEPMltdIeS/LHlInLgGiPhjBB+W
	 N8zLjsZJUiyOXSXVymwP4/6nsu9V58xTQAS1v/Ql+1oB+S26mc0A1TO3AmXtWLpLlxeNv
	 8UrI6RXbFP4cal8QTcnWbjrdeSjrqhPKaLd4aZXH9YEis5xZSu/fUuylsFiBNOJDyXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798381955;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=MPDTt43bjiWh23JBGni0bfo7qcFntP5NMFRq35GlMkE=;
	b=XNx2vvbqabk1CgOJZET853DywhLlSDWTkzWl7dz3GyoXblS4nEkOsN7OFON62hivSs84
	 yPP34N3Nr1ZPqH31z6+bd/I49ZpHbpbLoqMpfo8sPQkzqi32C8krRqg5SELxfIit9uYus
	 oXN/5UoVPqsXY5PZsQOQ1TpZEmM6CEAoLJW4azqfGq51z0HcCq4xAoTZNPtR0asdt7ZvZ
	 KhDCb7QskdCT1CvaxYiA3k2TeHUGksW0E4n0HcEa2Zm8NZXordGPw+i0YPnP69STPJ7mR
	 TF7xZ2eoMJugbI1xAjttixu6o2+2nJivSC8cYeAoJ4W1HpjQcfgANw8a6o6ZrvKSp0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaA2ggf6;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFEC5606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 14:32:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BFEC5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qaA2ggf6
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-ce1b586179dso2460051a12.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 06:32:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798381954; x=1798986754; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=MPDTt43bjiWh23JBGni0bfo7qcFntP5NMFRq35GlMkE=;
        b=qaA2ggf6R5PX+ZDFhhmRF/K5/XLkbN/vu1jUJZRHXcN/Jlx14f2za1nwR2OLK9q1U6
         /7AWhOtsW+Q61pcxN2NHw4PtdwD+kNN/ygF498gSSxivQJgeG8DWW7b+xxC6lU8Khh85
         4oh3TdZsar6ckCghiCU+sNWaRcxv0Oh00ProOux+aTbewK84kFKm8V/nrl41mj9XFmTm
         GjU2nCplI5GWBTI8OiqAsmTOLxuABV5U8usYjPIvJaIkpVkjsR2hwj6cB0dd9KWQgNE+
         MNnTOhq6OXRR2gbbvQiMmB3LrZr7zQtf8ndQgNH6TypyFWDUGpk+kIjNm6ybswRZndDh
         i3bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798381954; x=1798986754;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=MPDTt43bjiWh23JBGni0bfo7qcFntP5NMFRq35GlMkE=;
        b=zzO8oP0VFe7EsvKERXoRc0fhNW7iPiDljLiSmtyftTervRsxF+iXKZqeLD2e9D5iKk
         Zkb8q+Z8u4uZbI4yJGQVimYFjtpPPOXYNuZ/Xm/jisnocuZ14trybUnTHhIMzTNgURbx
         kCOIcQBthOXto+5z5ngsY34VNGgDwtDiCr6XgtyzR/GutirsBMzByEDYqZDNhc8ynkbe
         4X/O4WiBnj9gEz1CiQozXPtL4daZPyRq178dSC8JW7pkNf4J2mkh4Oqp/yh70+nNfvM9
         sHMNyWmojF0FpGlOpbWHJ3+PwB3YcRA75cD9SiuDCbfSmv0sjErXSBtZG3JaPHNdjKve
         hYVg==
X-Gm-Message-State: AB4q+uErdpkEiJ8MTf5fVbbLcyLVAzJISAGBaB1i7pPbJFLFgUulbXcZ
	0668WA9u/nZIlPJEzFRyujT6GvDZqFv/2tL8CMNTAWdK8//eUt5GdwZ/kdXygQ==
X-Gm-Gg: AZFdTZez3K8LWmrvg366Rr+JD5Y+2n1i/1yh20LV838AFOXIHcN4cVw4xsaR45cdGk5
	1qcrEjnE2B1p2JXY3hDTFW5AnVunUay4GYcdIec8efjqdY4EcRVybNcsmtS6l9iI5n34LR/SSx6
	Kc1sTvmQMszYbkC5leIcOMDAJjPCotYEC0Z+w9UQgL6r5sKUjeSVsrhPwFNDKGKSKr9TNlqSAP7
	gxrgvcCUPpeXVUBww6Txh0Em7nN9NBYTWRexJafFhf/IBJzjdyUrSVf84D8d3JhIUmyAjP45kSG
	6034dlT1PwxUYYzdFbMQ97KKjawrcYg53C4DHym22GZJ/RrP4oNwEw8C/OfXWMuRZBIBSgvr5R9
	qEhskqwkoxGz3R63mic+8TjaGmkSu8M8Ti6fD8PZHjxwBOZhve2I/+xOl5zc3JeQOb85/g2s1Om
	lZuXBVrGtVJqL0ZKteln1kB3B0jihZztfcJE2BmjcTmhbpW9jzPOsSczrWW0yWpAGWXNnGeDILT
	DjmmmV7WKDomNzoMgpoXz6vweoXz4QM/m/na/oCwYU3Rw6ZLDQwa6tgw1doDDZIB1/+dI3k1E1f
	33k+GNF730cCRodDXly2sSvpguKACSp6go7h3kZ6iBCRFUl/LdxKPw==
X-Received: by 2002:a17:90b:3950:b0:3bb:94a4:4760 with SMTP id 98e67ed59e1d1-3bbbb4b9cecmr9549303a91.24.1798381953959;
        Sun, 27 Dec 2026 06:32:33 -0800 (PST)
Received: from [127.0.0.1] ([13.66.160.209])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bc6a3879ecsm5801738a91.4.2026.12.27.06.32.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 06:32:33 -0800 (PST)
Message-Id: <pull.2402.git.1798381952968.gitgitgadget@gmail.com>
From: "Roj Carranza via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 27 Dec 2026 14:32:32 +0000
Subject: [PATCH] send-pack: send push options only with ref updates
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
Cc: Calvin Wan <calvinwan@google.com>,
    Roj Carranza <rojjamescarranza@gmail.com>,
    Roj <rojjamescarranza@gmail.com>

From: Roj <rojjamescarranza@gmail.com>

"git push --dry-run -o <option>" to a local repository occasionally
dies of SIGPIPE, without any message.  So does a real push with push
options when every ref is already up to date.

In both cases send_pack() has no ref updates to send, so the first
thing it writes is a flush packet.  receive-pack takes that as the end
of an empty command list and exits without reading push options.  But
since f6a4e61fbb (push: accept push options, 2016-07-14) we still send
them, followed by another flush packet, and get SIGPIPE if
receive-pack is already gone by then.

Send the push options only if we sent any ref updates.

With short options this is a race that is rarely lost, so make the test
use options that together do not fit in a pipe buffer.

Signed-off-by: Roj <rojjamescarranza@gmail.com>
---
    send-pack: send push options only with ref updates
    
    This patch was prepared with an AI tool. I have reviewed it and can
    explain it.
    
    It is based on maint, because released versions have this bug.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2402%2Frojcarranza%2Fpush-options-no-commands-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2402/rojcarranza/push-options-no-commands-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2402

 send-pack.c             |  2 +-
 t/t5545-push-options.sh | 16 ++++++++++++++++
 2 files changed, 17 insertions(+), 1 deletion(-)

diff --git a/send-pack.c b/send-pack.c
index f20460fbf4..e0a47f8eb7 100644
--- a/send-pack.c
+++ b/send-pack.c
@@ -676,7 +676,7 @@ int send_pack(struct repository *r,
 		}
 	}
 
-	if (use_push_options) {
+	if (use_push_options && cmds_sent) {
 		struct string_list_item *item;
 
 		packet_buf_flush(&req_buf);
diff --git a/t/t5545-push-options.sh b/t/t5545-push-options.sh
index 239edd7d62..37c881bdf9 100755
--- a/t/t5545-push-options.sh
+++ b/t/t5545-push-options.sh
@@ -230,6 +230,22 @@ test_expect_success 'push options keep quoted characters intact (direct)' '
 	test_cmp expect upstream/.git/hooks/pre-receive.push_options
 '
 
+# Use options that do not fit in a pipe buffer, so that sending them to a
+# receive-pack that has already exited reliably fails with SIGPIPE.
+test_expect_success 'push options are not sent without ref updates' '
+	mk_repo_pair &&
+	git -C upstream config receive.advertisePushOptions true &&
+	test_commit -C workbench one &&
+	git -C workbench push up main &&
+	big=$(test-tool genzeros 60000 | tr "\000" "a") &&
+	for i in 1 2 3 4
+	do
+		printf "[push]\n\tpushOption = %s\n" "$big" || return 1
+	done >>workbench/.git/config &&
+	git -C workbench push --dry-run up main:new &&
+	git -C workbench push up main
+'
+
 . "$TEST_DIRECTORY"/lib-httpd.sh
 start_httpd
 

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
