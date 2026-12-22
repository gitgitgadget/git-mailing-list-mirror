Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797921383;
	b=NzBgJkirts8ri5Bsg3mFRKB+SylQErkVdGmDfZTFCbMJ47U+H1OQ/o2RtOVF9aPSCpqE
	 OpHVbv121E4LEIZPVi3wIe3/d4zB52Oh3uc37v4k78Iujuuv7TkGBET+j6y1DUd8Ukdr0
	 R9u/7H+NMr/srCa+qFdq6iaX0leqdZMZRmKWMjoin6r1sY6qe8mLjgQQx6FW80nYSoOo1
	 Oo/rfQcBrAF3E0d459qPFok8SgKe9+QcjslF2i4CCHAyW7dFdvvAKRt5+RXutrLFWxRJZ
	 lcUwifJnwRqxmi9zZBdQiSBeQLlb/I4AdQtn23n+UP8TJyzUDTaWtwzPXmL0/pQlRMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797921383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=dR9TC85QWWDj03u/s5AFrSkSGI621oZ1sxsscuRK5ZI=;
	b=MhAXrlSWfi9GexQTtWpWgX2e1otZhXT9mRp9wPR9QyWsN4CrkJ3qoi3GorzkGpjJvLFk
	 8FQDKOO3CIRiy+G8IzYzMJ250w5Aa3jR+HQ5wY/a/j+sj7SxqwYNfgDjx2i0O99XnEC7g
	 rBsmn2g/B/Wq7BmhzeCbz8ju9i51WYQCaee725MLHJaOW9ND2JaU8qt8yt+VGweaPNip/
	 hGgUPZTdjhWBT4CGkFQl/yOlyNdqMFP5ILR0DOoIVOtC6m6oxz3qOR5bMIvMncOHrqPd1
	 sebzMpmVsFscDYBa0sKB0js58eGyE3O1be+eA5LroHa+L/9IlYl/PSXEdOgHFquO/IQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9iAvo8z;
	arc=none smtp.remote-ip=209.85.215.177
Received: from mail-pg1-f177.google.com (mail-pg1-f177.google.com [209.85.215.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C17E606A33E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:36:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C17E606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r9iAvo8z
Received: by mail-pg1-f177.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso271076a12.2
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 22:36:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797921381; x=1798526181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dR9TC85QWWDj03u/s5AFrSkSGI621oZ1sxsscuRK5ZI=;
        b=r9iAvo8z568Y/i4WEIUve7tPStUQkxr9lcIbjjgkuKvUOVwJHIBucxzyZsZgKatD0Q
         mF07WHEFsYHm0dww7EUAU03TyYWaDOuwiggtKODPOUsIN00zFMmMgd/LFnlYR8MlSQcg
         SkgF6QB6T+B11pgY+5cBT6Qkt/zeNDnEQTr0zxVLb7svmoe2BtRY6Iuwrtzedic/+WmI
         71jMOEmtVsWRFi3T46tXa8fnypVxVbCbjHn29VDu41NS0ErLUWLaa/aTkCOi3JPHNgon
         tGTomjpcVablQgZvy2YUP//RVlYUNKQhVw8gfqUedbApJdP5OfnAc2rUdNUoozgvrSVc
         b9jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797921381; x=1798526181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=dR9TC85QWWDj03u/s5AFrSkSGI621oZ1sxsscuRK5ZI=;
        b=graDjQ7QXYae5u/y5FD370/Atz37BsuMt8ZXIqGhWpOk3N3quYf/nApLA2MsjLvZ7b
         o0KUfEmVDbsoeB+a6ErOTwOhb4zxGfcd/jEYvLlzdKM9RCACcBndJcKibWuca/WIA6k9
         TBJVTaFrxtjE95MCHmYjdFIW09+f78xCS3yqjemw6O+ClNCGBIh9svGlrjkckzHmU/PW
         kWyeqXjPhYFx9NzjewAiQElnrcXRVQQHAm2XZ0h3kS1Gq5atG5exQtV2W/No+OiWjnL0
         nox7XZ4HoJVJyHeNSXr3qzJIuJzzGxxU9hgeg+NCigeGzPe9isSLUXI4Uveaam4oCUFi
         ROLg==
X-Gm-Message-State: AB4q+uFilcVPVAXjJ/ZrTPDiwc8ja4kuJjpmwqDYMCDv+9jHyP8+Q9jq
	7zx/7Qk+i7efCiSxyfxShME5cAqFHNQLGEuDAFbU6ZXpS9c4ZsTIROrS223y+wUq
X-Gm-Gg: AZFdTZc0vJX7nnPZf3MwAY4yCtFmhH0LWh3LJdR/QFK+0XVzQX7kqRC5qgJdPUwLlOl
	bC3w8mC2A5G9PVKEFPXeGW0sQBoFOglxL49Bia3rgJFP0Qa8ln2UO9jXdWEb/DASXCZLUuz/hoU
	fGZJx7bgTtkFPD2CacIoAsh5RisNJnMXTSyWN4WL6CgLEPmwFqbmacHJFIaRQ54BKyVumFGebcF
	Zp2NW8/kysbRiwHvwqekvmHKkUiQlQKR+JOriRASZrexHa9gZcD4alW9o9OnzbS6TaVlq5/eyl2
	iE51+EjyMlv5kGOaYvqU1vXuhWcVBo01AOaB5OJQozGRWqJKJ98Axqv5S9PJki0dXSOheYVJUX+
	V9NhFsBpe/YftXvT2kWCaN7xCyREda5NFeMzAnHP9QEbJgiYOrnTev1oyDb/BQmNC/5X3eZoIj6
	5JOirSqNO2Xz9KkzDLwfV6Dogd1vMOTpnsO1twS6337rfIwlzY4dfHubgn0ggZcJnRKGc3phFRV
	8G6qnQtbUWk+PnDUTv6ZPHmRwh157FkJhzcXqpevTfeFHmRtrYe6+JU8A2Mni6yBmwBuriB4tHY
	7vUWrQM3F3pO5aWzySap3kfzIQ2wLWoiy77oRPAFHDWOJ1RpOpi5p4QQNDbtMW1hdTe6GLH6mA+
	bpebpvG4bPfAeUwEicg==
X-Received: by 2002:a05:6a20:7d8b:b0:42e:c23f:a847 with SMTP id adf61e73a8af0-430de0076c0mr1132892637.61.1797921381366;
        Mon, 21 Dec 2026 22:36:21 -0800 (PST)
Received: from buddy ([2409:40d2:10b8:4e75:6781:54cf:bdc9:c0d5])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d156767sm7815781a12.21.2026.12.21.22.36.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 22:36:20 -0800 (PST)
From: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
To: git@vger.kernel.org
Cc: gitster@pobox.com,
	avarab@gmail.com,
	claus.schneider@eficode.com,
	Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Subject: [PATCH v2 1/2] t/lib-submodule-update.sh: use test_path_is_file instead of test -f
Date: Tue, 22 Dec 2026 12:04:28 +0530
Message-ID: <20261222063429.74690-2-divyanshuchandra9027@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
References: <xmqqwlp25fj3.fsf@gitster.g>
 <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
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

Raw "test -f" assertions fail silently, making it harder to diagnose
failures in submodule update tests. Replace the three standalone
"test -f" assertions with "test_path_is_file" so that a missing file
is reported clearly.

Leave the two "test -f" checks inside "if" conditionals unchanged:
test_git_directory_exists() expects "sub1/.git" may or may not exist
and branches on either case, so an assertion helper does not fit, and
test_submodule_content() already reports the more targeted
"Submodule $submodule is not populated" diagnostic.

Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
---
 t/lib-submodule-update.sh | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/t/lib-submodule-update.sh b/t/lib-submodule-update.sh
index f591de6120..81ed8790c1 100644
--- a/t/lib-submodule-update.sh
+++ b/t/lib-submodule-update.sh
@@ -770,7 +770,7 @@ test_submodule_recursing_with_args_common () {
 			git branch -t replace_sub1_with_file origin/replace_sub1_with_file &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 	RESULTDS=success
@@ -789,7 +789,7 @@ test_submodule_recursing_with_args_common () {
 			test_must_fail $command replace_sub1_with_file &&
 			test_superproject_content origin/add_sub1 &&
 			test_submodule_content sub1 origin/add_sub1 &&
-			test -f sub1/untracked_file
+			test_path_is_file sub1/untracked_file
 		)
 	'
 
@@ -958,7 +958,7 @@ test_submodule_switch_recursing_with_args () {
 			: >sub1/ignored &&
 			$command replace_sub1_with_file &&
 			test_superproject_content origin/replace_sub1_with_file &&
-			test -f sub1
+			test_path_is_file sub1
 		)
 	'
 
-- 
2.53.0

