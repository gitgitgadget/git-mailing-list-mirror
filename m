Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796658481;
	b=pCGi8r4vs9aSayTPHXckJSYBh9pJ+X/cFhE12+oWZJ2q0CBdGE4/dvATSWfj6fY5qvuU
	 5g+os41BGXUGn3GRLj2kz9V+CngBgmCi7tcZAvVZQdMjKLVyM/CDaczlma5rQcewbEJFu
	 qo6yuCXmRlB2cf4H8/RVJtDmv+9wI7+VsLDwy8MZYyjm2p12ojZY53/XfD3IXauX5OD2Z
	 +ayucGG6dwdjCWPndx3cmDdVLu/x6UhFZhHDDAUVxtwZJ6T14aNASNqs4wbvmNbPk4FXF
	 O11f9i/jvaxOUxSlQ8NUGj4sljpvan4RA2kzXp56mXuEgZOzeo+KcunFBI28M5LTvbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796658481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=gcbj1lFwGTcb9jgWEeIJwiC8ckcpsXh1el2m3rm2wgk=;
	b=uR64vL+7lljEVN/X4uTimAMKbDCSTHmK8ZM9es+KgLG80HVo9nH8SwBu57vSvP45YdUH
	 ACyojONM5Nc+/3cB2dGJDeD/knpEyzZ+TvcFmggfBRAGIwOiOv+qBn63jmN8mOKChVKRZ
	 4UuJBl15g56l2KcqvLS+SiL0xiLWxiwnA8TIPLXu43FUF6/ngoeMLm+exZkrYd6ld+hR8
	 hKLjWSoxtHVXKSKUZ5XcHPA57ohGjvY9rrRMFoff+J+vhPD7/LQCUjy8d1Q1/HJntyQSv
	 DAKTjPYF05Oq6JZz+LwxRBo4n+UdmnYoUnZvZDzcV7XJDsOvS44/iqztsjkZSwynMhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="vrzOo9L/";
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF82606A338
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 15:48:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF82606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vrzOo9L/
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-15ea896ddc8so4553818c88.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 07:48:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796658480; x=1797263280; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gcbj1lFwGTcb9jgWEeIJwiC8ckcpsXh1el2m3rm2wgk=;
        b=vrzOo9L/a8s1sARqZaHEckMk6+TshxPnji8PrI9YvWBt/P5vQ6vBL0RLFP154q57nA
         XPjd2VB41LMFtqwSA1NpQvbWtUlLV+e0DybXT+rtngmOw6jKZjMI+CcjU63Z4XCVxiV4
         dKGcuwaB9fTm73kOqfZ9iy2nwxGI+Xt/KgGlNC26RkjtpOR7AESQPR5LEhK6IVWtxooa
         bEY35aFXhsEBHr4UGugDYDoW3DPC3JxayP56B8njzb7/oyPKQxy9Lk+9PpFjL5ZMrfVA
         mPv7VCktm5+UWpnEfZUWskfmLfVLctHbmStMCSycbzBAPnKbFwfRHrDrP5Nc14Ejuiv3
         yRLg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796658480; x=1797263280;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gcbj1lFwGTcb9jgWEeIJwiC8ckcpsXh1el2m3rm2wgk=;
        b=KnUQTDiVVdyco/QnZZocPywSw54Of/ZNEySB+0CzY9Wf+unrP60G6cTnlEKXSNrHos
         VZ6yPbtYb7U0FHTiQpy3P4rd8VRKBNBKGbK8J4h/VvuhIQVpjVeWSTfzD5ooe9vJmoBr
         PNJ45tEoSyjvvUoYuj2FyNBK8Cif1NzwpkVmQxHBfMdn22yST8Bm7xsZj4LXHEIVJmDT
         Uq6IbbqfEB0c4W/8EWrLJnXEPBDwVnRIx24+3N7G8+SLBk1EUwjWiNMNjO1XbXPX9kFh
         HFg6Gf/Hr5KKCUdBAC++E7gp7vVDNwmjS5MPoFAsM1izdmsHB+a3U3wu+OOvsR/deeQa
         UnWw==
X-Gm-Message-State: AB4q+uFxSlI/WP6dgZ6qLK6GScKg5bj0RRtzBERNu5KDVAfVS4kUGF3p
	AAJHeqN6ibX5do0Y6uJ0zjeWITJgEHM85+kCGA6HHc+VttpOG99ikW25cBTz76Am
X-Gm-Gg: AZFdTZe2k8mmUQ9yHhLzgmMuxj9XeqcRI4+YZaVnYCZo1Lb3ENiZL0pqf23pyj3Ef7L
	xaIXMIw+cJdsNOJyduv7YVyNmLm5d/JYbMSFvBEa/yXhv1+dyeP6wp5uF23QMi8EeTxSALWWqiF
	aVEMnOfFB+34AX30YXL81jO97qAtkzW1xSYJgkwVXeo0yJ1QxAxUx4EGI1E1Y6ek84IyYhlDYhI
	xSwIyBsnCqUthLRzbe+vudQ/qhy2s9NqOUM6R3LsNmQIGp88nKuCox8VlCAtSzzHMqYRDVn/JSb
	zioHxko3asYAztSzkpeFWisIfEiPh5hfKzc8L1J6yLxWd9n5knw7BgPi8FdZNtBpFTPJyyUWBJz
	TzRV2rZLNmLWXLWfHJpFuoSr7pKJ8+09N+zvEHqNfvt4rtbQFGDL8VOy/n6FhgDn59c8KTyHW3U
	Ob3uPgPAZjqhYGJFR567qd85kQS9OHgv1ZtNSeEh5BY4XyJqdG8ZPwLw16WUUU0pAWnkIk60mlj
	SqMIm5x+EXPmZkUXXuVOBMeWk/V4gy8nfi4682dMJTgR/Ljh2bn/lH3l9Qb+6Qk/hnucfmMMoWR
	Q4uKjuHiUM5bajxpqPA2FC107ny2iA==
X-Received: by 2002:a05:693c:62dc:b0:386:c960:278 with SMTP id 5a478bee46e88-38752154359mr11522916eec.17.1796658479515;
        Mon, 07 Dec 2026 07:47:59 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875220c35asm45301331eec.22.2026.12.07.07.47.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 07:47:59 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Nicolas Riebesel <nicolas@adamatec.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Paul Tarjan <github@paulisageek.com>,
	Erik Cervin-Edin <erik@cervined.in>,
	John Mellor <johnme@google.com>
Subject: Re: [PATCH 0/3] fsmonitor: fix rename handling in the Linux listener
Date: Mon,  7 Dec 2026 21:17:27 +0530
Message-ID: <20261207154727.22386-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <e9e4112e-9195-456c-8c39-ae23c2b8884f@adamatec.com>
References: <20261206070045.12607-1-agab0323@gmail.com> <e9e4112e-9195-456c-8c39-ae23c2b8884f@adamatec.com>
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

Hi Nicolas,

On Mon, Dec 07 2026, Nicolas Riebesel wrote:
> Thanks for picking this up. I tested the series on top of 566b6997dd
> (Git 2.98-rc0) on NixOS, x86_64, Linux 6.18:

Thank you for testing it this carefully, and on a different setup than
mine. I'm glad the larger case that bit you in practice works now too.

> 1. In 3/3, a failure to add the watch is only traced:
[...]
>    This follows the existing code for the matched-cookie branch, but
>    if the watch cannot be added (e.g. when the watch limit is reached),
>    changes in that directory are silently missed again. The handler
>    for newly created directories sets SHUTDOWN_ERROR instead, so the
>    client falls back to a full scan. Would it make sense to do the
>    same in both branches of rename_dir()?

Yes, I think it would. I followed the matched-cookie branch there and
did not think about the failure case. It is also inconsistent today:
register_inotify(), which runs right after rename_dir(), only adds
watches for the subdirectories, and a failure there already sets
SHUTDOWN_ERROR, while a failure for the renamed directory itself is
only traced. In v2 I'll let rename_dir() return the error, so that both
branches end in SHUTDOWN_ERROR like a new directory does.

> 2. Pending renames still identify their watch by path: add_dir_rename()
>    stores re->dir, and rename_dir() looks it up in revwatches with
>    NULL keydata.
[...]
>    storing the watch
>    descriptor in the rename entry (it is known in add_dir_rename())
>    would make the lookup in rename_dir() unambiguous.

Good point. In 1/3 I only fixed the lookup in remove_watch() and left
this one alone. I'll try storing the wd in the rename entry for v2, as
a separate patch.

> Two smaller things: the new test in 2/3 could use
> check_fsmonitor_status from 1/3, which would also notice a daemon that
> died, and update_watch_path() could mention in a comment that calling
> inotify_add_watch() without IN_MASK_CREATE replaces the event mask,
> which is harmless here because it is the same WATCH_MASK.

Agreed on both. I'll use check_fsmonitor_status in the tests of 2/3 and
3/3, and add the comment.

> Tested-by: Nicolas Riebesel <nicolas@adamatec.com>

Thanks, I'll add it. I'll wait a bit for other comments before sending
v2.

Thanks,
Abhishek
