Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798798394;
	b=MCUgYyWl627qrQjC5l7q2IUXdOr33LaPPEdoItoseY48aGs6IxMwXbzUww4KUmQGL/mp
	 VoLeAT8G58bCuk6WM5Zh8WicEIDEAa7j/GAjyw+GPwWKGHfRaPIC47Kj/z6pl4ZVLDyTY
	 b+NCfQLRDDQgZ407qCaMF+wcfqmas4aw3tN7tTs0PhQ3jgTXTDyHToUMoj9BcgaEUkfOL
	 43Hu7LNXHl8nQ8070MwjwLRHwKjqPLrlDgGLJ0ThnnBrq1J7Ar/VZSvPzYpi6st0MeXnm
	 X/s+fgvpbIBtIg30c2jG0/K4aIXcOr+wJMul3yrXm4UvzY0nV8Mpmn3qWjd3J8fQLmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798798394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=LwdrXRO37ALI/hX3l1B+VvCmvI8v+yw3GVrzxmN2OZo=;
	b=w6rchC3xy+USr5oVn/YrLnxStBTHmZ+GZCgcoCMsR6FSknRxMrg2rUl2I3ki6Uw4hEmz
	 nHxJRvf0gi8zpAiXgQ8+7LWlwm5P2sDe/frAtIM6saouq5HjazUZLWJBmsMijtBXbCIHR
	 clC/NsSrluN5wnvyAm+bdopQdC7DMy5jjmE7E6SubZxa4DWYNQk5pH42xpz/h5r3bRee7
	 hpfbwxAsNp/65lc/vzbKsoqo4dTU3Y/VdHl38RjTAWnfY2WMCAdPTnPR5Sl2NHrjICXa2
	 zq8Fl2STcv4HOzoMEjkBVKbhq1yTMHvCfQjMNWnqlTHKwKnlZpZdG9Mfq7LbJJzyx0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqozDsGE;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9803A606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 10:13:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9803A606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqozDsGE
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4efc3dab70bso4657853f8f.3
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 02:13:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798798392; x=1799403192; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LwdrXRO37ALI/hX3l1B+VvCmvI8v+yw3GVrzxmN2OZo=;
        b=VqozDsGEHK1ctUvJxKqw7NpvQ7s9RkEV+WWTr0DwnifIk/j6xsSwyYge1jwiqXyWKR
         xFCNOQsui+D1nak3iKsIcX3NxEqg4EHblsCMjba/9g8gWIepxFRnl3YUSrkXxQh8XB06
         fgkJARdzDppybSHQOz7t1+xv78ITMoauV5fhgoO6GzM0qUeMIVAtyc0G07jGvh7uDuim
         5hE5Itg4YbZgXnjNC7VoUo0MSJsrVV/V7epiIJUdSX3g5C7dVOjM+6Efkr404/9BokTO
         UdhlN6qCkK6RcdeD5Mtq9f8qaMuztWWl/lKIwzlGcQOWcqWr+aeabmzYX911/RR326vg
         9g6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798798392; x=1799403192;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LwdrXRO37ALI/hX3l1B+VvCmvI8v+yw3GVrzxmN2OZo=;
        b=ijihpQmJAAzj9yeCyRvUYu8xvYKkkRVIW3KyzxcC19Mn9IF2X7oacEXlbM0+V0D3dZ
         czL7LiQxQxtzQpFkv2FdB0jAQPqVbrzvD+tSivNMCvqcK/1B4myHL2QRUoUn/ZDkmNUx
         jXQlmcjBSgENPqYaPPsoo/MDlk8DKU9ukG4/PXQPNZJHJXSzQMax1/s6r5e28UzW3y13
         zVSxB5LdoBFg3L8728E67OLdNGeyzg5rNRzj1qHTkF6Tq+qcJWSOO6wdlf4E4VFNxUOC
         PrrIKABo4j/B7ju15xM9BeF1HhoaBjPqCOHGOsXeu6AjBFO1gcQvlex6yvGsqMks5fdd
         eGaQ==
X-Gm-Message-State: AB4q+uH9rV40hWenDCvG7jaPAbalPkGOi9ht/C7s1wXeU//gIWBuWXjI
	Ggt/glkDYX6s5oA+kCMbjDcXhTEfDO+dTh/R2mzkWz9MFME05995lg/UVI1wlvJtVWE=
X-Gm-Gg: AZFdTZdYHtebjCJx/ItVYrOmPLGHhmxBOfTptPF4bVjXM+N3zky5irXIC3AvKruTPkA
	Poc/AHXrR/AnA5C+tJi/Mp9NphX3XypjkLkYTNkvdpO8hTAdEW4f31HghHkyPUNUPJftYJxm9hG
	aUyVV40jgCCmmtQzBerfooEGj76VAU4yS+6kRL44YVW9lyhZ/HLOsgPqE3p+TaIHIiII4c1JvL2
	MRhMbz2+OSBrmVPUTTShaziL9hI+4mPyaFdZIPMcAv0FlwFw7+3tP7FJZdNT1LYObYMX9Zehjyi
	QZFrYK9l2xk9rFhUigM016X/5Vj8u0ttlOo352XuWQaJLEAZaR+s4bc0XCIlxDqXxX0Ke9XWmW/
	Dj3gGWNXKjTAHapO5aComighPAYt4Djkj7y/rRZrS6qOM1M9pZXL+Gp36iwV1faAteu4lxrME8a
	FJn0/o2cP60kyit64RrXwEIUzoSFcLIhFggGxkoeO8evEGM8kn9BYxUiYaVHGhM6soVMHGzcQEI
	FkN7sklmF/KVEd7o39L8zhQVlkibKk3E6n42tmyMFNfQPVSnWzl8FzlmjBAyQbQRCYe7leAE/L0
	aAAwTTSjSBFQe5cFekm0qW54lTfkg/fhO2BHmSmU+rK+E397pLdspOUwK17ojPiL/E9EaQHRpko
	PoAo6UhAoj/zSaCwQMAKE49XPkoPfHur/F2kY2v10qyA=
X-Received: by 2002:a5d:5848:0:b0:4f1:8a0d:7b4e with SMTP id ffacd0b85a97d-4f18a0d7ebamr1592917f8f.20.1798798391682;
        Fri, 01 Jan 2027 02:13:11 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f16cdb738dsm29118271f8f.22.2027.01.01.02.13.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:13:10 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Julia Evans <julia@jvns.ca>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
Subject: [PATCH 1/2] doc: explain default upstream for new branches
Date: Fri,  1 Jan 2027 10:12:54 +0000
Message-ID: <c507f0ad79dabc9fd02130dde8a8b765b86c3ed6.1798797975.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
In-Reply-To: <cover.1798797975.git.andy.koppe@gmail.com>
References: <cover.1798797975.git.andy.koppe@gmail.com>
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

Creating a branch from a remote-tracking branch makes that the upstream
of the new branch by default. The documentation of "git branch" explains
this, but "switch -c" does not mention it, "checkout -b" only says that
--track and --no-track can be used to set the upstream, and "worktree
add" only mentions the default under --track. It is also missing from
the examples of automatic upstream setup in the "UPSTREAM BRANCHES"
section shared by the fetch, pull and push pages.

Explain the default and how to change it for all three commands,
pointing to that section for how upstreams are used, and add the missing
example.

Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
 Documentation/git-checkout.adoc | 8 ++++++--
 Documentation/git-switch.adoc   | 6 ++++++
 Documentation/git-worktree.adoc | 6 ++++++
 Documentation/urls-remotes.adoc | 3 +++
 4 files changed, 21 insertions(+), 2 deletions(-)

diff --git a/Documentation/git-checkout.adoc b/Documentation/git-checkout.adoc
index 2aefea0228..66dd2653cc 100644
--- a/Documentation/git-checkout.adoc
+++ b/Documentation/git-checkout.adoc
@@ -52,8 +52,12 @@ to print out the tracking information for the current branch.
 
 	Create a new branch named _<new-branch>_, start it at _<start-point>_
 	(defaults to the current commit), and check out the new branch.
-	You can use the `--track` or `--no-track` options to set the branch's
-	upstream tracking information.
++
+If _<start-point>_ is a remote-tracking branch, it also becomes the
+upstream of the new branch by default. This can be changed with
+`--track`, `--no-track` or the `branch.autoSetupMerge` configuration
+variable. See the "UPSTREAM BRANCHES" section in linkgit:git-pull[1]
+for how upstreams are used.
 +
 This will fail if there's an error checking out _<new-branch>_, for
 example if checking out the `<start-point>` commit would overwrite your
diff --git a/Documentation/git-switch.adoc b/Documentation/git-switch.adoc
index d6c4f229a5..a0eee2ee59 100644
--- a/Documentation/git-switch.adoc
+++ b/Documentation/git-switch.adoc
@@ -69,6 +69,12 @@ that is to say, the branch is not reset/created unless `git switch` is
 successful (e.g., when the branch is in use in another worktree, not
 just the current branch stays the same, but the branch is not reset to
 the start-point, either).
++
+If _<start-point>_ is a remote-tracking branch, it also becomes the
+upstream of the new branch by default. This can be changed with
+`--track`, `--no-track` or the `branch.autoSetupMerge` configuration
+variable. See the "UPSTREAM BRANCHES" section in linkgit:git-pull[1]
+for how upstreams are used.
 
 `-C <new-branch>`::
 `--force-create <new-branch>`::
diff --git a/Documentation/git-worktree.adoc b/Documentation/git-worktree.adoc
index 2c9b37de9f..36c93f388a 100644
--- a/Documentation/git-worktree.adoc
+++ b/Documentation/git-worktree.adoc
@@ -207,6 +207,12 @@ To remove a locked worktree, specify `--force` twice.
 	By default, `-b` refuses to create a new branch if it already
 	exists. `-B` overrides this safeguard, resetting _<new-branch>_ to
 	_<commit-ish>_.
++
+If _<commit-ish>_ is a remote-tracking branch, it also becomes the
+upstream of the new branch by default. This can be changed with
+`--track`, `--no-track` or the `branch.autoSetupMerge` configuration
+variable. See the "UPSTREAM BRANCHES" section in linkgit:git-pull[1]
+for how upstreams are used.
 
 `-d`::
 `--detach`::
diff --git a/Documentation/urls-remotes.adoc b/Documentation/urls-remotes.adoc
index 6878bbe093..311091221d 100644
--- a/Documentation/urls-remotes.adoc
+++ b/Documentation/urls-remotes.adoc
@@ -129,6 +129,9 @@ but Git will often automatically set the upstream for you, for example:
 * If you have the `push.autoSetupRemote` configuration option set,
   `git push` will automatically set the upstream the first time you push
   a branch.
+* Creating a branch from a remote-tracking branch, for example with
+  `git switch -c topic origin/main`, will automatically set the upstream
+  to the remote branch.
 * Checking out a remote-tracking branch with `git checkout <branch>`
   will automatically create a local branch with that name and set
   the upstream to the remote branch.
-- 
2.98.GIT

