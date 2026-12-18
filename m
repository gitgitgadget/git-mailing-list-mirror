Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582507;
	b=dPGVhEZ2kd+kLZzqGGUoybviTTygDJ/B9cAT4dn62PAOv0jva1uwud5/Is1VwP7F/HdH
	 n+63fgWLTsa2mjiENk8peVPyAsaMU/5oabquI7d00oRJ4rFBxxvpkMImmhfEBfGnYZbo0
	 66U/EEHKCQkB1L2jB9p6wx+7sVYGaTBBYbfHYmiyMQJ0gjpvsfRDHuPZt7lqw4ieOJ1d0
	 V8DvwNFphXW41neVYhJcr8FWD1AEmipbTHyD6AJPWUasVKqKzrh7LRyv8zktmeU1xc5NV
	 1jwga99eLARRANEBuz+8BXCTKgSkrNXUpz8LkKaFa/x7e8ErWGt1JARGKygWIUfNQSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582507;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=XP4ePD3v3qWeP2xF1qV+RpZOzT2UqR3pYkdbLYFX/f8=;
	b=Mcx72SzuYQSquCcc3cWIkL0ymXgP4bqLwSCtrGzkvq043sc0+Fv4t6BZ9eVU3ztz6Hne
	 LSLwBS/spDSkb3S4kVpT3EdpkG662pbeFeY63lteFJp7YQ2SHH7e0frGPEjOGJTlDNzJG
	 efjSWy6Cpnp5YunVHuhIwMpOVpQpAGrwjMPGcgZAq51uvkl6/gZkWZwy32qmV91tc+6GA
	 HIjhbJ8vWQHA/1l2SXlZWeJMpKiyGrkaINR0U6AbQx1rp4FydKQ2q7aVPFXBYjl5YE+/4
	 eLYVuduwSirTdutIgIB7ZmZzYWhY6uW8n2m1OlYV84fNny73ixH3BjQD+lUxmkmL8Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVUuJZlC;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4BDB606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4BDB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jVUuJZlC
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1183231b3a.0
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:28:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582506; x=1798187306; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=XP4ePD3v3qWeP2xF1qV+RpZOzT2UqR3pYkdbLYFX/f8=;
        b=jVUuJZlChI0C5ns8j62tlTlUjYuKp0MNK72dYtMT3J8YQVa6jbBIOCw8v+KuXu2ZSh
         VFb37xFlirL6XCpoybqDH217z9fNAf4ONF5BquYCGEv3y7XeOLky9zIlP/BXMpTyWc/6
         Bi2ulOcNZXWYZrF8nL/uhWuIgtIH5iCD8Ny0uzK2dyQWQ29G7pjjqivi/kG+vfToVGSa
         VDiddADCnE2CQpW3FM22H8y4SFc7j7ewW1wVs/e7cshXAWxfBVFr003iLjn06rEIRcK2
         utj6LzrVND2M8wVRlHR3cDiR7d3Q6IoU00h+aBHzQLFS3Iyyqj1cydpZm3ssScNF3rbS
         xiIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582506; x=1798187306;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XP4ePD3v3qWeP2xF1qV+RpZOzT2UqR3pYkdbLYFX/f8=;
        b=E6NK674T64wVrS5vRZ7g4eRJWcjUQC0JQxggOZsEH++8Vlby9OuFLum8D2RwPt2Wo1
         md+GKUfMBDs2Cz0OLPnqUVBxsaPe0TG4doaohbadje+VLi6uTzkCmywdthNrnNW/HV47
         xVTMxKTwo/hZL1voj9odS4xBi+zAcjjNZYqxJO6Kk7eHZ4TWK8X4ZvFzvOSBH7VHhvdN
         nD2dyGpvsYDl2HiWhZCS0Ekoa2i6nshj+w3sk+RBgmiPBhj1nlc8pd3iH6HtPTQnh08o
         bZtdPDH2/LlawzSrapLxHQiLwqi83Oo/mMArcaLr3ZoxmiYA55HYyqCjT2ICknQM16C9
         usAQ==
X-Gm-Message-State: AB4q+uHnhMgzqOTmIYWMiiBfC8jGTHtm/r/j6W7G3a4+8TC/U2RrR+Jp
	6r8cYCZlhBJWOznDy5H4zrIuOwGLnOAksKs8t0D5yH70DHBdWqZl0VEk/MbCcA==
X-Gm-Gg: AZFdTZej1APwV0ZgCeWYXoayty/3m4bmiqgxDDEHhwpulHpIsnI0kjxRqQ3gYI25oCO
	QWInbo2XpYGQaFi7fe2lDGlOKvBjh5Ss7uZrz2J0lFpnHRjOVv0njKjYyo6I3j7yU4SHkRobRme
	J217DvF+CGdWw8f6ELHz9+EeYRasOFc1q3Wnvd0rEs92AqXTGytyl8MaXl7DLv9szezYpJuBldb
	3ADV34KfFu0iV3m0Sm5rQzAltZ07VRVg85kyg/fluv7nqfy7w5DiuZ5EMxjpPQ58FKENiU0Tlpt
	h5ALK+MM778ehiHw0BBh4vYXiW1bEGDMoQCVIWbLeWsTF/UG77qvlzoUGbhTEx1dQmpJEq8IMkt
	77B39zrygSn+sXLva3dRQ/iO4ZSVr6HNqUhSQ9s0iEcP68ni3FsnYc3u/DAc7NMaxlbsOY/4vl2
	rgGdHClsT9M+EjVMCfdi5+HpPIg6QrZ/b9kNgaAPpSJG6YygabUnz+Ehiw9dj6RIUrg9zrNCpKD
	HcAAtnVtQsF6xwY93PXlImriCkcK3HQ1TLMEkGb/Ltfx/7eDe4IRUtQnFrsRcVhBqEA8gcZDdm+
	Xhq0sQYd2sCI/ImWOoTjOiDhi5PJy55WXMpOgnRvsPkhpXnAyeMNO77/Gtk2XZqQJCPoljDZD6B
	0dr8L46UpZ4EpTgigPlV/EFGTV0URjg==
X-Received: by 2002:a17:90b:380b:b0:3b9:48f7:6c0d with SMTP id 98e67ed59e1d1-3b96f55b2b9mr3486588a91.4.1797582505853;
        Fri, 18 Dec 2026 00:28:25 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbd9bsm20224511a91.17.2026.12.18.00.28.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:28:25 -0800 (PST)
Message-Id: <pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
In-Reply-To: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 08:28:21 +0000
Subject: [PATCH v2 0/3] remote: reject invalid branch names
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
Cc: Harald Nordgren <haraldnordgren@gmail.com>

git remote add -t and git remote set-branches accept any string as a branch
name. A name that is not a valid ref, such as @{u}, is written into
remote.<name>.fetch, and after that git fetch, git remote and even git
status die with "invalid refspec". git remote add -m has the same gap and
leaves refs/remotes/<name>/HEAD pointing at a ref that can never exist.

Reject such names before any configuration is written.

Changes in v2:

 * Reject git remote add -m HEAD.
 * Write the commit messages in the present tense.
 * Describe what git remote add -m does today with a bad name. It only
   fetches with -f, and it succeeds and leaves refs/remotes/<name>/HEAD
   unresolvable.
 * Drop "typo" from the commit messages. A mistyped name that is still a
   valid ref is accepted.

Harald Nordgren (3):
  remote: reject invalid branch names in add -t
  remote: reject invalid branch names in set-branches
  remote: reject invalid branch names in add -m

 builtin/remote.c  | 28 ++++++++++++++++++++++++++++
 t/t5505-remote.sh | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 63 insertions(+)


base-commit: 2b8f67cf026274450a444a363100d33b45040298
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2429%2FHaraldNordgren%2Fremote-add-branch-validate-name-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2429/HaraldNordgren/remote-add-branch-validate-name-v2
Pull-Request: https://github.com/git/git/pull/2429

Range-diff vs v1:

 1:  b829c46707 ! 1:  116af30178 remote: reject invalid branch names in add -t
     @@ Metadata
       ## Commit message ##
          remote: reject invalid branch names in add -t
      
     -    A typo in "git remote add -t", or a shell that expands something
     -    unexpected like @{u}, silently produced a fetch refspec that could
     -    never match anything, or in some cases outright invalid syntax. Every
     -    later fetch from that remote then failed with a confusing error and
     -    nothing pointed back at the original mistake.
     +    After "git remote add -t @{u} <name> <url>", commands such as
     +    "git fetch", "git remote" and even "git status" die with "invalid
     +    refspec", also when they are about another remote. The name is not a
     +    valid ref, but "git remote add" writes it into remote.<name>.fetch
     +    anyway and reports success, so nothing points back at the command
     +    that caused the problem.
      
     -    Check each branch name given to -t before anything is written, so the
     -    command fails without creating the remote at all.
     +    Check each branch name given to -t before anything is written, so
     +    that the command fails without creating the remote.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
 2:  5140655d23 ! 2:  0daad0f56d remote: reject invalid branch names in set-branches
     @@ Metadata
       ## Commit message ##
          remote: reject invalid branch names in set-branches
      
     -    Giving "git remote set-branches" a name like @{u} wrote a fetch
     -    refspec that could never match anything. Worse, without --add the
     -    existing remote.<name>.fetch entries were thrown away first, so a
     -    single typo left the remote with a broken configuration and no
     -    indication of what went wrong.
     +    "git remote set-branches <name> @{u}" reports success and writes an
     +    invalid refspec into remote.<name>.fetch. Without --add it also
     +    replaces the refspecs that were there before. Every command that
     +    reads the remote configuration then dies with "invalid refspec",
     +    including "git remote set-branches" itself, so the remote cannot be
     +    repaired with the command that broke it.
      
     -    Check every branch name before touching the configuration, so a bad
     -    name leaves the existing fetch refspecs as they were.
     +    Check every branch name before touching the configuration, so that a
     +    bad name leaves the existing fetch refspecs as they are.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
 3:  bc1e30f6d0 ! 3:  1a34c7fe8e remote: reject invalid branch names in add -m
     @@ Metadata
       ## Commit message ##
          remote: reject invalid branch names in add -m
      
     -    "git remote add -m" only looked at its argument after the remote had
     -    been created and fetched from. A bad name such as @{u} therefore got
     -    as far as a network fetch before failing with "Could not setup
     -    master", leaving a half configured remote behind.
     +    "git remote add -m <branch>" does not check <branch>. It creates the
     +    remote, fetches from it when -f is given, and then points
     +    refs/remotes/<name>/HEAD at whatever was named. With a name that is
     +    not a valid ref, such as @{u}, the command reports success and leaves
     +    a symbolic ref that can never resolve. With "-m HEAD" the symbolic
     +    ref points at itself. In both cases every later "git fetch <name>"
     +    reports "cannot lock ref 'refs/remotes/<name>/HEAD'".
      
     -    Check the name up front, so the command fails before any remote is
     -    created.
     +    Check the name up front and refuse HEAD, so that the command fails
     +    before any remote is created.
      
          Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
      
     @@ builtin/remote.c: static int add(int argc, const char **argv, const char *prefix
      +		struct strbuf ref = STRBUF_INIT;
      +
      +		strbuf_addf(&ref, "refs/heads/%s", master);
     -+		if (check_refname_format(ref.buf, 0))
     ++		if (!strcmp(master, "HEAD") ||
     ++		    check_refname_format(ref.buf, 0))
      +			die(_("'%s' is not a valid branch name"), master);
      +		strbuf_release(&ref);
      +	}
     @@ t/t5505-remote.sh: test_expect_success 'add -t with an invalid branch name' '
      +	test_cmp expect actual &&
      +	test_must_fail git config get remote.badmaster.url
      +'
     ++
     ++test_expect_success 'add -m with HEAD as the branch name' '
     ++	echo "fatal: '\''HEAD'\'' is not a valid branch name" >expect &&
     ++	test_must_fail git remote add -m HEAD badmaster bar 2>actual &&
     ++	test_cmp expect actual &&
     ++	test_must_fail git config get remote.badmaster.url
     ++'
      +
       test_expect_success 'without subcommand' '
       	echo origin >expect &&

-- 
gitgitgadget
