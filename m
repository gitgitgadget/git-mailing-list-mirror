Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840642;
	b=ON6EaoVkrQrjpZXvqZ8WSgj7a2bKUDsbTR8+E1jM85iwtohvMS5sjupam+4y/ylp137f
	 kYOujyY+c7dIOsIp5+08SiPw5JZ5/sVKzpiWtLKSB3bPR67+bqXD/RTsKN2ss8conaqbQ
	 PjaGjdRqZItEQcIx8jL2/ty4Ps63yo4Rf5Zz6w0RcCYKoCTUCSCxCFI1aJTh1Aw0cY/p+
	 syBBfwYgnJNFnz8xMoePqCT0LPJOuUZjQWAE1D/j4GxvZSSmNAcjc7+qMkJPDZUMEDsDy
	 by14Dct06b6vge4Nku3wHIpNhv4TAkJAlNDVr5Jup+4Z7X0+VLoK62Ent9qE7pgUxcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840642;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=RMQX16IGtceG8nQPeqtdCuZaUhmJgeDev015yUBrD8Q=;
	b=R+iUTjI7QTxoQy5/WmxY3ZL+5XzZOzVwq1LiRnEYuWtXtm9JuA+D7ikEc8+TfYYff6Hu
	 AqVGoeZXyzAOEP9rSlNi1zCFTr305iyxa0YxMkXfVETUP3upATV5vCumC84fnq42vgSwF
	 42VtyNBMiiXy8jJLUtBGqOqvqVHRYQ4iscLKqXNC+nzOGAY522ozmPboqwwkk6oz/7r1q
	 JNJDfzWAlVIjyEk5aNzQImodltDHyZa38biP7+j/4s8v4FWnyOqYNm3RTLltKLWekx3Op
	 GZpdT7nTns6M/UnJrgvVwSZ4AerKwgWtGT0w8jUbtlGKwKWCRqBhybDc8+AqccN2Onw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="RA9uuX/S";
	arc=none smtp.remote-ip=74.125.82.171
Received: from mail-dy1-f171.google.com (mail-dy1-f171.google.com [74.125.82.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63FA6606A32A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:24:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63FA6606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RA9uuX/S
Received: by mail-dy1-f171.google.com with SMTP id 5a478bee46e88-386ab9ab619so2129644eec.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:24:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840641; x=1797445441; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RMQX16IGtceG8nQPeqtdCuZaUhmJgeDev015yUBrD8Q=;
        b=RA9uuX/SLTnqs2UisiRiljAUDHv2X/c66INBu3ptj6KKysmpZBRD+47alaWI9Scvsg
         +TkoI9VfulfDWKL2m9VwpFmZOTJ8NeYr1jvUeuAngj0uKsfXn1/nB+qcXCxz98djYZPh
         aR8X6PsNy4OMn1WHqITDC6MvpNRyv8VXrLKDvz2Lkdd+QwouIS7PFa6lZQzQhYyPOWny
         vGeVI00MewfBIIZ1Qaf7K4Q/K5mFuOsuWYQM3pcQfoFT6RWRuevrDEsUAdvBWVuzu254
         TCWLQtKdfMysyoGJh2R+J7+wdSnmiFSElEqA0aRTICT9W4crrLOTmUwyEUSaaw4H4MSJ
         mkfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840641; x=1797445441;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=RMQX16IGtceG8nQPeqtdCuZaUhmJgeDev015yUBrD8Q=;
        b=v6C5fV8Qw8Bf5kqPEMEL76g7lMQHMVsBURW4z/xm4ef+jkm2i/xQVMW5gGT0wQm/SH
         IHhmfDoMFh4IkC+SWGeDGpitba3Gml33dBIhXtHt7Pk3sBHQeOwQJTDODBoJymeXlriq
         CdiuRo7UcMLCupQvv/2Kq6dgltgYiWMNBKnUKSSW6xXiL/IZbBGyECy19UC1yof5k1dB
         nqoo5OjC6FTr8sEoaEwvlYPt25xUaY34eDOFS/cRDOs8y4LVGb47QvUGH7B1rlAi10vk
         sXUWrLibs5pr2Rn3h4uMLD1ErMRIqEtpIARlZHV7WtrJ0uX3v/SFYK57jsztE5fTSk+u
         RxvQ==
X-Gm-Message-State: AB4q+uEWWKSeYaDxL9YVGowVaRW2FSQaxw8zd/0ICvPO+34kI9fo9g8r
	sXa+o4eJ41jzl52XzwFLT//Bighfvq66M87Lcx4s0DASy1YJFfzJWZzL0YRnLWr8aQw=
X-Gm-Gg: AZFdTZfJFxErviUzO4FheTymw/ABr5Y81uilazPNVKbG1+8/Agpru3Ga9mzFsRrR4QT
	zo732476EFKHmB5ia7uM4CULDwVPCNq0NvLFYpK2eFVvr28abxm2Q5g4/juAZz2ZgooA3ip1NIn
	KJldmFgzIH2W/7SUfkf7b9GqLmJUZYTf4pcAj/dPSrMIJUZBVaKrbLFhcv585yHOekdyD/XUKGy
	evW/Xe5weQ2IhlMZx9U/x/ijIx+N7VPRC1iYFN1gXR7x3ozAJ1XF9g3vC4NY9TeB6YbTxBvGh7m
	+PgllWlHTtxpAiBUIc9bOOR+RLIW6IaWD7ilVrJW2vahudsI5g/f2GSC9eDapndna5Zmwbo+23U
	RMlx29iMkXWXf3GVwlmOszMQJudMqmnCkyuf68yObXgIEbgITsBAqyHXdxxRlBB7UGAQxx9VcK2
	eomuVbi1xtx2TL/tEp4ZV9R0/3C4oJR+OfCah62NFf19//Q8YTJ3YSkrx1oTGgQxwXmgXhakLxP
	wdY61HNj7oToDvZHxHj8K+MqXaBh3IGsEI6irqUuse/jeSqCqTX5Se3gwO4lvxZhFhggflyoInW
	x0dn45bv/GpspDC7Q/avZTn4qt9jCSJiB+YHkV3ulkQTHqnHHeJ9f5ZjgfqJy0G0nXdVMg6azqh
	EMOeZIL/0HXCEmQ==
X-Received: by 2002:a05:693c:8942:10b0:386:b827:de97 with SMTP id 5a478bee46e88-389bc3a2495mr3409839eec.34.1796840641261;
        Wed, 09 Dec 2026 10:24:01 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.24.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:24:00 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 4/5] revision: report errors from reading a single reflog
Date: Wed,  9 Dec 2026 10:23:40 -0800
Message-Id: <20261209182341.50308-5-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209182341.50308-1-amanganapathy@gmail.com>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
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

From: Aman Ganapathy <amanganapathy@gmail.com>

handle_one_reflog() reads the entries of one reflog with
refs_for_each_reflog_ent(), but always returns 0. If the list of
reflogs can be read but one of them can't, for example because the
file isn't readable, its commits are skipped without any error and
"git rev-list --reflog" still exits 0.

Return the result, so that add_reflogs_to_pending() stops and reports
the error like it does when listing the reflogs fails. A reflog can
also go away after it was listed, for example when its branch is
deleted while "git gc" runs. There's nothing to keep in that case, so
only treat the failure as an error if the reflog still exists, and say
which reflog it was.

Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 revision.c        | 13 +++++++++----
 t/t1410-reflog.sh | 11 +++++++++++
 2 files changed, 20 insertions(+), 4 deletions(-)

diff --git a/revision.c b/revision.c
index 372d15a97f..d5add748f5 100644
--- a/revision.c
+++ b/revision.c
@@ -1701,16 +1701,21 @@ static int handle_one_reflog_ent(const char *refname UNUSED,
 static int handle_one_reflog(const char *refname_in_wt, void *cb_data)
 {
 	struct all_refs_cb *cb = cb_data;
+	struct ref_store *refs = get_main_ref_store(the_repository);
 	struct strbuf refname = STRBUF_INIT;
+	int ret;
 
 	cb->warned_bad_reflog = 0;
 	strbuf_worktree_ref(cb->wt, &refname, refname_in_wt);
 	cb->name_for_errormsg = refname.buf;
-	refs_for_each_reflog_ent(get_main_ref_store(the_repository),
-				 refname.buf,
-				 handle_one_reflog_ent, cb_data);
+	ret = refs_for_each_reflog_ent(refs, refname.buf,
+				       handle_one_reflog_ent, cb_data);
+	if (ret < 0 && !refs_reflog_exists(refs, refname.buf))
+		ret = 0;
+	else if (ret < 0)
+		ret = error(_("could not read reflog '%s'"), refname.buf);
 	strbuf_release(&refname);
-	return 0;
+	return ret;
 }
 
 static int add_other_reflogs_to_pending(struct all_refs_cb *cb)
diff --git a/t/t1410-reflog.sh b/t/t1410-reflog.sh
index 998a7e8667..40f00163e3 100755
--- a/t/t1410-reflog.sh
+++ b/t/t1410-reflog.sh
@@ -793,4 +793,15 @@ test_expect_success 'expire with pattern config' '
 	test_cmp expect actual.sorted
 '
 
+test_expect_success REFFILES,POSIXPERM,SANITY 'rev-list --reflog fails on an unreadable reflog' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	test_commit -C repo one &&
+	chmod -r repo/.git/logs/HEAD &&
+	test_when_finished "chmod +r repo/.git/logs/HEAD" &&
+	test_must_fail git -C repo rev-list --reflog 2>err &&
+	test_grep "could not read reflog .HEAD." err &&
+	test_grep "could not read reflogs" err
+'
+
 test_done
-- 
2.39.5 (Apple Git-154)

