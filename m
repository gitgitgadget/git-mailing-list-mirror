Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844620;
	b=1nUhj4iQVppMDnBq3QFD7jIpghHYZcAYxljq59Caxez/D1C7KaxPNLAfHzmW7bXsZu0h
	 QyRSKbrKPsWZmLLKxhGNqeGlVvgzNatL4UMdkrct0oOtMwibjgKix3fiBWwvQVI0BLbLB
	 /80/eNwkmO8QelfHyxp1gLDl1FKakahHtSUbb3UTYMBV27oQ8G2eGqU+8urRzx9TFWn99
	 22XIwqh3W5aHayMwc4Sv05zrrTJeM6tu2O2v9fG1DEtKnI5y2kr+Z6VF8DzNP5YtKsZ4q
	 VE2reyRT2sSpZcRkCSfrv9+pliaPD0irQHc+pZHnIoSeBXPqcylZuJqiNv5N6KFoONw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844620;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=YZJ1LGoaKNZ92oQGFfDu9FcBH4xx54DZ6EZsmrAWIic=;
	b=kjyyELbEtRZ8YS+kGzw+0sX2FxlMq7RMsRuh1oqeu87/lC3dQjr617eq3BDigZ3U/2wN
	 1laOOfVI5KVAN/tdPsf5UZr/13CxyZYeKvSQFXtAsRrFCGT6kXxypvvB9d7hY2JY1cRqN
	 2bk4HvCk2hNBdxYo4VyPlQGnJVxoxYKTpFuBBow7b0Y1GJ+EXDK5/Dd8Y8m0SfFJhM8aW
	 R0o297v/G1UUqxk3ViFuxvC/SH1o6IwHxu9sPXlguMFHriZf9NQXnPYkEYW4vIVbyXbtD
	 laySXheQ2aorpANINJZOLiQT/hfFuJJMrbyvxY1BfepM773O9VzmRr8H8JrDhVjTOLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKIGzoC;
	arc=none smtp.remote-ip=209.85.221.46
Received: from mail-wr1-f46.google.com (mail-wr1-f46.google.com [209.85.221.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EE07606A323
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 19:30:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EE07606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VdKIGzoC
Received: by mail-wr1-f46.google.com with SMTP id ffacd0b85a97d-4c84abcb7bdso814552f8f.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 11:30:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796844619; x=1797449419; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=YZJ1LGoaKNZ92oQGFfDu9FcBH4xx54DZ6EZsmrAWIic=;
        b=VdKIGzoCeMbACVnHtkeNCGpS3HwdR3Lcs56a9P4m9JQxN3mHkOXNPH+4qSR4gYIifv
         CYjxuKlp1HX2bGlUJUIHjEL74Jar2ekjo8nBd8gA8IuN50xEV5nENDwapeSLOf/MyXok
         IP5JwS2frT9S/iAcC85lHtVXnhmsIs6eOduHvrmKPrm6/7YdLNbGYoZweU4c3tn49NIm
         wr+TxcZ+WGSgRIadNrnqm4lPmUboNHKkkD0H3y7DltNyr23SvxUTp0eWiUnkM7TPT2ef
         VugAcuTNFmlWfZtIUKwNuaaPqxgXtiZ7k5ujV3tY1yWp2idU7DPy1JNuxvkrwdbvJfKV
         OoWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796844619; x=1797449419;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YZJ1LGoaKNZ92oQGFfDu9FcBH4xx54DZ6EZsmrAWIic=;
        b=rXWrVFSKo23SsLQWXJYUk4jH/LZAXJhpBM9sYCJNgSZQQl73TjDP4dLhhXV4BT3z90
         HWfGISBVkkb/lRVv6eSaI0/ybhakelS0DhV9taEfIfEOTINO8kfGkvUcVl8ITsbLRkzb
         pWP72VvKthpl3svq+VU46DGR1S3eG/MNSRSigXglfaBYIGjj1sfsVS8tZr5y8uLUKGLP
         AuVClKhA3yWYjqVK1oP6zorSK0OoPFyCXhy06kIVmqgLAceO5utfkmI/UmZjC9zF5yUx
         LXsWgNK1DlTWabmE0AgY+cA2STWe/Qw3nJPRYV/TRoYgmsV4WhDHWrVTFx+tHGpewSqy
         gZsA==
X-Gm-Message-State: AB4q+uFw+dzA4nM/6WvAYD67208gIvGdgezCTAvqtM3UWCoRVX3h/zsm
	cBIne7feLFIrdCbuem31QHw24Cw6BHYfltVITxjkrC0PojU2jnSARrqe
X-Gm-Gg: AZFdTZeQDboFkTqoVvJzsMc1f82c9QFp5aMw3VpINgR8BVIBWV3CzLknUHklx9d/93Z
	3ZQUC4wltF3jh3aHabk0Qj2cAWCG1w1G2fqI1S2qEGWFIc5MqHuJ9FZ70C1NBHTMCE3KrfcfPI0
	SRvN+NBM4IZlP21wgMxPMQ6+k46Lkz+cBxRXUSrWckkfIqSj9Nv/WWg0VmGpKd1CwpjC+3GphNp
	lylUSTbUmboY2JHO+cUAbIE4kafiBNU9paamI7mkyest+R5ngkttWYkYoLtFsIj5iTqlmF65z57
	NApjMpEfBYDASjzWdWcr1Ejg7TmYHCfClfRG9SXtan7skP3Fhyu5xLjRbU9Ta1bP9vl2r71kZTj
	MbbhVX22lJTktBa5+CD6MuI4z6zQeySkzES4STDIJU+ZMfQ76SV9G4mz84xxoLUjKSHwgYzoEH5
	QBMt7GZqcGM1wyMW9JThMASvAFRiWTU5mN6pGlNGV6Swm0QXGvVF4kA2ZEGr+lYOnNZZadod4l4
	1hQVMuv6hzuavRW6qcG7SCI0j+1Zir2BN9DVdij35ePPlgZvUoR3dqftQyDC1UFebQYs4fvUC1A
	/O2d0jDMq2PWzHgwep7dNCKX0IllNBOs1370AIBw/ppDWH+MKC79KKUqPW40vI3mJx11CA==
X-Received: by 2002:a05:6000:2483:b0:4a5:a777:b5df with SMTP id ffacd0b85a97d-4e03aa12641mr7122822f8f.0.1796844618692;
        Wed, 09 Dec 2026 11:30:18 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.2])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e027be57c3sm7516321f8f.20.2026.12.09.11.30.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 11:30:18 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: Alessio Attilio <attilio.alessio@protonmail.com>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Harald Nordgren <haraldnordgren@gmail.com>,
	Kristofer Karlsson <krka@spotify.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: Re: [PATCH v3 0/2] tree-walk: preserve large entry path lengths
Date: Wed,  9 Dec 2026 20:30:14 +0100
Message-ID: <20261209193014.744502-1-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com> <pull.2514.v3.git.git.1796750091.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alessio,

I went through v3 on top of 2.98-rc1, and it covers all the points
from Junio's review of v2. find_tree_entry(), do_match() and
match_entry(), traverse_trees() and its helpers, grep_tree(),
read_tree_at() and emit_path() now all keep the length in a size_t,
and gitdatamodel.adoc reads the way Junio asked. I also looked at the
other users of tree_entry_len() and .pathlen with v3 applied, and
didn't spot any other that needs changing.

I also followed the two code paths Junio described for v2. "git
ls-files --with-tree" goes through read_tree_at() and
read_one_entry(), while "git checkout" and "git restore" go through
traverse_trees() and create_ce_entry(). Both now reach
verify_ce_namelen() with the full length and die with "index entry
path is too long (4294967298 bytes)", which is what t1600.13-15
expect.

I couldn't run t1600 myself, as it reads the 4GiB tree into memory and
my machine doesn't have enough. But the CI runs these tests with
GIT_TEST_LONG, and the same Linux and macOS jobs that fail t1600.13-15
on master pass with v3 on the PR (7de5c116c8).

One question. The PR also has a third commit, "grep: keep tree name
length as size_t", pushed shortly after you sent v3, and it is not on
the list. Junio mentioned tn_len in grep_oid() as optional in his
review of v2. Do you plan to send it in a v4, or leave it for later?
Junio picks up patches from the list, not from the PR.

Otherwise this looks good to me.

Reviewed-by: Elia Pinto <gitter.spiros@gmail.com>
