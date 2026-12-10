Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796926383;
	b=hw7hF+vtAHP0+9TTBMe4KEMUOKG8IrPFf84403S8iSTuzXyh3OJjYlxLjzpf61Srz3/Q
	 z7ktLuGPiqEMckY7LU8twz6HeEHcIcgOT0Z7tj1W5kRX9hTuprUV+57lPMsb20HdiJArw
	 ttEcj0zqYXbO432uMIGOV+Ke96vgDhJue/+VfaoVUdg7hGFNnxP6JoQT7OFkFv5Jl1guO
	 humKW3UyyNEW2vP1oFyndH6U7du/fV74pg61/7tahzI+RidTkI7umq5GEa0FXdRihttpb
	 39yV/TyCtrqdUPVx7k9ALI4Thl6gn6gTYzW++a/rDaX/YBCXMADjJdDmroDmmOMCP5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796926383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Oh4KIOxS6GQRvRKlEkweQcsFLS+5NJf5TSRxE8/tT6I=;
	b=bx7cdNkYgYhiEmTfJB3IFJdVx8zVXTW9sVl6xA4tSwURKpr4jiUQsZEWaN72+lfEZ+kG
	 GxW4q/v0K4aCa2I5909LnmokDxyEVtfo5ms6DvI0QdcHZiStrYUGZKZkXPj4WMmPvhczZ
	 7zSCy1ftkC0w6HiFmMHX9GCK9a8iEoUv4ptteR2ojkytalfOrHMs4zpJl6jQh/5sOf4vy
	 Z19DdVANpYxC9BY8iTmCEqWecrwqsB6ODtIL5qncD+UHJ1+IkWkgCl7kYvIWKMD16EzMw
	 lkpL57J9EIyvMMM3GuPTxHXg0+CehvuSNVbc7MMznM5yjq/FPs+ScfFc8WrXRkbJC/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcrZOpfZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3712606A696
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 18:13:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E3712606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wcrZOpfZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-38190551625so3833408eec.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 10:13:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796926382; x=1797531182; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Oh4KIOxS6GQRvRKlEkweQcsFLS+5NJf5TSRxE8/tT6I=;
        b=wcrZOpfZmLlDJfzxsoMAuqNPZacUXoG5Y0uyLs0i3mqgUDDIfhrgLNWWcujwexjDMb
         emSI+kyUkILrny/nI5i7eNrIv7fcFSlXk3b9gDS5uSHQp7Zexw25yanZlQeAUid3UnNW
         Tf+55QlPcGaETwfOqLXyiuI/LQen3xsbFcVjWoHJyZbWPW14Ok2lzf6E8Q2Nn0mWvCdx
         z7UyALGo87elRt+M+B5bW5OrEQSg6nlFZ+u1gVO8Z8JdUYiIpBTUOWpgqxfgn2AXHpUx
         sadnYZLqJxHxgTt1E7Z90YrRAWT95C7nciRVdZfAVMdEmFD6QoTAU+AX8MZArDsrXmdq
         XMcA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796926382; x=1797531182;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Oh4KIOxS6GQRvRKlEkweQcsFLS+5NJf5TSRxE8/tT6I=;
        b=M4l9PCxiothiFCrS9SGpROhipirj+oo3K+O82dCOKnW4XtcXKU8F8sKb/uj3jNLKKn
         4eBiqtxjb1KMoHvSOYRuZMfhNaA6WopKG6ePZmolQo3wpNPcb617YNNsuYJCbfyJCwQD
         WERsmqkRSayCoqZXcjl0i27nmt2SZQeLDFZPN+H27hdmXI0EN0zC+iGwD5x/jOERdSzB
         MjSJf1naXVvNplcdx9LvadZMbB5jMbSuh3tXmcHCwm5gGT0EIgP5KHLkn/Yvls+UYgEd
         TZSpScLwmqJS7JcLVVtHcrQzl/uHk6OVc9U6JOHkN2I+5oqRQurZocrTouAMIYk5yJ/2
         VbpA==
X-Gm-Message-State: AB4q+uEvUEMAM8FFJTmEVe9zD1DhRIO2zgKh99IOYrw0fqXWyfNBmH2k
	3e9q/v75XWUNzlhqY5DMj8Fb2+eqb29oWtMU+mEUy5CM/sJghrDgzfez
X-Gm-Gg: AZFdTZf8MVSNBMB1MTX3aJgfWHed5KHUyNPfDAkwibpgSoHjjeeGHkIZRVk84PwKxIf
	TF5SDRJ29SgwDW4UbUE0t5buXL+xTLVIx9P3Bb7DuNXu4oJxb05H4Guh59MSZbYfvnu7GvqP12k
	ediIML/xdphNXKlMN04smmoQVI0fRIvLd9bB48KRX9sMjeO4lvGP4HYbfN+RloQYtqVO9Nvr1cN
	Bnrav1zFjGkrZJdsZy26qmLOf56pQbSGLh1JlD5Ouxg8TQ9d1NwXRUKeeBFicuApZVUt9nrfRbj
	lmjcCXd9of499vOeQWhPxwc3uhUkurAg2JckonTrhPLQMFJLcFTp/XkQjV2LPFio4uFso2SKFX4
	X7wtjXn/bOIgxW5VnoKZ63O95IQg9J/aanJaU5dbXbbP1WIkJ88/tPGUlAQdMhfVBMvs5Us4s90
	xMf7ktP51tvoGz3Yq7MrjjMYDmFOxXVZb7VnH83Ih2+yOvZ/+4DziHVGb46D8o/4+KKd5oqlVhO
	PROBOaOv9GFL8zklt5+M5a7VHCzAVHa1blmX/wqzS0cONRLxKc6GxdfHdg/tG1vSj3w4NNXIA05
	JrTfwXhmkpVWpWVIxWMTaDiVw3HWirvfrb7xgOdzhhbk4pI07nTQRdP8ho5HOOM3SU1ydqUjY3I
	Q8WpgXXXe4fT++wePmARq4p4=
X-Received: by 2002:a05:693c:42d1:b0:387:49fa:acd with SMTP id 5a478bee46e88-389bc6043b8mr6310677eec.41.1796926381605;
        Thu, 10 Dec 2026 10:13:01 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:7540:9b81:68b7:3754])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befc17c7sm24885502eec.22.2026.12.10.10.13.00
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 10 Dec 2026 10:13:00 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH v3] mktree, bisect, remote: load the default config
Date: Thu, 10 Dec 2026 10:12:59 -0800
Message-Id: <20261210181259.44596-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <axqxYLyQCn-mb3pG@pks.im>
References: <xmqqwlpkzizq.fsf@gitster.g> <20261208222001.99718-1-amanganapathy@gmail.com> <axqxYLyQCn-mb3pG@pks.im>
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

On Thu, Dec 10, 2026 at 03:04:16PM +0100, Patrick Steinhardt wrote:
> Well, the message has all the tells of an AI generated message, but it's
> not as bad as many others.

If it comes off as AI written that's almost worse than if it was AI
written! I take it as it being a very shoddy commit message. I'd say I
probably spent too much of the commit message walking through my flow,
i.e. going through the code and what its implications were (because
they weren't intuitive to me at least), and I can see how that would
hurt readability. This is definitely something I want to do better at,
so I'm really grateful for the feedback!

> So the claim that git-mktree(1) is the worst of the three does not make
> any sense to me.

I think this also depends on how you define worst. Definitely true that
most people aren't running mktree by hand and bisect is a far, far more
popular command, so the 'splash radius' so to speak with bisect is a lot
worse. But with mktree I feel like the bug is a lot uglier. If there's a
crash right after it, the branch ends up pointing at a commit whose tree
is an empty file and you get a scary git status message with "loose
object ... is corrupt". And this is with core.fsync=all set, i.e.
someone who asked for exactly this not to happen. The blob, the commit
and the ref update all get synced, so the branch is guaranteed to
survive the crash, but the tree it points at isn't.

The bisect failure is bad for sure, but only the refs under refs/bisect
(the good and bad marks) end up empty. git status looks normal, but
bisect forgets the bad commit, and "git bisect reset" fails with "fatal:
bad object refs/bisect/bad", so you have to delete them by hand. There
core.fsync=all just doesn't help, rather than making it worse.

I don't know, I don't mean to pettifog and I hope it doesn't come off
like that. I probably am looking at this wrong, and I'm willing to defer
to your judgment!

> As mentioned in a previous message I would have preferred to compare
> against a baseline where we don't have loose-object fsyncing enabled to
> verify that this even changes anything, and that we don't see an
> unrelated fsync happening here. But I also don't think this is
> necessarily a hard blocker.

Sorry I missed this earlier! Thank you! In v4 each test first runs the
command with core.fsync=none and checks that nothing gets flushed, then
runs it again with the component enabled and checks that something does.
I'll send it shortly.
